MACRO tileset
	; Graphics and blocks share one nine-bit ROM bank.
	ASSERT BANK(\1_GFX) == BANK(\1_Block)
	ASSERT BANK(\1_GFX) > 0 && BANK(\1_GFX) < $200
	ASSERT BANK(\1_Coll) == 0, "Collision data must remain accessible in ROM0"
	db LOW(BANK(\1_GFX))
	dw \1_Block, \1_GFX, \1_Coll
	db \2, \3, \4 ; counter tiles
	db \5         ; grass tile
	db \6         ; animations (TILEANIM_* value)
	db HIGH(BANK(\1_GFX))
ENDM

Tilesets:
	table_width 13
	; name, 3 counter tiles, grass tile, animations
	tileset Overworld,     -1, -1, -1, $04, TILEANIM_WATER_FLOWER
	tileset RedsHouse1,    -1, -1, -1,  -1, TILEANIM_NONE
	tileset Mart,         $18,$19,$30,  -1, TILEANIM_NONE
	tileset Forest,        -1, -1, -1, $04, TILEANIM_NONE
	tileset RedsHouse2,    -1, -1, -1,  -1, TILEANIM_NONE
	tileset Dojo,         $3A, -1, -1,  -1, TILEANIM_WATER ; preserve indoor tile $03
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
