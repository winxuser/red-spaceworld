RoofPalettesSunrise:
	dw PalletRoof_Sunrise
	dw ViridianRoof_Sunrise
	dw PewterRoof_Sunrise
	dw CeruleanRoof_Sunrise
	dw LavenderRoof_Sunrise
	dw VermilionRoof_Sunrise
	dw CeladonRoof_Sunrise
	dw FuchsiaRoof_Sunrise
	dw CinnabarRoof_Sunrise
	dw IndigoRoof_Sunrise
	dw SaffronRoof_Sunrise
    dw PalletRoof_Sunrise    ; BLUE_FOREST
    dw PalletRoof_Sunrise    ; NORTH_CITY
    dw PalletRoof_Sunrise    ; SUGAR
    dw PalletRoof_Sunrise    ; MT_FUJI
    dw PalletRoof_Sunrise    ; ROUTE_1
    dw PalletRoof_Sunrise    ; ROUTE_1_P2
	dw ViridianRoof_Sunrise  ; ROUTE_2
	dw PewterRoof_Sunrise    ; ROUTE_3
	dw PewterRoof_Sunrise    ; ROUTE_4
	dw SaffronRoof_Sunrise   ; ROUTE_5
	dw VermilionRoof_Sunrise ; ROUTE_6 (hardcoded to use SaffronRoof_Sunrise for top 2 rows)
	dw SaffronRoof_Sunrise   ; ROUTE_7
	dw SaffronRoof_Sunrise   ; ROUTE_8
	dw LavenderRoof_Sunrise  ; ROUTE_9
	dw LavenderRoof_Sunrise  ; ROUTE_10
	dw VermilionRoof_Sunrise ; ROUTE_11
	dw VermilionRoof_Sunrise ; ROUTE_12
	dw FuchsiaRoof_Sunrise   ; ROUTE_13
	dw FuchsiaRoof_Sunrise   ; ROUTE_14
	dw FuchsiaRoof_Sunrise   ; ROUTE_15
	dw CeladonRoof_Sunrise   ; ROUTE_16
	dw CeladonRoof_Sunrise   ; ROUTE_17
	dw CeladonRoof_Sunrise   ; ROUTE_18
	dw CinnabarRoof_Sunrise  ; ROUTE_19
	dw CinnabarRoof_Sunrise  ; ROUTE_20
	dw CinnabarRoof_Sunrise  ; ROUTE_21
	dw IndigoRoof_Sunrise    ; ROUTE_22
	dw IndigoRoof_Sunrise    ; ROUTE_23
	dw CeruleanRoof_Sunrise  ; ROUTE_24
	dw CeruleanRoof_Sunrise  ; ROUTE_25
    dw PewterRoof_Sunrise    ; ROUTE_26
    dw PewterRoof_Sunrise    ; ROUTE_29
    dw PewterRoof_Sunrise    ; ROUTE_30

    ASSERT (@ - RoofPalettesSunrise) / 2 == FIRST_INDOOR_MAP

PalletRoof_Sunrise:
	RGB 25, 18,  7
	RGB 22, 15,  3

ViridianRoof_Sunrise:
	RGB  4, 28,  7
	RGB  4, 23,  7

PewterRoof_Sunrise:
	RGB 25, 24, 24
	RGB 22, 17, 18

CeruleanRoof_Sunrise:
	RGB 16, 23, 27
	RGB 16, 20, 24

LavenderRoof_Sunrise:
	RGB 24, 12, 27
	RGB 21, 10, 22

VermilionRoof_Sunrise:
	RGB 30,  9,  1
	RGB 23,  9,  1

CeladonRoof_Sunrise:
	RGB 17, 25, 18
	RGB  6, 20, 10

FuchsiaRoof_Sunrise:
	RGB 30,  4, 17
	RGB 26,  4, 11

CinnabarRoof_Sunrise:
	RGB 30,  2,  1
	RGB 23,  2,  1

IndigoRoof_Sunrise:
	RGB 18,  2, 27
	RGB 13,  2, 23

SaffronRoof_Sunrise:
	RGB 30, 26,  1
	RGB 29, 21,  1

; Region 2 sunrise roof palettes.
Region2RoofPalettesSunrise:
;    dw PalletRoof_Sunrise    ; Pallet Town
;    dw PalletRoof_Sunrise    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesSunrise) / 2 == FIRST_REGION2_INDOOR_MAP
