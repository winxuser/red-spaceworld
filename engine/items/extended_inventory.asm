InitializePackData::
	push af
	push bc
	push de
	push hl

	; Temporarily mask all interrupts.
	ldh a, [rIE]
	ld d, a
	xor a
	ldh [rIE], a

	; Select extended WRAM.
	ld a, 3
	ldh [rWBK], a

	; Clear pocket storage and menu state.
	ld hl, wPackDataStart
	ld bc, wExtendedRAMUsedEnd - wPackDataStart

.clearLoop
	ld [hl], 0
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .clearLoop

	; Initialise the empty pocket terminators.
	ld a, $ff
	ld [wPocketItems], a
	ld [wPocketMedicine], a
	ld [wPocketBalls], a
	ld [wPocketTMHM], a
	ld [wPocketBerries], a
	ld [wPocketKeyItems], a

	; Restore WRAM bank 1 before using the stack.
	xor a
	ldh [rWBK], a

	; Restore the original interrupt mask.
	ld a, d
	ldh [rIE], a

	pop hl
	pop de
	pop bc
	pop af
	ret

GetPocketPointer::
	cp NUM_POCKETS
	jr nc, .invalid

	push de

	; Each table entry is three bytes.
	ld e, a
	add a
	add e

	ld e, a
	ld d, 0
	ld hl, PocketPointers
	add hl, de

	; Read the pocket address and capacity.
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld b, [hl]

	ld h, d
	ld l, e

	pop de
	scf
	ret

.invalid
	and a
	ret

ReadExtendedRAMByte::
	push bc

	ldh a, [rIE]
	ld b, a

	xor a
	ldh [rIE], a

	ld a, 3
	ldh [rWBK], a

	ld c, [hl]

	xor a
	ldh [rWBK], a

	ld a, b
	ldh [rIE], a

	ld a, c
	pop bc
	ret

WriteExtendedRAMByte::
	push af
	push bc

	ld c, a

	ldh a, [rIE]
	ld b, a

	xor a
	ldh [rIE], a

	ld a, 3
	ldh [rWBK], a

	ld [hl], c

	xor a
	ldh [rWBK], a

	ld a, b
	ldh [rIE], a

	pop bc
	pop af
	ret

GetItemPocketPointer::
	call GetItemPocket
	ret nc
	jp GetPocketPointer

CanFitItemInPocket::
	push bc
	push de
	push hl

	ld a, [wItemQuantity]
	and a
	jr z, .failure
	cp 100
	jr nc, .failure
	ld d, a

	; Read the number of occupied slots.
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jr nc, .failure

.validCount
	ld c, a

	; B = remaining unused slots.
	ld a, b
	sub c
	ld b, a

	inc hl

.checkStack
	ld a, c
	and a
	jr z, .checkFreeSlots

	call ReadExtendedRAMByte
	ld e, a
	ld a, [wCurItem]
	cp e
	jr nz, .nextStack

	; Check available space in this matching stack.
	inc hl
	call ReadExtendedRAMByte
	dec hl

	cp 100
	jr nc, .failure

	ld e, a
	ld a, 99
	sub e

	; Is this stack sufficient for the remaining quantity?
	cp d
	jr nc, .success

	; Subtract available stack space.
	ld e, a
	ld a, d
	sub e
	ld d, a

.nextStack
	inc hl
	inc hl
	dec c
	jr .checkStack

.checkFreeSlots
	; One free slot can accommodate up to 99 items.
	ld a, b
	and a
	jr z, .failure

.success
	scf
	jr .done

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

AddItemToPocket::
	push bc
	push de
	push hl

	; Identify the correct pocket.
	ld a, [wCurItem]
	call GetItemPocketPointer
	jr nc, .failure

	; Ensure the entire quantity fits before writing.
	call CanFitItemInPocket
	jr nc, .failure

	; Preserve the pocket count address.
	push hl

	ld a, [wItemQuantity]
	ld d, a

	; C = number of occupied slots.
	call ReadExtendedRAMByte
	ld c, a
	inc hl

.checkStack
	ld a, c
	and a
	jr z, .addNewStack

	; Check whether this stack contains our item.
	call ReadExtendedRAMByte
	ld e, a
	ld a, [wCurItem]
	cp e
	jr nz, .nextStack

	; Calculate remaining space in this stack.
	inc hl
	call ReadExtendedRAMByte
	ld e, a
	ld a, 99
	sub e

	; Can this stack hold the remaining quantity?
	cp d
	jr nc, .fillExistingStack

	; Calculate the quantity still to be added.
	ld e, a
	ld a, d
	sub e
	ld d, a

	; Fill the existing stack to 99.
	ld a, 99
	call WriteExtendedRAMByte
	dec hl

.nextStack
	inc hl
	inc hl
	dec c
	jr .checkStack

.fillExistingStack
	call ReadExtendedRAMByte
	add d
	call WriteExtendedRAMByte

	pop hl
	jr .success

.addNewStack
	; HL now points to the inventory terminator.
	ld a, [wCurItem]
	call WriteExtendedRAMByte
	inc hl

	; Store the remaining item quantity.
	ld a, d
	call WriteExtendedRAMByte
	inc hl

	; Write the new terminator.
	ld a, $ff
	call WriteExtendedRAMByte

	; Increment the occupied slot count.
	pop hl
	call ReadExtendedRAMByte
	inc a
	call WriteExtendedRAMByte

.success
	scf
	jr .done

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

RemoveItemFromPocket::
	push bc
	push de
	push hl

	call GetPocketPointer
	jr nc, .failure

	; Validate the occupied slot count.
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jr nc, .failure

.validCount
	ld c, a

	; Validate the selected stack index.
	ld a, [wWhichPokemon]
	cp c
	jr nc, .failure

	; Preserve the pocket count address.
	push hl

	; Calculate the selected quantity address.
	ld a, [wWhichPokemon]
	add a
	add 2
	ld e, a
	ld d, 0
	add hl, de

	; Validate the requested quantity.
	ld a, [wItemQuantity]
	and a
	jr z, .invalidQuantity
	ld d, a

	call ReadExtendedRAMByte
	cp 100
	jr nc, .invalidQuantity
	sub d
	jr c, .invalidQuantity
	jr z, .removeStack

	; Some items remain in this stack.
	call WriteExtendedRAMByte
	pop hl
	jr .success

.removeStack
	; Calculate the number of following stacks.
	ld a, [wWhichPokemon]
	inc a
	ld b, a
	ld a, c
	sub b
	ld b, a

	; Point to the item ID being removed.
	dec hl

	; Two bytes per following stack.
	ld a, b
	add a
	ld b, a

	; Include the list terminator.
	inc b

.shiftLoop
	inc hl
	inc hl
	call ReadExtendedRAMByte
	dec hl
	dec hl
	call WriteExtendedRAMByte
	inc hl
	dec b
	jr nz, .shiftLoop

	; Clear the two unused trailing bytes.
	xor a
	call WriteExtendedRAMByte
	inc hl
	call WriteExtendedRAMByte

	; Decrease the occupied slot count.
	pop hl
	call ReadExtendedRAMByte
	dec a
	call WriteExtendedRAMByte

.success
	scf
	jr .done

.invalidQuantity
	pop hl

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

GetPocketItemQuantity::
	push bc
	push hl
	push af

	call GetItemPocketPointer
	jr nc, .invalid

	; Validate the occupied slot count.
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jr nc, .invalid

.validCount
	ld c, a

	; Restore the requested item ID.
	pop af
	ld b, a

	; Initialise the total quantity.
	ld de, 0
	inc hl

.loop
	ld a, c
	and a
	jr z, .finished

	call ReadExtendedRAMByte
	cp b
	jr nz, .nextStack

	; Add the matching stack's quantity.
	inc hl
	call ReadExtendedRAMByte
	dec hl

	add e
	ld e, a
	jr nc, .nextStack
	inc d

.nextStack
	inc hl
	inc hl
	dec c
	jr .loop

.finished
	ld a, d
	or e
	jr z, .done

	scf
	jr .done

.invalid
	pop af
	ld de, 0
	and a

.done
	pop hl
	pop bc
	ret

CalculatePackChecksum::
	push bc
	push hl

	ld hl, sPackSaveVersion
	ld bc, PACK_DATA_SIZE + 1
	ld de, 0

.loop
	ld a, [hli]
	add e
	ld e, a
	jr nc, .noCarry
	inc d

.noCarry
	dec bc
	ld a, b
	or c
	jr nz, .loop

	pop hl
	pop bc
	ret

SavePackData::
	push af
	push bc
	push de
	push hl

	; Invalidate the signature before writing.
	xor a
	ld [sPackSignature], a
	ld [sPackSignature + 1], a

	; Write the save format version.
	ld a, PACK_SAVE_VERSION
	ld [sPackSaveVersion], a

	; Copy the inventory from WRAM3 to SRAM.
	ld hl, wPackDataStart
	ld de, sPackData
	ld bc, PACK_DATA_SIZE

.copyLoop
	call ReadExtendedRAMByte
	ld [de], a
	inc hl
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .copyLoop

	; Calculate and store the checksum.
	call CalculatePackChecksum
	ld a, e
	ld [sPackCheckSum], a
	ld a, d
	ld [sPackCheckSum + 1], a

	; Write the signature only after completion.
	ld a, PACK_SAVE_MAGIC_1
	ld [sPackSignature], a
	ld a, PACK_SAVE_MAGIC_2
	ld [sPackSignature + 1], a

	pop hl
	pop de
	pop bc
	pop af
	ret

ValidatePackSave::
	push de

	; Check the save signature.
	ld a, [sPackSignature]
	cp PACK_SAVE_MAGIC_1
	jr nz, .missingSignature

	ld a, [sPackSignature + 1]
	cp PACK_SAVE_MAGIC_2
	jr nz, .corrupted

	; Check the save format version.
	ld a, [sPackSaveVersion]

	cp PACK_SAVE_VERSION_LEGACY
	jr z, .validVersion

	cp PACK_SAVE_VERSION_EXTENDED
	jr nz, .unsupportedVersion

.validVersion
	; Verify the 16-bit checksum.
	call CalculatePackChecksum

	ld a, [sPackCheckSum]
	cp e
	jr nz, .corrupted

	ld a, [sPackCheckSum + 1]
	cp d
	jr nz, .corrupted

	ld a, 1
	jr .done

.missingSignature
	xor a
	jr .done

.corrupted
	ld a, 2
	jr .done

.unsupportedVersion
	ld a, 3

.done
	pop de
	ret

LoadPackData::
	push bc
	push de
	push hl

	call ValidatePackSave
	cp 1
	jr nz, .failure

	; Initialise pocket data and menu positions.
	call InitializePackData

	; Copy the saved inventory into WRAM3.
	ld hl, wPackDataStart
	ld de, sPackData
	ld bc, PACK_DATA_SIZE

.copyLoop
	ld a, [de]
	call WriteExtendedRAMByte
	inc hl
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .copyLoop

	scf
	jr .done

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

LoadPackSave::
	; Determine which inventory is authoritative.
	ld a, [wPackSaveFormat]

	cp PACK_FORMAT_LEGACY
	jr z, .legacyFormat

	cp PACK_FORMAT_EXTENDED
	jr nz, .failure

	; Extended inventory saves must have
	; a valid signature and checksum.
	call ValidatePackSave
	cp 1
	jr nz, .failure

	ld a, [sPackSaveVersion]
	cp PACK_SAVE_VERSION_EXTENDED
	jr nz, .failure

	call LoadPackData
	jr nc, .failure

	and a
	ret

.legacyFormat
	call ValidatePackSave
	and a
	jr z, .legacySave

	cp 1
	jr nz, .failure

	ld a, [sPackSaveVersion]
	cp PACK_SAVE_VERSION_LEGACY
	jr nz, .failure

	call LoadPackData
	jr nc, .failure

	and a
	ret

.legacySave
	call InitializePackData
	and a
	ret

.failure
	scf
	ret

MigrateLegacyBag::
	push bc
	push de
	push hl

	; Preserve inventory working variables.
	ld a, [wCurItem]
	push af
	ld a, [wItemQuantity]
	push af

	; Validate the original Bag count.
	ld a, [wNumBagItems]
	cp BAG_ITEM_CAPACITY + 1
	jr nc, .failure

	; Validate the original list terminator.
	add a
	ld e, a
	ld d, 0
	ld hl, wBagItems
	add hl, de
	ld a, [hl]
	cp $ff
	jr nz, .failure

	; Initialise the extended PACK.
	call InitializePackData

	ld a, [wNumBagItems]
	ld b, a
	ld hl, wBagItems

.loop
	ld a, b
	and a
	jr z, .success

	; Read the original item ID.
	ld a, [hli]
	ld [wCurItem], a

	; Read the original quantity.
	ld a, [hli]
	and a
	jr z, .migrationFailed
	cp 100
	jr nc, .migrationFailed
	ld [wItemQuantity], a

	; Insert into the appropriate pocket.
	call AddItemToPocket
	jr nc, .migrationFailed

	dec b
	jr .loop

.success
	pop af
	ld [wItemQuantity], a
	pop af
	ld [wCurItem], a

	scf
	jr .done

.migrationFailed
	; Discard partially migrated inventory.
	call InitializePackData

.failure
	pop af
	ld [wItemQuantity], a
	pop af
	ld [wCurItem], a

	and a

.done
	pop hl
	pop de
	pop bc
	ret

LoadCurrentPackPocket::
	ld hl, wPackCurrentPocket
	call ReadExtendedRAMByte

	; Validate the current pocket.
	cp NUM_POCKETS
	jr c, .validPocket

	; Default to the Items pocket.
	xor a
	call WriteExtendedRAMByte

.validPocket
	call GetPocketPointer
	ret nc

	; Store the selected pocket's list pointer.
	ld a, l
	ld [wListPointer], a
	ld a, h
	ld [wListPointer + 1], a

	; Read the number of occupied stacks.
	call ReadExtendedRAMByte
	ld [wListCount], a

	ret

NextPackPocket::
	call SavePackPocketPosition
	ld hl, wPackCurrentPocket
	call ReadExtendedRAMByte
	inc a
	cp NUM_POCKETS
	jr c, SwitchPackPocket
	xor a
	jr SwitchPackPocket


PreviousPackPocket::
	call SavePackPocketPosition
	ld hl, wPackCurrentPocket
	call ReadExtendedRAMByte
	and a
	jr z, .wrap

	dec a
	jr SwitchPackPocket

.wrap
	ld a, NUM_POCKETS - 1

SwitchPackPocket::
	ld hl, wPackCurrentPocket
	call WriteExtendedRAMByte

	call LoadCurrentPackPocket
	call RestorePackPocketPosition

	xor a
	ld [wMenuItemToSwap], a

	; Recalculate the maximum cursor position.
	ld a, [wListCount]
	cp 2
	jr c, .setMax
	ld a, 2

.setMax
	ld [wMaxMenuItem], a
	ret

SavePackPocketPosition::
	push bc
	push de
	push hl

	ld hl, wPackCurrentPocket
	call ReadExtendedRAMByte
	cp NUM_POCKETS
	jr nc, .done

	ld e, a
	ld d, 0

	; Save cursor position.
	ld hl, wPackPocketCursorPositions
	add hl, de
	ld a, [wCurrentMenuItem]
	call WriteExtendedRAMByte

	; Save scroll offset.
	ld hl, wPackPocketScrollOffsets
	add hl, de
	ld a, [wListScrollOffset]
	call WriteExtendedRAMByte

.done
	pop hl
	pop de
	pop bc
	ret

RestorePackPocketPosition::
	push bc
	push de
	push hl

	ld hl, wPackCurrentPocket
	call ReadExtendedRAMByte
	cp NUM_POCKETS
	jr nc, .reset

	ld e, a
	ld d, 0

	; Restore cursor position.
	ld hl, wPackPocketCursorPositions
	add hl, de
	call ReadExtendedRAMByte
	cp 3
	jr nc, .reset
	ld b, a

	; Restore scroll offset.
	ld hl, wPackPocketScrollOffsets
	add hl, de
	call ReadExtendedRAMByte
	ld c, a

	; Validate the combined inventory index.
	add b
	jr c, .reset
	ld hl, wListCount
	cp [hl]
	jr z, .restore
	jr nc, .reset

.restore
	ld a, b
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a

	ld a, c
	ld [wListScrollOffset], a
	jr .done

.reset
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wListScrollOffset], a

.done
	pop hl
	pop de
	pop bc
	ret

SwapPackItemStacks::
	push bc
	push de
	push hl

	; Validate the first selected stack.
	ld a, [wMenuItemToSwap]
	and a
	jr z, .done

	dec a
	ld b, a
	ld a, [wListCount]
	cp b
	jr z, .done
	jr c, .done

	; Calculate the second selected stack.
	ld a, [wCurrentMenuItem]
	ld c, a
	ld a, [wListScrollOffset]
	add c
	ld c, a

	; Validate the second stack.
	ld a, [wListCount]
	cp c
	jr z, .done
	jr c, .done

	; Ignore swapping a stack with itself.
	ld a, b
	cp c
	jr z, .done

	; Load the current pocket pointer.
	ld a, [wListPointer]
	ld l, a
	ld a, [wListPointer + 1]
	ld h, a
	inc hl

	; Calculate the first stack address.
	push hl
	ld a, b
	add a
	ld e, a
	ld d, 0
	add hl, de

	; Preserve the first stack address.
	ld d, h
	ld e, l

	; Calculate the second stack address.
	pop hl
	ld a, c
	add a
	ld c, a
	ld b, 0
	add hl, bc

	; Check whether both stacks contain the same item.
	call ReadExtendedRAMByte
	ld b, a

	push hl
	ld h, d
	ld l, e
	call ReadExtendedRAMByte
	pop hl

	cp b
	jr z, .sameItemType

	; Swap different item IDs.
	call .swapByte

	; Swap the quantities.
	inc hl
	inc de
	call .swapByte
	jr .done

.sameItemType
	call MergePackItemStacks

.done
	pop hl
	pop de
	pop bc
	ret

.swapByte
	; Read the byte from the second stack.
	call ReadExtendedRAMByte
	ld b, a

	; Exchange the two addresses.
	push hl
	ld h, d
	ld l, e

	; Read the byte from the first stack.
	call ReadExtendedRAMByte
	ld c, a

	; Write the second stack's byte into the first.
	ld a, b
	call WriteExtendedRAMByte

	; Write the first stack's byte into the second.
	pop hl
	ld a, c
	call WriteExtendedRAMByte
	ret

MergePackItemStacks::
	push bc
	push de
	push hl

	; Point to both quantity bytes.
	inc de
	inc hl

	; Read the second stack quantity.
	call ReadExtendedRAMByte
	and a
	jp z, .done
	cp 100
	jp nc, .done
	ld b, a

	; Read the first stack quantity.
	push hl
	ld h, d
	ld l, e
	call ReadExtendedRAMByte
	pop hl

	and a
	jp z, .done
	cp 100
	jp nc, .done
	ld c, a

	; Calculate the combined quantity.
	add b
	cp 100
	jr c, .combineStacks

	; Combined quantity exceeds 99.
	; Leave the remainder in the first stack.
	sub 99

	push hl
	ld h, d
	ld l, e
	call WriteExtendedRAMByte
	pop hl

	; Fill the second stack to 99.
	ld a, 99
	call WriteExtendedRAMByte
	jp .done

.combineStacks
	; Preserve the combined quantity.
	ld b, a

	; Preserve existing inventory variables.
	ld a, [wWhichPokemon]
	push af
	ld a, [wItemQuantity]
	push af

	; Remove the entire first stack.
	ld a, [wMenuItemToSwap]
	dec a
	ld [wWhichPokemon], a

	ld a, c
	ld [wItemQuantity], a

	; Read the current pocket.
	push hl
	ld hl, wPackCurrentPocket
	call ReadExtendedRAMByte
	pop hl

	; Remove the first stack.
	call RemoveItemFromPocket
	jr nc, .restoreVariables

	; If the first stack was above the second,
	; the destination has shifted back two bytes.
	ld a, [wCurrentMenuItem]
	ld c, a
	ld a, [wListScrollOffset]
	add c
	ld c, a

	ld a, [wMenuItemToSwap]
	dec a
	cp c
	jr nc, .writeCombinedQuantity

	dec hl
	dec hl

.writeCombinedQuantity
	ld a, b
	call WriteExtendedRAMByte

	; Refresh the current pocket count.
	call LoadCurrentPackPocket

	; Update the maximum cursor position.
	ld a, [wListCount]
	cp 2
	jr c, .setMaxMenuItem
	ld a, 2

.setMaxMenuItem
	ld [wMaxMenuItem], a

	; Reset the cursor and scroll position,
	; matching the original Gen 1 behaviour.
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wListScrollOffset], a

	call SavePackPocketPosition

.restoreVariables
	pop af
	ld [wItemQuantity], a
	pop af
	ld [wWhichPokemon], a

.done
	pop hl
	pop de
	pop bc
	ret

HandlePackItemSwapping::
	; Calculate the selected inventory index.
	ld a, [wCurrentMenuItem]
	ld b, a
	ld a, [wListScrollOffset]
	add b
	ld b, a

	; Prevent selecting CANCEL.
	ld a, [wListCount]
	cp b
	ret z
	ret c

	; Convert to a one-based stack index.
	inc b

	ld a, [wMenuItemToSwap]
	and a
	jr nz, .secondItem

	; Mark the first stack.
	ld a, b
	ld [wMenuItemToSwap], a
	ret

.secondItem
	; Cancel if selecting the same stack again.
	cp b
	jr z, .clearSelection

	call SwapPackItemStacks

.clearSelection
	xor a
	ld [wMenuItemToSwap], a
	ret

AddItemToPack::
	; Verify the increase for all normal inventory additions, including
	; shops and gifts. Roll back if read-back doesn't match the request.
	push bc
	push de
	push hl
	call BackupPackTransferData
	ld a, [wCurItem]
	call GetPocketItemQuantity
	push de
	call AddItemToPocket
	jr nc, .addFailed
	ld a, [wCurItem]
	call GetPocketItemQuantity
	pop bc
	ld a, e
	sub c
	ld e, a
	ld a, d
	sbc b
	jr nz, .rollback
	ld a, [wItemQuantity]
	cp e
	jr nz, .rollback
	scf
	jr .done
.addFailed
	pop bc
.rollback
	call RestorePackTransferData
	and a
.done
	pop hl
	pop de
	pop bc
	ret

GetPackItemQuantity8::
	ld a, e
	call GetPocketItemQuantity
	jr nc, .notFound

	; If the high byte is nonzero,
	; the total exceeds 255.
	ld a, d
	and a
	ret z

	ld e, $ff
	ret

.notFound
	ld e, 0
	ret

ClearPackSelection::
	push hl
	ld hl, wPackSelectionValid
	xor a
	call WriteExtendedRAMByte
	pop hl
	ret

SavePackSelection::
	push bc
	push de
	push hl

	call ClearPackSelection

	; Validate the current pocket.
	ld hl, wPackCurrentPocket
	call ReadExtendedRAMByte
	cp NUM_POCKETS
	jr nc, .failure

	ld hl, wPackSelectedPocket
	call WriteExtendedRAMByte

	; Get the pocket address and capacity.
	call GetPocketPointer
	jr nc, .failure

	; Validate the occupied stack count.
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jr nc, .failure

.validCount
	ld b, a

	; Derive the selected stack from the PACK cursor, not the shared
	; party/item index or item ID (other menu routines reuse them).
	ld a, [wCurrentMenuItem]
	ld c, a
	ld a, [wListScrollOffset]
	add c
	jr c, .failure
	cp b
	jr nc, .failure
	ld c, a

	; Calculate the selected item ID address.
	add a
	inc a
	ld e, a
	ld d, 0
	add hl, de
	call ReadExtendedRAMByte
	and a
	jr z, .failure
	cp $ff
	jr z, .failure
	ld b, a
	inc hl
	call ReadExtendedRAMByte
	and a
	jr z, .failure
	cp 100
	jr nc, .failure

	; Restore the working selection from the actual inventory.
	ld [wMaxItemQuantity], a
	ld a, b
	ld [wCurItem], a
	ld a, c
	ld [wWhichPokemon], a

	; Store the selected stack index.
	ld hl, wPackSelectedStack
	ld a, c
	call WriteExtendedRAMByte

	; Store the selected item ID.
	ld hl, wPackSelectedItem
	ld a, b
	call WriteExtendedRAMByte

	; Mark the selection as valid.
	ld hl, wPackSelectionValid
	ld a, 1
	call WriteExtendedRAMByte

	scf
	jr .done

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

RemoveSelectedPackItem::
	push bc
	push de
	push hl

	; Check whether an active selection exists.
	ld hl, wPackSelectionValid
	call ReadExtendedRAMByte
	cp 1
	jp nz, .failure

	; Read the selected pocket.
	ld hl, wPackSelectedPocket
	call ReadExtendedRAMByte
	cp NUM_POCKETS
	jp nc, .failure
	ld d, a

	call GetPocketPointer
	jp nc, .failure

	; Validate the occupied stack count.
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jp nc, .failure

.validCount
	ld b, a

	; Read the selected stack index.
	push hl
	ld hl, wPackSelectedStack
	call ReadExtendedRAMByte
	pop hl

	cp b
	jp nc, .failure
	ld c, a

	; Calculate the selected item address.
	add a
	inc a
	ld e, a

	push de
	ld d, 0
	add hl, de
	pop de

	; Read the actual item ID.
	call ReadExtendedRAMByte
	ld b, a

	; Confirm it matches the saved item.
	push hl
	ld hl, wPackSelectedItem
	call ReadExtendedRAMByte
	pop hl

	cp b
	jr nz, .failure

	; Preserve the original selection variable.
	ld a, [wWhichPokemon]
	push af

	; Temporarily supply the PACK stack index.
	ld a, c
	ld [wWhichPokemon], a

	; Remove the requested quantity.
	ld a, d
	call RemoveItemFromPocket
	jr nc, .removeFailed

	; Restore the original selection variable.
	pop af
	ld [wWhichPokemon], a

	; Invalidate the consumed selection.
	call ClearPackSelection

	scf
	jr .done

.removeFailed
	pop af
	ld [wWhichPokemon], a

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

IsPackEmpty::
	push bc
	push de
	push hl

	ld c, 0

.loop
	ld a, c
	call GetPocketPointer
	call ReadExtendedRAMByte

	and a
	jr nz, .notEmpty

	inc c
	ld a, c
	cp NUM_POCKETS
	jr c, .loop

	scf
	jr .done

.notEmpty
	and a

.done
	pop hl
	pop de
	pop bc
	ret

ValidatePackTransfer::
	push bc
	push de
	push hl

	ld hl, wPackSelectionValid
	call ReadExtendedRAMByte
	cp 1
	jr nz, .failure

	ld hl, wPackSelectedPocket
	call ReadExtendedRAMByte
	call GetPocketPointer
	jr nc, .failure

	; Validate pocket count.
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jr nc, .failure

.validCount
	ld b, a

	; Validate selected stack index.
	push hl
	ld hl, wPackSelectedStack
	call ReadExtendedRAMByte
	pop hl

	cp b
	jr nc, .failure

	; Calculate item address.
	add a
	inc a
	ld e, a
	ld d, 0
	add hl, de

	; Validate item ID.
	call ReadExtendedRAMByte
	ld b, a

	ld a, [wCurItem]
	cp b
	jr nz, .failure

	push hl
	ld hl, wPackSelectedItem
	call ReadExtendedRAMByte
	pop hl

	cp b
	jr nz, .failure

	; Validate requested quantity.
	inc hl
	call ReadExtendedRAMByte
	and a
	jr z, .failure
	cp 100
	jr nc, .failure
	ld b, a

	ld a, [wItemQuantity]
	and a
	jr z, .failure

	ld c, a
	ld a, b
	cp c
	jr c, .failure

	scf
	jr .done

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

RemovePackItemByID::
	push bc
	push de
	push hl

	; Find the item's pocket.
	ldh a, [hItemToRemoveID]
	call GetItemPocket
	jr nc, .failure

	ld d, a
	call GetPocketPointer
	jr nc, .failure

	; Validate the occupied stack count.
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jr nc, .failure

.validCount
	and a
	jr z, .failure

	ld b, a
	ld c, 0

	; Point to the first item ID.
	inc hl

.loop
	call ReadExtendedRAMByte
	ld e, a
	ldh a, [hItemToRemoveID]
	cp e
	jr z, .foundItem

	inc hl
	inc hl
	inc c
	dec b
	jr nz, .loop
	jr .failure

.foundItem
	; Preserve the existing inventory variables.
	ld a, [wWhichPokemon]
	push af
	ld a, [wItemQuantity]
	push af

	; Supply the stack index and removal quantity.
	ld a, c
	ld [wWhichPokemon], a

	ld a, 1
	ld [wItemQuantity], a

	; Remove one item from the matching pocket.
	ld a, d
	call RemoveItemFromPocket

	; Preserve the removal result.
	ld b, 0
	jr nc, .restoreVariables
	inc b

.restoreVariables
	pop af
	ld [wItemQuantity], a
	pop af
	ld [wWhichPokemon], a

	ld a, b
	and a
	jr z, .failure

	scf
	jr .done

.failure
	and a

.done
	pop hl
	pop de
	pop bc
	ret

BackupPCInventory::
	push af
	push bc
	push de
	push hl

	ld de, wNumBoxItems
	ld hl, wPCInventoryBackup
	ld b, PC_ITEM_CAPACITY * 2 + 2

.loop
	ld a, [de]
	call WriteExtendedRAMByte
	inc de
	inc hl
	dec b
	jr nz, .loop

	pop hl
	pop de
	pop bc
	pop af
	ret

RestorePCInventory::
	push af
	push bc
	push de
	push hl

	ld hl, wPCInventoryBackup
	ld de, wNumBoxItems
	ld b, PC_ITEM_CAPACITY * 2 + 2

.loop
	call ReadExtendedRAMByte
	ld [de], a
	inc hl
	inc de
	dec b
	jr nz, .loop

	pop hl
	pop de
	pop bc
	pop af
	ret

; Restore the chosen item from the saved PACK context after a submenu,
; graphics reload, or party operation has reused the legacy variables.
; Carry = valid selection. Does not change wItemQuantity.
RestoreSelectedPackItem::
	push bc
	push de
	push hl
	ld hl, wPackSelectionValid
	call ReadExtendedRAMByte
	cp 1
	jr nz, .failure

	ld hl, wPackSelectedPocket
	call ReadExtendedRAMByte
	call GetPocketPointer
	jr nc, .failure
	call ReadExtendedRAMByte
	cp b
	jr z, .validCount
	jr nc, .failure
.validCount
	ld b, a
	push hl
	ld hl, wPackSelectedStack
	call ReadExtendedRAMByte
	pop hl
	cp b
	jr nc, .failure
	ld c, a
	add a
	inc a
	ld e, a
	ld d, 0
	add hl, de

	call ReadExtendedRAMByte
	and a
	jr z, .failure
	cp $ff
	jr z, .failure
	ld b, a
	push hl
	ld hl, wPackSelectedItem
	call ReadExtendedRAMByte
	pop hl
	cp b
	jr nz, .failure
	inc hl
	call ReadExtendedRAMByte
	and a
	jr z, .failure
	cp 100
	jr nc, .failure
	ld [wMaxItemQuantity], a
	ld a, b
	ld [wCurItem], a
	ld [wNamedObjectIndex], a
	ld a, c
	ld [wWhichPokemon], a
	scf
	jr .done
.failure
	and a
.done
	pop hl
	pop de
	pop bc
	ret

; Read and validate the selected PC stack, not stale menu item data.
; Carry = valid stack. Restore item ID and maximum quantity.
ReadSelectedPCItem::
	push bc
	push de
	push hl
	ld a, [wNumBoxItems]
	and a
	jr z, .failure
	cp PC_ITEM_CAPACITY + 1
	jr nc, .failure
	ld b, a
	ld a, [wWhichPokemon]
	cp b
	jr nc, .failure
	add a
	inc a
	ld l, a
	ld h, 0
	ld de, wNumBoxItems
	add hl, de
	ld a, [hli]
	and a
	jr z, .failure
	cp $ff
	jr z, .failure
	ld b, a
	ld a, [hl]
	and a
	jr z, .failure
	cp 100
	jr nc, .failure
	ld [wMaxItemQuantity], a
	ld a, b
	ld [wCurItem], a
	ld [wNamedObjectIndex], a
	scf
	jr .done
.failure
	and a
.done
	pop hl
	pop de
	pop bc
	ret

; Transfer the selected PC quantity to the PACK as one operation.
; The source is validated first and is only removed after insertion.
; Carry = transferred. On failure neither inventory is modified.
WithdrawPCItemToPack::
	push bc
	push de
	push hl
	call ReadSelectedPCItem
	jr nc, .failure
	ld a, [wItemQuantity]
	and a
	jr z, .failure
	ld b, a
	ld a, [wMaxItemQuantity]
	cp b
	jr c, .failure
	; Public insertion verifies the quantity and rolls back on failure.
	call AddItemToPack
	jr nc, .failure

	ld hl, wNumBoxItems
	call RemoveItemFromInventory

	; Show the receiving pocket when the PACK is next opened.
	ld a, [wCurItem]
	call GetItemPocket
	jr nc, .success
	ld hl, wPackCurrentPocket
	call WriteExtendedRAMByte
.success
	scf
	jr .done
.failure
	and a
.done
	pop hl
	pop de
	pop bc
	ret

; These buffers both reside in WRAM3. Do not use the stack while WRAM3
; is selected. The backup is temporary and is not part of PACK saves.
BackupPackTransferData:
	push af
	push bc
	push de
	push hl
	ld hl, wPackDataStart
	ld de, wPackTransferBackup
	jr CopyPackTransferData

RestorePackTransferData:
	push af
	push bc
	push de
	push hl
	ld hl, wPackTransferBackup
	ld de, wPackDataStart

CopyPackTransferData:
	ld bc, PACK_DATA_SIZE
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ld a, 3
	ldh [rWBK], a
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .loop
	xor a
	ldh [rWBK], a
	pop af
	ldh [rIE], a
	pop hl
	pop de
	pop bc
	pop af
	ret

INCLUDE "data/items/pocket_pointers.asm"
