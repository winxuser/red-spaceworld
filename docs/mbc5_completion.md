# MBC5 completion checklist

The normal game has moved from MBC3 to MBC5+RAM+BATTERY (CGB-only, 32 KiB SRAM).
The linker explicitly lists all 511 switchable ROMX banks through $1ff. ROM0 bank switching, interrupt
restoration, predefs, far text, map headers, graphics, item dispatch and
trainer AI use nine-bit-aware paths. Old save fields remain unchanged.

## Normal gameplay now uses the upper half

| ROM bank | Content |
| --- | --- |
| $101 | Battle effect dispatcher and 86 effect records |
| $102 | Existing overworld, bedroom, mart, forest, gym, center, house and gate VRAM bank-1 graphics |
| $103 | Existing custom party icon graphics A |

The normal cartridge now occupies 8 MiB after RGBFIX padding. These changes
move existing assets without changing their bytes or file names. $100, $ff
and $1ff remain available for the optional older diagnostic, not needed for
normal gameplay testing. The former allocations in banks $48 and $7d are freed; their entries stay in the layout.

## Compatibility boundary

Legacy low-bank far calls and byte-based dba/dab tables explicitly reject
upper-bank targets. Audio byte streams and its fast per-byte reader remain
low-bank-only, as do certain timing-sensitive VBlank routines. This is
intentional; ordinary callers may be in upper banks, but those source
assets/routines must stay below $100. Moving the audio engine or its music
and SFX streams to the upper half is a separate optional migration, not
required to use MBC5 capacity for gameplay. Keep same-bank groups together
until their individual references are audited. Map IDs, species IDs, WRAM
and SRAM expansion are independent projects.

## Release gate

1. Run `make -j$(nproc)` and `make mbc5-check`. The latter verifies the real
   Red, Blue and Blue debug ROMs and symbol files, without a special test ROM.
2. Boot and load an existing save; save again, reboot, and confirm restoration.
3. Walk outside, enter and leave buildings, open and close Town Map, and
   confirm both tile colors and VRAM bank-1 graphics are correct.
4. Open the party with a custom icon from group A (e.g. a starter), observe
   both frames, and open its Pokédex evolution page. Check a fallback icon.
5. Battle with a normal attack, status effect, stat change, healing move,
   multi-hit or charging move, and trainer AI; verify music continues.
6. Check the 12 time-of-day palette transitions and map transitions.

The static check verifies layout and cartridge metadata, not runtime behavior.
Call the engine migration finished once these normal-build checks pass.
