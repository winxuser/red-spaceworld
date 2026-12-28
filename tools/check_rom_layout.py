#!/usr/bin/env python3
"""Audit actual ROM bank occupancy and report space in already-used banks."""
import argparse
from pathlib import Path
import re
import sys

BANK_START = 0x4000
BANK_END = 0x8000
BANK_SIZE = BANK_END - BANK_START
HEADER = re.compile(r"^ROMX bank #(\d+):")
ANY_HEADER = re.compile(r"^\S.* bank #\d+:")
SECTION = re.compile(
    r'^\s*SECTION: \$([0-9a-f]+)(?:-\$([0-9a-f]+))? '
    r'\(\$([0-9a-f]+) bytes?\) \["([^"]+)"\]', re.I)
SHARED = (
    "HP and EXP Graphics Loader", "Item Effect Dispatch",
    "Trainer Action Dispatch", "Extended WRAM Initialization",
    "Water Animation Preparation", "Summary Screen UI", "Regional Weather Engine", "Weather Rendering Engine",
    "Spaceworld Trainer Card Graphics", "Custom Party Icons 1",
)
RELEASED = (0x47, 0x49, 0x4a, 0x4b, 0x4c, 0x4d, 0x4e, 0x7c, 0x7f)


def parse_map(path):
    banks = {}
    bank = None
    for line in path.read_text().splitlines():
        match = HEADER.match(line)
        if match:
            bank = int(match[1])
            banks[bank] = []
        elif ANY_HEADER.match(line):
            bank = None
        elif bank is not None and line.lstrip().startswith("SECTION:"):
            match = SECTION.match(line)
            if not match:
                raise ValueError(f"unrecognized ROMX section: {line}")
            addr, end, size, name = match.groups()
            addr, size = int(addr, 16), int(size, 16)
            if end and int(end, 16) != addr + size - 1:
                raise ValueError(f"inconsistent section size: {name}")
            banks[bank].append((addr, size, name))
    if set(banks) != set(range(1, 512)):
        raise ValueError("expected all 511 MBC5 switchable banks")
    return banks


def gaps(sections):
    current = BANK_START
    result = []
    for address, size, name in sorted(sections):
        if not size:
            continue
        if address < current or address + size > BANK_END:
            raise ValueError(f"bad ROMX placement: {name}")
        if address > current:
            result.append((current, address))
        current = address + size
    if current < BANK_END:
        result.append((current, BANK_END))
    return result


def explicit_banks(path):
    result = {}
    bank = None
    for line in path.read_text().splitlines():
        line = line.split(";", 1)[0].strip()
        match = re.fullmatch(r"ROMX \$([a-f\d]+)", line, flags=re.I)
        if match:
            bank = int(match[1], 16)
        elif re.match(r"^(?:ROM0|WRAM0|WRAMX|VRAM|SRAM|HRAM)\b", line):
            bank = None
        elif bank is not None and line.startswith('"') and line.endswith('"'):
            name = line[1:-1]
            if name in result:
                raise ValueError(f"duplicate layout section: {name}")
            result[name] = bank
    return result


def audit(path, required):
    banks = parse_map(path)
    located = {}
    occupied = []
    for bank, sections in banks.items():
        holes = gaps(sections)
        available = sum(end - start for start, end in holes)
        for _, _, name in sections:
            located[name] = bank
        if available != BANK_SIZE:
            largest = max((end - start for start, end in holes), default=0)
            occupied.append((bank, BANK_SIZE - available, available, largest))
    if required is not None:
        for name, expected in required.items():
            if name in located and located[name] != expected:
                raise ValueError(f"{name} is in bank ${located[name]:03x}, expected ${expected:03x}")
        for name in SHARED:
            if located.get(name) != required.get(name) or name not in located:
                raise ValueError(f"packed section missing or misplaced: {name}")
    used = sum(size for _, size, _, _ in occupied)
    print(f"{path.name}: {len(occupied)} occupied banks, {511 - len(occupied)} empty; {used} B used")
    if 0x44 in banks:
        space = sum(end - start for start, end in gaps(banks[0x44]))
        print(f"  Shared bank $044: {BANK_SIZE - space} B used, {space} B remaining")
    empty = [f"${b:03X}" for b in RELEASED if not banks[b]]
    print(f"  Former standalone banks now empty: {', '.join(empty) or 'none'}")
    print("  Largest available blocks in occupied low banks:")
    for bank, size, available, largest in sorted(
            (row for row in occupied if row[0] < 0x100 and row[3] > 0),
            key=lambda row: (-row[3], row[0]))[:8]:
        print(f"    ${bank:03X}: {size:5} B used, {available:5} B free, {largest:5} B contiguous")
    print("  PASS")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--layout", type=Path, default=Path("layout.link"))
    parser.add_argument("--report-only", action="store_true",
                        help="report older maps without checking the current linker script")
    parser.add_argument("maps", nargs="+", type=Path)
    args = parser.parse_args()
    try:
        required = None if args.report_only else explicit_banks(args.layout)
        for path in args.maps:
            audit(path, required)
    except (OSError, ValueError) as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
