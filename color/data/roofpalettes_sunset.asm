RoofPalettesSunset:
	dw PalletRoof_Sunset
	dw ViridianRoof_Sunset
	dw PewterRoof_Sunset
	dw CeruleanRoof_Sunset
	dw LavenderRoof_Sunset
	dw VermilionRoof_Sunset
	dw CeladonRoof_Sunset
	dw FuchsiaRoof_Sunset
	dw CinnabarRoof_Sunset
	dw IndigoRoof_Sunset
	dw SaffronRoof_Sunset
    dw PalletRoof_Sunset    ; BLUE_FOREST
    dw PalletRoof_Sunset    ; NORTH_CITY
    dw PalletRoof_Sunset    ; SUGAR
    dw PalletRoof_Sunset    ; MT_FUJI
    dw PalletRoof_Sunset    ; ROUTE_1
    dw PalletRoof_Sunset    ; ROUTE_1_P2
	dw ViridianRoof_Sunset  ; ROUTE_2
	dw PewterRoof_Sunset    ; ROUTE_3
	dw PewterRoof_Sunset    ; ROUTE_4
	dw SaffronRoof_Sunset   ; ROUTE_5
	dw VermilionRoof_Sunset ; ROUTE_6 (hardcoded to use SaffronRoof_Sunset for top 2 rows)
	dw SaffronRoof_Sunset   ; ROUTE_7
	dw SaffronRoof_Sunset   ; ROUTE_8
	dw LavenderRoof_Sunset  ; ROUTE_9
	dw LavenderRoof_Sunset  ; ROUTE_10
	dw VermilionRoof_Sunset ; ROUTE_11
	dw VermilionRoof_Sunset ; ROUTE_12
	dw FuchsiaRoof_Sunset   ; ROUTE_13
	dw FuchsiaRoof_Sunset   ; ROUTE_14
	dw FuchsiaRoof_Sunset   ; ROUTE_15
	dw CeladonRoof_Sunset   ; ROUTE_16
	dw CeladonRoof_Sunset   ; ROUTE_17
	dw CeladonRoof_Sunset   ; ROUTE_18
	dw CinnabarRoof_Sunset  ; ROUTE_19
	dw CinnabarRoof_Sunset  ; ROUTE_20
	dw CinnabarRoof_Sunset  ; ROUTE_21
	dw IndigoRoof_Sunset    ; ROUTE_22
	dw IndigoRoof_Sunset    ; ROUTE_23
	dw CeruleanRoof_Sunset  ; ROUTE_24
	dw CeruleanRoof_Sunset  ; ROUTE_25
    dw PewterRoof_Sunset    ; ROUTE_26
    dw PewterRoof_Sunset    ; ROUTE_29
    dw PewterRoof_Sunset    ; ROUTE_30

    ASSERT (@ - RoofPalettesSunset) / 2 == FIRST_INDOOR_MAP

PalletRoof_Sunset:
	RGB 23, 15,  6
	RGB 20, 12,  3

ViridianRoof_Sunset:
	RGB  3, 24,  6
	RGB  3, 20,  6

PewterRoof_Sunset:
	RGB 23, 21, 22
	RGB 20, 14, 16

CeruleanRoof_Sunset:
	RGB 15, 20, 25
	RGB 15, 17, 22

LavenderRoof_Sunset:
	RGB 22, 10, 25
	RGB 19,  7, 20

VermilionRoof_Sunset:
	RGB 27,  7,  0
	RGB 21,  7,  0

CeladonRoof_Sunset:
	RGB 15, 22, 16
	RGB  6, 17,  9

FuchsiaRoof_Sunset:
	RGB 28,  3, 15
	RGB 24,  3, 10

CinnabarRoof_Sunset:
	RGB 27,  0,  0
	RGB 21,  0,  0

IndigoRoof_Sunset:
	RGB 16,  0, 25
	RGB 11,  0, 21

SaffronRoof_Sunset:
	RGB 28, 23,  0
	RGB 26, 18,  0

; Region 2 sunset roof palettes.
Region2RoofPalettesSunset:
;    dw PalletRoof_Sunset    ; Pallet Town
;    dw PalletRoof_Sunset    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesSunset) / 2 == FIRST_REGION2_INDOOR_MAP
