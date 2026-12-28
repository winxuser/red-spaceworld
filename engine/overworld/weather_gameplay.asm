; Small, opt-in effects on existing overworld encounter tables and ordinary
; single-player battles. The regional controller continues independently;
; no weather effect is applied indoors or to link battles.

; Input D = map's existing encounter rate. Output D = adjusted chance.
; Zero-rate areas remain zero; arithmetic saturates, never wraps.
AdjustWeatherEncounterRate::
	ld a, d
	and a
	ret z
	push de
	farcall GetTimedOutdoorWeather
	ld a, d
	pop bc ; B = original rate
	cp NUM_WEATHER_TYPES
	jr c, .validWeather
	ld d, b
	ret
.validWeather
	add a
	ld c, a
	lda_coord 8, 9 ; match the actual grass/water species selection
	cp $14
	jr nz, .grass
	inc c
.grass
	ld hl, WeatherEncounterRateModifiers
	ld a, l
	add c
	ld l, a
	jr nc, .addressReady
	inc h
.addressReady
	ld a, [hl]
	ld d, b
	and a
	ret z
	ld c, b
	srl c
	srl c ; one quarter of base rate
	cp 3
	jr c, .scaleReady
	srl c ; one eighth
.scaleReady
	bit 0, a
	ld a, b
	jr z, .reduce
	add c
	jr nc, .store
	ld a, $ff
	jr .store
.reduce
	sub c
.store
	ld d, a
	ret

; Modifier codes: 0 neutral, 1 +25%, 2 -25%, 3 +12.5%, 4 -12.5%.
; Rows use the weather enum; columns are land, water.
WeatherEncounterRateModifiers:
	db 0, 0 ; clear
	db 0, 0 ; overcast
	db 4, 1 ; rain
	db 4, 1 ; heavy rain
	db 2, 1 ; thunderstorm
	db 3, 0 ; fog
	db 2, 0 ; snow
	db 2, 2 ; heavy snow
	db 2, 2 ; sandstorm
	db 2, 3 ; heatwave
	db 3, 0 ; wind
ASSERT @ - WeatherEncounterRateModifiers == NUM_WEATHER_TYPES * 2

; D = the original random byte. Return D = chosen slot's byte offset.
; Never replace a map's species or levels; alternate probability tables
; only change the frequency of the existing twelve slots.
SelectWeatherEncounterSlot::
	push de
	farcall GetTimedOutdoorWeather
	ld a, d
	pop de
	ld hl, WildMonEncounterSlotChances
	cp NUM_WEATHER_TYPES
	jr nc, .roll
	cp WEATHER_LIGHT_RAIN
	jr c, .roll
	cp WEATHER_FOG + 1
	jr c, .diverse
	cp WEATHER_WIND
	jr z, .diverse
	ld hl, WeatherCommonEncounterSlotChances
	jr .roll
.diverse
	ld hl, WeatherDiverseEncounterSlotChances
.roll
	ld a, [hli]
	cp d
	jr nc, .selected
	inc hl
	jr .roll
.selected
	ld d, [hl]
	ret

INCLUDE "data/wild/probabilities.asm"

; Rain/fog/wind: modest boost to rare encounters, preserving all twelve.
WeatherDiverseEncounterSlotChances:
	db 43, $00, 87, $02, 112, $04, 137, $06
	db 162, $08, 187, $0a, 202, $0c, 217, $0e
	db 230, $10, 243, $12, 249, $14, 255, $16

; Snow/dust/heat: common species are encountered slightly more often.
WeatherCommonEncounterSlotChances:
	db 54, $00, 109, $02, 134, $04, 159, $06
	db 184, $08, 209, $0a, 220, $0c, 231, $0e
	db 240, $10, 249, $12, 252, $14, 255, $16

; Snapshot a single weather at the start of an ordinary local battle.
; Weather is intentionally not synchronized into link play, Safari or
; special scripted battle modes. It cannot change in the middle of combat.
InitBattleWeather::
	ld d, WEATHER_CLEAR
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	jr z, .store
	ld a, [wBattleType]
	and a
	jr nz, .store
	farcall GetTimedOutdoorWeather
.store
	begin_extended_wram 2
	ld a, d
	ld [wBattleWeather], a
	end_extended_wram
	ret

; Tail-called after the existing STAB/type-effectiveness calculation for
; both opponents. The original fixed-damage/status/OHKO paths bypass this.
; Rain strengthens WATER and weakens FIRE; heat reverses the relationship.
ApplyBattleWeatherDamage::
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	ret z
	ld a, [wBattleType]
	and a
	ret nz
	ldh a, [hWhoseTurn]
	and a
	ld a, [wPlayerMoveEffect]
	jr z, .effect
	ld a, [wEnemyMoveEffect]
.effect
	cp OHKO_EFFECT
	ret z
	begin_extended_wram 2
	ld a, [wBattleWeather]
	ld d, a
	end_extended_wram
	ld a, d
	cp WEATHER_LIGHT_RAIN
	ret c
	cp WEATHER_THUNDERSTORM + 1
	jr c, .rain
	cp WEATHER_HEATWAVE
	ret nz
	ld a, [wMoveType]
	cp FIRE
	jr z, .boost
	cp WATER
	jr z, .halve
	ret
.rain
	ld a, [wMoveType]
	cp WATER
	jr z, .boost
	cp FIRE
	jr z, .halve
	ret

.boost
	ld hl, wDamage
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld h, b
	ld l, c
	srl b
	rr c
	add hl, bc ; 1.5x, rounded down
	jr nc, .writeHL
	ld hl, $ffff ; saturate instead of overflowing
.writeHL
	ld b, h
	ld c, l
	jr .write
.halve
	ld hl, wDamage
	ld a, [hli]
	ld b, a
	ld c, [hl]
	or c
	ret z ; never turn immune damage into one
	srl b
	rr c
	ld a, b
	or c
	jr nz, .write
	inc c ; a non-immune damaging attack retains at least one damage
.write
	ld a, b
	ld [wDamage], a
	ld a, c
	ld [wDamage + 1], a
	ret
