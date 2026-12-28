; Syntactic sugar macros

MACRO? lb ; r, hi, lo
	ld \1, ((\2) & $ff) << 8 + ((\3) & $ff)
ENDM

MACRO? ldpal
	ld \1, \2 << 6 | \3 << 4 | \4 << 2 | \5
ENDM

; Design patterns

MACRO ld_hli_a_string
	FOR n, CHARLEN(\1) - 1
		ld a, CHARVAL(STRCHAR(\1, n))
		ld [hli], a
	ENDR
	ld [hl], CHARVAL(STRCHAR(\1, CHARLEN(\1) - 1))
ENDM

MACRO dict
	IF \1 == 0
		and a
	ELSE
		cp \1
	ENDC
	jp z, \2
ENDM

; Short, non-nesting WRAM access window. Enter with bank 1 selected.
; B must be saved by the caller and holds the original IE mask.
; Clobbers A/flags; no stack accesses, CALL, RET, or EI inside the window.
; Restore bank 1 before enabling interrupts or touching the stack.
MACRO begin_extended_wram
    ASSERT \1 >= EXT_WRAM_FIRST_BANK && \1 <= EXT_WRAM_LAST_BANK
    ldh a, [rIE]
    ld b, a
    xor a
    ldh [rIE], a
    ld a, \1
    ldh [rWBK], a
ENDM

MACRO end_extended_wram
    xor a
    ldh [rWBK], a
    ld a, b
    ldh [rIE], a
ENDM
