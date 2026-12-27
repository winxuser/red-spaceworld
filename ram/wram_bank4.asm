SECTION "Extended WRAM Bank 4", WRAMX[EXT_WRAM_START], BANK[4]

wWRAMBank4Start::
wAttributeRAMStart::

; Attributes for the surrounding 6x5 metatile area.
wSurroundingAttributes::
    ds SURROUNDING_WIDTH * SURROUNDING_HEIGHT
wSurroundingAttributesEnd::

; Attributes for the visible 20x18 tile map.
wOverworldAttributes::
    ds SCREEN_AREA
wOverworldAttributesEnd::

; Attributes for newly exposed rows and columns.
wRedrawRowOrColumnSrcAttributes::
    ds SCREEN_WIDTH * 2
wRedrawRowOrColumnSrcAttributesEnd::

; Current tileset attribute source.
wTilesetAttributeBank:: dw ; nine-bit ROM bank (little-endian)
wTilesetAttributePointer:: dw

; Allocate additional overworld engine state here.
wWRAMBank4UsedEnd::
wAttributeRAMUsedEnd::

; Reserved for future expansion.
    ds EXT_WRAM_END - @

wWRAMBank4End::
wAttributeRAMEnd::

ASSERT wAttributeRAMEnd <= EXT_WRAM_END
ASSERT wOverworldAttributesEnd - wOverworldAttributes == SCREEN_AREA

; Reserve the stack's corresponding address range in this bank.
    ds EXT_WRAM_STACK_GUARD_SIZE
ASSERT wAttributeRAMEnd == EXT_WRAM_END
ASSERT @ == EXT_WRAM_END + EXT_WRAM_STACK_GUARD_SIZE
