#!/usr/bin/env python3
"""Check normal Lost Horizons MBC5 ROM headers and upper-bank placement."""
import argparse
from pathlib import Path
import re
import sys

ROM_SIZE = 8 * 1024 * 1024
EXPECTED = {
    "Bankswitch9": 0,
    "DispatchMoveEffect": 0x101,
    "MoveEffectPointerTable": 0x101,
    "Overworld_Bank1_GFX": 0x102,
    "RedsHouse_Bank1_GFX": 0x102,
    "Pokecenter_Bank1_GFX": 0x102,
    "CustomBulbasaurIcon": 0x103,
    "CustomCharmanderIcon": 0x103,
}

def check_rom(path):
    data = path.read_bytes()
    errors = []
    if len(data) != ROM_SIZE:
        errors.append(f"expected {ROM_SIZE:#x} bytes, got {len(data):#x}")
    if len(data) < 0x150:
        return errors + ["ROM header is truncated"]
    for offset, expected, description in (
        (0x143, 0xC0, "CGB-only flag"),
        (0x147, 0x1B, "MBC5+RAM+BATTERY"),
        (0x148, 0x08, "8 MiB ROM size"),
        (0x149, 0x03, "32 KiB RAM"),
    ):
        if data[offset] != expected:
            errors.append(f"{description}: expected {expected:#04x}, got {data[offset]:#04x}")
    checksum = (-sum(data[0x134:0x14D]) - 25) & 0xFF
    if data[0x14D] != checksum:
        errors.append("header checksum mismatch")
    global_checksum = (sum(data) - data[0x14E] - data[0x14F]) & 0xFFFF
    if int.from_bytes(data[0x14E:0x150], "big") != global_checksum:
        errors.append("global checksum mismatch")

    symbols = {}
    for line in path.with_suffix(".sym").read_text().splitlines():
        match = re.match(r"^([0-9a-fA-F]+):([0-9a-fA-F]+)\s+(\S+)", line)
        if match:
            bank, address, name = match.groups()
            symbols[name] = (int(bank, 16), int(address, 16))
    for name, expected in EXPECTED.items():
        entry = symbols.get(name)
        if entry is None:
            errors.append(f"missing symbol {name}")
            continue
        bank, address = entry
        if bank != expected:
            errors.append(f"{name}: expected bank ${expected:03x}, got ${bank:03x}")
        if expected and not 0x4000 <= address < 0x8000:
            errors.append(f"{name}: invalid ROMX address ${address:04x}")
        if not expected and not 0 <= address < 0x4000:
            errors.append(f"{name}: invalid ROM0 address ${address:04x}")
        if expected and bank * 0x4000 + address - 0x4000 >= len(data):
            errors.append(f"{name}: outside ROM file")
    return errors

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("roms", nargs="+", type=Path)
    args = parser.parse_args()
    failed = False
    for path in args.roms:
        try:
            errors = check_rom(path)
        except (OSError, UnicodeError) as exc:
            errors = [str(exc)]
        if errors:
            failed = True
            for error in errors:
                print(f"{path}: FAIL: {error}", file=sys.stderr)
        else:
            print(f"{path}: PASS (8 MiB MBC5, 32 KiB RAM, upper-bank symbols)")
    return int(failed)

if __name__ == "__main__":
    sys.exit(main())
