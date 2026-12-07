#!/usr/bin/env bash

dir_dat3m=${dir_dat3m:="$(realpath "$(dirname "$0")/..")"}
dir_ck=${dir_ck:="$(realpath "$dir_dat3m/../ck")"}
dir_vsync=${dir_vsync:="$(realpath "$dir_dat3m/../libvsync")"}

build-ck() {
  for arch in armv7 aarch64 ppc64 riscv64
  do build-ck-for-arch "$arch" || return 1
  done
}

build-vsync() {
  for arch in armv7 aarch64
  do build-vsync-for-arch "$arch" || return 1
  done
}

# Cross-compiles benchmarks/ck.
build-ck-for-arch() {
  arch="$1"
  archdir="$arch"
  cflags="--sysroot=. -Iinclude/libc -I$dir_ck/include -iquote$dir_ck/src"
  case "$arch" in
    armv7)
    cflags="$cflags -target arm-linux-gnueabihf -I/usr/arm-linux-gnueabihf/include"
    names="clhlock faslock spsc_queue ticketlock"
    ;;
    aarch64)
    cflags="$cflags -target aarch64-linux-gnu -I/usr/aarch64-linux-gnu/include"
    names="anderson caslock clhlock declock ebr faslock mcslock spsc_queue stack_empty ticketlock"
    archdir="armv8"
    ;;
    ppc64)
    cflags="$cflags -target powerpc64le-linux-gnu -I/usr/powerpc64le-linux-gnu/include"
    names="anderson caslock clhlock declock faslock mcslock spsc_queue stack_empty ticketlock"
    ;;
    riscv64)
    cflags="$cflags -target riscv64-linux-gnu -I/usr/riscv64-linux-gnu/include"
    names="spsc_queue"
    archdir="riscv"
    ;;
    *)
    echo "Unknown arch '$arch'." && exit 3
  esac
  targetdir="dartagnan/src/test/resources/asm/$archdir/ck"
  sourcedir="benchmarks/ck"
  for name in $names
  do ll-from-c "$targetdir/$name.ll" "$sourcedir/$name.c" "$cflags"
  done
}

build-vsync-for-arch() {
  arch="$1"
  archdir="$arch"
  cflags="--sysroot=. -I$dir_vsync/include -I$dir_vsync/test/include -I$dir_vsync/vatomic/include"
  cflags="$cflags -DVSYNC_DISABLE_POLITE_AWAIT"
  cflags="$cflags -DVSYNC_VERIFICATION -DVSYNC_VERIFICATION_DAT3M -DVSYNCER_CHECK=on -DVSYNC_VERIFICATION_QUICK"
  # Add declarations for __VERIFIER_assume etc. because they are missing in libvsync.
  cflags="$cflags -include $dir_dat3m/include/dat3m.h"
  names=$(cat <<EOF
verify/thread/mutex_musl
verify/thread/mutex_slim
verify/thread/once
test/queue/bounded_mpmc_check_empty
test/queue/bounded_mpmc_check_full
test/queue/bounded_spsc
test/spinlock/caslock
test/spinlock/clhlock
test/spinlock/cnalock
test/spinlock/hemlock
test/spinlock/mcslock
test/spinlock/rec_mcslock
test/spinlock/rec_seqlock
test/spinlock/rec_spinlock
test/spinlock/rwlock
test/spinlock/semaphore
test/spinlock/seqcount
test/spinlock/seqlock
test/spinlock/ttaslock
test/spinlock/twalock
EOF
)
  case "$arch" in
    armv7)
    cflags="$cflags -target arm-linux-gnueabihf -I/usr/arm-linux-gnueabihf/include"
    ;;
    aarch64)
    cflags="$cflags -target aarch64-linux-gnu -I/usr/aarch64-linux-gnu/include -DVATOMIC_DISABLE_ARM64_LSE"
    archdir="armv8"
    ;;
    *)
    echo "Unknown arch '$arch'." && exit 3
  esac
  sourcedir="$dir_vsync"
  targetdir="dartagnan/src/test/resources/asm/$archdir/libvsync"
  for name in $names
  do ll-from-c "$targetdir/$(basename "$name").ll" "$sourcedir/$name.c" "$cflags"
  done
}

ll-from-c() {
  hash="$(sha512sum "$1")"
  #echo clang -S -emit-llvm -g -gcolumn-info -Iinclude $CFLAGS $3 -o "$1" "$2"
  if clang -S -emit-llvm -g -gcolumn-info -Iinclude $CFLAGS $3 -o "$1" "$2"
  then
    is-verbose && [ "$hash" != "$(sha512sum "$1")" ] && echo "Updated $1."
    return 0
  fi
  exit 1
}

git-clone() {
  if ! which git >/dev/null
  then echo "No git installed. Skipping." && return
  fi
  if ! [ -d "$1" ] && ! [ "$(git -C "$1" remote get-url origin)" = "$2" ]
  then
    echo "Install dependency $2 into '$1'."
    git clone "$2" "$1" --depth 1 --single-branch --branch "$3"
  fi
  is-verbose && echo "$4 $( \
    git -C "$1" describe --tags --exact-match HEAD 2>/dev/null \
    || git -C "$1" rev-parse --short HEAD)"
}

is-verbose() {
  return 0
}

docker-run() {
  docker build -t dat3m-build-tests "$dir_dat3m" -f "$dir_dat3m/scripts/build-tests.dockerfile"
  docker run --rm -it \
    --mount type=bind,source="$dir_dat3m",target=/opt/dat3m \
    --mount type=bind,readonly,source="$dir_ck",target=/opt/ck \
    --mount type=bind,readonly,source="$dir_vsync",target=/opt/libvsync \
    dat3m-build-tests /opt/dat3m/scripts/build-tests.bash
}

git-clone "$dir_ck" https://github.com/concurrencykit/ck.git 0.7.2 "Concurrency kit"
git-clone "$dir_vsync" https://github.com/open-s4c/libvsync.git v3.6.0 "Libvsync"
cd "$dir_dat3m"
if which docker >/dev/null
then
  docker-run
else
  build-vsync
  build-ck
fi
