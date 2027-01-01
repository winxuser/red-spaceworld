#!/usr/bin/env python3
"""Regression checks for the CGB window transfer VBlank guards."""

from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parent.parent
REFRESH = (ROOT / "color/refreshmaps.asm").read_text()
WINDOW = REFRESH.split("RefreshWindow::", 1)[1].split(
    "WindowTransferBgRowsAndColors::", 1)[0]
PREPARE = (ROOT / "color/vblank.asm").read_text().split(
    "RefreshWindowPalettesPreVBlank:", 1)[1].split("GbcVBlankHook::", 1)[0]


class WindowTransferTests(unittest.TestCase):
    def test_late_vblank_cannot_start_tile_copy(self):
        entry = WINDOW.split(".doTransfer", 1)[0]
        self.assertRegex(entry, r"ldh a, \[rLY\]\s+cp LY_VBLANK\s+ret c"
                                r"\s+cp LY_VBLANK \+ 2\s+ret nc")
        self.assertLess(entry.index("cp LY_VBLANK + 2"),
                        entry.index("ldh [rVBK], a"))

    def test_gdma_checks_scanline_again(self):
        dma = WINDOW.split("\n.continue\n", 1)[1].split("\n.completeTransfer\n", 1)[0]
        self.assertRegex(dma, r"ldh a, \[rLY\]\s+cp LY_VBLANK\s+jr c, \.deferTransfer"
                              r"\s+cp LY_VBLANK \+ 7\s+jr nc, \.deferTransfer")
        self.assertLess(dma.index("cp LY_VBLANK + 7"), dma.index("ld c, $51"))
        self.assertLess(dma.index("Start DMA transfer"),
                        dma.index("ld [W2_StaticPaletteMapChanged_vbl], a"))

    def test_deferred_third_stays_pending(self):
        complete = WINDOW.split("\n.completeTransfer\n", 1)[1]
        before = WINDOW.split("\n.completeTransfer\n", 1)[0]
        self.assertNotRegex(before, r"ldh \[hAutoBGTransferPortion\], a")
        self.assertNotRegex(before, r"ld \[W2_UpdatedWindowPortion\], a")
        self.assertRegex(complete, r"xor a\s+ld \[W2_UpdatedWindowPortion\], a"
                                   r"\s+ldh a, \[hAutoBGTransferPortion\]\s+inc a\s+cp 3")
        deferred = complete.split("\n.deferTransfer\n", 1)[1]
        self.assertRegex(deferred, r"xor a\s+ldh \[rVBK\], a\s+ldh \[rWBK\], a\s+ret")
        self.assertRegex(PREPARE, r"ld hl, W2_UpdatedWindowPortion\s+ld a, \[hl\]"
                                  r"\s+and a\s+jp nz, \.palettesDone")


if __name__ == "__main__":
    unittest.main()
