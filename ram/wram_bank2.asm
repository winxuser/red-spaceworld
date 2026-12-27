SECTION "Color WRAM Bank 2", WRAMX[$d000], BANK[2]

; Keep the existing fixed-address W2_* colour engine definitions in
; color/wram.asm. Reserve their entire working range in the linker.
wColorRAMStart::
    ds W2_OverworldSnapshotEnd - @
wColorRAMUsedEnd::

    ds $df00 - @
wColorRAMEnd::

; The normal stack lives in bank 1 at these same addresses.
; Do not allocate data here in an alternate bank.
    ds $100
ASSERT wColorRAMStart == W2_BgPaletteData
ASSERT wColorRAMUsedEnd == W2_OverworldSnapshotEnd
ASSERT wColorRAMEnd == $df00
ASSERT @ == $e000
