# Astrology Kernel for Redmi K40 (alioth)

A custom Linux kernel for **PixelOS 17 (Android 17)** on the Xiaomi Redmi K40, with BakaSU and SUSFS.

**[Stable · 20 December 2026](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/tag/astrology-4.19.325-20261220-test1)** · [Download AnyKernel3 ZIP](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/download/astrology-4.19.325-20261220-test1/Astrology-alioth-20261220-AK3-TEST.zip) · [SHA256SUMS](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/download/astrology-4.19.325-20261220-test1/SHA256SUMS) · [Build from source](#build-on-linux)

> Already running Test 1? You have the stable build. The ZIP, installer and tag still carry the test labels so the original links and checksum stay valid. No need to flash again.

| Component | Revision |
| --- | --- |
| Linux | `4.19.325-cip136-st20-Astrology` |
| PixelOS SM8250 | seventeen-qpr2 at cffc64d0d561 |
| BakaSU | 35341 at `5a0e8dd6cbfe` |
| SUSFS | v2.4.0 NON-GKI, JackA1ltman 4.19 patch at 9cf4a5cf8598 |
| Compiler | Android LLVM r596125, Clang 22.0.2 |
| Target | ARM64 Image, 4 KiB pages, ThinLTO, CFI |

## Before flashing

The maintainer verified boot, reboot and root access on one Redmi K40 running PixelOS 17. Testing has yet to cover every hardware feature, other ROMs or long-term stability.

- Confirm the device codename is `alioth`. Save the original boot image for your installed ROM and make sure you can restore it.
- Use [`Astrology-alioth-20261220-AK3-TEST.zip`](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/download/astrology-4.19.325-20261220-test1/Astrology-alioth-20261220-AK3-TEST.zip). The AnyKernel3 package updates the A/B boot partition. It includes no separate DTBO, vendor_boot, firmware or kernel modules.
- Compare the ZIP's SHA-256 with [SHA256SUMS](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/download/astrology-4.19.325-20261220-test1/SHA256SUMS) before flashing.

<details>
<summary>中文说明 · 下载与刷入前检查</summary>

本版在 Redmi K40（`alioth`）的 PixelOS 17 上验证了开机、重启和 Root。尚未逐项测试所有硬件功能，也未验证其他 ROM 或长期稳定性。

请下载上方的 AnyKernel3 刷机包并核对 SHA-256。刷入前，备份当前系统的原始 boot 镜像，确认有可用的恢复方法。文件名保留了 `TEST`，已刷 Test 1 的用户无需重刷。

</details>

## Build on Linux

The [release commit](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/tree/7ec18af7cfcb382e7767a739d217d27af2d0df8b) pins the kernel and the BakaSU submodule. The tag still ends in `test1`. Use a full Git checkout because the build calculates the BakaSU version from its history. GitHub's automatic source archives omit submodules.

Use a 64-bit Linux host with Git, GNU make, host development headers, binutils, flex, bison, m4, bc, Perl, Python 3, rsync, cpio, OpenSSL and ELF development files, zlib and ARM cross-binutils. Install Android Clang 22.0.2 (r596125) in `$HOME/toolchains/clang-r596125` or set `TC` to its directory. Use paths without spaces and a filesystem that supports symlinks.

```bash
git clone --recurse-submodules --branch astrology-4.19.325-20261220-test1 \
  https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu.git astrology-alioth
cd astrology-alioth
JOBS=6 bash scripts/astrology/build-alioth.sh
```

For an existing checkout of the release commit, run `git submodule update --init --checkout -- KernelSU` before building. Leave the submodule at the recorded revision.

The [build script](scripts/astrology/build-alioth.sh) merges the PixelOS kona-perf, sm8250-common and alioth inputs with the Astrology fragment. Add `--config-only` to stop after Kconfig checks. Set `OUT` to a separate directory to keep an earlier build.

A full build writes the raw kernel to `../out-astrology-alioth/arch/arm64/boot/Image` by default and checks its embedded configuration. The flashable ZIP is packaged separately.

## Changes since October

- Updated the PixelOS kernel and device configuration to `cffc64d0`, including the UFS change for devices affected by random freezes.
- Pinned BakaSU as a submodule at `KernelSU` and adopted the upstream defaults for SUSFS.
- Adapted the NON-GKI 4.19 patch to the PixelOS `fs_context` mount path, pagemap locking and filesystem build lists.
- Kept the LZ4 and LZ4HC stack fixes. LZ4HC requests above level 9 use level 9. The frame warning threshold remains 4096 bytes.
- Embedded the active build configuration in the kernel image and fixed a broken pipe during LLVM module version checks.

## Sources and licensing

See [SOURCES.md](SOURCES.md) for the exact upstream revisions, credits and the October build. See [COPYING](COPYING), [LICENSES](LICENSES/) and the individual components' notices for licensing terms.
