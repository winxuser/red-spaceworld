SECTION "Extended WRAM Bank 7", WRAMX[$d000], BANK[7]

wWRAMBank7Start::

; Available for future engine state and scratch buffers.
; Add named allocations here, before UsedEnd.
wWRAMBank7UsedEnd::
    ds $df00 - @
wWRAMBank7End::

; Keep the stack's corresponding address range unallocated.
    ds $100

ASSERT wWRAMBank7End == $df00
ASSERT @ == $e000
