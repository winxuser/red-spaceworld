MACRO tileset
	; Tileset headers store the graphics bank in one byte.
	; Do not silently truncate banks $100-$1ff until this format is upgraded.
	; MBC5 has a nine-bit ROM bank register: valid banks are $000-$1ff.
	ASSERT BANK(\1_GFX) < $200, "Tileset graphics exceed MBC5 ROM bank range"
	ASSERT BANK(\1_GFX) < $100, "Tileset graphics require nine-bit bank metadata"
	; Map block drawing uses the graphics bank to read the blockset too.
	; Keep both assets together until separate block-bank metadata exists.
	ASSERT BANK(\1_Block) == BANK(\1_GFX), "Tileset blocks and graphics must share a ROM bank"
	; Collision data is also addressed through the same tileset bank.
	ASSERT BANK(\1_Coll) == BANK(\1_GFX), "Tileset collision and graphics must share a ROM bank"
	db BANK(\1_GFX)
	dw \1_Block, \1_GFX, \1_Coll
	db \2, \3, \4 ; counter tiles
	db \5         ; grass tile
	db \6         ; animations (TILEANIM_* value)
ENDM

Tilesets:
	table_width 12
	; name, 3 counter tiles, grass tile, animations
	tileset Overworld,     -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset RedsHouse1,    -1, -1, -1,  -1, TILEANIM_NONE
	tileset Mart,         $18,$19,$30,  -1, TILEANIM_NONE
	tileset Forest,        -1, -1, -1, $04, TILEANIM_NONE
	tileset RedsHouse2,    -1, -1, -1,  -1, TILEANIM_NONE
	tileset Dojo,         $3A, -1, -1,  -1, TILEANIM_WATER_FLOWER
	tileset Pokecenter,   $0C,$24,$34,  -1, TILEANIM_NONE
	tileset Gym,          $3A, -1, -1,  -1, TILEANIM_NONE
	tileset House,         -1, -1, -1,  -1, TILEANIM_NONE
	tileset ForestGate,   $17,$32, -1,  -1, TILEANIM_NONE
	tileset Museum,       $17,$32, -1,  -1, TILEANIM_NONE
	tileset Underground,   -1, -1, -1,  -1, TILEANIM_NONE
	tileset Gate,         $17,$32, -1,  -1, TILEANIM_NONE
	tileset Ship,          -1, -1, -1,  -1, TILEANIM_WATER
	tileset ShipPort,      -1, -1, -1,  -1, TILEANIM_WATER
	tileset Cemetery,     $12, -1, -1,  -1, TILEANIM_NONE
	tileset Interior,      -1, -1, -1,  -1, TILEANIM_NONE
	tileset Cavern,        -1, -1, -1,  -1, TILEANIM_WATER
	tileset Lobby,        $15,$36, -1,  -1, TILEANIM_NONE
	tileset Mansion,       -1, -1, -1,  -1, TILEANIM_NONE
	tileset Lab,           -1, -1, -1,  -1, TILEANIM_NONE
	tileset Club,         $07,$17, -1,  -1, TILEANIM_NONE
	tileset Facility,     $12, -1, -1,  -1, TILEANIM_WATER
	tileset Plateau,       -1, -1, -1, $45, TILEANIM_WATER
	tileset TrashedHouse,  -1, -1, -1,  -1, TILEANIM_NONE
	tileset OldCityTS,     -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset WestCityTS,    -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset BirdonTS,      -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset FontTS,        -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset HighTechTS,    -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset KantoTS,       -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset NorthCityTS,   -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset SouthCityTS,   -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset Tower,         -1, -1, -1,  -1, TILEANIM_NONE
	tileset TraditionalHouse,-1, -1, -1,  -1, TILEANIM_NONE
	assert_table_length NUM_TILESETS

; MBC5 tileset graphics high-bank lookup, indexed by tileset ID.
; Keeps the existing 12-byte header and RAM layout unchanged.
; Not consumed until the nine-bit bank-switching paths are tested.
; The existing bank limit assertion remains active for safety.
TilesetGraphicsBankHighBytes::
	table_width 1
	db BANK(Overworld_GFX) >> 8
	db BANK(RedsHouse1_GFX) >> 8
	db BANK(Mart_GFX) >> 8
	db BANK(Forest_GFX) >> 8
	db BANK(RedsHouse2_GFX) >> 8
	db BANK(Dojo_GFX) >> 8
	db BANK(Pokecenter_GFX) >> 8
	db BANK(Gym_GFX) >> 8
	db BANK(House_GFX) >> 8
	db BANK(ForestGate_GFX) >> 8
	db BANK(Museum_GFX) >> 8
	db BANK(Underground_GFX) >> 8
	db BANK(Gate_GFX) >> 8
	db BANK(Ship_GFX) >> 8
	db BANK(ShipPort_GFX) >> 8
	db BANK(Cemetery_GFX) >> 8
	db BANK(Interior_GFX) >> 8
	db BANK(Cavern_GFX) >> 8
	db BANK(Lobby_GFX) >> 8
	db BANK(Mansion_GFX) >> 8
	db BANK(Lab_GFX) >> 8
	db BANK(Club_GFX) >> 8
	db BANK(Facility_GFX) >> 8
	db BANK(Plateau_GFX) >> 8
	db BANK(TrashedHouse_GFX) >> 8
	db BANK(OldCityTS_GFX) >> 8
	db BANK(WestCityTS_GFX) >> 8
	db BANK(BirdonTS_GFX) >> 8
	db BANK(FontTS_GFX) >> 8
	db BANK(HighTechTS_GFX) >> 8
	db BANK(KantoTS_GFX) >> 8
	db BANK(NorthCityTS_GFX) >> 8
	db BANK(SouthCityTS_GFX) >> 8
	db BANK(Tower_GFX) >> 8
	db BANK(TraditionalHouse_GFX) >> 8
	assert_table_length NUM_TILESETS
	; The lookup helper reads this table without switching ROM banks.
	ASSERT BANK(TilesetGraphicsBankHighBytes) == BANK(Tilesets), "Tileset bank lookup must share the header ROM bank"

