# Nine-bit predef dispatch

Predef IDs and table order are unchanged. The 98 three-byte records
encode bank bits 0–7 in the first byte and bit 8 in bit 15 of the address
word. ROM0 and ROMX addresses are below $8000, so that bit is available.
The lookup strips the marker and returns the complete bank to SetRomBank9.
Explicit bank overrides keep their original values. The legacy wPredefBank
byte remains unchanged for name-list callers; no WRAM or save format change.
The ROM0 dispatcher preserves BC and is one byte smaller than before.

Build Red, Blue and Debug normally. Check party/status and Pokédex screens,
item use, healing, battles, map warps, and saving/loading. No new diagnostic
ROM is required. No target routines were relocated by this change.
