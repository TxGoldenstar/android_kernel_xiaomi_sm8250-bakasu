# Astrology · Redmi K40 (alioth)

**2026-12-20 test build** for PixelOS 17 on the Xiaomi Redmi K40. This revision needs on-device validation. Boot and root test results from October apply only to the older cip135-st19 build.

| Component | Revision |
| --- | --- |
| Linux | 4.19.325-cip136-st20-Astrology |
| PixelOS SM8250 | seventeen-qpr2 at cffc64d0d561 |
| BakaSU | main at 5a0e8dd6cbfe, version code 35341 |
| SUSFS | v2.4.0 NON-GKI, JackA1ltman 4.19 patch at 9cf4a5cf8598 |
| Compiler | Android LLVM r596125, Clang 22.0.2 |
| Target | ARM64 Image, 4 KiB pages, ThinLTO, CFI |

## Building on Linux

Keep the checkout and output directory on a filesystem that supports symlinks. The BakaSU submodule requires full Git history to calculate the version code. Leave the submodule at the recorded commit. A GitHub source ZIP omits submodules.

Use a normal 64-bit Linux build environment with Git, GNU make, host development headers, binutils, flex, bison, m4, bc, Perl, Python 3, rsync, cpio, OpenSSL and ELF development files, zlib and ARM cross-binutils. The default toolchain path is `$HOME/toolchains/clang-r596125`.

```bash
git submodule update --init --checkout -- KernelSU
TC="$HOME/toolchains/clang-r596125" JOBS=6 bash scripts/astrology/build-alioth.sh
```

Use `--config-only` to stop after Kconfig checks. The output directory defaults to `../out-astrology-alioth`. Choose a separate directory with `OUT` to retain an earlier build. The script merges the current PixelOS kona-perf, sm8250-common and alioth inputs with the Astrology fragment, then builds and checks the raw Image against the actual configuration.

## Changes for this build

- Use the PixelOS kernel and device configuration as of cffc64d0. Keep its UFS change for devices affected by random freezes.
- Pin BakaSU via a Git submodule at KernelSU. Use the upstream option defaults within the SUSFS selection. The symbol hiding option is off by default in this revision.
- Port the Non-GKI 4.19 patch to the PixelOS fs_context mount path, pagemap read locking and current filesystem build lists.
- Retain both previous LZ4 stack fixes. HC requests above level 9 use level 9. The frame warning threshold remains 4096 bytes.
- Embed the active build configuration for diagnostic use. Consume complete LLVM symbol output during module version checks to avoid a broken pipe.

## Testing scope

The test package uses the existing alioth A/B boot template. No new dtbo, vendor_boot, firmware or kernel modules are packaged. Keep the original boot image for the installed ROM and a working recovery method. A matching device codename does not verify ROM or firmware compatibility. Check boot, data decryption, Wi-Fi, mobile service, cameras, audio, fingerprint, charging, suspend and root manager behavior on the target before treating this revision as stable.

See [SOURCES.md](SOURCES.md) for source pins, upstream credits and the previous build.
