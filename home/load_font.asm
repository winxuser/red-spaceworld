LoadFontTilePatterns::
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr nz, .on
; off
	ld hl, FontGraphics
	ld de, vFont
	ld bc, FontGraphicsEnd - FontGraphics
	load_data_bank9 FontGraphics
	jp FarCopyDataDouble9 ; if LCD is off, transfer all at once
.on
	ld de, FontGraphics
	ld hl, vFont
	load_vram_bank9 FontGraphics, (FontGraphicsEnd - FontGraphics) / TILE_1BPP_SIZE
	jp CopyVideoDataDouble9 ; if LCD is on, transfer during V-blank

LoadTextBoxTilePatterns::
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr nz, .on
; off
	ld hl, .farptr
	ld de, vChars2 tile $60
	ld bc, TextBoxGraphicsEnd - TextBoxGraphics
	jp FarCopyData9 ; if LCD is off, transfer all at once
.on
	ld de, TextBoxGraphics
	ld hl, vChars2 tile $60
	load_vram_bank9 TextBoxGraphics, (TextBoxGraphicsEnd - TextBoxGraphics) / TILE_SIZE
	jp CopyVideoData9 ; if LCD is on, transfer during V-blank
.farptr
	mbc5_farptr TextBoxGraphics

LoadHpBarAndStatusTilePatterns::
IF GEN_2_GRAPHICS
	farcall LoadHPBarAndEXPBar
	ret
	; Reclaim thirteen padding bytes for the bank-aware font and price paths.
	ds $0a
ELSE
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr nz, .on
; off
	ld hl, .farptr
	ld de, vChars2 tile $62
	ld bc, HpBarAndStatusGraphicsEnd - HpBarAndStatusGraphics
	jp FarCopyData9 ; if LCD is off, transfer all at once
.on
	ld de, HpBarAndStatusGraphics
	ld hl, vChars2 tile $62
	load_vram_bank9 HpBarAndStatusGraphics, (HpBarAndStatusGraphicsEnd - HpBarAndStatusGraphics) / TILE_SIZE
	jp CopyVideoData9 ; if LCD is on, transfer during V-blank
.farptr
	mbc5_farptr HpBarAndStatusGraphics
ENDC
