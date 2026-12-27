; Outdoor tilesets share the first animated flower frame at tile $03.
; Replace exactly one tile without shifting the existing graphics IDs.

SECTION "Tileset - overworld", ROMX

Overworld_GFX::
    INCBIN "gfx/tilesets/overworld.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/overworld.2bpp", 4 tiles
Overworld_Block::   INCBIN "gfx/blocksets/overworld.bst"


SECTION "Tileset - reds_house", ROMX

RedsHouse1_GFX::
RedsHouse2_GFX::    INCBIN "gfx/tilesets/reds_house.2bpp"
RedsHouse1_Block::
RedsHouse2_Block::  INCBIN "gfx/blocksets/reds_house.bst"


SECTION "Tileset - house", ROMX

House_GFX::         INCBIN "gfx/tilesets/house.2bpp"
House_Block::       INCBIN "gfx/blocksets/house.bst"

SECTION "Tileset - mansion", ROMX

Mansion_GFX::       INCBIN "gfx/tilesets/mansion.2bpp"
Mansion_Block::     INCBIN "gfx/blocksets/mansion.bst"

SECTION "Tileset - ship_port", ROMX

ShipPort_GFX::      INCBIN "gfx/tilesets/ship_port.2bpp"
ShipPort_Block::    INCBIN "gfx/blocksets/ship_port.bst"

SECTION "Tileset - interior", ROMX

Interior_GFX::      INCBIN "gfx/tilesets/interior.2bpp"
Interior_Block::    INCBIN "gfx/blocksets/interior.bst"





SECTION "Tileset - plateau", ROMX

Plateau_GFX::       INCBIN "gfx/tilesets/plateau.2bpp"
Plateau_Block::     INCBIN "gfx/blocksets/plateau.bst"


SECTION "Tileset - gym", ROMX

Dojo_GFX::
Gym_GFX::           INCBIN "gfx/tilesets/gym.2bpp"
Dojo_Block::
Gym_Block::         INCBIN "gfx/blocksets/gym.bst"


SECTION "Tileset - pokecenter", ROMX

Pokecenter_GFX::    INCBIN "gfx/tilesets/pokecenter.2bpp"
Pokecenter_Block::  INCBIN "gfx/blocksets/pokecenter.bst"


SECTION "Tileset - gate", ROMX

ForestGate_GFX::
Museum_GFX::
Gate_GFX::          INCBIN "gfx/tilesets/gate.2bpp"
ForestGate_Block::
Museum_Block::
Gate_Block::        INCBIN "gfx/blocksets/gate.bst"


SECTION "Tileset - forest", ROMX

Forest_GFX::        INCBIN "gfx/tilesets/forest.2bpp"
Forest_Block::      INCBIN "gfx/blocksets/forest.bst"





SECTION "Tileset - facility", ROMX

Facility_GFX::      INCBIN "gfx/tilesets/facility.2bpp"
Facility_Block::    INCBIN "gfx/blocksets/facility.bst"

SECTION "Tileset - cemetery", ROMX

Cemetery_GFX::      INCBIN "gfx/tilesets/cemetery.2bpp"
Cemetery_Block::    INCBIN "gfx/blocksets/cemetery.bst"

SECTION "Tileset - cavern", ROMX

Cavern_GFX::        INCBIN "gfx/tilesets/cavern.2bpp"
Cavern_Block::      INCBIN "gfx/blocksets/cavern.bst"

SECTION "Tileset - lobby", ROMX

Lobby_GFX::         INCBIN "gfx/tilesets/lobby.2bpp"
Lobby_Block::       INCBIN "gfx/blocksets/lobby.bst"

SECTION "Tileset - ship", ROMX

Ship_GFX::          INCBIN "gfx/tilesets/ship.2bpp"
Ship_Block::        INCBIN "gfx/blocksets/ship.bst"




SECTION "Tileset - lab", ROMX

Lab_GFX::           INCBIN "gfx/tilesets/lab.2bpp"
Lab_Block::         INCBIN "gfx/blocksets/lab.bst"

SECTION "Tileset - club", ROMX

Club_GFX::          INCBIN "gfx/tilesets/club.2bpp"
Club_Block::        INCBIN "gfx/blocksets/club.bst"

SECTION "Tileset - underground", ROMX

Underground_GFX::   INCBIN "gfx/tilesets/underground.2bpp"
Underground_Block:: INCBIN "gfx/blocksets/underground.bst"

SECTION "Tileset - trashedhouse", ROMX

TrashedHouse_GFX::  INCBIN "gfx/tilesets/trashedhouse.2bpp"
TrashedHouse_Block::INCBIN "gfx/blocksets/trashedhouse.bst"

SECTION "Tileset - old_city", ROMX

OldCityTS_GFX::
    INCBIN "gfx/tilesets/old_city.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/old_city.2bpp", 4 tiles
OldCityTS_Block::   INCBIN "gfx/blocksets/old_city.bst"

SECTION "Tileset - mart", ROMX

Mart_GFX::          INCBIN "gfx/tilesets/mart.2bpp"
Mart_Block::        INCBIN "gfx/blocksets/mart.bst"



SECTION "Tileset - west_city_ts", ROMX

WestCityTS_GFX::
    INCBIN "gfx/tilesets/west_city_ts.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/west_city_ts.2bpp", 4 tiles
WestCityTS_Block::	INCBIN "gfx/blocksets/west_city_ts.bst"

SECTION "Tileset - birdon_ts", ROMX

BirdonTS_GFX::
    INCBIN "gfx/tilesets/birdon_ts.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/birdon_ts.2bpp", 4 tiles
BirdonTS_Block::	INCBIN "gfx/blocksets/birdon_ts.bst"

SECTION "Tileset - font_ts", ROMX

FontTS_GFX::
    INCBIN "gfx/tilesets/font_ts.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/font_ts.2bpp", 4 tiles
FontTS_Block::  	INCBIN "gfx/blocksets/font_ts.bst"

SECTION "Tileset - hightech_ts", ROMX

HighTechTS_GFX::
    INCBIN "gfx/tilesets/hightech_ts.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/hightech_ts.2bpp", 4 tiles
HighTechTS_Block::  INCBIN "gfx/blocksets/hightech_ts.bst"



SECTION "Tileset - kanto_ts", ROMX

KantoTS_GFX::
    INCBIN "gfx/tilesets/kanto_ts.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/kanto_ts.2bpp", 4 tiles
KantoTS_Block::     INCBIN "gfx/blocksets/kanto_ts.bst"

SECTION "Tileset - north_city_ts", ROMX

NorthCityTS_GFX::
    INCBIN "gfx/tilesets/north_city_ts.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/north_city_ts.2bpp", 4 tiles
NorthCityTS_Block:: INCBIN "gfx/blocksets/north_city_ts.bst"

SECTION "Tileset - south_city_ts", ROMX

SouthCityTS_GFX::
    INCBIN "gfx/tilesets/south_city_ts.2bpp", 0, 3 tiles
    INCBIN "gfx/tilesets/flower/flower1.2bpp"
    INCBIN "gfx/tilesets/south_city_ts.2bpp", 4 tiles
SouthCityTS_Block:: INCBIN "gfx/blocksets/south_city_ts.bst"

SECTION "Tileset - tower", ROMX

Tower_GFX::	        INCBIN "gfx/tilesets/tower.2bpp"
Tower_Block::       INCBIN "gfx/blocksets/tower.bst"

SECTION "Tileset - traditional_house", ROMX

TraditionalHouse_GFX::INCBIN "gfx/tilesets/traditional_house.2bpp"
TraditionalHouse_Block::INCBIN "gfx/blocksets/traditional_house.bst"

INCLUDE "gfx/tile_attributes.asm"


INCLUDE "gfx/tileset_bank1.asm"
