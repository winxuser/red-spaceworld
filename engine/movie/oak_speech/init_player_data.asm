InitPlayerData:
InitPlayerData2:

	call Random
	ld [wPlayerID], a

	call Random
	ld [wPlayerID + 1], a

	ld a, PACK_FORMAT_EXTENDED
	ld [wPackSaveFormat], a

	ld hl, wPartyCount
	call InitializeEmptyList
	ld hl, wBoxCount
	call InitializeEmptyList
	ld hl, wNumBagItems
	call InitializeEmptyList
	ld hl, wNumBoxItems
	call InitializeEmptyList

	farcall InitializePackData

DEF START_MONEY EQU $3000
	ld hl, wPlayerMoney + 1
	ld a, HIGH(START_MONEY)
	ld [hld], a
	xor a ; LOW(START_MONEY)
	ld [hli], a
	inc hl
	ld [hl], a

	ld [wMonDataLocation], a

	ld hl, wObtainedBadges
	ld [hli], a
	ASSERT wObtainedBadges + 1 == wUnusedObtainedBadges
	ld [hl], a

	ld hl, wPlayerCoins
	ld [hli], a
	ld [hl], a

	ld hl, wGameProgressFlags
	ld bc, wGameProgressFlagsEnd - wGameProgressFlags
	call FillMemory ; clear all game progress flags

	xor a
	ld [wRTCSeconds], a
	ld [wRTCFrames], a
	ld [wRTCMinutes], a ; Starts at 0 minutes

	ld a, 8
	ld [wRTCHours], a    ; Starts at 8 AM
	ld a, 1              ; Morning stage
	ld [wLastTimeOfDayStage], a

    xor a
    ld [wTimeOfDayPalettesNeedUpdate], a ; Clear palette update flag

    ; Initialise map groups to Nihon.

	ld a, MAPGROUP_NIHON
	ld [wCurMapGroup], a
	ld [wLastMapGroup], a
	ld [wDestinationMapGroup], a
	ld [wLastBlackoutMapGroup], a

    ld a, 1
    ld [wRTCDays], a    ; Starts on Day 1

	jp InitializeToggleableObjectsFlags

InitializeEmptyList:
	xor a ; count
	ld [hli], a
	dec a ; terminator
	ld [hl], a
	ret
