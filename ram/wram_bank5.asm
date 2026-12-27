SECTION "Extended WRAM Bank 5", WRAMX[EXT_WRAM_START], BANK[5]

wWRAMBank5Start::

; Leave empty while the lower banks have suitable space.
; Add named allocations here, before UsedEnd.
wWRAMBank5UsedEnd::
    ds EXT_WRAM_END - @
wWRAMBank5End::

; Keep the stack's corresponding address range unallocated.
    ds EXT_WRAM_STACK_GUARD_SIZE

ASSERT wWRAMBank5End == EXT_WRAM_END
ASSERT @ == EXT_WRAM_END + EXT_WRAM_STACK_GUARD_SIZE
