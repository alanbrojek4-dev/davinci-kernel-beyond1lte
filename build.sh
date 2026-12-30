#!/bin/bash
set -e
cd "${1:-$HOME/dv/k}"
M=(O=out ARCH=arm64 CC=clang CLANG_TRIPLE=aarch64-linux-gnu- CROSS_COMPILE=aarch64-linux-gnu- CROSS_COMPILE_ARM32=arm-linux-gnueabi- LD=ld.lld AR=llvm-ar NM=llvm-nm OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump STRIP=llvm-strip)
make "${M[@]}" exynos9820-beyond1lte_defconfig
make "${M[@]}" -j"$(nproc)" KCFLAGS="-O3 -mtune=cortex-a75" Image
