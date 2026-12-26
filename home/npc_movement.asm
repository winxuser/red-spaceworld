; not zero if an NPC movement script is running, the player character is
; automatically stepping down from a door, or joypad states are being simulated
IsPlayerCharacterBeingControlledByGame::
	ld a, [wNPCMovementScriptPointerTableNum]
	and a
	ret nz
	ld a, [wMovementFlags]
	bit BIT_EXITING_DOOR, a
	ret nz
	ld a, [wStatusFlags5]
	and 1 << BIT_SCRIPTED_MOVEMENT_STATE
	ret

RunNPCMovementScript::
	ld hl, wMovementFlags
	bit BIT_STANDING_ON_DOOR, [hl]
	res BIT_STANDING_ON_DOOR, [hl]
	jr nz, .playerStepOutFromDoor
	ld a, [wNPCMovementScriptPointerTableNum]
	and a
	ret z
	dec a
	add a
	add a ; four-byte bank word + address word
	ld d, 0
	ld e, a
	ld hl, .NPCMovementScriptPointerTables
	add hl, de
	mbc5_push_bank
	; The pointer table is in ROM0, so its address bytes are still
	; accessible after the switch. Derive the bank from the actual table.
	push bc
	ld a, [hli]
	ld b, [hl]
	inc hl
	call SetRomBank9
	pop bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wNPCMovementScriptFunctionNum]
	call CallFunctionInTable
	mbc5_pop_bank
	ret

.NPCMovementScriptPointerTables
	mbc5_farptr PalletMovementScriptPointerTable
	mbc5_farptr PewterMuseumGuyMovementScriptPointerTable
	mbc5_farptr PewterGymGuyMovementScriptPointerTable
IF DEF(_MBC5_TEST)
	mbc5_farptr MBC5DiagnosticNPCMovementTable
ENDC
.playerStepOutFromDoor
	farjp PlayerStepOutFromDoor

EndNPCMovementScript::
	farjp _EndNPCMovementScript

DebugPressedOrHeldB:: ; dummy except in _DEBUG
; This is used to skip Trainer battles, the
; Safari Game step counter, and some NPC scripts.
IF DEF(_DEBUG)
	ld a, [wStatusFlags6]
	bit BIT_DEBUG_MODE, a
	ret z
	ldh a, [hJoyHeld]
	bit B_PAD_B, a
	ret nz
	ldh a, [hJoyPressed]
	bit B_PAD_B, a
ENDC
	ret
