SECTION "Tile Attribute Pointers", ROMX

MACRO attribute_pointer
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


SECTION "Tile Attributes 1", ROMX

Overworld_Attributes::
    INCBIN "gfx/blocksets/overworld.attr"

RedsHouse_Attributes::
    INCBIN "gfx/blocksets/reds_house.attr"

Mart_Attributes::
    INCBIN "gfx/blocksets/mart.attr"

Forest_Attributes::
    INCBIN "gfx/blocksets/forest.attr"

Gym_Attributes::
    INCBIN "gfx/blocksets/gym.attr"

Pokecenter_Attributes::
    INCBIN "gfx/blocksets/pokecenter.attr"

House_Attributes::
    INCBIN "gfx/blocksets/house.attr"

Gate_Attributes::
    INCBIN "gfx/blocksets/gate.attr"

Underground_Attributes::
    INCBIN "gfx/blocksets/underground.attr"

Ship_Attributes::
    INCBIN "gfx/blocksets/ship.attr"

ShipPort_Attributes::
    INCBIN "gfx/blocksets/ship_port.attr"

Cemetery_Attributes::
    INCBIN "gfx/blocksets/cemetery.attr"


SECTION "Tile Attributes 2", ROMX

Interior_Attributes::
    INCBIN "gfx/blocksets/interior.attr"

Cavern_Attributes::
    INCBIN "gfx/blocksets/cavern.attr"

Lobby_Attributes::
    INCBIN "gfx/blocksets/lobby.attr"

Mansion_Attributes::
    INCBIN "gfx/blocksets/mansion.attr"

Lab_Attributes::
    INCBIN "gfx/blocksets/lab.attr"

Club_Attributes::
    INCBIN "gfx/blocksets/club.attr"

Facility_Attributes::
    INCBIN "gfx/blocksets/facility.attr"

Plateau_Attributes::
    INCBIN "gfx/blocksets/plateau.attr"

TrashedHouse_Attributes::
    INCBIN "gfx/blocksets/trashedhouse.attr"

OldCityTS_Attributes::
    INCBIN "gfx/blocksets/old_city.attr"


SECTION "Tile Attributes 3", ROMX

WestCityTS_Attributes::
    INCBIN "gfx/blocksets/west_city_ts.attr"

BirdonTS_Attributes::
    INCBIN "gfx/blocksets/birdon_ts.attr"

FontTS_Attributes::
    INCBIN "gfx/blocksets/font_ts.attr"

HighTechTS_Attributes::
    INCBIN "gfx/blocksets/hightech_ts.attr"

KantoTS_Attributes::
    INCBIN "gfx/blocksets/kanto_ts.attr"

NorthCityTS_Attributes::
    INCBIN "gfx/blocksets/north_city_ts.attr"

SouthCityTS_Attributes::
    INCBIN "gfx/blocksets/south_city_ts.attr"

Tower_Attributes::
    INCBIN "gfx/blocksets/tower.attr"

TraditionalHouse_Attributes::
    INCBIN "gfx/blocksets/traditional_house.attr"
