SECTION "Extended WRAM Bank 4", WRAMX[$d000], BANK[4]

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

wAttributeRAMUsedEnd::

; Reserved for future expansion.
    ds $df00 - @

wAttributeRAMEnd::

ASSERT wAttributeRAMEnd <= $df00
ASSERT wOverworldAttributesEnd - wOverworldAttributes == SCREEN_AREA

; Reserve the stack's corresponding address range in this bank.
    ds $100
ASSERT wAttributeRAMEnd == $df00
ASSERT @ == $e000
