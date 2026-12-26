RoofPalettesDusk:
	dw PalletRoof_Dusk
	dw ViridianRoof_Dusk
	dw PewterRoof_Dusk
	dw CeruleanRoof_Dusk
	dw LavenderRoof_Dusk
	dw VermilionRoof_Dusk
	dw CeladonRoof_Dusk
	dw FuchsiaRoof_Dusk
	dw CinnabarRoof_Dusk
	dw IndigoRoof_Dusk
	dw SaffronRoof_Dusk
    dw PalletRoof_Dusk    ; BLUE_FOREST
    dw PalletRoof_Dusk    ; NORTH_CITY
    dw PalletRoof_Dusk    ; SUGAR
    dw PalletRoof_Dusk    ; MT_FUJI
    dw PalletRoof_Dusk    ; ROUTE_1
    dw PalletRoof_Dusk    ; ROUTE_1_P2
	dw ViridianRoof_Dusk  ; ROUTE_2
	dw PewterRoof_Dusk    ; ROUTE_3
	dw PewterRoof_Dusk    ; ROUTE_4
	dw SaffronRoof_Dusk   ; ROUTE_5
	dw VermilionRoof_Dusk ; ROUTE_6 (hardcoded to use SaffronRoof_Dusk for top 2 rows)
	dw SaffronRoof_Dusk   ; ROUTE_7
	dw SaffronRoof_Dusk   ; ROUTE_8
	dw LavenderRoof_Dusk  ; ROUTE_9
	dw LavenderRoof_Dusk  ; ROUTE_10
	dw VermilionRoof_Dusk ; ROUTE_11
	dw VermilionRoof_Dusk ; ROUTE_12
	dw FuchsiaRoof_Dusk   ; ROUTE_13
	dw FuchsiaRoof_Dusk   ; ROUTE_14
	dw FuchsiaRoof_Dusk   ; ROUTE_15
	dw CeladonRoof_Dusk   ; ROUTE_16
	dw CeladonRoof_Dusk   ; ROUTE_17
	dw CeladonRoof_Dusk   ; ROUTE_18
	dw CinnabarRoof_Dusk  ; ROUTE_19
	dw CinnabarRoof_Dusk  ; ROUTE_20
	dw CinnabarRoof_Dusk  ; ROUTE_21
	dw IndigoRoof_Dusk    ; ROUTE_22
	dw IndigoRoof_Dusk    ; ROUTE_23
	dw CeruleanRoof_Dusk  ; ROUTE_24
	dw CeruleanRoof_Dusk  ; ROUTE_25
    dw PewterRoof_Dusk    ; ROUTE_26
    dw PewterRoof_Dusk    ; ROUTE_29
    dw PewterRoof_Dusk    ; ROUTE_30

    ASSERT (@ - RoofPalettesDusk) / 2 == FIRST_INDOOR_MAP

PalletRoof_Dusk:
	RGB 16, 11,  7
	RGB 13,  9,  5

ViridianRoof_Dusk:
	RGB  1, 18,  7
	RGB  1, 15,  7

PewterRoof_Dusk:
	RGB 16, 15, 19
	RGB 13, 10, 14

CeruleanRoof_Dusk:
	RGB  9, 15, 22
	RGB  9, 12, 19

LavenderRoof_Dusk:
	RGB 15,  7, 22
	RGB 12,  5, 18

VermilionRoof_Dusk:
	RGB 19,  5,  3
	RGB 15,  5,  3

CeladonRoof_Dusk:
	RGB 10, 16, 14
	RGB  2, 12,  9

FuchsiaRoof_Dusk:
	RGB 20,  1, 14
	RGB 16,  1, 10

CinnabarRoof_Dusk:
	RGB 19,  0,  3
	RGB 15,  0,  3

IndigoRoof_Dusk:
	RGB 11,  0, 22
	RGB  7,  0, 18

SaffronRoof_Dusk:
	RGB 20, 17,  3
	RGB 18, 14,  3

; Region 2 dusk roof palettes.
Region2RoofPalettesDusk:
;    dw PalletRoof_Dusk    ; Pallet Town
;    dw PalletRoof_Dusk    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesDusk) / 2 == FIRST_REGION2_INDOOR_MAP
