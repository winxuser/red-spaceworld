#!/usr/bin/env python3
"""Pack row-major Game Boy 2bpp pictures into uncompressed SRAM-ready planes."""

import argparse
from math import isqrt
from pathlib import Path

MAX_TILES = 7
PLANE_SIZE = MAX_TILES * MAX_TILES * 8
PIC_SIZE = 1 + 2 * PLANE_SIZE


def pack_picture(data: bytes) -> bytes:
    if len(data) % 16:
        raise ValueError("expected complete 16-byte 2bpp tiles")
    tile_count = len(data) // 16
    width = isqrt(tile_count)
    if not 1 <= width <= MAX_TILES or width * width != tile_count:
        raise ValueError("expected a square 1x1 to 7x7 tile picture")

    # Picture rendering expects column-major tiles, with compact columns.
    tiles = b"".join(
        data[(row * width + col) * 16:(row * width + col + 1) * 16]
        for col in range(width)
        for row in range(width)
    )
    # The old decoder produced even bytes in buffer 1 and odd in buffer 2.
    # Pad each separate plane to the full scratch buffer size.
    plane0 = tiles[::2].ljust(PLANE_SIZE, b"\0")
    plane1 = tiles[1::2].ljust(PLANE_SIZE, b"\0")
    return bytes([width << 4 | width]) + plane0 + plane1


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    try:
        packed = pack_picture(args.source.read_bytes())
    except (OSError, ValueError) as error:
        parser.error(f"{args.source}: {error}")
    args.destination.write_bytes(packed)


if __name__ == "__main__":
    main()
