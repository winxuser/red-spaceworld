; Animated streetlight heads use two visible tiles and two source-only tiles
; in the current outdoor bank-1 tileset PNG. No extra hardware palette,
; sprite, metatile, map redraw or saved data is needed.

; Return Z for tilesets with the reserved streetlight slots.
IsStreetlightTileset:
    and a ; OVERWORLD
    ret z
    cp PLATEAU
    ret z
    cp OLD_CITY_TS
    jr c, .unsupported
    cp SOUTH_CITY_TS + 1
    jr nc, .unsupported
    xor a
    ret
.unsupported
    or 1
    ret

; Called with LCD off, VRAM bank 1 selected and interrupts masked, immediately
; after loading the tileset. Cache the original day and night pairs in WRAM2.
CacheStreetlightFrames:
    ld a, [wCurMapTileset]
    call IsStreetlightTileset
    jr nz, InvalidateStreetlightCache
    ld a, [wCurMapTileset]
    inc a
    ld c, a
    begin_extended_wram 2
    ld a, c
    ld [wStreetlightCacheKey], a
    ld hl, vTileset tile STREETLIGHT_DAY_TILE
    ld de, wStreetlightDayFrame
    ld c, STREETLIGHT_FRAME_BYTES
.day
    ld a, [hli]
    ld [de], a
    inc de
    dec c
    jr nz, .day
    ld hl, vTileset tile STREETLIGHT_NIGHT_TILE
    ld c, STREETLIGHT_FRAME_BYTES
.night
    ld a, [hli]
    ld [de], a
    inc de
    dec c
    jr nz, .night
    end_extended_wram
    ret
InvalidateStreetlightCache:
    begin_extended_wram 2
    xor a
    ld [wStreetlightCacheKey], a
    end_extended_wram
    ret

; Called after a graphics load or outdoor palette refresh, with the normal
; stack bank selected. Replace only the visible Bank 1 pair. The source
; night tiles remain intact, and the day pair can always be restored.
RefreshStreetlightGraphics::
    ld a, [wCurMapTileset]
    call IsStreetlightTileset
    ret nz
    ld a, [wCurMapTileset]
    inc a
    ld e, a ; expected cache key
    ld hl, wStreetlightDayFrame
    ld a, [wRTCHours]
    cp STREETLIGHT_OFF_HOUR
    jr c, .night
    cp STREETLIGHT_ON_HOUR
    jr c, .selected
.night
    ld hl, wStreetlightNightFrame
.selected
    ; Preserve both interrupt mask and VRAM bank. No stack access while
    ; WRAM2 is selected; the whole copy is at most two tiles.
    ldh a, [rIE]
    push af
    xor a
    ldh [rIE], a
    ldh a, [rVBK]
    push af
    ld a, 1
    ldh [rVBK], a
    ld a, 2
    ldh [rWBK], a

    ld a, [wStreetlightCacheKey]
    cp e
    jr nz, .restore
    ld de, vTileset tile STREETLIGHT_DAY_TILE
    ld c, STREETLIGHT_FRAME_BYTES
.copy
    ; Also safe when invoked while the LCD is on: wait for mode 0 or 1.
    ldh a, [rSTAT]
    and 2
    jr nz, .copy
    ld a, [hli]
    ld [de], a
    inc de
    dec c
    jr nz, .copy

.restore
    xor a
    ldh [rWBK], a
    pop af
    ldh [rVBK], a
    pop af
    ldh [rIE], a
    ret
