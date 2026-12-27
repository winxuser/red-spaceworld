#!/usr/bin/env python3
"""Validate normal Lost Horizons MBC5 ROMs, symbols and linked far pointers."""
import argparse
from pathlib import Path
import re
import sys

BANK_SIZE = 0x4000
ROM_SIZE = BANK_SIZE * 0x200
# Keep this manifest in sync with intentional layout changes.
EXPECTED = {
    "Bankswitch9": 0,
    "Underground_Bank1_GFX": 0x100,
    "Interior_Bank1_GFX": 0x100,
    "DispatchMoveEffect": 0x101,
    "MoveEffectPointerTable": 0x101,
    "Overworld_Bank1_GFX": 0x102,
    "RedsHouse_Bank1_GFX": 0x102,
    "Pokecenter_Bank1_GFX": 0x102,
    "CustomBulbasaurIcon": 0x103,
    "CustomCharmanderIcon": 0x103,
    "TraditionalHouse_Bank1_GFX": 0x104,
    "Lab_Bank1_GFX": 0x1FF,
}
# symbol, stride, bank-word offset, allow zero descriptor, target byte span
TABLES = (
    ("MoveEffectPointerTable", 4, 0, True, 1),
    ("ItemUsePtrTable", 4, 0, False, 1),
    ("TrainerAIPointers", 5, 1, False, 1),
    ("AIMoveChoiceModificationFunctionPointers", 4, 0, False, 1),
    ("TilesetBank1GraphicsPointers", 4, 0, True, 96 * 16),
    ("CustomPartyIconPointers", 5, 1, False, 128),
)

# Cross-check representative descriptors against their actual linked labels,
# especially both high-bank edge cases (low byte $00 and $ff).
EXPECTED_TARGETS = {
    "MoveEffectPointerTable": ("SleepEffect", "PoisonEffect", "SplashEffect"),
    "ItemUsePtrTable": ("ItemUseBall", "ItemUseMedicine"),
    "TrainerAIPointers": ("GenericAI", "BrockAI"),
    "AIMoveChoiceModificationFunctionPointers": ("AIMoveChoiceModification1", "AIMoveChoiceModification7"),
    "TilesetBank1GraphicsPointers": (
        "Underground_Bank1_GFX", "Lab_Bank1_GFX", "Overworld_Bank1_GFX",
        "TraditionalHouse_Bank1_GFX",
    ),
    "CustomPartyIconPointers": ("CustomBulbasaurIcon", "CustomCharmanderIcon"),
}

def check_layout(path):
    banks = [int(value, 16) for value in re.findall(
        r"^ROMX\s+\$([0-9a-fA-F]+)\s*$", path.read_text(), re.MULTILINE
    )]
    if banks != list(range(1, 0x200)):
        return ["layout must explicitly list each ROMX bank $001-$1ff in order"]
    return []

def read_symbols(path):
    symbols = {}
    for line in path.read_text().splitlines():
        match = re.match(r"^([0-9a-fA-F]+):([0-9a-fA-F]+)\s+(\S+)", line)
        if match:
            bank, address, name = match.groups()
            symbols[name] = (int(bank, 16), int(address, 16))
    return symbols

def rom_offset(bank, address):
    return bank * BANK_SIZE + address - (BANK_SIZE if bank else 0)

def check_tables(data, symbols):
    errors = []
    for name, stride, bank_off, allow_zero, span in TABLES:
        start = symbols.get(name)
        end = symbols.get(name + "End")
        if start is None or end is None:
            errors.append(f"{name}: missing start/end symbol")
            continue
        bank, address = start
        end_bank, end_addr = end
        if not (0 < bank < 0x200 and bank == end_bank and
                0x4000 <= address < end_addr <= 0x8000):
            errors.append(f"{name}: invalid or cross-bank table range")
            continue
        start_off = rom_offset(bank, address)
        end_off = rom_offset(bank, end_addr)
        if end_off > len(data):
            errors.append(f"{name}: outside ROM file")
            continue
        entries = data[start_off:end_off]
        is_icons = name == "CustomPartyIconPointers"
        if is_icons:
            if entries[-1] != 0xFF:
                errors.append(f"{name}: missing $ff terminator")
                continue
            entries = entries[:-1]
        if not entries or len(entries) % stride:
            errors.append(f"{name}: invalid table length {len(entries)}")
            continue
        species = set()
        targets = set()
        for i in range(0, len(entries), stride):
            record = entries[i:i + stride]
            if is_icons:
                if record[0] in (0, 0xFF) or record[0] in species:
                    errors.append(f"{name}[{i // stride}]: invalid/duplicate icon species")
                species.add(record[0])
            target_bank = int.from_bytes(record[bank_off:bank_off + 2], "little")
            target_addr = int.from_bytes(record[bank_off + 2:bank_off + 4], "little")
            targets.add((target_bank, target_addr))
            if allow_zero and target_bank == 0 and target_addr == 0:
                continue
            if not (0 < target_bank < 0x200 and
                    0x4000 <= target_addr and target_addr + span <= 0x8000 and
                    rom_offset(target_bank, target_addr) + span <= len(data)):
                errors.append(f"{name}[{i // stride}]: invalid far pointer "
                              f"${target_bank:03x}:${target_addr:04x}")
        for target in EXPECTED_TARGETS.get(name, ()):
            if symbols.get(target) not in targets:
                errors.append(f"{name}: missing linked target {target}")
    return errors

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

    symbols = read_symbols(path.with_suffix(".sym"))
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
        if expected and rom_offset(bank, address) >= len(data):
            errors.append(f"{name}: outside ROM file")

    errors.extend(check_tables(data, symbols))
    return errors

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--layout", type=Path, default=Path("layout.link"))
    parser.add_argument("roms", nargs="+", type=Path)
    args = parser.parse_args()
    try:
        layout_errors = check_layout(args.layout)
    except (OSError, UnicodeError) as exc:
        layout_errors = [str(exc)]
    for error in layout_errors:
        print(f"{args.layout}: FAIL: {error}", file=sys.stderr)
    failed = bool(layout_errors)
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
            print(f"{path}: PASS (8 MiB MBC5, 32 KiB RAM, edge banks, far-pointer tables)")
    return int(failed)

if __name__ == "__main__":
    sys.exit(main())
