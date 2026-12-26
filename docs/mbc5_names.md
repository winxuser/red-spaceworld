# Nine-bit shared name lookup

The six NamePointers entries for list IDs 2–7 contain a bank word and
address word. Fixed-width IDs 1 and 8 bypass the table. List IDs remain unchanged. The main name reader selects the bank from the table
instead of from a caller-supplied byte. WRAM original-trainer lists do not
switch ROM banks. Monster and Pokédex names keep their fixed-width readers,
now with a complete bank value; list 8 explicitly uses the Pokédex reader.
The existing caller-bank restoration, name buffer and name list IDs remain.
The legacy wPredefBank scratch byte stays in place; no save/WRAM layout change.
TM/HM description code now restores its five saved naming/machine values in
reverse order rather than restoring each value into a different variable.

Normal test: bag including ordinary items and TM/HM descriptions, shops,
Pokédex names, party names, battle moves and trainer names, evolution and
nickname preservation. No diagnostic build required.
