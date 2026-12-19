#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-2.0
"""Offline sanity checks for the raw alioth Image. No device operations."""
import hashlib
import struct
import sys
import zlib
from pathlib import Path

def validate(blob, config):
    def check(ok, message):
        if not ok:
            raise ValueError(message)
    check(len(blob) >= 64 and blob[56:60] == b'ARM\x64', 'Expected an uncompressed ARM64 Image')
    offset, size, flags = struct.unpack_from('<QQQ', blob, 8)
    check(size >= len(blob) and not flags & 1, 'Unexpected ARM64 Image length or endianness')
    check(b'Linux version 4.19.325-cip136-st20-Astrology ' in blob, 'Release mismatch')
    check(b'r596125' in blob and b'clang version 22.0.2' in blob, 'Toolchain mismatch')
    check(b'5a0e8dd6' in blob and b'v2.4.0' in blob, 'Expected version markers not found')
    mark = b'IKCFG_ST\x1f\x8b\x08'
    i = blob.find(mark)
    check(i >= 0, 'No embedded IKCONFIG')
    gz = zlib.decompressobj(wbits=31)
    actual = gz.decompress(blob[i + 8:i + 2097160], 1048576)
    check(gz.eof and gz.unused_data.startswith(b'IKCFG_ED'), 'Invalid IKCONFIG stream')
    check(actual == config, 'Embedded config differs from build config')
    lines = set(config.splitlines())
    for name in ('MACH_XIAOMI_ALIOTH', 'MACH_XIAOMI_SM8250', 'KSU', 'KSU_SUSFS',
                 'CFI_CLANG', 'THINLTO', 'SECURITY_SELINUX', 'STACKPROTECTOR_STRONG'):
        check(('CONFIG_' + name + '=y').encode() in lines, 'Missing ' + name)
    check(b'CONFIG_FRAME_WARN=4096' in lines, 'Unexpected frame warning threshold')
    print(f'ARM64 LE, {len(blob)} bytes, image_size={size}, text_offset={offset:#x}')
    print('Embedded .config matches, SHA256', hashlib.sha256(config).hexdigest())

if __name__ == '__main__':
    if len(sys.argv) != 3:
        raise SystemExit('Usage: check-image.py Image .config')
    validate(Path(sys.argv[1]).read_bytes(), Path(sys.argv[2]).read_bytes())
