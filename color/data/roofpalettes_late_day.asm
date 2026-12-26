RoofPalettesLateDay:
	dw PalletRoof_LateDay
	dw ViridianRoof_LateDay
	dw PewterRoof_LateDay
	dw CeruleanRoof_LateDay
	dw LavenderRoof_LateDay
	dw VermilionRoof_LateDay
	dw CeladonRoof_LateDay
	dw FuchsiaRoof_LateDay
	dw CinnabarRoof_LateDay
	dw IndigoRoof_LateDay
	dw SaffronRoof_LateDay
    dw PalletRoof_LateDay    ; BLUE_FOREST
    dw PalletRoof_LateDay    ; NORTH_CITY
    dw PalletRoof_LateDay    ; SUGAR
    dw PalletRoof_LateDay    ; MT_FUJI
    dw PalletRoof_LateDay    ; ROUTE_1
    dw PalletRoof_LateDay    ; ROUTE_1_P2
	dw ViridianRoof_LateDay  ; ROUTE_2
	dw PewterRoof_LateDay    ; ROUTE_3
	dw PewterRoof_LateDay    ; ROUTE_4
	dw SaffronRoof_LateDay   ; ROUTE_5
	dw VermilionRoof_LateDay ; ROUTE_6 (hardcoded to use SaffronRoof_LateDay for top 2 rows)
	dw SaffronRoof_LateDay   ; ROUTE_7
	dw SaffronRoof_LateDay   ; ROUTE_8
	dw LavenderRoof_LateDay  ; ROUTE_9
	dw LavenderRoof_LateDay  ; ROUTE_10
	dw VermilionRoof_LateDay ; ROUTE_11
	dw VermilionRoof_LateDay ; ROUTE_12
	dw FuchsiaRoof_LateDay   ; ROUTE_13
	dw FuchsiaRoof_LateDay   ; ROUTE_14
	dw FuchsiaRoof_LateDay   ; ROUTE_15
	dw CeladonRoof_LateDay   ; ROUTE_16
	dw CeladonRoof_LateDay   ; ROUTE_17
	dw CeladonRoof_LateDay   ; ROUTE_18
	dw CinnabarRoof_LateDay  ; ROUTE_19
	dw CinnabarRoof_LateDay  ; ROUTE_20
	dw CinnabarRoof_LateDay  ; ROUTE_21
	dw IndigoRoof_LateDay    ; ROUTE_22
	dw IndigoRoof_LateDay    ; ROUTE_23
	dw CeruleanRoof_LateDay  ; ROUTE_24
	dw CeruleanRoof_LateDay  ; ROUTE_25
    dw PewterRoof_LateDay    ; ROUTE_26
    dw PewterRoof_LateDay    ; ROUTE_29
    dw PewterRoof_LateDay    ; ROUTE_30

    ASSERT (@ - RoofPalettesLateDay) / 2 == FIRST_INDOOR_MAP

PalletRoof_LateDay:
	RGB 25, 19,  8
	RGB 21, 16,  4

ViridianRoof_LateDay:
	RGB  1, 30,  8
	RGB  1, 25,  8

PewterRoof_LateDay:
	RGB 25, 26, 27
	RGB 21, 18, 20

CeruleanRoof_LateDay:
	RGB 15, 25, 31
	RGB 15, 21, 27

LavenderRoof_LateDay:
	RGB 24, 13, 31
	RGB 20, 10, 25

VermilionRoof_LateDay:
	RGB 30,  9,  1
	RGB 23,  9,  1

CeladonRoof_LateDay:
	RGB 16, 27, 20
	RGB  4, 21, 12

FuchsiaRoof_LateDay:
	RGB 31,  4, 19
	RGB 26,  4, 13

CinnabarRoof_LateDay:
	RGB 30,  1,  1
	RGB 23,  1,  1

IndigoRoof_LateDay:
	RGB 17,  1, 31
	RGB 11,  1, 26

SaffronRoof_LateDay:
	RGB 31, 28,  1
	RGB 29, 23,  1

; Region 2 late day roof palettes.
Region2RoofPalettesLateDay:
;    dw PalletRoof_LateDay    ; Pallet Town
;    dw PalletRoof_LateDay    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesLateDay) / 2 == FIRST_REGION2_INDOOR_MAP
