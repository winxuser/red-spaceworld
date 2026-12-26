# Nine-bit hidden-event dispatch

The 212 assembled event records and 79 map-list entries retain their
original order, six-byte record size, coordinates, arguments and terminators.
The handler's bank low byte and address word are stored as before, except
address bit 15 carries bank bit 8. The lookup masks that bit out and returns
the full bank to the ROM0 dispatcher. The handler sees the original matched
Y/X in B/C, and the same low bank value in A. No WRAM/save fields are changed.
The map pointer table and hidden-item/coin flag indices are unchanged.
The lookup itself stays in its existing low bank; individual handlers may
now be placed in upper banks after auditing their own dependencies.

Normal-build checks: bedroom PC, radio and console; Pokémon Center PC;
school books, gym statues, a hidden item (including repeat interaction),
slot machines and gym switches. Check A on a tile with no interaction as well.
No diagnostic ROM changes.
