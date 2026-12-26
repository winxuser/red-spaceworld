# MBC5 battle data and graphics pass

This update upgrades direct move-record copies, party evolution-stone checks,
intro/trade/slot and trainer-card graphics, map-name banners, battle animation
tilesets and multiple VBlank graphics transfers. No normal assets were moved.

* `farcopy_data9 label` passes a calculated HL address and the full bank of
  label to FarCopyData9 using a stack descriptor. BC = length, DE = destination.
  AF is unspecified; the source/destination end pointers and zero BC are
  retained for nonempty copies. No shared scratch or additional ROM0 code.
* `load_vram_bank9 label, tiles` passes low bank in B, high bit in carry,
  count in C to CopyVideoData9. DE/HL remain source/destination.
* Three bank-$03 PP callers use a shared same-bank helper; the learning-move
  path reads just the PP byte with FarReadByte9. Battle move records and
  daycare PP handling use the full-bank copy path.
* The two regions' location-name lookup and special-map descriptors use
  full bank words. Both special-map scanners skip the same four-byte descriptor.
* Three battle-animation tileset records retain their four-byte stride,
  using address bit 15 to hold bank bit 8 and the former padding as bank low.

No WRAM, save, ROM0 or linker-layout changes. No diagnostic additions.
The remaining legacy 1bpp expansion/font paths, full trainer-party banking,
item prices and other direct old-bank references are separate tasks.

Normal test checklist: new game and both genders, starter choice, battles,
move learning, PP restoration and PP Up, evolution stones/daycare, intro and
trade animation, Town Map and location popup in both regions, slot graphics,
trainer card, bag, Pokédex caught marker, PC, Cut, healing animation, emotion
bubbles, shiny sparkle, battle transition and credits. No diagnostic needed.
