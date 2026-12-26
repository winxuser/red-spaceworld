RoofPalettesMidday:
	dw PalletRoof_Midday
	dw ViridianRoof_Midday
	dw PewterRoof_Midday
	dw CeruleanRoof_Midday
	dw LavenderRoof_Midday
	dw VermilionRoof_Midday
	dw CeladonRoof_Midday
	dw FuchsiaRoof_Midday
	dw CinnabarRoof_Midday
	dw IndigoRoof_Midday
	dw SaffronRoof_Midday
    dw PalletRoof_Midday    ; BLUE_FOREST
    dw PalletRoof_Midday    ; NORTH_CITY
    dw PalletRoof_Midday    ; SUGAR
    dw PalletRoof_Midday    ; MT_FUJI
    dw PalletRoof_Midday    ; ROUTE_1
    dw PalletRoof_Midday    ; ROUTE_1_P2
	dw ViridianRoof_Midday  ; ROUTE_2
	dw PewterRoof_Midday    ; ROUTE_3
	dw PewterRoof_Midday    ; ROUTE_4
	dw SaffronRoof_Midday   ; ROUTE_5
	dw VermilionRoof_Midday ; ROUTE_6 (hardcoded to use SaffronRoof_Midday for top 2 rows)
	dw SaffronRoof_Midday   ; ROUTE_7
	dw SaffronRoof_Midday   ; ROUTE_8
	dw LavenderRoof_Midday  ; ROUTE_9
	dw LavenderRoof_Midday  ; ROUTE_10
	dw VermilionRoof_Midday ; ROUTE_11
	dw VermilionRoof_Midday ; ROUTE_12
	dw FuchsiaRoof_Midday   ; ROUTE_13
	dw FuchsiaRoof_Midday   ; ROUTE_14
	dw FuchsiaRoof_Midday   ; ROUTE_15
	dw CeladonRoof_Midday   ; ROUTE_16
	dw CeladonRoof_Midday   ; ROUTE_17
	dw CeladonRoof_Midday   ; ROUTE_18
	dw CinnabarRoof_Midday  ; ROUTE_19
	dw CinnabarRoof_Midday  ; ROUTE_20
	dw CinnabarRoof_Midday  ; ROUTE_21
	dw IndigoRoof_Midday    ; ROUTE_22
	dw IndigoRoof_Midday    ; ROUTE_23
	dw CeruleanRoof_Midday  ; ROUTE_24
	dw CeruleanRoof_Midday  ; ROUTE_25
    dw PewterRoof_Midday    ; ROUTE_26
    dw PewterRoof_Midday    ; ROUTE_29
    dw PewterRoof_Midday    ; ROUTE_30

    ASSERT (@ - RoofPalettesMidday) / 2 == FIRST_INDOOR_MAP

PalletRoof_Midday:
	RGB 25, 20,  9
	RGB 21, 17,  5

ViridianRoof_Midday:
	RGB  1, 31,  9
	RGB  1, 26,  9

PewterRoof_Midday:
	RGB 25, 27, 28
	RGB 21, 19, 21

CeruleanRoof_Midday:
	RGB 15, 26, 31
	RGB 15, 22, 28

LavenderRoof_Midday:
	RGB 24, 14, 31
	RGB 20, 11, 26

VermilionRoof_Midday:
	RGB 30, 10,  2
	RGB 23, 10,  2

CeladonRoof_Midday:
	RGB 16, 28, 21
	RGB  4, 22, 13

FuchsiaRoof_Midday:
	RGB 31,  5, 20
	RGB 26,  5, 14

CinnabarRoof_Midday:
	RGB 30,  2,  2
	RGB 23,  2,  2

IndigoRoof_Midday:
	RGB 17,  2, 31
	RGB 11,  2, 27

SaffronRoof_Midday:
	RGB 31, 29,  2
	RGB 29, 24,  2

; Region 2 midday roof palettes.
Region2RoofPalettesMidday:
;    dw PalletRoof_Midday    ; Pallet Town
;    dw PalletRoof_Midday    ; ROute 1 Kanto

    ASSERT (@ - Region2RoofPalettesMidday) / 2 == FIRST_REGION2_INDOOR_MAP
