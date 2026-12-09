# Image for building benchmarks for Dartagnan
#
# $ clang --version
# Debian clang version 19.1.7 (3+b1)
FROM debian:trixie-20261123-slim
RUN apt-get update && apt-get install -y \
    clang \
    git \
    libc6-dev-amd64-cross \
    libc6-dev-armhf-cross \
    libc6-dev-arm64-cross \
    libc6-dev-i386-cross \
    libc6-dev-ppc64el-cross \
    libc6-dev-riscv64-cross
CMD ["bash"]