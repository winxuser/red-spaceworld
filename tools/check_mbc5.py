#!/usr/bin/env python3
"""Validate normal Lost Horizons MBC5 ROMs, symbols and linked far pointers."""
import argparse
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parent.parent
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
    ram_banks = [int(value, 16) for value in re.findall(
        r"^SRAM\s+\$([0-9a-fA-F]+)\s*$", path.read_text(), re.MULTILINE
    )]
    if ram_banks != list(range(4)):
        return ["layout must explicitly list SRAM banks $0-$3"]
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

# Decode individual linked records and compare them to the source labels.
# This catches legal-looking pointers with the wrong bank (including loss of
# bit 8), not merely pointers outside the cartridge's address range.
def check_linked_entries(data, symbols):
    errors = []

    def rows(path, pattern):
        return re.findall(pattern, (ROOT / path).read_text(), re.MULTILINE)

    def read(table, index, stride):
        bank, address = symbols[table]
        address += index * stride
        limit = 0x8000 if bank else 0x4000
        if not (0 <= bank < 0x200 and (0x4000 if bank else 0) <= address
                and address + stride <= limit):
            raise ValueError(f"{table}[{index}]: table crosses ROM bank")
        offset = rom_offset(bank, address)
        return data[offset:offset + stride]

    def word(record, offset):
        return int.from_bytes(record[offset:offset + 2], "little")

    def compare(table, index, target, actual, override=None):
        expected = symbols[target]
        if override is not None:
            if expected[0] != 0:
                errors.append(f"{table}[{index}]: override for non-ROM0 target {target}")
            expected = (override, expected[1])
        if actual != expected:
            errors.append(f"{table}[{index}] {target}: got {actual}, expected {expected}")

    def packed(low, address):
        return low | ((address >> 15) << 8), address & 0x7fff

    for prefix in ("", "Region2"):
        table = prefix + "MapHeaderPointers"
        bank_table = prefix + "MapHeaderBanks"
        source = (ROOT / "data/maps/map_header_pointers.asm").read_text()
        block = source.split(table + "::", 1)[1].split(table + "End::", 1)[0]
        targets = re.findall(r"^\s*dw\s+(\w+_h)\b", block, re.MULTILINE)
        for name in (table, bank_table):
            bank, start = symbols[name]
            end_bank, end = symbols[name + "End"]
            if bank != end_bank or end - start != len(targets) * 2:
                errors.append(f"{name}: linked length disagrees with source")
        for index, target in enumerate(targets):
            compare(table, index, target,
                    (word(read(bank_table, index, 2), 0),
                     word(read(table, index, 2), 0)))

    for index, (target, override) in enumerate(rows(
            "data/predef_pointers.asm", r"^\s*add_predef\s+(\w+)(?:,\s*\$([0-9a-fA-F]+))?")):
        rec = read("PredefPointers", index, 3)
        compare("PredefPointers", index, target, packed(rec[0], word(rec, 1)),
                int(override, 16) if override else None)

    formats = (
        ("TrainerDataPointers", "data/trainers/parties.asm",
         r"^\s*trainer_party_ptr\s+(\w+)", 3, lambda r: packed(r[0], word(r, 1))),
        ("TrainerPicAndMoneyPointers", "data/trainers/pic_pointers_money.asm",
         r"^\s*pic_money\s+(\w+)", 7, lambda r: (word(r, 5), word(r, 0))),
        ("SpriteSheetPointerTable", "data/sprites/sprites.asm",
         r"^\s*overworld_sprite\s+(\w+)", 4,
         lambda r: (r[3] | ((r[2] & 1) << 8), word(r, 0))),
        ("MoveAnimationTilesPointers", "engine/battle/animations.asm",
         r"^\s*anim_tileset\s+\d+,\s*(\w+)", 4,
         lambda r: packed(r[3], word(r, 1))),
        ("TilesetAttributePointers", "gfx/tile_attributes.asm",
         r"^\s*attribute_pointer\s+(\w+)", 4, lambda r: (word(r, 0), word(r, 2))),
    )
    for table, path, pattern, stride, decode in formats:
        for index, target in enumerate(rows(path, pattern)):
            compare(table, index, target, decode(read(table, index, stride)))

    for index, name in enumerate(rows("data/tilesets/tileset_headers.asm",
                                      r"^\s*tileset\s+(\w+),")):
        rec = read("Tilesets", index, 13)
        bank = rec[0] | (rec[12] << 8)
        for suffix, offset in (("_Block", 1), ("_GFX", 3), ("_Coll", 5)):
            compare("Tilesets", index, name + suffix,
                    (0 if offset == 5 else bank, word(rec, offset)))

    # Base-stat records store front/back bank lows plus two packed high bits.
    files = rows("data/pokemon/base_stats.asm", r'^INCLUDE "([^"]+)"')
    for table, paths in (("BaseStats", files),):
        bank, start = symbols[table]
        end_bank, end = symbols[table + "End"]
        if bank != end_bank or not paths or (end - start) % len(paths):
            errors.append(f"{table}: invalid base-stat table length")
            continue
        stride = (end - start) // len(paths)
        for index, path in enumerate(paths):
            front, back = rows(path, r"^\s*mon_pic_banks\s+(\w+),\s*(\w+)")[0]
            rec = read(table, index, stride)
            compare(table, index, front, (rec[-3] | ((rec[-1] & 1) << 8), word(rec, 11)))
            compare(table, index, back, (rec[-2] | ((rec[-1] & 2) << 7), word(rec, 13)))

    for index, target in enumerate(("MoveNames", "UnusedBadgeNames", "ItemNames",
                                    "wPartyMonOT", "wEnemyMonOT", "TrainerNames")):
        rec = read("NamePointers", index, 4)
        if index in (3, 4):
            if (word(rec, 0), word(rec, 2)) != (0, symbols[target][1]):
                errors.append(f"NamePointers[{index}]: incorrect RAM address")
        else:
            compare("NamePointers", index, target, (word(rec, 0), word(rec, 2)))

    # Check full-word tables in order, including explicitly empty slots.
    source_paths = {
        "MoveEffectPointerTable": "data/moves/effects_pointers.asm",
        "ItemUsePtrTable": "engine/items/item_effects.asm",
        "TrainerAIPointers": "data/trainers/ai_pointers.asm",
        "AIMoveChoiceModificationFunctionPointers": "engine/battle/trainer_ai.asm",
        "TilesetBank1GraphicsPointers": "data/tilesets/bank1_graphics.asm",
        "CustomPartyIconPointers": "data/pokemon/custom_icon_pointers.asm",
    }
    for table, stride, bank_off, _, _ in TABLES:
        source = (ROOT / source_paths[table]).read_text()
        block = source.split(table + ":", 1)[1].split(table + "End:", 1)[0]
        targets = re.findall(r"^\s*(?:mbc5_farptr\s+(\w+)|dw\s+0,\s*0\b)",
                             block, re.MULTILINE)
        bank, start = symbols[table]
        end_bank, end = symbols[table + "End"]
        if bank != end_bank or end - start != len(targets) * stride + (table == "CustomPartyIconPointers"):
            errors.append(f"{table}: linked length disagrees with source")
        for index, target in enumerate(targets):
            rec = read(table, index, stride)
            actual = word(rec, bank_off), word(rec, bank_off + 2)
            if target:
                compare(table, index, target, actual)
            elif actual != (0, 0):
                errors.append(f"{table}[{index}]: expected empty pointer")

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

    for label, expected in (
        ("sPictureScratchStart", (0, 0xA000)),
        ("sPictureScratchEnd", (0, 0xA498)),
        ("sHallOfFame", (0, 0xA598)),
    ):
        if symbols.get(label) != expected:
            errors.append(f"{label}: saved SRAM layout changed")

    errors.extend(check_tables(data, symbols))
    try:
        errors.extend(check_linked_entries(data, symbols))
    except (KeyError, ValueError, IndexError) as exc:
        errors.append(f"linked table validation failed: {exc}")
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
