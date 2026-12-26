RoofPalettesDawn:
	dw PalletRoof_Dawn
	dw ViridianRoof_Dawn
	dw PewterRoof_Dawn
	dw CeruleanRoof_Dawn
	dw LavenderRoof_Dawn
	dw VermilionRoof_Dawn
	dw CeladonRoof_Dawn
	dw FuchsiaRoof_Dawn
	dw CinnabarRoof_Dawn
	dw IndigoRoof_Dawn
	dw SaffronRoof_Dawn
    dw PalletRoof_Dawn    ; BLUE_FOREST
    dw PalletRoof_Dawn    ; NORTH_CITY
    dw PalletRoof_Dawn    ; SUGAR
    dw PalletRoof_Dawn    ; MT_FUJI
    dw PalletRoof_Dawn    ; ROUTE_1
    dw PalletRoof_Dawn    ; ROUTE_1_P2
	dw ViridianRoof_Dawn  ; ROUTE_2
	dw PewterRoof_Dawn    ; ROUTE_3
	dw PewterRoof_Dawn    ; ROUTE_4
	dw SaffronRoof_Dawn   ; ROUTE_5
	dw VermilionRoof_Dawn ; ROUTE_6 (hardcoded to use SaffronRoof_Dawn for top 2 rows)
	dw SaffronRoof_Dawn   ; ROUTE_7
	dw SaffronRoof_Dawn   ; ROUTE_8
	dw LavenderRoof_Dawn  ; ROUTE_9
	dw LavenderRoof_Dawn  ; ROUTE_10
	dw VermilionRoof_Dawn ; ROUTE_11
	dw VermilionRoof_Dawn ; ROUTE_12
	dw FuchsiaRoof_Dawn   ; ROUTE_13
	dw FuchsiaRoof_Dawn   ; ROUTE_14
	dw FuchsiaRoof_Dawn   ; ROUTE_15
	dw CeladonRoof_Dawn   ; ROUTE_16
	dw CeladonRoof_Dawn   ; ROUTE_17
	dw CeladonRoof_Dawn   ; ROUTE_18
	dw CinnabarRoof_Dawn  ; ROUTE_19
	dw CinnabarRoof_Dawn  ; ROUTE_20
	dw CinnabarRoof_Dawn  ; ROUTE_21
	dw IndigoRoof_Dawn    ; ROUTE_22
	dw IndigoRoof_Dawn    ; ROUTE_23
	dw CeruleanRoof_Dawn  ; ROUTE_24
	dw CeruleanRoof_Dawn  ; ROUTE_25
    dw PewterRoof_Dawn    ; ROUTE_26
    dw PewterRoof_Dawn    ; ROUTE_29
    dw PewterRoof_Dawn    ; ROUTE_30

    ASSERT (@ - RoofPalettesDawn) / 2 == FIRST_INDOOR_MAP

PalletRoof_Dawn:
	RGB 19, 14,  7
	RGB 16, 11,  4

ViridianRoof_Dawn:
	RGB  2, 21,  7
	RGB  2, 18,  7

PewterRoof_Dawn:
	RGB 19, 18, 20
	RGB 16, 13, 15

CeruleanRoof_Dawn:
	RGB 12, 18, 23
	RGB 12, 15, 20

LavenderRoof_Dawn:
	RGB 18,  9, 23
	RGB 15,  7, 19

VermilionRoof_Dawn:
	RGB 22,  7,  2
	RGB 18,  7,  2

CeladonRoof_Dawn:
	RGB 12, 19, 15
	RGB  4, 15,  9

FuchsiaRoof_Dawn:
	RGB 23,  3, 15
	RGB 19,  3, 10

CinnabarRoof_Dawn:
	RGB 22,  1,  2
	RGB 18,  1,  2

IndigoRoof_Dawn:
	RGB 13,  1, 23
	RGB  9,  1, 19

SaffronRoof_Dawn:
	RGB 23, 20,  2
	RGB 22, 17,  2

; Region 2 dawn roof palettes.
Region2RoofPalettesDawn:
;    dw PalletRoof_Dawn    ; Pallet Town
;    dw PalletRoof_Dawn    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesDawn) / 2 == FIRST_REGION2_INDOOR_MAP
