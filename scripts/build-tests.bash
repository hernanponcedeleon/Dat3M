#!/usr/bin/env bash

build-all() {
  require clang || error "No clang installed."
  build-vsync
  build-ck
}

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
  dir_arch="$arch"
  cflags="--sysroot=. -Iinclude/libc -I$dir_ck/include -iquote$dir_ck/src"
  case "$arch" in
    armv7)
    cflags="$cflags -target arm-linux-gnueabihf -I/usr/arm-linux-gnueabihf/include"
    names="clhlock faslock spsc_queue ticketlock"
    ;;
    aarch64)
    cflags="$cflags -target aarch64-linux-gnu -I/usr/aarch64-linux-gnu/include"
    names="anderson caslock clhlock declock ebr faslock mcslock spsc_queue stack_empty ticketlock"
    dir_arch="armv8"
    ;;
    ppc64)
    cflags="$cflags -target powerpc64le-linux-gnu -I/usr/powerpc64le-linux-gnu/include"
    names="anderson caslock clhlock declock faslock mcslock spsc_queue stack_empty ticketlock"
    ;;
    riscv64)
    cflags="$cflags -target riscv64-linux-gnu -I/usr/riscv64-linux-gnu/include"
    names="spsc_queue"
    dir_arch="riscv"
    ;;
    *)
    echo "Unknown arch '$arch'." && exit 3
  esac
  dir_target="dartagnan/src/test/resources/asm/$dir_arch/ck"
  dir_source="benchmarks/ck"
  for name in $names
  do ll-from-c "$dir_target/$name.ll" "$dir_source/$name.c" "$cflags"
  done
}

build-vsync-for-arch() {
  arch="$1"
  dir_arch="$arch"
  cflags="--sysroot=. -I$dir_vsync/include -I$dir_vsync/test/include -I$dir_vsync/vatomic/include"
  cflags="$cflags -DVSYNC_DISABLE_POLITE_AWAIT -DDISABLE_LAUCHER_AFFINITY"
  cflags="$cflags -DVSYNC_VERIFICATION_DAT3M -D_GNU_SOURCE"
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
    dir_arch="armv8"
    ;;
    *)
    echo "Unknown arch '$arch'." && exit 3
  esac
  dir_source="$dir_vsync"
  dir_target="dartagnan/src/test/resources/asm/$dir_arch/libvsync"
  for name in $names
  do ll-from-c "$dir_target/$(basename "$name").ll" "$dir_source/$name.c" "$cflags"
  done
}

ll-from-c() {
  log=$(clang -S -emit-llvm -Iinclude $CFLAGS $3 -o "$ll_from_c_tmp" "$2" 2>&1) || error "$log"
  cmp -s "$ll_from_c_tmp" "$1" && return 0
  mv "$ll_from_c_tmp" "$1"
  is-verbose && echo "Updated $1."
}

# ======== Git ========

git-clone-all() {
  require git || error "No git installed."
  git-clone dir_ck https://github.com/concurrencykit/ck.git 0.7.2 "Concurrency kit"
  git-clone dir_vsync https://github.com/open-s4c/libvsync.git v4.3.0 "Libvsync"
}

git-clone() {
  dir=${!1}
  # Check whether the project is present.
  url=$([ -d "$dir" ] && git -C "$dir" remote get-url origin)
  if [ -d "$dir" ] && [ "$url" != "$2" ]
  then echo "Repository: $dir"\n"origin: $url"\n"expected origin: $2"
    consent "Continue anyway?" || exit
  fi
  # Clone project if not present.
  if ! [ -d "$dir" ]
  then
    echo "No $4 detected at $dir. You may change the directory with '$1=<...> $0 ...'."
    consent "Download $2?" || exit
    git clone "$2" "$dir" --depth 1 --single-branch --branch "$3"
    [ -x "$dir/configure" ] && "$dir/configure"
  fi
  # Print checked-out version.
  is-verbose && echo "$4 $( \
    git -C "$dir" describe --tags --exact-match HEAD 2>/dev/null \
    || git -C "$dir" rev-parse --short HEAD)"
}

# ======== Docker ========

docker-run() {
  image=dat3m-build-tests
  # Install an image with the capacity to cross-compile.
  docker build -t "$image" "$dir_dat3m" -f "$dir_dat3m/scripts/build-tests.dockerfile"
  # Run this script inside the container.
  # Recursion should stop there, as docker is not installed there.
  # The container mounts all dependencies.
  docker run --rm \
    --mount type=bind,source="$dir_dat3m",target=/opt/dat3m \
    --mount type=bind,readonly,source="$dir_ck",target=/opt/ck \
    --mount type=bind,readonly,source="$dir_vsync",target=/opt/libvsync \
    "$image" /opt/dat3m/scripts/build-tests.bash
}

# ======== General utilities ========

consent() {
  while true
  do
    read -n 1 -p "$* [Y/n]: " yn
    case $yn in
      [Yy]*) echo && return 0 ;;
      [Nn]*) echo && return 1 ;;
    esac
  done
}

locate-directories() {
  cd "$(dirname "$0")/.."
  dir_dat3m=${dir_dat3m:="$(pwd)"}
  cd ..
  dir_ck=${dir_ck:="$(pwd)/ck"}
  dir_vsync=${dir_vsync:="$(pwd)/libvsync"}
}

require() {
  command -v "$1" >/dev/null
}

error() {
  printf "%s\n" "$*"
  exit 1
}

is-verbose() {
  return 0
}

locate-directories
# Temporary file to store compilation results.
ll_from_c_tmp="$dir_dat3m/scripts/build-tests.bash.tmp"
cleanup() {
  [ -n "$ll_from_c_tmp" ] && rm -f "$ll_from_c_tmp"
}
trap cleanup EXIT
trap "exit 130" INT
trap "exit 143" TERM
git-clone-all
cd "$dir_dat3m"
if require docker
then docker-run
else build-all
fi
