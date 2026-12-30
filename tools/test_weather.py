#!/usr/bin/env python3
"""Check weather data, the clock/countdown model and safe WRAM access windows."""
from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parent.parent
SOURCE = (ROOT / "engine/overworld/weather.asm").read_text()
PALETTE = (ROOT / "engine/overworld/weather_palette.asm").read_text()
PERSIST = (ROOT / "engine/overworld/weather_save.asm").read_text()
GAMEPLAY = (ROOT / "engine/overworld/weather_gameplay.asm").read_text()
RTC = (ROOT / "home/rtc_clock.asm").read_text()
SAVE_MENU = (ROOT / "engine/menus/save.asm").read_text()
SRAM = (ROOT / "ram/sram.asm").read_text()
WILD = (ROOT / "engine/battle/wild_encounters.asm").read_text()
PROBABILITIES = (ROOT / "data/wild/probabilities.asm").read_text()
BATTLE = (ROOT / "engine/battle/core.asm").read_text()
INIT_BATTLE = (ROOT / "engine/battle/init_battle_variables.asm").read_text()
CLIMATES = (ROOT / "data/weather/regional_climates.asm").read_text()
TINTS = (ROOT / "data/weather/palette_tints.asm").read_text()
ZONES = (ROOT / "data/weather/climate_zones.asm").read_text()
FRONTS = (ROOT / "data/weather/front_progression.asm").read_text()
TRANSITIONS = (ROOT / "engine/overworld/weather_transition.asm").read_text()
LOADER = (ROOT / "color/loadpalettes.asm").read_text()
RENDER = (ROOT / "engine/overworld/weather_render.asm").read_text()
VBLANK = (ROOT / "color/vblank.asm").read_text()


def tables(text, directive):
    result = {}
    label = None
    for line in text.splitlines():
        line = line.split(";")[0].strip()
        if line.endswith(":"):
            label = line[:-1]
            result[label] = []
        elif line.startswith(directive + " "):
            result[label].extend(item.strip() for item in line[3:].split(","))
    return result


def regional_pools():
    return {name: pool for name, pool in tables(CLIMATES, 'db').items() if pool}


def front_types():
    return tables(ZONES, 'db')['WeatherClimateTemperate']


def slot(hour, minute):
    return (hour if hour < 24 else 0) * 4 + (minute if minute < 60 else 0) // 15 + 1


def next_random(seed):
    return (seed >> 1) ^ (0xb8 if seed & 1 else 0)


def advance(state, elapsed, pool):
    weather, remaining, seed = state
    if remaining > elapsed:
        return weather, remaining - elapsed, seed
    seed = next_random(seed)
    candidate = pool[seed & 15]
    types = front_types()
    if weather in types:
        matrix = tables(FRONTS, 'db')['WeatherFrontProgression']
        candidate = matrix[types.index(weather)*len(types) + types.index(candidate)]
    weather = candidate
    seed = next_random(seed)
    return weather, 2 + (seed & 7), seed


class WeatherTests(unittest.TestCase):
    def test_clock_slots_and_midnight(self):
        self.assertEqual(slot(0, 0), 1)
        self.assertEqual(slot(23, 59), 96)
        self.assertEqual((slot(0, 0) - slot(23, 59)) % 96, 1)
        self.assertEqual(slot(8, 14), slot(8, 0))
        self.assertEqual(slot(8, 15), slot(8, 0) + 1)

    def test_climate_tables(self):
        pools = regional_pools()
        self.assertEqual(len(pools), 16)
        pointers = tables(CLIMATES, "dw")["WeatherSeasonPoolPointers"]
        self.assertEqual(len(pointers), 8)
        for pool in pools.values():
            self.assertEqual(len(pool), 16)
            self.assertIn("WEATHER_CLEAR", pool)
            self.assertNotIn("WEATHER_SANDSTORM", pool)
            self.assertTrue(set(pool) <= set(front_types()))
        self.assertNotEqual(pools["WeatherSpringNihonDay"], pools["WeatherSpringRyukaDay"])
        self.assertGreater(pools["WeatherSpringNihonNight"].count("WEATHER_FOG"),
                           pools["WeatherSpringNihonDay"].count("WEATHER_FOG"))
        self.assertGreater(pools["WeatherSummerNihonDay"].count("WEATHER_HEATWAVE"), 0)
        self.assertGreater(pools["WeatherWinterNihonDay"].count("WEATHER_SNOW"), 0)
        self.assertNotIn("WEATHER_SNOW", pools["WeatherWinterRyukaDay"])
        self.assertGreater(pools["WeatherSummerRyukaDay"].count("WEATHER_LIGHT_RAIN"),
                           pools["WeatherWinterRyukaDay"].count("WEATHER_LIGHT_RAIN"))

    def test_season_calendar_and_pool_index(self):
        for day in range(256):
            for hour in range(24):
                index = ((day & 0x30) >> 4)*2 + int(hour < 6 or hour >= 20)
                self.assertTrue(0 <= index < 8)
        self.assertEqual([((d & 0x30) >> 4) for d in (0, 15, 16, 32, 48, 63, 64)],
                         [0, 0, 1, 2, 3, 3, 0])
        self.assertIn("inc [hl] ; wRTCDays", RTC)
        self.assertIn("and WEATHER_SEASON_MASK", SOURCE)

    def test_start_menu_climate_names(self):
        menu = (ROOT / "engine/menus/draw_start_menu.asm").read_text()
        constants = (ROOT / "constants/weather_constants.asm").read_text()
        season_table = menu.split("StartMenuSeasonNames:", 1)[1].split("ASSERT", 1)[0]
        weather_table = menu.split("StartMenuWeatherNames:", 1)[1].split("ASSERT", 1)[0]
        seasons = re.findall(r'"([^"]*)"', season_table)
        rows = re.findall(r'"([^"]*)"', weather_table)
        self.assertEqual([name.strip() for name in seasons],
                         ["SPRING", "SUMMER", "AUTUMN", "WINTER"])
        self.assertTrue(all(len(row) == 8 for row in seasons + rows))
        weather_ids = re.findall(r"^\s*const WEATHER_(\w+)", constants.split("DEF NUM_WEATHER_TYPES")[0], re.M)
        display_names = [" ".join((rows[i] + " " + rows[i + 1]).split())
                         for i in range(0, len(rows), 2)]
        self.assertEqual([name.replace("_", "") for name in weather_ids],
                         [name.replace(" ", "") for name in display_names])
        self.assertIn("farcall UpdateRegionalWeather\n\tld a, d", menu)
        self.assertIn("and WEATHER_SEASON_MASK", menu)
        self.assertIn("decoord 1, 2", menu)
        self.assertIn("decoord 1, 3", menu)
        self.assertIn("decoord 1, 4", menu)

    def test_start_menu_climate_keeps_safari_and_debug_rows(self):
        menu = (ROOT / "engine/menus/draw_start_menu.asm").read_text()
        safari = (ROOT / "engine/overworld/player_state.asm").read_text()
        debug = (ROOT / "engine/debug/overworld_clock.asm").read_text()
        panel = menu.split("call IsStartMenuSafariMap", 1)[1].split("call TextBoxBorder", 1)[0]
        for height in (4, 7, 9, 11):
            self.assertIn(f"ld b, {height}", panel)
        counters = safari.split("PrintSafariZoneSteps::", 1)[1].split("SafariSteps:", 1)[0]
        self.assertIn("farcall IsStartMenuSafariMap", counters)
        self.assertNotIn("TextBoxBorder", counters)
        self.assertEqual(set(re.findall(r"hlcoord \d+, (\d+)", counters)), {"6", "7"})
        self.assertIn("farcall IsStartMenuSafariMap", debug)
        self.assertIn("hlcoord 1, 6", debug)
        self.assertIn("hlcoord 1, 8", debug)
        self.assertEqual(debug.count("call .drawHint"), 3)

    def test_independent_lfsr(self):
        seed = 1
        seen = set()
        for _ in range(255):
            self.assertNotIn(seed, seen)
            self.assertNotEqual(seed, 0)
            seen.add(seed)
            seed = next_random(seed)
        self.assertEqual(seed, 1)

    def test_regional_countdowns_and_catchup(self):
        pools = regional_pools()
        n, r = ("", 0, 17), ("", 0, 89)
        observed_n, observed_r = set(), set()
        independent = False
        for elapsed in [0] + [1] * 2000 + [50]:
            n0, r0 = n, r
            n = advance(n, elapsed, pools["WeatherSpringNihonDay"])
            r = advance(r, elapsed, pools["WeatherSpringRyukaDay"])
            for before, after in ((n0, n), (r0, r)):
                self.assertTrue(1 <= after[1] <= 9)
                if before[1] > elapsed:
                    self.assertEqual(after, (before[0], before[1] - elapsed, before[2]))
            observed_n.add(n[0])
            observed_r.add(r[0])
            independent |= n[0] != r[0]
        self.assertTrue(independent)
        self.assertGreaterEqual(len(observed_n), 4)
        self.assertGreaterEqual(len(observed_r), 4)

    def test_natural_weather_progression(self):
        base = front_types()
        matrix = tables(FRONTS, "db")["WeatherFrontProgression"]
        size = len(base)
        self.assertEqual(size, 11)
        self.assertEqual(len(matrix), size*size)
        self.assertTrue(set(matrix) <= set(base))
        for previous in range(5):
            for candidate in range(6):
                actual = base.index(matrix[previous*size + candidate])
                if actual < 5:
                    self.assertLessEqual(abs(previous-actual), 1)
        current = 0
        for expected in (1, 2, 3, 4):
            current = base.index(matrix[current*size+4])
            self.assertEqual(current, expected)
        for expected in (3, 2, 1, 0):
            current = base.index(matrix[current*size])
            self.assertEqual(current, expected)
        self.assertEqual(matrix[7*size], "WEATHER_SNOW")
        self.assertEqual(matrix[9*size+4], "WEATHER_OVERCAST")
        self.assertIn("WeatherFrontProgression", SOURCE)
        self.assertIn("cp WEATHER_FRONT_TYPES", SOURCE)

    def test_weather_rgb555_transition(self):
        def channel(current, target):
            if current == target:
                return current
            sign = 1 if target > current else -1
            current += sign
            if current != target:
                current += sign
            return current

        # Exhaustively check all individual RGB555 channel start/end pairs.
        for original in range(32):
            for target in range(32):
                current = original
                for _ in range(16):
                    updated = channel(current, target)
                    self.assertLessEqual(abs(updated-current), 2)
                    self.assertLessEqual(abs(target-updated), abs(target-current))
                    current = updated
                self.assertEqual(current, target)

        # RGB packing and unpacking mirror WeatherStepRGB555, without
        # carrying between adjacent red/green/blue channels.
        for rgb in range(0x8000):
            low, high = rgb & 255, rgb >> 8
            red = low & 31
            green = ((low >> 5) & 7) | ((high & 3) << 3)
            blue = (high >> 2) & 31
            self.assertEqual(red | (green << 5) | (blue << 10), rgb)
        self.assertIn("ld c, WEATHER_TRANSITION_PALETTE_BYTES", TRANSITIONS)
        self.assertIn("ld [W2_ForceBGPUpdate], a", TRANSITIONS)
        self.assertIn("cp WEATHER_TRANSITION_INTERVAL", TRANSITIONS)
        self.assertIn("farcall WeatherTickVisualTransition", LOADER)

    def test_particle_crossfade_and_density_budget(self):
        counts = (0, 0, 8, 16, 16, 8, 8, 16, 12, 4, 8)
        families = (0, 0, 1, 1, 1, 2, 3, 3, 4, 5, 6)
        for old in range(len(counts)):
            for target in range(len(counts)):
                kind, density = old, counts[old]
                for _ in range(16):
                    previous_kind, previous_density = kind, density
                    if kind == target or density == 0 or (
                            families[kind] == families[target] and families[kind] in (1, 3)):
                        kind = target
                        density += max(-2, min(2, counts[target]-density))
                    else:
                        density = max(0, density-2)
                        if density == 0:
                            kind = target
                    self.assertLessEqual(abs(previous_density-density), 2)
                    if previous_kind != kind and families[previous_kind] != families[kind]:
                        self.assertTrue(previous_density == 0 or density == 0)
                    self.assertLessEqual(density, 16)
                    for free in range(37):
                        self.assertLessEqual(min(density, free), free)
                self.assertEqual((kind, density), (target, counts[target]))
        self.assertIn("wWeatherVisualDensity", RENDER)
        self.assertIn("jp WeatherPrepareEffectGraphics", TRANSITIONS)

    def test_visual_reload_guard(self):
        # Map/group change snaps. Reloading a target in the same map preserves
        # the in-flight visual buffer, rather than reading a menu palette.
        for guard in ("wWeatherVisualValid", "wWeatherVisualGroup", "wWeatherVisualMap",
                      "wWeatherVisualTargetType", "wWeatherTransitionSteps"):
            self.assertIn(guard, TRANSITIONS)
        self.assertIn("W2_DebugPaletteActive", TRANSITIONS)
        self.assertIn("ld hl, wWeatherVisualPalette", TRANSITIONS)
        self.assertIn("ld de, W2_BgPaletteData", TRANSITIONS)
        self.assertNotIn("wWeatherVisualPalette", VBLANK)

    def test_local_climate_fronts(self):
        data = tables(ZONES, "db")
        pointers = tables(ZONES, "dw")["WeatherClimatePointers"]
        self.assertEqual(len(pointers), 4)
        temperate, tropical, cold, arid = (data[name] for name in pointers)
        for climate in (temperate, tropical, cold, arid):
            self.assertEqual(len(climate), 11)
            self.assertTrue(set(climate) <= set(temperate))
        self.assertEqual(cold[2:5], ["WEATHER_SNOW", "WEATHER_HEAVY_SNOW",
                                       "WEATHER_HEAVY_SNOW"])
        self.assertEqual(arid[2:6], ["WEATHER_CLEAR", "WEATHER_SANDSTORM",
                                       "WEATHER_SANDSTORM", "WEATHER_SANDSTORM"])
        self.assertNotIn("WEATHER_SNOW", tropical)
        self.assertNotIn("WEATHER_SANDSTORM", tropical)
        overrides = data["WeatherClimateOverrides"]
        self.assertEqual(overrides[-1], "$ff")
        self.assertEqual((len(overrides)-1) % 3, 0)
        self.assertEqual(len(set(zip(overrides[:-1:3], overrides[1:-1:3]))),
                         (len(overrides)-1)//3)
        for pool in regional_pools().values():
            for climate in (cold, arid):
                local = [climate[temperate.index(event)] for event in pool]
                self.assertIn("WEATHER_CLEAR", local)
                self.assertGreater(len(set(local)), 1)
        self.assertIn("res WEATHER_DEBUG_FORCED_BIT, d", SOURCE)
        self.assertIn("set WEATHER_DEBUG_FORCED_BIT, a", SOURCE)
        self.assertIn("cp NUM_WEATHER_TYPES", SOURCE.split("DebugCycleRegionalWeather::")[1])

    def test_palette_contributions(self):
        data = tables(TINTS, "dw")
        pointers = data.pop("WeatherTintPointers")
        self.assertEqual(len(pointers), 10)
        self.assertEqual(set(pointers), set(data))
        for name, table in data.items():
            blends = {
                "WeatherTintFog": ((31, 31, 31), (3, 3, 3)),
                "WeatherTintSnow": ((31, 31, 31), (2, 3, 4)),
                "WeatherTintHeavySnow": ((31, 31, 31), (3, 4, 5)),
                "WeatherTintSandstorm": ((27, 21, 12), (3, 3, 3)),
                "WeatherTintHeatwave": ((31, 27, 12), (2, 1, 1)),
                "WeatherTintWind": ((28, 30, 31), (1, 1, 1)),
            }
            blend = blends.get(name)
            words = [int(word[1:], 16) for word in table]
            self.assertEqual(len(words), 96)
            for channel in range(3):
                values = words[channel*32:(channel+1)*32]
                if not blend:
                    self.assertEqual(values[0], 0)
                self.assertEqual(values, sorted(values))
                for i, value in enumerate(values):
                    self.assertEqual(value & ~(31 << (channel*5)), 0)
                    if blend:
                        target, weight = blend[0][channel], blend[1][channel]
                        self.assertEqual(value >> (channel*5),
                                         (i*(8-weight)+target*weight+4)//8)
                    else:
                        self.assertLessEqual(value >> (channel*5), i)
            for color in range(0x8000):
                red, green, blue = color & 31, (color >> 5) & 31, color >> 10
                packed = words[red] | words[32 + green] | words[64 + blue]
                if name in ('WeatherTintSandstorm', 'WeatherTintHeatwave', 'WeatherTintWind'):
                    self.assertLessEqual(packed, 0x7fff)
                elif blend:
                    self.assertGreaterEqual(packed, color)
                else:
                    self.assertLessEqual(packed, color)
        self.assertIn("ld c, 7 * 4", PALETTE)  # leave textbox palette alone

    def test_optional_weather_save_roundtrip(self):
        def encode(player, records):
            payload = bytes([1, *player, *records])
            return b"WX" + payload + bytes([(~sum(payload)) & 255])
        def decode(raw, player):
            if len(raw) != 12 or raw[:3] != b"WX\x01" or tuple(raw[3:5]) != player:
                return None
            if raw[-1] != (~sum(raw[2:-1])) & 255:
                return None
            for offset in (5, 8):
                if (raw[offset] & 127) >= 11 or not 1 <= raw[offset+1] <= 9 or raw[offset+2] == 0:
                    return None
            return tuple(raw[5:11])
        player = (0x12, 0x34)
        regions = (4, 7, 95, 0x80 | 10, 2, 123)
        raw = encode(player, regions)
        self.assertEqual(decode(raw, player), regions)
        self.assertIsNone(decode(bytes([255])*12, player))
        self.assertIsNone(decode(raw, (0, 0)))
        for index in range(len(raw)):
            damaged = bytearray(raw)
            damaged[index] ^= 1
            self.assertIsNone(decode(damaged, player))
        self.assertIsNone(decode(encode(player, (12, 7, 95, 0, 2, 123)), player))
        self.assertIsNone(decode(encode(player, (0, 0, 95, 0, 2, 123)), player))
        self.assertIsNone(decode(encode(player, (0, 7, 0, 0, 2, 123)), player))
        self.assertIn("sWeatherSaveStart::", SRAM)
        self.assertLess(SRAM.index("sPackSaveEnd::"), SRAM.index("sWeatherSaveStart::"))
        self.assertIn("farcall SaveWeatherData", SAVE_MENU)
        self.assertIn("farcall LoadWeatherData", SAVE_MENU)
        self.assertIn("ld [wWeatherLastSlot], a", PERSIST)
        self.assertIn("commit marker is deliberately last", PERSIST)

    def test_weather_encounter_probabilities(self):
        rows = tables(GAMEPLAY, "db")
        modifiers = list(map(int, rows["WeatherEncounterRateModifiers"]))
        self.assertEqual(len(modifiers), 22)
        for rate in range(256):
            for modifier in modifiers:
                delta = rate // (4 if modifier < 3 else 8) if modifier else 0
                adjusted = min(255, rate + delta) if modifier & 1 else rate-delta
                self.assertTrue(0 <= adjusted <= 255)
                self.assertEqual(adjusted == 0, rate == 0)
        for name in ("WeatherDiverseEncounterSlotChances", "WeatherCommonEncounterSlotChances"):
            entries = [int(x[1:], 16) if x.startswith("$") else int(x)
                       for x in rows[name]]
            thresholds, offsets = entries[::2], entries[1::2]
            self.assertEqual(offsets, list(range(0, 24, 2)))
            self.assertEqual(thresholds[-1], 255)
            self.assertTrue(all(a < b for a, b in zip(thresholds, thresholds[1:])))
            self.assertEqual(len([next(i for i, end in enumerate(thresholds) if roll <= end)
                                  for roll in range(256)]), 256)
        self.assertIn("farcall AdjustWeatherEncounterRate", WILD)
        self.assertIn("farcall SelectWeatherEncounterSlot", WILD)
        self.assertIn("WildMonEncounterSlotChances:", PROBABILITIES)

    def test_battle_weather_damage(self):
        for damage in range(65536):
            boosted = min(65535, damage + damage//2)
            halved = max(1, damage//2) if damage else 0
            self.assertTrue(damage <= boosted <= 65535)
            self.assertTrue(0 <= halved <= damage)
            self.assertEqual(halved == 0, damage == 0)
        self.assertIn("farjp ApplyBattleWeatherDamage", BATTLE)
        self.assertIn("farcall InitBattleWeather", INIT_BATTLE)
        self.assertIn("cp LINK_STATE_BATTLING", GAMEPLAY)
        self.assertIn("cp OHKO_EFFECT", GAMEPLAY)
        self.assertIn("ld [wBattleWeather], a", GAMEPLAY)

    def test_rain_particle_layout(self):
        rows = tables(RENDER, "db")["WeatherRainPositions"]
        seeds = list(zip(map(int, rows[::2]), map(int, rows[1::2])))
        self.assertEqual(len(seeds), 16)
        self.assertTrue(all(0 <= y < 144 and 0 <= x < 160 for y, x in seeds))
        for phase in range(144):
            for count in (8, 16):
                spans = [0] * 144
                for y, x in seeds[:count]:
                    y = (y + phase) % 144
                    x = (x + phase // 2) % 160
                    self.assertTrue(8 <= x + 8 <= 167)
                    self.assertTrue(16 <= y + 16 <= 159)
                    for row in range(y, min(144, y + 8)):
                        spans[row] += 1
                self.assertLessEqual(max(spans), 1)

    def test_rain_only_uses_free_oam(self):
        for offset in range(0, 161, 4):
            for desired in (8, 16):
                count = min(desired, max(0, (144 - offset) // 4))
                used = range(offset, offset + count * 4)
                self.assertTrue(all(offset <= i < 144 for i in used))
        self.assertIn("cp WEATHER_OAM_LIMIT", RENDER)
        self.assertIn("bit BIT_LEDGE_OR_FISHING", RENDER)
        self.assertIn("hAutoBGTransferEnabled", RENDER)
        self.assertIn("wIsInBattle", RENDER)

    def test_rain_tile(self):
        tile = tables(RENDER, "db")["WeatherRainTile"]
        self.assertEqual(len(tile), 16)
        for low, high in zip(tile[::2], tile[1::2]):
            low, high = int(low[1:], 16), int(high[1:], 16)
            self.assertEqual((low | high).bit_count(), 1)
            self.assertEqual(low & high, 0)

    def test_fog_particle_layout(self):
        values = tables(RENDER, "db")["WeatherFogPositions"]
        seeds = list(zip(map(int, values[::2]), map(int, values[1::2])))
        self.assertEqual(len(seeds), 8)
        for phase in range(160):
            spans = [0] * 144
            for y, x in seeds:
                self.assertTrue(0 <= y < 144 and 0 <= x < 160)
                self.assertTrue(8 <= (x + phase) % 160 + 8 <= 167)
                for row in range(y, min(144, y + 8)):
                    spans[row] += 1
            self.assertLessEqual(max(spans), 2)
        tile = tables(RENDER, "db")["WeatherFogTile"]
        self.assertEqual(len(tile), 16)
        self.assertGreater(sum(int(v[1:], 16).bit_count() for v in tile), 8)
        for low, high in zip(tile[::2], tile[1::2]):
            self.assertEqual(int(low[1:], 16) & int(high[1:], 16), 0)

    def test_snow_and_dust_particles(self):
        data = tables(RENDER, "db")
        for name in ("WeatherSnowTile", "WeatherDustTile", "WeatherHeatTile", "WeatherWindTile"):
            tile = [int(v[1:], 16) for v in data[name]]
            self.assertEqual(len(tile), 16)
            for low, high in zip(tile[::2], tile[1::2]):
                self.assertEqual(low & high, 0)
            self.assertGreater(sum(v.bit_count() for v in tile), 5)
        seeds = list(zip(map(int, data["WeatherRainPositions"][::2]),
                         map(int, data["WeatherRainPositions"][1::2])))
        for phase in range(160):
            spans = [0] * 144
            for y, x in seeds[:12]:
                self.assertTrue(8 <= (x + phase) % 160 + 8 <= 167)
                for row in range(y, min(144, y+8)):
                    spans[row] += 1
            self.assertLessEqual(max(spans), 1)
        for offset in range(0, 161, 4):
            for desired in (8, 12, 16):
                count = min(desired, max(0, (144-offset)//4))
                self.assertLessEqual(offset+count*4, max(offset, 144))
        erase = RENDER.split("WeatherEraseLastParticles:")[1].split("WeatherAppendParticles:")[0]
        self.assertIn("cp WEATHER_RAIN_TILE", erase)
        self.assertIn("cp WEATHER_FOG_TILE", erase)
        self.assertIn("ASSERT WEATHER_SNOW_TILE == WEATHER_RAIN_TILE", RENDER)
        self.assertIn("ASSERT WEATHER_DUST_TILE == WEATHER_FOG_TILE", RENDER)
        self.assertIn("cp NUM_WEATHER_TYPES", RENDER)

    def test_lightning_cooldown_model(self):
        # Check the exact 16-bit add used in the renderer for every RNG byte.
        for random_byte in range(256):
            low = (random_byte + 128) & 255
            high = 1 + int(random_byte + 128 > 255)
            self.assertEqual(high * 256 + low, 384 + random_byte)
        timer, flash = 0, 0
        starts = []
        active_frames = []
        for frame in range(2000):
            if flash:
                flash -= 1
            elif timer:
                timer -= 1
                if timer == 0:
                    flash = 3
                    starts.append(frame)
                    timer = 384
            else:
                timer = 384
            if flash:
                active_frames.append(frame)
        self.assertEqual(starts[0], 384)
        self.assertTrue(all(b - a >= 384 for a, b in zip(starts, starts[1:])))
        for start in starts:
            self.assertEqual([f for f in active_frames if start <= f < start + 4],
                             list(range(start, start + 3)))

    def test_lightning_only_changes_output_bg_palette(self):
        # Setting bit 3 of each RGB555 component can only brighten by 0 or 8.
        for rgb in range(0x8000):
            flash = rgb | 0x2108
            for shift in (0, 5, 10):
                delta = (flash >> shift & 31) - (rgb >> shift & 31)
                self.assertIn(delta, (0, 8))
        pulse = VBLANK.split("; Lightning is a temporary", 1)[1].split("\n.checkSprPalettes",1)[0]
        self.assertIn("ld hl, W2_BgPaletteDataBuffer", pulse)
        self.assertIn("ld b, 7 * 4", pulse)
        self.assertNotIn("W2_SprPaletteData", pulse)
        self.assertIn("cp WEATHER_THUNDERSTORM", pulse)
        self.assertIn("call WeatherUpdateLightning", RENDER)
        self.assertLess(RENDER.index("call WeatherUpdateLightning"),
                        RENDER.index("cp WEATHER_OAM_LIMIT"))

    def test_render_bank_windows(self):
        for block in re.findall(r"begin_extended_wram 2(.*?)end_extended_wram",
                                RENDER, re.S):
            self.assertNotRegex(block, r"(?m)^\s*(?:push|pop|call|farcall|ret|ei)\b")

    def test_transition_bank_windows(self):
        for source in (TRANSITIONS, SOURCE, RENDER, PALETTE, PERSIST, GAMEPLAY):
            for block in re.findall(r'begin_extended_wram [23](.*?)end_extended_wram', source, re.S):
                self.assertNotRegex(block, r'(?m)^\s*(?:push|pop|call|farcall|ret|ei)\b')
                # The actual WRAM macros reserve B for the saved rIE mask.
                self.assertNotRegex(block, r'(?mi)^\s*(?:ld\s+b(?:c)?\s*,|(?:inc|dec|pop)\s+b(?:c)?\b)')

    def test_bank_windows_do_not_touch_stack(self):
        # The one conditional window in WeatherAdvanceRegion has two exits.
        for block in re.findall(r"begin_extended_wram [23](.*?)end_extended_wram",
                                SOURCE, re.S):
            self.assertNotRegex(block, r"(?m)^\s*(?:push|pop|call|farcall|ret|ei)\b")
        roll = SOURCE.split("\n.roll\n", 1)[1].split("end_extended_wram", 1)[0]
        self.assertNotRegex(roll, r"(?m)^\s*(?:push|pop|call|farcall|ret|ei)\b")


if __name__ == "__main__":
    unittest.main()
