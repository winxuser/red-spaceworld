#!/usr/bin/env python3
"""Pack row-major Game Boy 2bpp pictures into fixed-size raw records."""

import argparse
from math import isqrt
from pathlib import Path

MAX_TILES = 7
PLANE_SIZE = MAX_TILES * MAX_TILES * 8
TILE_PAYLOAD_SIZE = 2 * PLANE_SIZE
CLASSIC_PIC_SIZE = 1 + TILE_PAYLOAD_SIZE
PIC_SIZE = 1 + 2 * TILE_PAYLOAD_SIZE
BIT_MIRROR = bytes(int(f'{value:08b}'[::-1], 2) for value in range(256))


def prepared_record(header: bytes, tiles: bytes) -> bytes:
    # Tilemap mirroring reverses the columns at runtime; only reverse
    # the pixels inside each byte here. Both payloads are VRAM-ready.
    assert len(tiles) == TILE_PAYLOAD_SIZE
    return header + tiles + tiles.translate(BIT_MIRROR)


def align_tiles(tiles: bytes, width: int) -> bytes:
    """Replicate the former renderer's horizontal and bottom alignment.

    The renderer interprets compact tiles using its requested dimensions,
    which are fixed at six tiles for the color battle back pictures.
    """
    output = bytearray(2 * PLANE_SIZE)
    left = (MAX_TILES + 1 - width) // 2
    top = MAX_TILES - width
    source = tiles.ljust(2 * PLANE_SIZE, b"\0")
    for col in range(width):
        for row in range(width):
            src = (col * width + row) * 16
            dest = ((col + left) * MAX_TILES + row + top) * 16
            output[dest:dest + 16] = source[src:src + 16]
    return bytes(output)


def pack_picture(data: bytes, *, centered: bool = False,
                 packed: bool = False, back: bool = False) -> bytes:
    if sum((centered, packed, back)) > 1:
        raise ValueError("picture formats are mutually exclusive")
    if len(data) % 16:
        raise ValueError("expected complete 16-byte 2bpp tiles")
    tile_count = len(data) // 16
    width = isqrt(tile_count)
    if not 1 <= width <= MAX_TILES or width * width != tile_count:
        raise ValueError("expected a square 1x1 to 7x7 tile picture")

    # Every record retains the source dimensions byte and column-major tiles.
    header = bytes([width << 4 | width])
    tiles = b"".join(
        data[(row * width + col) * 16:(row * width + col + 1) * 16]
        for col in range(width)
        for row in range(width)
    )
    if centered:
        return prepared_record(header, align_tiles(tiles, width))
    if packed:
        return prepared_record(header, tiles.ljust(TILE_PAYLOAD_SIZE, b"\0"))

    plane0 = tiles[::2].ljust(PLANE_SIZE, b"\0")
    plane1 = tiles[1::2].ljust(PLANE_SIZE, b"\0")
    planar_record = header + plane0 + plane1
    if back:
        # The assembler includes only one record: classic scaling uses the
        # compact planes; GEN_2_GRAPHICS uses the pre-aligned 6x6 layout.
        return planar_record + prepared_record(header, align_tiles(tiles, 6))
    return planar_record


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--centered", action="store_true",
                      help="emit a pre-aligned 7x7 2bpp front picture")
    mode.add_argument("--packed", action="store_true",
                      help="emit compact interleaved tiles padded to 7x7")
    mode.add_argument("--back", action="store_true",
                      help="emit classic and color back-picture records")
    parser.add_argument("source", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    try:
        result = pack_picture(args.source.read_bytes(), centered=args.centered,
                              packed=args.packed, back=args.back)
    except (OSError, ValueError) as error:
        parser.error(f"{args.source}: {error}")
    args.destination.write_bytes(result)


if __name__ == "__main__":
    main()
