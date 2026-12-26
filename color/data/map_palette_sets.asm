; Each tileset selects eight source IDs ($00-$3f) from the current time table.
; Each row is independent and ordered by hardware BG slot 0-7.
; Tile attributes select the hardware slot, not the source palette ID.
MapPaletteSets:
	table_width 2, MapPaletteSets
	dw OverworldPalSet   ; OVERWORLD
	dw RedsHouse1PalSet  ; REDS_HOUSE_1
	dw MartPalSet        ; MART
	dw ForestPalSet      ; FOREST
	dw RedsHouse2PalSet  ; REDS_HOUSE_2
	dw DojoPalSet        ; DOJO
	dw PokecenterPalSet  ; POKECENTER
	dw GymPalSet         ; GYM
	dw HousePalSet       ; HOUSE
	dw ForestGatePalSet  ; FOREST_GATE
	dw MuseumPalSet      ; MUSEUM
	dw UndergroundPalSet ; UNDERGROUND
	dw GatePalSet        ; GATE
	dw ShipPalSet        ; SHIP
	dw ShipPortPalSet    ; SHIP_PORT
	dw CemeteryPalSet    ; CEMETERY
	dw InteriorPalSet    ; INTERIOR
	dw CavernPalSet      ; CAVERN
	dw LobbyPalSet       ; LOBBY
	dw MansionPalSet     ; MANSION
	dw LabPalSet         ; LAB
	dw ClubPalSet        ; CLUB
	dw FacilityPalSet    ; FACILITY
	dw PlateauPalSet     ; PLATEAU
	dw TrashedHousePalSet; TRASHEDHOUSE
	dw OldCityPalSet     ; OLD_CITY
	dw WestCityPalSet    ; WEST_CITY
	dw BirdonPalSet      ; BIRDON
	dw FontPalSet		 ; FONT
	dw HighTechPalSet
	dw KantoPalSet
	dw NorthCityPalSet
	dw SouthCityPalSet
	dw TowerPalSet
	dw TraditionalHousePalSet
	assert_table_length NUM_TILESETS


OverworldPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - OverworldPalSet == 8

RedsHouse1PalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - RedsHouse1PalSet == 8

MartPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db PC_POKEBALL_PAL ; BG slot 7
	ASSERT @ - MartPalSet == 8

ForestPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db FOREST_ROCKS ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db FOREST_TREES ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - ForestPalSet == 8

RedsHouse2PalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - RedsHouse2PalSet == 8

DojoPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - DojoPalSet == 8

PokecenterPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db BENCH_GUY_PAL ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db PC_POKEBALL_PAL ; BG slot 7
	ASSERT @ - PokecenterPalSet == 8

GymPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - GymPalSet == 8

HousePalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - HousePalSet == 8

ForestGatePalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - ForestGatePalSet == 8

MuseumPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db ALT_TEXTBOX_PAL ; BG slot 7
	ASSERT @ - MuseumPalSet == 8

UndergroundPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - UndergroundPalSet == 8

GatePalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db ALT_TEXTBOX_PAL ; BG slot 7
	ASSERT @ - GatePalSet == 8

ShipPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - ShipPalSet == 8

ShipPortPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - ShipPortPalSet == 8

CemeteryPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_PURPLE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - CemeteryPalSet == 8

InteriorPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db PC_POKEBALL_PAL ; BG slot 7
	ASSERT @ - InteriorPalSet == 8

CavernPalSet:
	db CAVE_GRAY ; BG slot 0
	db CAVE_RED ; BG slot 1
	db CAVE_GREEN ; BG slot 2
	db CAVE_BLUE ; BG slot 3
	db CAVE_YELLOW ; BG slot 4
	db CAVE_BROWN ; BG slot 5
	db CAVE_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - CavernPalSet == 8

LobbyPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db PC_POKEBALL_PAL ; BG slot 7
	ASSERT @ - LobbyPalSet == 8

MansionPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db PC_POKEBALL_PAL ; BG slot 7
	ASSERT @ - MansionPalSet == 8

LabPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db PC_POKEBALL_PAL ; BG slot 7
	ASSERT @ - LabPalSet == 8

ClubPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - ClubPalSet == 8

FacilityPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - FacilityPalSet == 8

PlateauPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - PlateauPalSet == 8

TrashedHousePalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - TrashedHousePalSet == 8

OldCityPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - OldCityPalSet == 8

WestCityPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - WestCityPalSet == 8

BirdonPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - BirdonPalSet == 8

FontPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - FontPalSet == 8

HighTechPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - HighTechPalSet == 8

KantoPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - KantoPalSet == 8

NorthCityPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - NorthCityPalSet == 8

SouthCityPalSet:
	db OUTDOOR_GRAY ; BG slot 0
	db OUTDOOR_RED ; BG slot 1
	db OUTDOOR_GREEN ; BG slot 2
	db OUTDOOR_BLUE ; BG slot 3
	db OUTDOOR_YELLOW ; BG slot 4
	db OUTDOOR_BROWN ; BG slot 5
	db OUTDOOR_ROOF ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - SouthCityPalSet == 8

TowerPalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - TowerPalSet == 8

TraditionalHousePalSet:
	db INDOOR_GRAY ; BG slot 0
	db INDOOR_RED ; BG slot 1
	db INDOOR_GREEN ; BG slot 2
	db INDOOR_BLUE ; BG slot 3
	db INDOOR_YELLOW ; BG slot 4
	db INDOOR_BROWN ; BG slot 5
	db INDOOR_LIGHT_BLUE ; BG slot 6
	db CRYS_TEXTBOX ; BG slot 7
	ASSERT @ - TraditionalHousePalSet == 8
