SECTION "Extended WRAM Bank 6", WRAMX[EXT_WRAM_START], BANK[6]

wWRAMBank6Start::

; Leave empty while the lower banks have suitable space.
; Add named allocations here, before UsedEnd.
wWRAMBank6UsedEnd::
    ds EXT_WRAM_END - @
wWRAMBank6End::

; Keep the stack's corresponding address range unallocated.
    ds EXT_WRAM_STACK_GUARD_SIZE

ASSERT wWRAMBank6End == EXT_WRAM_END
ASSERT @ == EXT_WRAM_END + EXT_WRAM_STACK_GUARD_SIZE
