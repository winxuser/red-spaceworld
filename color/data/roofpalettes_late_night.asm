RoofPalettesLateNight:
	dw PalletRoof_LateNight
	dw ViridianRoof_LateNight
	dw PewterRoof_LateNight
	dw CeruleanRoof_LateNight
	dw LavenderRoof_LateNight
	dw VermilionRoof_LateNight
	dw CeladonRoof_LateNight
	dw FuchsiaRoof_LateNight
	dw CinnabarRoof_LateNight
	dw IndigoRoof_LateNight
	dw SaffronRoof_LateNight
    dw PalletRoof_LateNight    ; BLUE_FOREST
    dw PalletRoof_LateNight    ; NORTH_CITY
    dw PalletRoof_LateNight    ; SUGAR
    dw PalletRoof_LateNight    ; MT_FUJI
    dw PalletRoof_LateNight    ; ROUTE_1
    dw PalletRoof_LateNight    ; ROUTE_1_P2
	dw ViridianRoof_LateNight  ; ROUTE_2
	dw PewterRoof_LateNight    ; ROUTE_3
	dw PewterRoof_LateNight    ; ROUTE_4
	dw SaffronRoof_LateNight   ; ROUTE_5
	dw VermilionRoof_LateNight ; ROUTE_6 (hardcoded to use SaffronRoof_LateNight for top 2 rows)
	dw SaffronRoof_LateNight   ; ROUTE_7
	dw SaffronRoof_LateNight   ; ROUTE_8
	dw LavenderRoof_LateNight  ; ROUTE_9
	dw LavenderRoof_LateNight  ; ROUTE_10
	dw VermilionRoof_LateNight ; ROUTE_11
	dw VermilionRoof_LateNight ; ROUTE_12
	dw FuchsiaRoof_LateNight   ; ROUTE_13
	dw FuchsiaRoof_LateNight   ; ROUTE_14
	dw FuchsiaRoof_LateNight   ; ROUTE_15
	dw CeladonRoof_LateNight   ; ROUTE_16
	dw CeladonRoof_LateNight   ; ROUTE_17
	dw CeladonRoof_LateNight   ; ROUTE_18
	dw CinnabarRoof_LateNight  ; ROUTE_19
	dw CinnabarRoof_LateNight  ; ROUTE_20
	dw CinnabarRoof_LateNight  ; ROUTE_21
	dw IndigoRoof_LateNight    ; ROUTE_22
	dw IndigoRoof_LateNight    ; ROUTE_23
	dw CeruleanRoof_LateNight  ; ROUTE_24
	dw CeruleanRoof_LateNight  ; ROUTE_25
    dw PewterRoof_LateNight    ; ROUTE_26
    dw PewterRoof_LateNight    ; ROUTE_29
    dw PewterRoof_LateNight    ; ROUTE_30

    ASSERT (@ - RoofPalettesLateNight) / 2 == FIRST_INDOOR_MAP

PalletRoof_LateNight:
	RGB 13, 10,  6
	RGB 11,  8,  3

ViridianRoof_LateNight:
	RGB  0, 16,  5
	RGB  0, 13,  5

PewterRoof_LateNight:
	RGB 13, 13, 16
	RGB 11,  9, 12

CeruleanRoof_LateNight:
	RGB  8, 13, 19
	RGB  8, 11, 16

LavenderRoof_LateNight:
	RGB 12,  7, 19
	RGB 10,  4, 15

VermilionRoof_LateNight:
	RGB 16,  4,  1
	RGB 12,  4,  1

CeladonRoof_LateNight:
	RGB  8, 14, 12
	RGB  1, 11,  7

FuchsiaRoof_LateNight:
	RGB 17,  1, 11
	RGB 13,  1,  8

CinnabarRoof_LateNight:
	RGB 16,  0,  1
	RGB 12,  0,  1

IndigoRoof_LateNight:
	RGB  9,  0, 19
	RGB  5,  0, 15

SaffronRoof_LateNight:
	RGB 17, 15,  1
	RGB 16, 12,  1

; Region 2 late night roof palettes.
Region2RoofPalettesLateNight:
;    dw PalletRoof_LateNight    ; Pallet Town
;    dw PalletRoof_LateNight    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesLateNight) / 2 == FIRST_REGION2_INDOOR_MAP
