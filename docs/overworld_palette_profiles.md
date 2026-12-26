# Overworld lighting and palette presets

The software clock is unchanged. There are twelve two-hour lighting periods;
the red Pokémon Center and map-specific roof palettes remain separate.

## Debug lighting test

Build the debug ROM and open the Start menu in an outdoor map. The debug
clock box displays L/R TIME. Left selects the previous two-hour boundary;
Right selects the next. It closes the menu through the normal menu-return
path, so the overworld can refresh. Minutes and software-clock counters
reset to zero. The selected hour is part of the existing software clock and
can be saved normally. Normal ROM builds do not expose this shortcut.

Test all twelve periods in both directions, including midnight wrap.
Check the same outdoor location for terrain, red Center roofs, blue Mart
roofs and the town-specific roof. Enter an interior and the permanent-night
forest and return outside; then check a Town Map exit, battle return, map
connection, and save/reload. To test an automatic transition, allow the
software clock to tick across an hour boundary.

## Stored RGB555 palettes versus hardware slots

Every stage contains 64 stored four-color palette IDs. Only eight background
hardware palettes may be visible at once; the ID for each is selected by
the tileset's eight-entry palette set. The remaining IDs are reusable
presets, not extra simultaneous hardware slots.

The previously blank IDs $25-$3F are now populated in every stage. $24
remains the separate pink flower preset. ID aliases in
color/data/map_palette_constants.asm retain the numeric MAP_PALETTE_XX
names for compatibility with existing tools.

| ID | Preset |
| --- | --- |
| $24 | OUTDOOR_PINK |
| $25 | OUTDOOR_VIOLET_FLOWERS |
| $26 | OUTDOOR_WHITE_FLOWERS |
| $27 | AUTUMN_AMBER_LEAVES |
| $28 | AUTUMN_RED_LEAVES |
| $29 | SPRING_GRASS |
| $2A | SUMMER_GRASS |
| $2B | WINTER_FOLIAGE |
| $2C | SNOW_GROUND |
| $2D | ICE_SURFACE |
| $2E | DESERT_SAND |
| $2F | DESERT_ROCK |
| $30 | JUNGLE_CANOPY |
| $31 | JUNGLE_GROUND |
| $32 | TROPICAL_WATER |
| $33 | DEEP_OCEAN |
| $34 | MARSH_GROUND |
| $35 | VOLCANIC_ROCK |
| $36 | LAVA_SURFACE |
| $37 | ROCKY_CLIFF |
| $38 | SLATE_ROOF |
| $39 | TERRACOTTA_ROOF |
| $3A | GOLD_ROOF |
| $3B | WEATHER_RAIN_GROUND |
| $3C | WEATHER_FOG_GROUND |
| $3D | WEATHER_OVERCAST_GRASS |
| $3E | WEATHER_STORM_WATER |
| $3F | STREETLAMP_GLOW |

Future weather and area profiles in color/data/overworld_palette_profiles.asm
describe eight source IDs (clear, rain, overcast, fog, snow, desert, jungle).
They are data only; no weather behavior or palette dispatch changes are
enabled yet. A future map profile selector can use them with the current
time-stage palette table. Check the per-metatile attributes before activating
any profile: tiles sharing a hardware slot will share the loaded colors.

Pink flowers are still not active. The original flower and red Center
roof attribute assignments share hardware slot 1. Splitting those requires
a per-area slot allocation or a compatible consolidation of another slot;
an unused stored palette ID by itself does not solve that constraint.

Run the static palette verification with:
```sh
python3 tools/check_time_palettes.py
```
