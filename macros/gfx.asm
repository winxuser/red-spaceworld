MACRO? RGB
	REPT _NARG / 3
		dw palred (\1) + palgreen (\2) + palblue (\3)
		SHIFT 3
	ENDR
ENDM

DEF palred   EQUS "(1 << B_COLOR_RED) *"
DEF palgreen EQUS "(1 << B_COLOR_GREEN) *"
DEF palblue  EQUS "(1 << B_COLOR_BLUE) *"

DEF palettes EQUS "* PAL_SIZE"
DEF palette  EQUS "+ PAL_SIZE *"
DEF color    EQUS "+ PAL_COLORS *"

DEF tiles EQUS "* TILE_SIZE"
DEF tile  EQUS "+ TILE_SIZE *"

MACRO? dbsprite
; x tile, y tile, x pixel, y pixel, vtile offset, attributes
	db (\2 * TILE_WIDTH) % $100 + \4, (\1 * TILE_WIDTH) % $100 + \3, \5, \6
ENDM

; Seven-byte animation graphics record: bank, source, tile count, VRAM address.
MACRO anim_gfx9
	ASSERT BANK(\1) < $200
	ASSERT (\3) > 0 && (\3) <= $ff
	ASSERT \1 + (\2) * TILE_SIZE >= $4000 && \1 + ((\2) + (\3)) * TILE_SIZE <= $8000, "Animation graphics must fit in one ROMX bank"
	dw BANK(\1), \1 tile (\2)
	db \3
	dw \4
ENDM

; HL = record; returns B = bank low, carry = bank bit 8,
; C = tile count, DE = source, HL = VRAM destination.
MACRO read_anim_gfx9
	ld a, [hli]
	ld b, a
	ld a, [hli]
	rra
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
ENDM
