RoofPalettesMidnight:
	dw PalletRoof_Midnight
	dw ViridianRoof_Midnight
	dw PewterRoof_Midnight
	dw CeruleanRoof_Midnight
	dw LavenderRoof_Midnight
	dw VermilionRoof_Midnight
	dw CeladonRoof_Midnight
	dw FuchsiaRoof_Midnight
	dw CinnabarRoof_Midnight
	dw IndigoRoof_Midnight
	dw SaffronRoof_Midnight
    dw PalletRoof_Midnight    ; BLUE_FOREST
    dw PalletRoof_Midnight    ; NORTH_CITY
    dw PalletRoof_Midnight    ; SUGAR
    dw PalletRoof_Midnight    ; MT_FUJI
    dw PalletRoof_Midnight    ; ROUTE_1
    dw PalletRoof_Midnight    ; ROUTE_1_P2
	dw ViridianRoof_Midnight  ; ROUTE_2
	dw PewterRoof_Midnight    ; ROUTE_3
	dw PewterRoof_Midnight    ; ROUTE_4
	dw SaffronRoof_Midnight   ; ROUTE_5
	dw VermilionRoof_Midnight ; ROUTE_6 (hardcoded to use SaffronRoof_Midnight for top 2 rows)
	dw SaffronRoof_Midnight   ; ROUTE_7
	dw SaffronRoof_Midnight   ; ROUTE_8
	dw LavenderRoof_Midnight  ; ROUTE_9
	dw LavenderRoof_Midnight  ; ROUTE_10
	dw VermilionRoof_Midnight ; ROUTE_11
	dw VermilionRoof_Midnight ; ROUTE_12
	dw FuchsiaRoof_Midnight   ; ROUTE_13
	dw FuchsiaRoof_Midnight   ; ROUTE_14
	dw FuchsiaRoof_Midnight   ; ROUTE_15
	dw CeladonRoof_Midnight   ; ROUTE_16
	dw CeladonRoof_Midnight   ; ROUTE_17
	dw CeladonRoof_Midnight   ; ROUTE_18
	dw CinnabarRoof_Midnight  ; ROUTE_19
	dw CinnabarRoof_Midnight  ; ROUTE_20
	dw CinnabarRoof_Midnight  ; ROUTE_21
	dw IndigoRoof_Midnight    ; ROUTE_22
	dw IndigoRoof_Midnight    ; ROUTE_23
	dw CeruleanRoof_Midnight  ; ROUTE_24
	dw CeruleanRoof_Midnight  ; ROUTE_25
    dw PewterRoof_Midnight    ; ROUTE_26
    dw PewterRoof_Midnight    ; ROUTE_29
    dw PewterRoof_Midnight    ; ROUTE_30

    ASSERT (@ - RoofPalettesMidnight) / 2 == FIRST_INDOOR_MAP

PalletRoof_Midnight:
	RGB 10,  8,  4
	RGB  8,  6,  2

ViridianRoof_Midnight:
	RGB  0, 12,  3
	RGB  0, 10,  3

PewterRoof_Midnight:
	RGB 10, 10, 12
	RGB  8,  7,  8

CeruleanRoof_Midnight:
	RGB  6, 10, 15
	RGB  6,  9, 12

LavenderRoof_Midnight:
	RGB  9,  5, 15
	RGB  7,  3, 11

VermilionRoof_Midnight:
	RGB 11,  3,  0
	RGB  9,  3,  0

CeladonRoof_Midnight:
	RGB  6, 11,  8
	RGB  1,  9,  5

FuchsiaRoof_Midnight:
	RGB 13,  1,  8
	RGB 10,  1,  6

CinnabarRoof_Midnight:
	RGB 11,  0,  0
	RGB  9,  0,  0

IndigoRoof_Midnight:
	RGB  7,  0, 15
	RGB  4,  0, 11

SaffronRoof_Midnight:
	RGB 13, 12,  0
	RGB 11,  9,  0

; Region 2 midnight roof palettes.
Region2RoofPalettesMidnight:
;    dw PalletRoof_Midnight    ; Pallet Town
;    dw PalletRoof_Midnight    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesMidnight) / 2 == FIRST_REGION2_INDOOR_MAP
