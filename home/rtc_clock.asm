UpdateSoftwareRTC::
	; The adjacent counters allow the existing ROM0 routine to shrink while
	; counting full days. The saved day byte wraps naturally at 256.
	push af
	push hl
	ld hl, wRTCSubFrames
	inc [hl]
	ld a, [hl]
	cp 60
	jr nz, .done
	xor a
	ld [hli], a
	inc [hl] ; wRTCFrames: five real seconds per software minute
	ld a, [hl]
	cp 5
	jr nz, .done
	ld [hl], 0

	ld hl, wRTCMinutes
	inc [hl]
	ld a, [hl]
	cp 60
	jr nz, .done
	xor a
	ld [hli], a
	inc [hl] ; wRTCHours
	ld a, [hl]
	cp 24
	jr c, .done
	xor a
	ld [hli], a
	inc [hl] ; wRTCDays
.done
	pop hl
	pop af
	ret

ASSERT wRTCFrames == wRTCSubFrames + 1
ASSERT wRTCHours == wRTCMinutes + 1
ASSERT wRTCDays == wRTCHours + 1
