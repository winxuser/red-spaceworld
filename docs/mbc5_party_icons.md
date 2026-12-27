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

Custom Party Icons A is now allocated to bank $103; the remaining icon
graphics use their existing bank. New icons may be placed in ROMX banks
$001–$1ff, provided each complete icon remains in its bank. The generator
emits the nine-bit format and a table end label for normal build checks.
No save data changes.

## Test

Build normally and check multiple party entries, both animation frames,
party reordering, fallback icons, and the Pokédex evolution page with a mix
of custom and fallback species.

Run `make mbc5-check` to verify the normal ROM and linked icon table.
The separate boot diagnostic was retired after upper-bank graphics became
part of ordinary gameplay.

The shared animation graphics tables also use nine-bit banks; see
[animation graphics](mbc5_animation_graphics.md).
