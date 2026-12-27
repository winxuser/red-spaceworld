#!/usr/bin/env python3
"""Check linked raw picture records and the preserved SRAM scratch layout."""

import argparse
from collections import defaultdict
from pathlib import Path
import re
import sys

from check_mbc5 import read_symbols, rom_offset
from make_raw_pic import BIT_MIRROR, CLASSIC_PIC_SIZE, PIC_SIZE, TILE_PAYLOAD_SIZE

ROOT = Path(__file__).resolve().parent.parent


def picture_labels():
    labels = {}
    for name in ("gfx/pics.asm", "gfx/player.asm"):
        for line in (ROOT / name).read_text().splitlines():
            match = re.match(r'^([A-Za-z_][\w]*)::\s+INCBIN\s+"[^"]+\.pic"', line)
            if match:
                labels[match[1]] = "RAW_BACK_PIC_OFFSET" in line
    return labels


def check_records(data, symbols, labels):
    errors = []
    color = "sFreePictureScratch" in symbols
    ranges = defaultdict(list)
    count = 0
    for label, back in labels.items():
        if label == "GreenPicFront" and not color and label not in symbols:
            continue
        if label not in symbols:
            errors.append(f"{label}: missing symbol")
            continue
        bank, address = symbols[label]
        size = CLASSIC_PIC_SIZE if back and not color else PIC_SIZE
        if not (0 < bank < 0x200 and 0x4000 <= address < 0x8000
                and address + size <= 0x8000):
            errors.append(f"{label}: crosses a ROM bank")
            continue
        offset = rom_offset(bank, address)
        record = data[offset:offset + size]
        if len(record) != size:
            errors.append(f"{label}: truncated record")
            continue
        width, height = record[0] >> 4, record[0] & 15
        if not (1 <= width <= 7 and width == height):
            errors.append(f"{label}: bad dimensions byte {record[0]:02x}")
        if size == PIC_SIZE:
            normal = record[1:1 + TILE_PAYLOAD_SIZE]
            mirrored = record[1 + TILE_PAYLOAD_SIZE:]
            if normal.translate(BIT_MIRROR) != mirrored:
                errors.append(f"{label}: mirrored payload mismatch")
        ranges[bank].append((address, address + size, label))
        count += 1

    for bank, records in ranges.items():
        records.sort()
        for a, b in zip(records, records[1:]):
            if a[1] > b[0]:
                errors.append(f"bank {bank:03x}: {a[2]} overlaps {b[2]}")

    for label, expected in (
        ("sPictureScratchStart", (0, 0xA000)),
        ("sPictureScratchEnd", (0, 0xA498)),
        ("sHallOfFame", (0, 0xA598)),
    ):
        if symbols.get(label) != expected:
            errors.append(f"{label}: expected {expected[0]:02x}:{expected[1]:04x}")
    if color and any(name in symbols for name in
                     ("sSpriteBuffer0", "sSpriteBuffer1", "sSpriteBuffer2")):
        errors.append("color build still links classic picture buffers")
    return errors, count, len(ranges)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("roms", nargs="+", type=Path)
    args = parser.parse_args()
    labels = picture_labels()
    failed = False
    for rom in args.roms:
        errors, count, banks = check_records(
            rom.read_bytes(), read_symbols(rom.with_suffix(".sym")), labels
        )
        if errors:
            failed = True
            print(f"{rom}: FAIL", file=sys.stderr)
            for error in errors:
                print(f"  {error}", file=sys.stderr)
        else:
            print(f"{rom}: PASS ({count} raw pictures, {banks} banks, SRAM layout preserved)")
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
