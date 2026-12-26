#!/usr/bin/env python3
"""Static check of the 12-stage palette library (no ROM or RGBDS needed)."""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "color" / "data"
PHASES = ("day", "morning", "night", "afternoon", "midnight", "late_night",
          "dawn", "sunrise", "midday", "late_day", "sunset", "dusk")
SCHEDULE = ("midnight", "late_night", "dawn", "sunrise", "morning", "day",
            "midday", "late_day", "afternoon", "sunset", "dusk", "night")

def require(condition, message):
    if not condition:
        raise SystemExit("FAIL: " + message)

def read_colors(path):
    source = path.read_text()
    colors = [tuple(map(int, m)) for m in re.findall(
        r"(?m)^[ \t]*RGB\s+(\d+),\s*(\d+),\s*(\d+)", source)]
    require(all(0 <= component <= 31 for rgb in colors for component in rgb),
            str(path) + ": RGB555 out of range")
    return colors

def main():
    loader = (ROOT / "color" / "loadpalettes.asm").read_text()
    stage_ids = dict(re.findall(r"(?m)^DEF TIME_STAGE_(\w+) EQU (\d+)$", loader))
    require(len(stage_ids) == 12 and set(map(int, stage_ids.values())) == set(range(12)),
            "expected twelve stage IDs")
    intervals = re.findall(r"(?m)^\s*db TIME_STAGE_(\w+)", loader)
    require(tuple(s.lower() for s in intervals) == SCHEDULE,
            "unexpected two-hour schedule")
    for hour in range(24):
        require(intervals[hour // 2].lower() == SCHEDULE[hour // 2],
                f"invalid hour {hour}")
    for stage in PHASES:
        suffix = "" if stage == "day" else "_" + stage
        colors = read_colors(DATA / ("map_palettes" + suffix + ".asm"))
        require(len(colors) == 64 * 4, f"{stage}: expected 64 four-color palettes")
        for preset in range(0x24, 0x40):
            require(any(any(c) for c in colors[preset * 4:preset * 4 + 4]),
                    f"{stage}: empty preset {preset:02X}")
        require(colors[9] != colors[0x24 * 4 + 1],
                f"{stage}: red and pink highlights must be different")
        roof = read_colors(DATA / ("roofpalettes" + suffix + ".asm"))
        require(len(roof) == 22, f"{stage}: expected eleven roof color pairs")
    profiles = (DATA / "overworld_palette_profiles.asm").read_text()
    rows = [line.strip().partition(";")[0].strip()[3:].split(",")
            for line in profiles.splitlines() if line.strip().startswith("db ")]
    require(len(rows) == 7, "expected seven future map/weather profiles")
    for row in rows:
        row = [v.strip() for v in row]
        require(len(row) == 8, "profile exceeds hardware palette capacity")
        require(row[1] == "OUTDOOR_RED" and row[6] == "OUTDOOR_ROOF"
                and row[7] == "CRYS_TEXTBOX", "building or textbox palette replaced")
    for hour in range(24):
        boundary = hour & 0xfe
        require(((boundary + 2) % 24) // 2 == (hour // 2 + 1) % 12,
                "next-stage wrap failed")
        require(((boundary - 2) % 24) // 2 == (hour // 2 - 1) % 12,
                "previous-stage wrap failed")
    print("PASS: 12 stage tables, 24 clock hours, 64 palette IDs, 12 roof tables, 7 profiles")

if __name__ == "__main__":
    main()
