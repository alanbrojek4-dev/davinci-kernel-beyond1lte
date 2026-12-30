davinci kernel - jak odtworzyc build

1. git clone -b lineage-23.2 https://github.com/LineageOS/android_kernel_samsung_exynos9820 k
2. cd k; git checkout a412cfaf86b9
3. git clone -b legacy https://github.com/KernelSU-Next/KernelSU-Next; (cd KernelSU-Next; git checkout 465490a2)
4. ln -s ../KernelSU-Next/kernel drivers/kernelsu
5. git apply ../davinci-hooks.patch; touch .scmversion
6. bash ../build.sh "$PWD"   # wynik: out/arch/arm64/boot/Image
