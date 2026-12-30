#!/usr/bin/env python3
"""Check the clock, slot reservations and bank access for streetlights."""

from pathlib import Path
import re
import unittest

from audit_tileset_banks import analyse

ROOT = Path(__file__).resolve().parent.parent
CONSTANTS = (ROOT / "constants/tileset_constants.asm").read_text()
STREETLIGHTS = (ROOT / "engine/overworld/streetlights.asm").read_text()
LOADER = (ROOT / "engine/overworld/tile_attributes.asm").read_text()
PALETTES = (ROOT / "color/loadpalettes.asm").read_text()
RAM = (ROOT / "ram/wram_bank2.asm").read_text()
OUTDOORS = (
    ("OVERWORLD", "overworld", "Overworld"),
    ("PLATEAU", "plateau", "Plateau"),
    ("OLD_CITY_TS", "old_city", "OldCityTS"),
    ("WEST_CITY_TS", "west_city_ts", "WestCityTS"),
    ("BIRDON_TS", "birdon_ts", "BirdonTS"),
    ("FONT_TS", "font_ts", "FontTS"),
    ("HIGH_TECH_TS", "hightech_ts", "HighTechTS"),
    ("KANTO_TS", "kanto_ts", "KantoTS"),
    ("NORTH_CITY_TS", "north_city_ts", "NorthCityTS"),
    ("SOUTH_CITY_TS", "south_city_ts", "SouthCityTS"),
)


def constant(name):
    value = re.search(r"^DEF " + name + r" EQU (\$[a-fA-F0-9]+|\d+)$",
                      CONSTANTS, re.M)[1]
    return int(value[1:], 16) if value.startswith("$") else int(value)


DAY = constant("STREETLIGHT_DAY_TILE")
NIGHT = constant("STREETLIGHT_NIGHT_TILE")
COUNT = constant("STREETLIGHT_TILE_COUNT")
ON = constant("STREETLIGHT_ON_HOUR")
OFF = constant("STREETLIGHT_OFF_HOUR")


class StreetlightTests(unittest.TestCase):
    def test_clock_boundaries(self):
        actual = [hour for hour in range(24) if hour < OFF or hour >= ON]
        self.assertEqual(actual, list(range(6)) + list(range(20, 24)))
        self.assertIn("cp STREETLIGHT_OFF_HOUR\n    jr c, .night", STREETLIGHTS)
        self.assertIn("cp STREETLIGHT_ON_HOUR\n    jr c, .selected", STREETLIGHTS)

    def test_cache_layout_and_ranges(self):
        self.assertEqual(COUNT, 2)
        self.assertLessEqual(DAY + COUNT, NIGHT)
        self.assertLessEqual(NIGHT + COUNT, 0x60)
        self.assertIn("wStreetlightDayFrame:: ds STREETLIGHT_FRAME_BYTES", RAM)
        self.assertIn("wStreetlightNightFrame:: ds STREETLIGHT_FRAME_BYTES", RAM)

    def test_enabled_tilesets_match_time_policy(self):
        symbols = re.findall(r"^\s*const (\w+)", CONSTANTS, re.M)
        expected = [symbol for symbol, _, _ in OUTDOORS]
        first, last = symbols.index("OLD_CITY_TS"), symbols.index("SOUTH_CITY_TS")
        self.assertEqual(expected, ["OVERWORLD", "PLATEAU"] + symbols[first:last+1])
        policy = PALETTES.split("IsTimedOutdoorTileset:", 1)[1].split("GetTimedOutdoorWeather::", 1)[0]
        self.assertEqual(expected, ["OVERWORLD"] + re.findall(r"\bcp (\w+)", policy))
        pointers = re.findall(r"^\s*mbc5_farptr (\w+)",
                              (ROOT / "data/tilesets/bank1_graphics.asm").read_text(), re.M)
        for symbol, _, label in OUTDOORS:
            self.assertEqual(pointers[symbols.index(symbol)], label + "_Bank1_GFX")

    def test_source_tiles_are_not_placed(self):
        # Visible day IDs may be used by new lamps. Night IDs are source-only,
        # even if their Bank 0 counterparts happen to appear in metatiles.
        source = set(range(NIGHT, NIGHT + COUNT))
        for _, stem, _ in OUTDOORS:
            path = ROOT / "gfx/blocksets" / (stem + ".bst")
            used, _ = analyse(path.read_bytes(), path.with_suffix(".attr").read_bytes())
            self.assertFalse(source & used[1], stem + ": night source used in metatile")

    def test_visible_ids_are_not_collision_or_warp_tiles(self):
        visible = set(range(DAY, DAY + COUNT))
        collision = (ROOT / "data/tilesets/collision_tile_ids.asm").read_text()
        warps = (ROOT / "data/tilesets/warp_tile_ids.asm").read_text()
        carpet = (ROOT / "data/tilesets/warp_carpet_tile_ids.asm").read_text()
        doors = (ROOT / "data/tilesets/door_tile_ids.asm").read_text()
        def ids(text):
            return {int(value, 16) for value in re.findall(r"\$([0-9a-fA-F]{2})", text)}
        self.assertFalse(visible & ids(carpet))
        # All town outdoor door tables share one row; plateau/overworld have
        # individual rows. Warp and walkable tables are per tileset.
        for _, _, label in OUTDOORS:
            section = re.search(r"(?m)^" + label + r"_Coll::\s*\n([^\n]+)", collision)[1]
            self.assertFalse(visible & ids(section), label)
            section = re.search(r"(?m)^\." + label + r"WarpTileIDs:\s*\n([^\n]+)", warps)[1]
            self.assertFalse(visible & ids(section), label)
        for label in ("Overworld", "Plateau", "Birdon"):
            section = re.search(r"(?m)^\." + label + r"DoorTileIDs:\s*\n([^\n]+)", doors)[1]
            self.assertFalse(visible & ids(section), label)

    def test_switching_windows(self):
        for window in re.findall(r"begin_extended_wram 2(.*?)end_extended_wram", STREETLIGHTS, re.S):
            self.assertNotRegex(window, r"(?mi)^\s*(?:push|pop|call|farcall|ret|ei)\b")
            self.assertNotRegex(window, r"(?mi)^\s*(?:ld\s+b(?:c)?\s*,|(?:inc|dec|pop)\s+b(?:c)?\b)")
        copy = STREETLIGHTS.split("ld a, 2\n    ldh [rWBK], a", 1)[1]
        window = copy.split("xor a\n    ldh [rWBK], a", 1)[0]
        self.assertNotRegex(window, r"(?mi)^\s*(?:push|pop|call|farcall|ret|ei)\b")
        self.assertIn("ldh a, [rSTAT]\n    and 2\n    jr nz, .copy", window)
        self.assertIn("ldh [rVBK], a\n    pop af\n    ldh [rIE], a", copy)

    def test_hooks(self):
        load = LOADER.split("LoadTilesetBank1Graphics::", 1)[1].split('INCLUDE "engine/overworld/streetlights.asm"', 1)[0]
        self.assertLess(load.index("call FarCopyData9"), load.index("call CacheStreetlightFrames"))
        self.assertLess(load.index("call CacheStreetlightFrames"), load.index("jp RefreshStreetlightGraphics"))
        self.assertIn("farcall RefreshStreetlightGraphics\n\tfarcall ApplyRegionalWeatherPalette", PALETTES)


if __name__ == "__main__":
    unittest.main()
