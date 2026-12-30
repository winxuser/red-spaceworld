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
STACK_START = DATA_END + 1
STACK_SIZE = GUARD_SIZE - 1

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


def free_ranges(sections, start, end):
    """Return unallocated half-open intervals within the requested data range."""
    cursor = start
    gaps = []
    for address, size, _ in sorted(sections):
        if not size or address >= end or address + size <= start:
            continue
        if cursor < address:
            gaps.append((cursor, address))
        cursor = max(cursor, min(address + size, end))
    if cursor < end:
        gaps.append((cursor, end))
    return gaps


def span(symbols, bank, start, end):
    first = symbols.get(start)
    last = symbols.get(end)
    if not (first and last and first[0] == last[0] == bank
            and BANK_START <= first[1] <= last[1] <= DATA_END):
        raise ValueError(f"WRAM{bank}: invalid {start}/{end} bounds")
    return first[1], last[1]


def report(rom, require_empty_upper):
    banks = read_wram_sections(rom.with_suffix(".map"))
    symbols = read_symbols(rom.with_suffix(".sym"))
    if set(banks) != set(range(8)):
        raise ValueError(f"expected WRAM banks 0-7, found {sorted(banks)}")

    print(f"{rom.name}:")
    print("  Bank   Allocated   Available   Stack guard")
    lower_free = 0
    upper_free = 0
    available = {}
    for bank in range(8):
        linked = validate_sections(bank, banks[bank])
        if bank < 2:
            origin = 0xC000 if bank == 0 else BANK_START
            end = origin + BANK_SIZE if bank == 0 else STACK_START
            guard = 0 if bank == 0 else STACK_SIZE
            if bank == 1:
                stack = [section for section in banks[bank] if section[2] == "Stack"]
                if stack != [(STACK_START, STACK_SIZE, "Stack")]:
                    raise ValueError("WRAM1: misplaced stack section")
                if symbols.get("wStack") != (1, 0xDFFF):
                    raise ValueError("WRAM1: invalid stack top")
                if any(start + size > STACK_START for start, size, name in banks[bank]
                       if size and name != "Stack"):
                    raise ValueError("WRAM1: data overlaps stack guard")
            gaps = free_ranges(banks[bank], origin, end)
            free = sum(stop - start for start, stop in gaps)
            used = end - origin - free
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
            gaps = [(used_end[1], DATA_END)] if free else []
            guard = GUARD_SIZE
            if bank >= 5 and require_empty_upper and used:
                raise ValueError(f"WRAM{bank}: upper bank is allocated before approval")
            if bank <= 4:
                lower_free += free
            else:
                upper_free += free
        available[bank] = gaps
        print(f"  WRAM{bank}  {used:>8} B  {free:>8} B  {guard:>8} B")

    pack_start = symbols.get("wPackDataStart")
    pack_data_end = symbols.get("wPackDataEnd")
    pack_end = symbols.get("wPackRAMEnd")
    bank3_used = symbols["wWRAMBank3UsedEnd"]
    if not (pack_start and pack_data_end and pack_end
            and pack_start[0] == pack_data_end[0] == pack_end[0] == 3
            and BANK_START <= pack_start[1] < pack_data_end[1] <= pack_end[1] <= bank3_used[1]):
        raise ValueError("WRAM3: PACK reset and save boundaries do not fit")
    weather = span(symbols, 3, "wWeatherStateStart", "wWeatherStateEnd")
    if not (pack_end[1] <= weather[0] and weather[1] <= bank3_used[1]
            and weather[1] - weather[0] == 8
            and symbols.get("wWeatherLastSlot") == (3, weather[0])
            and symbols.get("wWeatherApplied") == (3, weather[0] + 1)
            and symbols.get("wWeatherNihon") == (3, weather[0] + 2)
            and symbols.get("wWeatherRyuka") == (3, weather[0] + 5)):
        raise ValueError("WRAM3: invalid regional weather allocation or PACK overlap")
    color = span(symbols, 2, "wColorRAMStart", "wColorRAMUsedEnd")
    water = span(symbols, 2, "wWaterAnimationFrames", "wWaterAnimationFramesEnd")
    if not (color[0] == BANK_START and color[1] == water[0]
            and water[1] - water[0] == 64
            and water[1] + 2 <= symbols["wWRAMBank2UsedEnd"][1]
            and symbols.get("wWaterAnimationPhase") == (2, water[1])
            and symbols.get("wWaterAnimationValid") == (2, water[1] + 1)):
        raise ValueError("WRAM2: invalid colour/water allocation")
    rain = span(symbols, 2, "wWeatherRenderStart", "wWeatherRenderEnd")
    if not (water[1] + 2 <= rain[0] and rain[1] <= symbols["wWRAMBank2UsedEnd"][1]
            and rain[1] - rain[0] == 8
            and symbols.get("wWeatherRenderType") == (2, rain[0])
            and symbols.get("wWeatherRainPhase") == (2, rain[0] + 1)
            and symbols.get("wWeatherRainActive") == (2, rain[0] + 2)
            and symbols.get("wWeatherParticlesActive") == (2, rain[0] + 2)
            and symbols.get("wWeatherFogPhase") == (2, rain[0] + 3)
            and symbols.get("wWeatherFogSubframe") == (2, rain[0] + 4)
            and symbols.get("wWeatherLightningTimer") == (2, rain[0] + 5)
            and symbols.get("wWeatherLightningFlash") == (2, rain[0] + 7)):
        raise ValueError("WRAM2: invalid weather renderer allocation")
    transition = span(symbols, 2, "wWeatherTransitionStart", "wWeatherTransitionEnd")
    if not (rain[1] == transition[0]
            and transition[1] <= symbols["wWRAMBank2UsedEnd"][1]
            and transition[1] - transition[0] == 120
            and symbols.get("wWeatherVisualPalette") == (2, transition[0] + 8)
            and symbols.get("wWeatherVisualPaletteEnd") == (2, transition[0] + 64)
            and symbols.get("wWeatherTargetPalette") == (2, transition[0] + 64)
            and symbols.get("wWeatherTargetPaletteEnd") == (2, transition[1])
            and symbols.get("wBattleWeather") == (2, transition[1])
            and transition[1] + 1 <= symbols["wWRAMBank2UsedEnd"][1]):
        raise ValueError("WRAM2: invalid weather transition allocation")
    streetlights = span(symbols, 2, "wStreetlightCacheKey", "wStreetlightFramesEnd")
    if not (streetlights[0] == transition[1] + 1
            and streetlights[1] - streetlights[0] == 65
            and streetlights[1] <= symbols["wWRAMBank2UsedEnd"][1]
            and symbols.get("wStreetlightDayFrame") == (2, streetlights[0] + 1)
            and symbols.get("wStreetlightNightFrame") == (2, streetlights[0] + 33)):
        raise ValueError("WRAM2: invalid streetlight frame cache")
    attr = span(symbols, 4, "wAttributeRAMStart", "wAttributeRAMUsedEnd")
    if attr != (BANK_START, symbols["wWRAMBank4UsedEnd"][1]):
        raise ValueError("WRAM4: invalid attribute allocation bounds")
    buffers = [
        (*span(symbols, 4, "wSurroundingAttributes", "wSurroundingAttributesEnd"), 480),
        (*span(symbols, 4, "wOverworldAttributes", "wOverworldAttributesEnd"), 360),
        (*span(symbols, 4, "wRedrawRowOrColumnSrcAttributes",
               "wRedrawRowOrColumnSrcAttributesEnd"), 40),
    ]
    cursor = attr[0]
    for start, end, expected in buffers:
        if start != cursor or end - start != expected:
            raise ValueError("WRAM4: invalid attribute buffer layout")
        cursor = end
    if (symbols.get("wTilesetAttributeBank") != (4, cursor)
            or symbols.get("wTilesetAttributePointer") != (4, cursor + 2)
            or cursor + 4 > attr[1]):
        raise ValueError("WRAM4: invalid tileset attribute pointer layout")
    print("  Available data ranges (inclusive addresses):")
    for bank, gaps in available.items():
        largest = max((end - start for start, end in gaps), default=0)
        ranges = ", ".join(f"${start:04X}-${end - 1:04X}" for start, end in gaps)
        print(f"    WRAM{bank}: {ranges or 'none'}; largest block {largest} B")
    print(f"  PACK persistent data: {pack_data_end[1] - pack_start[1]} B; "
          f"PACK scratch: {pack_end[1] - pack_data_end[1]} B")
    print(f"  Regional weather state: {weather[1] - weather[0]} B; "
          f"weather renderer: {rain[1] - rain[0]} B; "
          f"weather transitions: {transition[1] - transition[0]} B")
    print(f"  Colour snapshot: {color[1] - color[0]} B; water animation: 66 B; "
          f"streetlight cache: {streetlights[1] - streetlights[0]} B; "
          f"attribute buffers and pointer: {cursor + 4 - attr[0]} B")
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
