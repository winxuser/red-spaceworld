#!/usr/bin/env python3
"""Regression tests using representative RGBDS map/symbol files."""

import contextlib
import io
from pathlib import Path
import tempfile
import unittest

from check_wram import free_ranges, report


class TestWRAMAudit(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.rom = Path(self.temp.name) / "test.gbc"
        self.map_lines = [
            'WRAM0 bank #0:',
            '  SECTION: $c000-$c0ff ($0100 bytes) ["Fixed"]',
            'WRAMX bank #1:',
            '  SECTION: $d000-$deef ($0ef0 bytes) ["Data"]',
            '  SECTION: $df01-$dfff ($00ff bytes) ["Stack"]',
        ]
        self.symbols = {"wStack": (1, 0xdfff)}
        for bank, used_end in [(2, 0xddd5), (3, 0xd408), (4, 0xd374),
                               (5, 0xd000), (6, 0xd000), (7, 0xd000)]:
            self.map_lines.extend([
                f'WRAMX bank #{bank}:',
                '  SECTION: $d000-$dfff ($1000 bytes) ["Reserved"]',
            ])
            for suffix, address in [("Start", 0xd000), ("UsedEnd", used_end),
                                    ("End", 0xdf00)]:
                self.symbols[f"wWRAMBank{bank}{suffix}"] = (bank, address)
        self.symbols.update({
            "wColorRAMStart": (2, 0xd000),
            "wColorRAMUsedEnd": (2, 0xdcd1),
            "wWaterAnimationFrames": (2, 0xdcd1),
            "wWaterAnimationFramesEnd": (2, 0xdd11),
            "wWaterAnimationPhase": (2, 0xdd11),
            "wWaterAnimationValid": (2, 0xdd12),
            "wWeatherRenderStart": (2, 0xdd13),
            "wWeatherRenderType": (2, 0xdd13),
            "wWeatherRainPhase": (2, 0xdd14),
            "wWeatherRainActive": (2, 0xdd15),
            "wWeatherParticlesActive": (2, 0xdd15),
            "wWeatherFogPhase": (2, 0xdd16),
            "wWeatherFogSubframe": (2, 0xdd17),
            "wWeatherLightningTimer": (2, 0xdd18),
            "wWeatherLightningFlash": (2, 0xdd1a),
            "wWeatherRenderEnd": (2, 0xdd1b),
            "wWeatherTransitionStart": (2, 0xdd1b),
            "wWeatherVisualPalette": (2, 0xdd23),
            "wWeatherVisualPaletteEnd": (2, 0xdd5b),
            "wWeatherTargetPalette": (2, 0xdd5b),
            "wWeatherTargetPaletteEnd": (2, 0xdd93),
            "wWeatherTransitionEnd": (2, 0xdd93),
            "wBattleWeather": (2, 0xdd93),
            "wStreetlightCacheKey": (2, 0xdd94),
            "wStreetlightDayFrame": (2, 0xdd95),
            "wStreetlightNightFrame": (2, 0xddb5),
            "wStreetlightFramesEnd": (2, 0xddd5),
            "wPackDataStart": (3, 0xd000),
            "wPackDataEnd": (3, 0xd100),
            "wPackRAMEnd": (3, 0xd400),
            "wWeatherStateStart": (3, 0xd400),
            "wWeatherLastSlot": (3, 0xd400),
            "wWeatherApplied": (3, 0xd401),
            "wWeatherNihon": (3, 0xd402),
            "wWeatherRyuka": (3, 0xd405),
            "wWeatherStateEnd": (3, 0xd408),
            "wAttributeRAMStart": (4, 0xd000),
            "wAttributeRAMUsedEnd": (4, 0xd374),
            "wSurroundingAttributes": (4, 0xd000),
            "wSurroundingAttributesEnd": (4, 0xd1e0),
            "wOverworldAttributes": (4, 0xd1e0),
            "wOverworldAttributesEnd": (4, 0xd348),
            "wRedrawRowOrColumnSrcAttributes": (4, 0xd348),
            "wRedrawRowOrColumnSrcAttributesEnd": (4, 0xd370),
            "wTilesetAttributeBank": (4, 0xd370),
            "wTilesetAttributePointer": (4, 0xd372),
        })

    def run_report(self, require_empty_upper=True):
        self.rom.with_suffix(".map").write_text("\n".join(self.map_lines))
        self.rom.with_suffix(".sym").write_text("\n".join(
            f"{bank:02x}:{addr:04x} {name}" for name, (bank, addr) in self.symbols.items()))
        with contextlib.redirect_stdout(io.StringIO()) as captured:
            report(self.rom, require_empty_upper)
        return captured.getvalue()

    def test_free_ranges(self):
        self.assertEqual(free_ranges([(0xc100, 0x100, "A"),
                                     (0xc400, 0x100, "B")], 0xc000, 0xc600),
                         [(0xc000, 0xc100), (0xc200, 0xc400), (0xc500, 0xc600)])

    def test_valid(self):
        output = self.run_report()
        self.assertIn("WRAM1: $DEF0-$DF00; largest block 17 B", output)
        self.assertIn("WRAM2: $DDD5-$DEFF; largest block 299 B", output)
        self.assertIn("Upper expansion banks 5-7: 11520 B available", output)
        self.assertIn("PASS", output)

    def test_bank1_filled_to_stack(self):
        self.map_lines[3] = '  SECTION: $d000-$df00 ($0f01 bytes) ["Data"]'
        self.assertIn("WRAM1: none; largest block 0 B", self.run_report())

    def test_guard_collision(self):
        self.map_lines.insert(5, '  SECTION: $df01 ($0001 byte) ["Bad"]')
        with self.assertRaisesRegex(ValueError, "overlapping"):
            self.run_report()

    def test_misplaced_stack(self):
        self.map_lines[4] = '  SECTION: $df00-$dfff ($0100 bytes) ["Stack"]'
        with self.assertRaisesRegex(ValueError, "misplaced stack"):
            self.run_report()

    def test_upper_policy(self):
        self.symbols["wWRAMBank5UsedEnd"] = (5, 0xd001)
        with self.assertRaisesRegex(ValueError, "upper bank"):
            self.run_report()
        self.assertIn("11519 B available", self.run_report(False))

    def test_bad_pack_boundary(self):
        self.symbols["wPackRAMEnd"] = (3, 0xd409)
        with self.assertRaisesRegex(ValueError, "PACK"):
            self.run_report()

    def test_weather_pack_overlap(self):
        self.symbols["wPackRAMEnd"] = (3, 0xd401)
        with self.assertRaisesRegex(ValueError, "weather allocation or PACK overlap"):
            self.run_report()

    def test_bad_weather_renderer_boundary(self):
        self.symbols['wWeatherRenderEnd'] = (2, 0xdd1c)
        with self.assertRaisesRegex(ValueError, 'weather renderer allocation'):
            self.run_report()

    def test_bad_weather_transition_boundary(self):
        self.symbols['wWeatherTargetPalette'] = (2, 0xdd5a)
        with self.assertRaisesRegex(ValueError, 'weather transition allocation'):
            self.run_report()

    def test_bad_streetlight_boundary(self):
        self.symbols["wStreetlightNightFrame"] = (2, 0xddb4)
        with self.assertRaisesRegex(ValueError, "streetlight frame cache"):
            self.run_report()

    def test_bad_water_boundary(self):
        self.symbols["wWaterAnimationFramesEnd"] = (2, 0xde00)
        with self.assertRaisesRegex(ValueError, "colour/water"):
            self.run_report()

    def test_bad_attribute_buffer(self):
        self.symbols["wOverworldAttributesEnd"] = (4, 0xd347)
        with self.assertRaisesRegex(ValueError, "attribute buffer"):
            self.run_report()

    def test_bad_stack(self):
        self.symbols["wStack"] = (1, 0xdffe)
        with self.assertRaisesRegex(ValueError, "stack top"):
            self.run_report()


if __name__ == "__main__":
    unittest.main()
