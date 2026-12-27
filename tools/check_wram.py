#!/usr/bin/env python3
"""Report linked WRAM allocations without counting reserved expansion as used."""

import argparse
from pathlib import Path
import re
import sys

BANK_SIZE = 0x1000
BANK_START = 0xD000
DATA_END = 0xDF00
DATA_SIZE = DATA_END - BANK_START
GUARD_SIZE = BANK_SIZE - DATA_SIZE

HEADER = re.compile(r"^\s*WRAM([0X]) bank #(\d+):", re.I)
ANY_HEADER = re.compile(r"^\S.* bank #\d+:")
SECTION = re.compile(
    r'^\s*SECTION:\s+\$([0-9a-f]+)(?:-\$([0-9a-f]+))?\s+'
    r'\(\$([0-9a-f]+) bytes?\)\s+\["([^"]+)"\]', re.I
)
SYMBOL = re.compile(r"^([0-9a-f]+):([0-9a-f]+)\s+(\S+)", re.I)


def read_wram_sections(path):
    banks = {}
    bank = None
    for line in path.read_text().splitlines():
        match = HEADER.match(line)
        if match:
            bank = int(match[2])
            if (match[1].upper() == "0") != (bank == 0):
                raise ValueError(f"invalid WRAM header: {line}")
            banks.setdefault(bank, [])
        elif ANY_HEADER.match(line):
            bank = None
        elif bank is not None and line.lstrip().startswith("SECTION:"):
            match = SECTION.match(line)
            if not match:
                raise ValueError(f"unrecognized WRAM section: {line}")
            start = int(match[1], 16)
            size = int(match[3], 16)
            if match[2] and int(match[2], 16) != start + size - 1:
                raise ValueError(f"inconsistent section size: {line}")
            banks[bank].append((start, size, match[4]))
    return banks


def read_symbols(path):
    symbols = {}
    for line in path.read_text().splitlines():
        match = SYMBOL.match(line)
        if match:
            symbols[match[3]] = (int(match[1], 16), int(match[2], 16))
    return symbols


def validate_sections(bank, sections):
    origin = 0xC000 if bank == 0 else BANK_START
    end = origin
    used = 0
    for start, size, name in sorted(sections):
        if not origin <= start <= origin + BANK_SIZE:
            raise ValueError(f"WRAM{bank}: {name} starts outside bank")
        if not size:
            continue
        if start < end or start + size > origin + BANK_SIZE:
            raise ValueError(f"WRAM{bank}: overlapping/out-of-range section {name}")
        end = start + size
        used += size
    return used


def report(rom, require_empty_upper):
    banks = read_wram_sections(rom.with_suffix(".map"))
    symbols = read_symbols(rom.with_suffix(".sym"))
    if set(banks) != set(range(8)):
        raise ValueError(f"expected WRAM banks 0-7, found {sorted(banks)}")

    print(f"{rom.name}:")
    print("  Bank   Allocated   Available   Stack guard")
    lower_free = 0
    upper_free = 0
    for bank in range(8):
        linked = validate_sections(bank, banks[bank])
        if bank < 2:
            used = linked
            free = BANK_SIZE - used
            guard = 0  # WRAM1's actual stack is already counted as allocated.
        else:
            prefix = f"wWRAMBank{bank}"
            start = symbols.get(prefix + "Start")
            used_end = symbols.get(prefix + "UsedEnd")
            end = symbols.get(prefix + "End")
            if start != (bank, BANK_START) or end != (bank, DATA_END):
                raise ValueError(f"WRAM{bank}: missing or misplaced allocation bounds")
            if used_end is None or used_end[0] != bank or not BANK_START <= used_end[1] <= DATA_END:
                raise ValueError(f"WRAM{bank}: invalid used-space boundary")
            if linked != BANK_SIZE:
                raise ValueError(f"WRAM{bank}: incomplete reservation or stack guard")
            used = used_end[1] - BANK_START
            free = DATA_SIZE - used
            guard = GUARD_SIZE
            if bank >= 5 and require_empty_upper and used:
                raise ValueError(f"WRAM{bank}: upper bank is allocated before approval")
            if bank <= 4:
                lower_free += free
            else:
                upper_free += free
        print(f"  WRAM{bank}  {used:>8} B  {free:>8} B  {guard:>8} B")

    pack_start = symbols.get("wPackDataStart")
    pack_data_end = symbols.get("wPackDataEnd")
    pack_end = symbols.get("wPackRAMEnd")
    bank3_used = symbols["wWRAMBank3UsedEnd"]
    if not (pack_start and pack_data_end and pack_end
            and pack_start[0] == pack_data_end[0] == pack_end[0] == 3
            and BANK_START <= pack_start[1] < pack_data_end[1] <= pack_end[1] <= bank3_used[1]):
        raise ValueError("WRAM3: PACK reset and save boundaries do not fit")
    print(f"  Lower expansion banks 2-4: {lower_free} B available")
    print(f"  Upper expansion banks 5-7: {upper_free} B available")
    print("  WRAM2's fixed-address internal padding is conservatively counted as allocated.")
    print("  PASS")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--require-empty-upper", action="store_true",
                        help="keep banks 5-7 empty during lower-bank development")
    parser.add_argument("roms", nargs="+", type=Path)
    args = parser.parse_args()
    failed = False
    for rom in args.roms:
        try:
            report(rom, args.require_empty_upper)
        except (OSError, ValueError) as exc:
            print(f"{rom.name}: FAIL ({exc})", file=sys.stderr)
            failed = True
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
