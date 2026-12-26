MACRO name_rom_pointer
	ASSERT BANK(\1) < $200, "Name table exceeds MBC5 bank range"
	dw BANK(\1), \1
ENDM

NamePointers::
; Four-byte entries cover list IDs 2–7. Fixed-width lists 1 and 8
; have their own readers. Bank word, address word; RAM needs no switch.
	name_rom_pointer MoveNames
	name_rom_pointer UnusedBadgeNames
	name_rom_pointer ItemNames
	dw 0, wPartyMonOT
	dw 0, wEnemyMonOT
	name_rom_pointer TrainerNames
	ASSERT @ - NamePointers == 6 * 4

GetName::
; arguments:
; [wNameListIndex] = which name
; [wNameListType] = which list
; ROM bank is derived from NamePointers; wPredefBank is legacy scratch.
;
; returns pointer to name in de
	ld a, [wNameListIndex]
	ld [wNamedObjectIndex], a

	; TM names are separate from item names.
	push bc
	ld b, a
	ld a, [wNameListType]
	cp ITEM_NAME
	ld a, b
	pop bc
	jr nz, .notMachine
	cp HM01
	jp nc, GetMachineName
.notMachine
	mbc5_push_bank
	push hl
	push bc
	push de
	ld a, [wNameListType]
	dec a
	jr z, .monsterName
	cp 7 ; list 8: fixed-width Pokédex names
	jr nz, .otherEntries
	call GetPokedexMonName
	ld hl, POKEDEX_NAME_LENGTH
	jr .fixedLength
.monsterName
	call GetMonName
	ld hl, NAME_LENGTH
.fixedLength
	add hl, de
	ld e, l
	ld d, h
	jr .gotPtr
.otherEntries
	; A = list ID - 1. First table entry is list ID 2.
	dec a
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, NamePointers
	add hl, de
	ld a, [hli]
	ld b, [hl]
	inc hl
	ld e, [hl]
	inc hl
	ld d, [hl]
	; RAM entries do not require a ROM bank switch.
	bit 7, d
	jr nz, .gotNamePointer
	ld [wPredefBank], a ; preserve legacy low-byte scratch value
	call SetRomBank9
.gotNamePointer
	ld h, d
	ld l, e
	ld a, [wNameListIndex]
	ld b, a ; wanted entry
	ld c, 0 ; entry counter
.nextName
	ld d, h
	ld e, l
.nextChar
	ld a, [hli]
	cp '@'
	jr nz, .nextChar
	inc c
	ld a, b
	cp c
	jr nz, .nextName
	ld h, d
	ld l, e
	ld de, wNameBuffer
	ld bc, NAME_BUFFER_LENGTH
	rst _CopyData
.gotPtr
	ld a, e
	ld [wUnusedNamePointer], a
	ld a, d
	ld [wUnusedNamePointer + 1], a
	pop de
	pop bc
	pop hl
	mbc5_pop_bank
	ret
