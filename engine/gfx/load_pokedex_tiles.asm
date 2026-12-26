; Loads tile patterns for tiles used in the pokedex.
LoadPokedexTilePatterns:
	call LoadHpBarAndStatusTilePatterns
	ld de, PokedexTileGraphics
	ld hl, vChars2 tile $60
	load_vram_bank9 PokedexTileGraphics, (PokedexTileGraphicsEnd - PokedexTileGraphics) / TILE_SIZE
	call CopyVideoData9
	ld de, PokeballTileGraphics
	ld hl, vChars2 tile $72
	load_vram_bank9 PokeballTileGraphics, 1
	jp CopyVideoData9 ; load pokeball tile for marking caught mons
