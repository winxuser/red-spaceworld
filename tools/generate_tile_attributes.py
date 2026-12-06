#!/usr/bin/env python3

from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent.parent

BLOCKSETS = ROOT / "gfx/blocksets"
PALETTES = ROOT / "color/tilesets"

PALETTE_IDS = {
    "GRAY": 0,
    "RED": 1,
    "GREEN": 2,
    "WATER": 3,
    "YELLOW": 4,
    "BROWN": 5,
    "ROOF": 6,
    "TEXT": 7,
}

PALETTE_IDS.update({
    f"PRIORITY_{name}": value | 0x80
    for name, value in list(PALETTE_IDS.items())
})

def load_palette_attributes(path):
    attributes = []

    for line in path.read_text().splitlines():
        line = line.split(";")[0].strip()

        if not line:
            continue

        match = re.fullmatch(r"tilepal\s+(.+)", line)

        if not match:
            raise ValueError(f"{path.name}: Unsupported line: {line}")

        values = [value.strip() for value in match[1].split(",")]
        bank = int(values[0], 0)

        if bank not in (0, 1):
            raise ValueError(f"{path.name}: Invalid VRAM bank")

        for palette in values[1:]:
            if palette not in PALETTE_IDS:
                raise ValueError(
                    f"{path.name}: Unknown palette {palette}"
                )

            attributes.append(
                (bank << 3) | PALETTE_IDS[palette]
            )

    if not 0 < len(attributes) <= 0x60:
        raise ValueError(
            f"{path.name}: Invalid attribute count: "
            f"{len(attributes)}"
        )

    return attributes


def main():
    generated = 0
    total_bytes = 0

    for blockset in sorted(BLOCKSETS.glob("*.bst")):
        palette_file = PALETTES / f"{blockset.stem}.asm"
        output_file = blockset.with_suffix(".attr")

        if output_file.exists():
            print(f"Skipping existing {output_file.name}")
            continue

        if not palette_file.exists():
            raise FileNotFoundError(palette_file)

        tiles = blockset.read_bytes()

        if len(tiles) % 16:
            raise ValueError(
                f"{blockset.name}: Invalid metatile size"
            )

        lookup = load_palette_attributes(palette_file)

        # Ensure no metatile uses an undefined palette entry.
        missing = sorted({
            tile for tile in tiles
            if len(lookup) <= tile < 0x60
        })

        if missing:
            raise ValueError(
                f"{blockset.name}: Missing palette assignments "
                f"for tiles: {', '.join(f'${t:02X}' for t in missing)}"
            )

        # Preserve the existing text palette fallback.
        lookup.extend([7] * (256 - len(lookup)))

        attributes = bytes(lookup[tile] for tile in tiles)

        output_file.write_bytes(attributes)

        print(
            f"{output_file.name:<28}"
            f"{len(tiles) // 16:>4} metatiles  "
            f"{len(attributes):>5} bytes"
        )

        generated += 1
        total_bytes += len(attributes)

    print()
    print(f"Generated {generated} attribute files")
    print(f"Total attribute data: {total_bytes} bytes")


if __name__ == "__main__":
    main()
