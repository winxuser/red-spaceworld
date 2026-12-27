SECTION "Extended WRAM Bank 7", WRAMX[EXT_WRAM_START], BANK[7]

wWRAMBank7Start::

; Leave empty while the lower banks have suitable space.
; Add named allocations here, before UsedEnd.
wWRAMBank7UsedEnd::
    ds EXT_WRAM_END - @
wWRAMBank7End::

; Keep the stack's corresponding address range unallocated.
    ds EXT_WRAM_STACK_GUARD_SIZE

ASSERT wWRAMBank7End == EXT_WRAM_END
ASSERT @ == EXT_WRAM_END + EXT_WRAM_STACK_GUARD_SIZE
