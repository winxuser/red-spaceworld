SECTION "Extended WRAM Bank 6", WRAMX[$d000], BANK[6]

wWRAMBank6Start::

; Available for future engine state and scratch buffers.
; Add named allocations here, before UsedEnd.
wWRAMBank6UsedEnd::
    ds $df00 - @
wWRAMBank6End::

; Keep the stack's corresponding address range unallocated.
    ds $100

ASSERT wWRAMBank6End == $df00
ASSERT @ == $e000
