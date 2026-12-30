#!/usr/bin/env python3
"""Report tiles referenced by metatiles in each CGB VRAM bank."""

import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TILE_COUNT = 0x60
BLOCK_SIZE = 16
BANK_BIT = 0x08


def analyse(tiles, attributes):
    if not tiles or len(tiles) % BLOCK_SIZE:
        raise ValueError("blockset must contain complete 16-byte metatiles")
    if len(tiles) != len(attributes):
        raise ValueError("blockset and attribute file lengths differ")

    used = [set(), set()]
    external = [set(), set()]
    for tile, attr in zip(tiles, attributes):
        bank = bool(attr & BANK_BIT)
        if tile < TILE_COUNT:
            used[bank].add(tile)
        else:
            external[bank].add(tile)
    return used, external


def format_ranges(values):
    values = sorted(values)
    if not values:
        return "-"
    runs = []
    start = end = values[0]
    for value in values[1:]:
        if value == end + 1:
            end = value
            continue
        runs.append((start, end))
        start = end = value
    runs.append((start, end))
    return ", ".join(
        f"${a:02X}" if a == b else f"${a:02X}-${b:02X}"
        for a, b in runs
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tilesets", nargs="*", help="blockset stems; default: all")
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--details", action="store_true", help="show unreferenced IDs")
    args = parser.parse_args()
    directory = args.root / "gfx/blocksets"
    paths = (
        [directory / f"{name}.bst" for name in args.tilesets]
        if args.tilesets else sorted(directory.glob("*.bst"))
    )
    if not paths:
        parser.exit(1, "No blocksets found\n")

    print(f"{'Tileset':<24} {'Blocks':>6} {'Bank 0':>9} {'Bank 1':>9} {'B1 free*':>9}")
    errors = 0
    for path in paths:
        try:
            tiles = path.read_bytes()
            used, external = analyse(tiles, path.with_suffix(".attr").read_bytes())
        except (OSError, ValueError) as exc:
            print(f"{path.stem}: ERROR: {exc}")
            errors += 1
            continue

        free = [set(range(TILE_COUNT)) - bank for bank in used]
        print(f"{path.stem:<24} {len(tiles)//BLOCK_SIZE:>6} "
              f"{len(used[0]):>6}/{TILE_COUNT} {len(used[1]):>6}/{TILE_COUNT} "
              f"{len(free[1]):>9}")
        if args.details:
            for bank in range(2):
                print(f"  Bank {bank} unreferenced: {format_ranges(free[bank])}")
                if external[bank]:
                    print(f"  Bank {bank} outside tileset range: {format_ranges(external[bank])}")

    print("\n* Unreferenced by metatiles, not necessarily safe to overwrite.")
    print("Check runtime tile users and animations before reserving slots.")
    return bool(errors)


if __name__ == "__main__":
    raise SystemExit(main())
