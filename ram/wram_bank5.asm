SECTION "Extended WRAM Bank 5", WRAMX[$d000], BANK[5]

wWRAMBank5Start::

; Available for future engine state and scratch buffers.
; Add named allocations here, before UsedEnd.
wWRAMBank5UsedEnd::
    ds $df00 - @
wWRAMBank5End::

; Keep the stack's corresponding address range unallocated.
    ds $100

ASSERT wWRAMBank5End == $df00
ASSERT @ == $e000
