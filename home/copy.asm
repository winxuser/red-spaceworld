FarCopyData::
; Copy bc bytes from a:hl to de.
	ld [wBuffer], a
	jp FarCopyDataImpl

CopyData::
; Copy bc bytes from hl to de.
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, c
	or b
	jr nz, CopyData
	ret
