# Nine-bit custom party icon graphics

Custom party icon entries are now five bytes:
* Internal species ID (one byte)
* MBC5 bank number (little-endian word)
* Graphics address (little-endian word)

The terminating species ID remains $ff. Generic fallback icon graphics
use four-byte MBC5 descriptors, without species bytes.

Both custom and fallback lookups return HL = source pointer, D = low
bank byte, E = result code (0 not found, 1 found in lower bank, 3 found
in upper bank). Legacy farcall restores A and BC, so the result is
carried in DE and HL. The party menu uses both four-tile frames and the
Pokédex evolution screen uses the first frame. They share the existing
CopyVideoData9 routine (bank bit 8 is passed in carry).

The current sprite graphics sections remain in their existing banks; this
step doesn't increase the normal ROM's size or change any save data. New
icon graphics may be placed in ROMX banks $001–$1ff, provided each complete
icon remains in its bank. The generator emits the same nine-bit format
when additional custom PNGs are added.

## Test

Build normally and check multiple party entries, both animation frames,
party reordering, fallback icons, and the Pokédex evolution page with a mix
of custom and fallback species.

Then run:

```sh
make mbc5-test
```

The diagnostic ROM uses a test-only NO_MON pointer for a synthetic two-frame
icon stored in bank $1ff. It checks the real table lookup, the missing-entry
case, both VBlank VRAM transfers through the ordinary party icon loader,
and the restoration of the calling bank. As with the existing diagnostic,
a green screen reports success and red reports failure. No game save is
needed. The extra entry is never part of regular gameplay builds.

The six-byte legacy animation tile table (generic icon, fishing, spinner)
still uses its old bank-byte format. That is a separate conversion item.
