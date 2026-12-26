; This file only included if GEN_2_GRAPHICS is set.
; Use the full bank for each source, both with the LCD on and off.

LoadHPBarAndEXPBar::
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr z, .lcdOff

	ld de, HpBarAndStatusGraphics
	ld hl, vChars2 tile $62
	load_vram_bank9 HpBarAndStatusGraphics, (HpBarAndStatusGraphicsEnd - HpBarAndStatusGraphics) / TILE_SIZE
	call CopyVideoData9
	ld de, EXPBarGraphics
	ld hl, vChars1 tile $40
	load_vram_bank9 EXPBarGraphics, (EXPBarGraphicsEnd - EXPBarGraphics) / TILE_SIZE
	jp CopyVideoData9

.lcdOff
	ld hl, .hpPtr
	ld de, vChars2 tile $62
	ld bc, HpBarAndStatusGraphicsEnd - HpBarAndStatusGraphics
	call FarCopyData9
	ld hl, .expPtr
	ld de, vChars1 tile $40
	ld bc, EXPBarGraphicsEnd - EXPBarGraphics
	jp FarCopyData9
.hpPtr
	mbc5_farptr HpBarAndStatusGraphics
.expPtr
	mbc5_farptr EXPBarGraphics
