SECTION "Extended WRAM Bank 3", WRAMX[$d000], BANK[3]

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

wExtendedRAMUsedEnd::

; Reserve remaining space for future expansion.
	ds $df00 - @

wExtendedRAMEnd::

ASSERT wExtendedRAMEnd <= $df00

; Reserve the stack's corresponding address range in this bank.
    ds $100
ASSERT wExtendedRAMEnd == $df00
ASSERT @ == $e000
