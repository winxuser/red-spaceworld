SECTION "Extended WRAM Bank 3", WRAMX[EXT_WRAM_START], BANK[3]

wWRAMBank3Start::
wExtendedRAMStart::

; Permanent PACK inventory data.
wPackDataStart::

wNumPocketItems:: db
wPocketItems:: ds ITEMS_POCKET_CAPACITY * 2 + 1

wNumPocketMedicine:: db
wPocketMedicine:: ds MEDICINE_POCKET_CAPACITY * 2 + 1

wNumPocketBalls:: db
wPocketBalls:: ds BALLS_POCKET_CAPACITY * 2 + 1

wNumPocketTMHM:: db
wPocketTMHM:: ds TM_HM_POCKET_CAPACITY * 2 + 1

wNumPocketBerries:: db
wPocketBerries:: ds BERRIES_POCKET_CAPACITY * 2 + 1

wNumPocketKeyItems:: db
wPocketKeyItems:: ds KEY_ITEMS_POCKET_CAPACITY * 2 + 1

wPackDataEnd::

ASSERT wPackDataEnd - wPackDataStart == PACK_DATA_SIZE

; Temporary PACK menu state.
wPackCurrentPocket:: db
wPackPocketCursorPositions:: ds NUM_POCKETS
wPackPocketScrollOffsets:: ds NUM_POCKETS

; Selected PACK item context.
wPackSelectedPocket:: db
wPackSelectedStack:: db
wPackSelectedItem:: db
wPackSelectionValid:: db

; Temporary PC inventory transaction backup.
wPCInventoryBackup::
	ds PC_ITEM_CAPACITY * 2 + 2
wPCInventoryBackupEnd::

; Temporary PACK transaction snapshot, not included in SRAM data.
wPackTransferBackup:: ds PACK_DATA_SIZE

; PACK initialization must not clear unrelated future bank-3 allocations.
wPackRAMEnd::

; Weather is transient and independent of PACK reset/save operations.
wWeatherStateStart::
wWeatherLastSlot:: db ; 1-96, zero until initialized
wWeatherApplied:: db  ; target weather selected for the current outdoor palette
wWeatherNihon::
wWeatherNihonType:: db
wWeatherNihonRemaining:: db
wWeatherNihonSeed:: db
wWeatherRyuka::
wWeatherRyukaType:: db
wWeatherRyukaRemaining:: db
wWeatherRyukaSeed:: db
wWeatherStateEnd::
ASSERT wWeatherRyuka - wWeatherNihon == WEATHER_REGION_SIZE
ASSERT wWeatherStateEnd - wWeatherRyuka == WEATHER_REGION_SIZE
ASSERT wWeatherStateEnd - wWeatherStateStart == 2 + NUM_MAP_GROUPS * WEATHER_REGION_SIZE

; Allocate additional bank-3 game state here, outside the PACK reset range.
wWRAMBank3UsedEnd::
wExtendedRAMUsedEnd::

ASSERT wPackDataStart == wWRAMBank3Start
ASSERT wPackRAMEnd <= wWRAMBank3UsedEnd

; Reserve remaining space for future expansion.
	ds EXT_WRAM_END - @

wWRAMBank3End::
wExtendedRAMEnd::

ASSERT wExtendedRAMEnd <= EXT_WRAM_END

; Reserve the stack's corresponding address range in this bank.
    ds EXT_WRAM_STACK_GUARD_SIZE
ASSERT wExtendedRAMEnd == EXT_WRAM_END
ASSERT @ == EXT_WRAM_END + EXT_WRAM_STACK_GUARD_SIZE
