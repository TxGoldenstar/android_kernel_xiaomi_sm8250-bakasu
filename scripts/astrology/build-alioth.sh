#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0
# Build in a dedicated output directory. Never writes to a phone.
set -euo pipefail
src=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd -P)
tc=${TC:-"$HOME/toolchains/clang-r596125"}
out=${OUT:-"$src/../out-astrology-alioth"}
jobs=${JOBS:-$(nproc)}
die() { printf '%s\n' "$*" >&2; exit 1; }
[[ ${1:-} == "" || $1 == --config-only ]] || die "Usage: build-alioth.sh [--config-only]"
[[ $jobs =~ ^[1-9][0-9]*$ ]] || die "JOBS must be positive"
[[ -x $tc/bin/clang ]] || die "Set TC to the Android clang-r596125 directory."
tc=$(cd "$tc" && pwd -P)
out=$(realpath -m "$out")
[[ $out != "$src" && $out != / && $out != *[[:space:]]* && $src != *[[:space:]]* && $tc != *[[:space:]]* ]] || die "Use a separate output directory and paths without spaces."
if [[ -f $out/.config && ! -f $out/.astrology-alioth ]]; then
  die "OUT already has a configuration from another build. Specify a fresh OUT."
fi
cd "$src"
export ARCH=arm64 SUBARCH=arm64 LOCALVERSION="" LC_ALL=C
unset KCONFIG_CONFIG KBUILD_OUTPUT
export KBUILD_BUILD_USER=Astrology KBUILD_BUILD_HOST=alioth
export PATH="$tc/bin:$PATH" LD_LIBRARY_PATH="$tc/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
for cmd in git make bison flex m4 bc perl python3 openssl rsync clang clang++ ld.lld llvm-objcopy llvm-ar llvm-nm; do
  command -v "$cmd" >/dev/null || die "Missing tool: $cmd"
done
compiler=$(clang --version)
[[ $compiler == *r596125* && $compiler == *'22.0.2'* ]] || die "Expected Android clang r596125 (22.0.2)"
echo "$compiler"
[[ -e KernelSU/.git && -L drivers/kernelsu && -f drivers/kernelsu/Kbuild ]] || die 'Initialize the pinned BakaSU submodule first.'
[[ $(git -C KernelSU rev-parse HEAD) == 5a0e8dd6cbfe62690d8060a3c3e98d35fe686eac ]] || die "BakaSU revision mismatch"
[[ $(git -C KernelSU rev-list --count HEAD) == 4641 ]] || die "BakaSU needs complete Git history for the version code."
git -C KernelSU diff --quiet HEAD -- kernel uapi || die "Modified BakaSU kernel or UAPI"
mkdir -p "$out"
touch "$out/.astrology-alioth"
cfg=arch/arm64/configs/vendor
args=(O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1 CC=clang LD=ld.lld AR=llvm-ar
      AS=llvm-as NM=llvm-nm STRIP=llvm-strip OBJCOPY=llvm-objcopy
      OBJDUMP=llvm-objdump READELF=llvm-readelf HOSTCC=clang HOSTCXX=clang++
      HOSTLD=ld.lld HOSTAR=llvm-ar CROSS_COMPILE=aarch64-linux-gnu-
      CROSS_COMPILE_ARM32=arm-linux-gnueabi- CLANG_TRIPLE=aarch64-linux-gnu-)
if [[ -n ${HOSTCFLAGS:-} ]]; then args+=(HOSTCFLAGS="$HOSTCFLAGS"); fi
if [[ -n ${HOSTLDFLAGS:-} ]]; then args+=(HOSTLDFLAGS="$HOSTLDFLAGS"); fi
scripts/kconfig/merge_config.sh -m -O "$out" "$cfg"/kona-perf_defconfig \
  "$cfg"/xiaomi/{sm8250-common,alioth,astrology}.config
make "${args[@]}" olddefconfig
for opt in MACH_XIAOMI_ALIOTH KSU KSU_SUSFS THINLTO CFI_CLANG SECURITY_SELINUX STACKPROTECTOR_STRONG; do
  grep -Fxq "CONFIG_$opt=y" "$out/.config" || die "Missing CONFIG_$opt"
done
grep -Fxq 'CONFIG_LOCALVERSION="-Astrology"' "$out/.config" || die "Unexpected LOCALVERSION"
grep -Fxq 'CONFIG_FRAME_WARN=4096' "$out/.config" || die "Unexpected FRAME_WARN"
if [[ ${1:-} == --config-only ]]; then exit 0; fi
# The 4.19 boot Makefile scans the output DTS directory even for plain Image.
mkdir -p "$out/arch/arm64/boot/dts"
make -j"$jobs" "${args[@]}" Image
test "$(cat "$out/include/config/kernel.release")" = 4.19.325-cip136-st20-Astrology || die "Unexpected release"
image="$out/arch/arm64/boot/Image"
python3 "$src/scripts/astrology/check-image.py" "$image" "$out/.config"
sha256sum "$image" "$out/.config"
