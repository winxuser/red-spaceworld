# Nine-bit animation graphics

The shared animation descriptors are now seven bytes: bank word, source
address word, tile count byte, destination address word. Generic icons
(28 records), fishing (4 per player), and spinner arrows (8 per tileset)
use this format. The VBlank loader passes bit 8 through carry; the LCD-off
loader uses the same bank/address prefix with FarCopyData9. Fly and fishing
sprite transfers also pass bit 8 explicitly. No normal assets were relocated,
no destinations changed, and no save data or ROM0 routines were changed.

Run `make mbc5-test` and boot the diagnostic ROM. It now additionally checks
actual VRAM bytes from bank $1ff using the shared VBlank and LCD-off loaders,
including consecutive records and distinct tile offsets. Green means pass.

Normal gameplay checks: original icon/naming screen, fishing with each
player gender, Fly departure and arrival, and spinner tiles in both tilesets.
