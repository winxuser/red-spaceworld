SECTION "Tile Attribute Pointers", ROMX

MACRO attribute_pointer
    ASSERT BANK(\1) < $100, "Tile attribute bank requires nine-bit metadata"
    db BANK(\1)
    dw \1
ENDM

TilesetAttributePointers::
    table_width 3
    attribute_pointer Overworld_Attributes
    attribute_pointer RedsHouse_Attributes
    attribute_pointer Mart_Attributes
    attribute_pointer Forest_Attributes
    attribute_pointer RedsHouse_Attributes
    attribute_pointer Gym_Attributes
    attribute_pointer Pokecenter_Attributes
    attribute_pointer Gym_Attributes
    attribute_pointer House_Attributes
    attribute_pointer Gate_Attributes
    attribute_pointer Gate_Attributes
    attribute_pointer Underground_Attributes
    attribute_pointer Gate_Attributes
    attribute_pointer Ship_Attributes
    attribute_pointer ShipPort_Attributes
    attribute_pointer Cemetery_Attributes
    attribute_pointer Interior_Attributes
    attribute_pointer Cavern_Attributes
    attribute_pointer Lobby_Attributes
    attribute_pointer Mansion_Attributes
    attribute_pointer Lab_Attributes
    attribute_pointer Club_Attributes
    attribute_pointer Facility_Attributes
    attribute_pointer Plateau_Attributes
    attribute_pointer TrashedHouse_Attributes
    attribute_pointer OldCityTS_Attributes
    attribute_pointer WestCityTS_Attributes
    attribute_pointer BirdonTS_Attributes
    attribute_pointer FontTS_Attributes
    attribute_pointer HighTechTS_Attributes
    attribute_pointer KantoTS_Attributes
    attribute_pointer NorthCityTS_Attributes
    attribute_pointer SouthCityTS_Attributes
    attribute_pointer Tower_Attributes
    attribute_pointer TraditionalHouse_Attributes
    assert_table_length NUM_TILESETS

PURGE attribute_pointer




SECTION "Tile Attributes - overworld", ROMX

Overworld_Attributes::
    INCBIN "gfx/blocksets/overworld.attr"


SECTION "Tile Attributes - reds_house", ROMX

RedsHouse_Attributes::
    INCBIN "gfx/blocksets/reds_house.attr"


SECTION "Tile Attributes - mart", ROMX

Mart_Attributes::
    INCBIN "gfx/blocksets/mart.attr"


SECTION "Tile Attributes - forest", ROMX

Forest_Attributes::
    INCBIN "gfx/blocksets/forest.attr"


SECTION "Tile Attributes - gym", ROMX

Gym_Attributes::
    INCBIN "gfx/blocksets/gym.attr"


SECTION "Tile Attributes - pokecenter", ROMX

Pokecenter_Attributes::
    INCBIN "gfx/blocksets/pokecenter.attr"


SECTION "Tile Attributes - house", ROMX

House_Attributes::
    INCBIN "gfx/blocksets/house.attr"


SECTION "Tile Attributes - gate", ROMX

Gate_Attributes::
    INCBIN "gfx/blocksets/gate.attr"


SECTION "Tile Attributes - underground", ROMX

Underground_Attributes::
    INCBIN "gfx/blocksets/underground.attr"


SECTION "Tile Attributes - ship", ROMX

Ship_Attributes::
    INCBIN "gfx/blocksets/ship.attr"


SECTION "Tile Attributes - ship_port", ROMX

ShipPort_Attributes::
    INCBIN "gfx/blocksets/ship_port.attr"


SECTION "Tile Attributes - cemetery", ROMX

Cemetery_Attributes::
    INCBIN "gfx/blocksets/cemetery.attr"




SECTION "Tile Attributes - interior", ROMX

Interior_Attributes::
    INCBIN "gfx/blocksets/interior.attr"


SECTION "Tile Attributes - cavern", ROMX

Cavern_Attributes::
    INCBIN "gfx/blocksets/cavern.attr"


SECTION "Tile Attributes - lobby", ROMX

Lobby_Attributes::
    INCBIN "gfx/blocksets/lobby.attr"


SECTION "Tile Attributes - mansion", ROMX

Mansion_Attributes::
    INCBIN "gfx/blocksets/mansion.attr"


SECTION "Tile Attributes - lab", ROMX

Lab_Attributes::
    INCBIN "gfx/blocksets/lab.attr"


SECTION "Tile Attributes - club", ROMX

Club_Attributes::
    INCBIN "gfx/blocksets/club.attr"


SECTION "Tile Attributes - facility", ROMX

Facility_Attributes::
    INCBIN "gfx/blocksets/facility.attr"


SECTION "Tile Attributes - plateau", ROMX

Plateau_Attributes::
    INCBIN "gfx/blocksets/plateau.attr"


SECTION "Tile Attributes - trashedhouse", ROMX

TrashedHouse_Attributes::
    INCBIN "gfx/blocksets/trashedhouse.attr"


SECTION "Tile Attributes - old_city", ROMX

OldCityTS_Attributes::
    INCBIN "gfx/blocksets/old_city.attr"




SECTION "Tile Attributes - west_city_ts", ROMX

WestCityTS_Attributes::
    INCBIN "gfx/blocksets/west_city_ts.attr"


SECTION "Tile Attributes - birdon_ts", ROMX

BirdonTS_Attributes::
    INCBIN "gfx/blocksets/birdon_ts.attr"


SECTION "Tile Attributes - font_ts", ROMX

FontTS_Attributes::
    INCBIN "gfx/blocksets/font_ts.attr"


SECTION "Tile Attributes - hightech_ts", ROMX

HighTechTS_Attributes::
    INCBIN "gfx/blocksets/hightech_ts.attr"


SECTION "Tile Attributes - kanto_ts", ROMX

KantoTS_Attributes::
    INCBIN "gfx/blocksets/kanto_ts.attr"


SECTION "Tile Attributes - north_city_ts", ROMX

NorthCityTS_Attributes::
    INCBIN "gfx/blocksets/north_city_ts.attr"


SECTION "Tile Attributes - south_city_ts", ROMX

SouthCityTS_Attributes::
    INCBIN "gfx/blocksets/south_city_ts.attr"


SECTION "Tile Attributes - tower", ROMX

Tower_Attributes::
    INCBIN "gfx/blocksets/tower.attr"


SECTION "Tile Attributes - traditional_house", ROMX

TraditionalHouse_Attributes::
    INCBIN "gfx/blocksets/traditional_house.attr"
