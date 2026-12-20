# Astrology Kernel for Redmi K40 (alioth)

A custom Linux kernel for **PixelOS 17 (Android 17)** on the Xiaomi Redmi K40, with BakaSU and SUSFS.

**[Stable · 20 December 2026](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/tag/astrology-4.19.325-20261220-test1)** · [Download AnyKernel3 ZIP](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/download/astrology-4.19.325-20261220-test1/Astrology-alioth-20261220-AK3-TEST.zip) · [SHA256SUMS](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/download/astrology-4.19.325-20261220-test1/SHA256SUMS) · [Build from source](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/blob/astrology/20261220/README.md#build-on-linux)

> Already running Test 1? You have the stable build. The ZIP, installer and tag still carry the test labels so the original links and checksum stay valid. No need to flash again.

## December release

Use [`astrology/20261220`](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/tree/astrology/20261220) for the stable build. The default `main` branch retains the October kernel.

| Component | Stable build |
| --- | --- |
| Kernel | `4.19.325-cip136-st20-Astrology` |
| BakaSU | [35341](https://github.com/Baka-SU/BakaSU/commit/5a0e8dd6cbfe62690d8060a3c3e98d35fe686eac) |
| SUSFS | v2.4.0 NON-GKI · [JackA1ltman's Linux 4.19 patch](https://github.com/JackA1ltman/NonGKI_Kernel_Build_2nd/blob/9cf4a5cf8598f4ed0cb4ecf3513702eaf0d32a4b/Patches/Patch/susfs_patch_to_4.19.patch) |
| Build | Android Clang 22.0.2 (r596125) · ARM64 · 4 KiB pages · ThinLTO · CFI |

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

## Finding the right source

The [build guide](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/blob/astrology/20261220/README.md#build-on-linux) covers the toolchain and the BakaSU submodule, which GitHub's automatic source archives omit.

| Release | Kernel | Source and documentation |
| --- | --- | --- |
| [December 2026](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/tag/astrology-4.19.325-20261220-test1) | `cip136-st20` | [Exact source](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/tree/7ec18af7cfcb382e7767a739d217d27af2d0df8b) · [Revisions and credits](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/blob/7ec18af7cfcb382e7767a739d217d27af2d0df8b/SOURCES.md) |
| [October 2026](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/tag/astrology-4.19.325-20261029) | `cip135-st19` | [Original notes](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/blob/cac5e696c8d42c609981f2d6f83bc198708e4c8d/README.md) · [Source history](SOURCES.md) |

## Credits and licensing

Thanks to the Linux and PixelOS maintainers, BakaSU, simonpunk, JackA1ltman, AstideLabs / ApartTUSITU, osm0sis and the Xiaomi SM8250 community.

See [COPYING](COPYING), [LICENSES](LICENSES/) and each component's notices. BakaSU has separate terms for kernel and non-kernel components. The original copyright and license notices apply to their respective files.
