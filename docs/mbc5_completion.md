# MBC5 engine conversion

Lost Horizons targets MBC5+RAM+BATTERY, CGB-only, 8 MiB ROM and 32 KiB SRAM.
The linker lists all 511 switchable ROMX banks ($001 through $1ff). The
normal game exercises the upper half without special diagnostic builds.
Core bank switching, interrupt restoration, predefs, text, map headers,
graphics, item and battle dispatch, trainer AI and other converted
descriptors carry the full nine-bit bank. Existing save fields are unchanged.

## Normal upper-bank allocations

| ROM bank | Content |
| --- | --- |
| $100 | Existing underground, ship, port, cemetery, interior, cavern, lobby and mansion VRAM bank-1 graphics |
| $101 | Battle effect lookup and effect descriptors |
| $102 | Existing overworld, bedroom, mart, forest, gym, center, house and gate VRAM bank-1 graphics |
| $103 | Existing custom party icon graphics A |
| $104 | Existing font, high-tech, Kanto, north/south city, tower and traditional-house VRAM bank-1 graphics |
| $1ff | Existing lab, club, facility, plateau, trashed house, Old City, West City and Birdon VRAM bank-1 graphics |

This covers bank bit 8 with both low-byte edge values ($00 and $ff). No
graphics bytes were edited. Existing source labels and asset filenames remain.
Banks $48 and $7d were freed by the prior pass. The retired diagnostic is
available in Git history; its old outputs are still removed by make tidy.

## Final optimizations

* SetRomBank9 changes only bit 0-7 when the bank's high bit already matches.
  Cross-half changes still mask interrupt sources and update both shadows.
* Battle effect lookup returns the full target bank/address to the battle
  core before executing the handler. Lower-bank effects no longer return
  via the upper bank, avoiding two high-bit transitions per effect.
* Shared read_farptr9 decodes the existing four-byte descriptor with
  auto-increment loads. Item dispatch, trainer actions and AI layers use it.
* Compile-time guards protect legacy byte-sized bank references, direct
  same-bank menu jumps, timing-sensitive VBlank and boot routines, and
  animation source spans. No extra ROM0 code is required by the guards.
* The normal ROM checker validates layout, header, checksums, upper-bank
  symbols and linked descriptor range/stride/bank bounds for six tables.
  It also compares representative descriptors with their actual linked
  targets, including banks $100 and $1ff.

## Compatibility boundary

Legacy low-bank far calls, dba/dab and certain direct call groups remain
explicitly constrained. The fast audio byte reader and its audio streams
stay in banks below $100; some VBlank and stack-based routines are likewise
pinned. Callers can be in either ROM half. This is intentional and does not
limit the overall 8 MiB ROM or require audio rewrites. Move these groups only
after auditing the specific internal references and timing.

For new code, use farcall9/farjp9 and full-bank descriptors. For banked data,
use FarReadByte9, FarCopyData9 and CopyVideoData9 as appropriate. Keep a
single object or data stream inside its source bank. Preserve both bank
shadows and let the ROM0 helpers perform bank changes. The 8-bit species,
map and item IDs and SRAM/WRAM size are separate features, not MBC5
limitations.

## Normal build acceptance

1. Run `make -j$(nproc)` and `make mbc5-check`. The checker reads Red, Blue and
   Blue debug ROMs, symbol files and layout, not a diagnostic ROM.
2. Boot, load an existing save, save, reboot and verify the saved state.
3. Walk outside and enter/leave interiors including the starter lab
   (bank $1ff) and a lobby/cave/interior using bank $100. Open and close the
   Town Map, check both tile colors and 12 time-of-day palette transitions.
4. Check party icons (both frames), fallback icons and Pokédex evolutions.
5. Battle using a normal attack, status/stat effects, healing, charging and
   multi-hit moves; verify trainer AI and sound playback.
6. Check save/load, PC transfers, shops, and key items as usual.

The normal ROM checker is structural validation, not an emulator. Once
normal builds and gameplay checks pass, the engine conversion can be closed.
