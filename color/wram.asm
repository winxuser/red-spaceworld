DEF W2_BgPaletteData  EQU $d000
DEF W2_SprPaletteData EQU $d040

DEF W2_LastBGP  EQU $d080
DEF W2_LastOBP0 EQU $d081
DEF W2_LastOBP1 EQU $d082

; W2_TileBasedPalettes modes:
; 0 = screen-based palette grid (20x18, takes $168 bytes)
; 1 = tile-based with optional overworld snapshot
; 2 = tile-based without an overworld snapshot (Town Map, PACK)
; Tile-based palette maps take $180 bytes.
DEF W2_TilesetPaletteMap           EQU $d200

; Each number here corresponds to a tile, but this isn't used for
; overworld sprites. I've got a better system for that.
DEF W2_SpritePaletteMap            EQU $d400

; Palette calculations for wTileMap are stored here before vblank.
DEF W2_ScreenPalettesBuffer        EQU $d500 ; 32x6 bytes (DMA-able), $d500-$d5c0
; Prepared overworld scrolling attributes.
DEF W2_RedrawRowOrColumnSrcAttributes EQU $d600
DEF W2_RedrawRowOrColumnSrcAttributesEnd EQU W2_RedrawRowOrColumnSrcAttributes + SCREEN_WIDTH * 2

; Nonzero when prepared overworld attributes are available.
DEF W2_RedrawAttributesValid EQU $d628

ASSERT W2_RedrawRowOrColumnSrcAttributesEnd <= W2_RedrawAttributesValid
ASSERT W2_RedrawAttributesValid < $d700

DEF W2_TownMapLoaded               EQU $d700
DEF W2_TileBasedPalettes           EQU $d701
DEF W2_StaticPaletteMapChanged     EQU $d702 ; Set to a number >=3 if palette map is modified, since the window is drawn in thirds. Only for when TileBasedPalettes == 0.
DEF W2_UseOBP1                     EQU $d703 ; If set, sprite palettes 4-7 use OBP1 instead of OBP0

; These are like W2_BgPaletteData/SprPaletteData, but they account for BGP/OBP0/OBP1.
DEF W2_BgPaletteDataBuffer         EQU $d704
DEF W2_SprPaletteDataBuffer        EQU $d744

DEF W2_BgPaletteDataModified       EQU $d784
DEF W2_SprPaletteDataModified      EQU $d785

; Analagous to StaticPaletteMapChanged, but only used between Pre-vblank and
; actual-vblank routines.
DEF W2_StaticPaletteMapChanged_vbl EQU $d786

; Former value of [hAutoBGTransferDest + 1]. Should be $98 or $9c.
DEF W2_LastAutoCopyDest            EQU $d787

DEF W2_ForceBGPUpdate              EQU $d788
DEF W2_ForceOBPUpdate              EQU $d789

; Set to 0 when vblank has updated W2_PreVBlankWindowPortion. Used to make sure that the
; pre-vblank routines are in sync with the vblank routines.
DEF W2_UpdatedWindowPortion        EQU $d78a

; Set if a row or column on the map was drawn during the current vblank.
DEF W2_DrewRowOrColumn             EQU $d78b

; Used while displaying shiny Pokemon sparkles.
DEF W2_ShinyPaletteBackup          EQU $d800

; Used by "WindowTransferBgRowsAndColors" function. Analagous to H_VBCOPYBGNUMROWS.
DEF W2_VBCOPYBGNUMROWS             EQU $d78d

IF DEF(_DEBUG)
; Temporary palette preview, cleared by ClearGbcMemory; not saved.
DEF W2_DebugPaletteActive EQU $d78e
DEF W2_DebugPaletteSlot   EQU $d78f
DEF W2_DebugPaletteID     EQU $d790
ASSERT W2_DebugPaletteID < W2_ShinyPaletteBackup
ENDC

; In bank 1, the stack starts at $dfff. So, that's also the stack here when bank 2 is
; loaded. Don't use anything too close to there.

; Original overworld tile IDs and their corresponding attributes.
; Used when menus and dialogue are displayed over the overworld.

DEF W2_OverworldTiles EQU $da00
DEF W2_OverworldTilesEnd EQU W2_OverworldTiles + SCREEN_AREA

DEF W2_OverworldAttributes EQU W2_OverworldTilesEnd
DEF W2_OverworldAttributesEnd EQU W2_OverworldAttributes + SCREEN_AREA

DEF W2_OverworldAttributesValid EQU W2_OverworldAttributesEnd
DEF W2_OverworldSnapshotEnd EQU W2_OverworldAttributesValid + 1

ASSERT W2_OverworldSnapshotEnd <= $df00

ASSERT W2_ShinyPaletteBackup + $40 <= W2_OverworldTiles
ASSERT W2_OverworldTilesEnd == W2_OverworldAttributes
ASSERT W2_OverworldAttributesEnd == W2_OverworldAttributesValid
ASSERT SCREEN_AREA % 2 == 0
