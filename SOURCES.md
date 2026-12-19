# Astrology source record · 2026-12-20

This update uses a clean PixelOS snapshot with the alioth changes reapplied. The previous project snapshot did not retain the original PixelOS Git history. The Git identity of the new PixelOS source is recorded here without asserting the ancestry of the older import.

| Input | Commit or identity |
| --- | --- |
| [Prior Astrology project](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/commit/cac5e696c8d42c609981f2d6f83bc198708e4c8d) | cac5e696c8d42c609981f2d6f83bc198708e4c8d |
| [PixelOS-Devices/android_kernel_xiaomi_sm8250](https://github.com/PixelOS-Devices/android_kernel_xiaomi_sm8250/commit/cffc64d0d5616c2f3ac1389de308b4d5f2b3f0dc) | cffc64d0d5616c2f3ac1389de308b4d5f2b3f0dc on both seventeen and seventeen-qpr2 at retrieval |
| [Baka-SU/BakaSU](https://github.com/Baka-SU/BakaSU/commit/5a0e8dd6cbfe62690d8060a3c3e98d35fe686eac) | 5a0e8dd6cbfe62690d8060a3c3e98d35fe686eac, 4641 reachable commits |
| [JackA1ltman/NonGKI_Kernel_Build_2nd](https://github.com/JackA1ltman/NonGKI_Kernel_Build_2nd/blob/9cf4a5cf8598f4ed0cb4ecf3513702eaf0d32a4b/Patches/Patch/susfs_patch_to_4.19.patch) | 9cf4a5cf8598f4ed0cb4ecf3513702eaf0d32a4b, patch SHA-256 341ff4051c895475e58c7997c703ec9aad3ac6176b2ca43e8055fe0d50df82f4 |
| [SUSFS upstream referenced by that patch commit](https://gitlab.com/simonpunk/susfs4ksu/-/commit/cfa08c385724de6a7c172a0e024b69ca3cd92953) | cfa08c385724de6a7c172a0e024b69ca3cd92953 |
| [Android LLVM](https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+/29182889399818f97baa65ea238c80e8117981eb/clang-r596125/) | 29182889399818f97baa65ea238c80e8117981eb, clang-r596125, build 15071444 |
| [AnyKernel3](https://github.com/osm0sis/AnyKernel3/commit/41f04bdb4ee30a44e429c2c1131d5e8bb32b15f1) | 41f04bdb4ee30a44e429c2c1131d5e8bb32b15f1, separate packaging tools |

The NON-GKI patch identifies itself as v2.4.0. The separate simonpunk kernel-4.19 branch at 001e69919c6271f690fd00b17e4c721c9e599152 reports v1.5.5 and was only consulted for comparison.

## Prior work

The project previously used BakaSU d5e9e025 and a local SUSFS v2.3.0 adaptation. Credit for the early v2.2.0 integration goes to AstideLabs / ApartTUSITU and contributors. The original [project notes](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/blob/cac5e696c8d42c609981f2d6f83bc198708e4c8d/SOURCES.md) record reference release v20260821-a8adb967 and commits 794e35b14239fe5a6b13d3d2069ab6004c3f00ae, 913b8219fcded28cb7f1cad90c182546452e7c21 and 757a6fb42c6cdc0b0e3b80645780c9e140df4bb9.

The previous verified [alioth archive](https://github.com/TxGoldenstar/android_kernel_xiaomi_sm8250-bakasu/releases/tag/astrology-4.19.325-20261029) has SHA-256 6a704043802162a73d3001ddc6436285c80e0135d39986b414978d433a7f0fc9. Its AnyKernel3 files except the customized installation script and Image matched the pinned packaging tree byte for byte. Only the display string and Image change for this test package.

The updated tree follows the PixelOS build layout. The vendored BakaSU snapshot is replaced by a pinned upstream submodule. Old working backups, stray empty files and AndroidKernel.mk absent from the new base are not carried into this tree. Original code and license notices remain with their respective sources. Refer to COPYING, LICENSES, the BakaSU kernel and project licenses, the Non-GKI repository and the AnyKernel3 license. No relicensing of third-party material is implied.
