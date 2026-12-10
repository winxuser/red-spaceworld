; Map bank metadata is currently one byte per entry.
; Reject headers placed above bank $ff until the map format is expanded.
MACRO map_header_bank
	ASSERT BANK(\1) < $100, "Map header bank requires nine-bit metadata"
	db BANK(\1)
ENDM

; see also MapHeaderPointers
MapHeaderBanks::
	table_width 1
	map_header_bank SilentHill_h
	map_header_bank OldCity_h
	map_header_bank WestCity_h
	map_header_bank Birdon_h
	map_header_bank Font_h
	map_header_bank SouthCity_h
	map_header_bank HighTech_h
	map_header_bank NewType_h
	map_header_bank Prince_h
	map_header_bank Kanto_h
	map_header_bank Stand_h
	map_header_bank BlueForest_h ; UNUSED_MAP_0B
	map_header_bank NorthCity_h  ; UNUSED_MAP_6E
	map_header_bank Sugar_h      ; UNUSED_MAP_6F
	map_header_bank MtFuji_h  ; UNUSED_MAP_ED
	map_header_bank Route1_h
	map_header_bank Route1P2_h   ; UNUSED_MAP_6A
	map_header_bank Route2_h
	map_header_bank Route3_h
	map_header_bank Route4_h
	map_header_bank Route5_h
	map_header_bank Route6_h
	map_header_bank Route7_h
	map_header_bank Route8_h
	map_header_bank Route9_h
	map_header_bank Route10_h
	map_header_bank Route11_h
	map_header_bank Route12_h
	map_header_bank Route13_h
	map_header_bank Route14_h
	map_header_bank Route15_h
	map_header_bank Route16_h
	map_header_bank Route17_h
	map_header_bank Route18_h
	map_header_bank Route19_h
	map_header_bank Route20_h
	map_header_bank Route21_h
	map_header_bank Route22_h
	map_header_bank Route23_h
	map_header_bank Route24_h
	map_header_bank Route25_h
	map_header_bank Route26_h                 ; UNUSED_MAP_CD
	map_header_bank Route29_h                 ; UNUSED_MAP_CE
	map_header_bank Route30_h                 ; UNUSED_MAP_E7
	map_header_bank RedsHouse1F_h
	map_header_bank RedsHouse2F_h
	map_header_bank BluesHouse_h
	map_header_bank OaksLab_h
	map_header_bank SilentHillPokecenter_h    ; UNUSED_MAP_69
	map_header_bank Route1Gate1F_h            ; UNUSED_MAP_6B
	map_header_bank Route23Gate_h             ; UNUSED_MAP_75
	map_header_bank SilentHills_h             ; UNUSED_MAP_6D
	map_header_bank OldCityPokecenter1F_h
	map_header_bank OldCityMart_h
	map_header_bank OldCitySchool_h
	map_header_bank OldCityHouse_h
	map_header_bank OldCityGym_h
	map_header_bank OldCityMuseum_h
	map_header_bank OldCityTower1F_h
	map_header_bank OldCityTower2F_h
	map_header_bank OldCityTower3F_h
	map_header_bank OldCityTower4F_h
	map_header_bank OldCityTower5F_h
	map_header_bank OldCityKurtsHouse_h
	map_header_bank OldCityPokecenter2F_h
	map_header_bank BillsHouse_h
	map_header_bank Route2Gate_h
	map_header_bank Route2House_h
	map_header_bank ViridianForestSouthGate_h
	map_header_bank Museum2F_h
	map_header_bank PewterGym_h
	map_header_bank PewterNidoranHouse_h
	map_header_bank PewterMart_h
	map_header_bank PewterSpeechHouse_h
	map_header_bank PewterPokecenter_h
	map_header_bank WestGate_h                ; UNUSED_MAP_70
	map_header_bank MtMoon1F_h
	map_header_bank MtMoonB1F_h
	map_header_bank MtMoonB2F_h
	map_header_bank CeruleanTrashedHouse_h
	map_header_bank CeruleanTradeHouse_h
	map_header_bank CeruleanPokecenter_h
	map_header_bank CeruleanGym_h
	map_header_bank BikeShop_h
	map_header_bank CeruleanMart_h
	map_header_bank Route14Gate_h
	map_header_bank MtMoonPokecenter_h
	map_header_bank CeruleanTrashedHouse_h
	map_header_bank Route5Gate_h
	map_header_bank UndergroundPathRoute5_h
	map_header_bank Daycare_h
	map_header_bank Route6Gate_h
	map_header_bank UndergroundPathRoute6_h
	map_header_bank UndergroundPathRoute6_h ; UNDERGROUND_PATH_ROUTE_6_COPY
	map_header_bank Route7Gate_h
	map_header_bank UndergroundPathRoute7_h
	map_header_bank UndergroundPathRoute7Copy_h
	map_header_bank Route8Gate_h
	map_header_bank UndergroundPathRoute8_h
	map_header_bank RockTunnelPokecenter_h
	map_header_bank RockTunnel1F_h
	map_header_bank PowerPlant_h
	map_header_bank Route11Gate1F_h
	map_header_bank DiglettsCaveRoute11_h
	map_header_bank Route11Gate2F_h
	map_header_bank VermilionPokecenter_h
	map_header_bank PokemonFanClub_h
	map_header_bank VermilionMart_h
	map_header_bank VermilionGym_h
	map_header_bank VermilionPidgeyHouse_h
	map_header_bank VermilionDock_h
	map_header_bank SSAnne1F_h
	map_header_bank SSAnne2F_h
	map_header_bank SSAnne3F_h
	map_header_bank SSAnneB1F_h
	map_header_bank SSAnneBow_h
	map_header_bank SSAnneKitchen_h
	map_header_bank SSAnneCaptainsRoom_h
	map_header_bank SSAnne1FRooms_h
	map_header_bank SSAnne2FRooms_h
	map_header_bank SSAnneB1FRooms_h
	map_header_bank VictoryRoad1F_h
	map_header_bank LancesRoom_h
	map_header_bank HallOfFame_h
	map_header_bank UndergroundPathNorthSouth_h
	map_header_bank ChampionsRoom_h
	map_header_bank UndergroundPathWestEast_h
	map_header_bank CeladonMart1F_h
	map_header_bank CeladonMart2F_h
	map_header_bank CeladonMart3F_h
	map_header_bank CeladonMart4F_h
	map_header_bank CeladonMartRoof_h
	map_header_bank CeladonMartElevator_h
	map_header_bank CeladonMansion1F_h
	map_header_bank CeladonMansion2F_h
	map_header_bank CeladonMansion3F_h
	map_header_bank CeladonMansionRoof_h
	map_header_bank CeladonMansionRoofHouse_h
	map_header_bank CeladonPokecenter_h
	map_header_bank CeladonGym_h
	map_header_bank GameCorner_h
	map_header_bank CeladonMart5F_h
	map_header_bank GameCornerPrizeRoom_h
	map_header_bank CeladonDiner_h
	map_header_bank CeladonChiefHouse_h
	map_header_bank CeladonHotel_h
	map_header_bank LavenderPokecenter_h
	map_header_bank Route9Gate_h ; UNUSED_MAP_72
	map_header_bank Route12Gate_h
	map_header_bank Route24Gate_h ; UNUSED_MAP_CC
	map_header_bank PokemonTower6F_h
	map_header_bank PokemonTower7F_h
	map_header_bank MrFujisHouse_h
	map_header_bank LavenderMart_h
	map_header_bank LavenderCuboneHouse_h
	map_header_bank FuchsiaMart_h
	map_header_bank FuchsiaBillsGrandpasHouse_h
	map_header_bank FuchsiaPokecenter_h
	map_header_bank WardensHouse_h
	map_header_bank Route16Gate_h
	map_header_bank Route18Gate_h
	map_header_bank SafariZoneGate_h
	map_header_bank FuchsiaGym_h
	map_header_bank FuchsiaMeetingRoom_h
	map_header_bank SeafoamIslandsB1F_h
	map_header_bank SeafoamIslandsB2F_h
	map_header_bank SeafoamIslandsB3F_h
	map_header_bank SeafoamIslandsB4F_h
	map_header_bank VermilionOldRodHouse_h
	map_header_bank FuchsiaGoodRodHouse_h
	map_header_bank PokemonMansion1F_h
	map_header_bank CinnabarGym_h
	map_header_bank CinnabarLab_h
	map_header_bank CinnabarLabTradeRoom_h
	map_header_bank CinnabarLabMetronomeRoom_h
	map_header_bank CinnabarLabFossilRoom_h
	map_header_bank CinnabarPokecenter_h
	map_header_bank CinnabarMart_h
	map_header_bank CinnabarMart_h
	map_header_bank IndigoPlateauLobby_h
	map_header_bank CopycatsHouse1F_h
	map_header_bank CopycatsHouse2F_h
	map_header_bank FightingDojo_h
	map_header_bank SaffronGym_h
	map_header_bank SaffronPidgeyHouse_h
	map_header_bank SaffronMart_h
	map_header_bank SilphCo1F_h
	map_header_bank SaffronPokecenter_h
	map_header_bank MrPsychicsHouse_h
	map_header_bank Route20Gate_h ; UNUSED_MAP_73
	map_header_bank Route21Gate_h ; UNUSED_MAP_74
	map_header_bank Route15Gate2F_h
	map_header_bank Route16Gate2F_h
	map_header_bank Route16FlyHouse_h
	map_header_bank Route12SuperRodHouse_h
	map_header_bank Route18Gate2F_h
	map_header_bank SeafoamIslands1F_h
	map_header_bank Route22Gate_h
	map_header_bank VictoryRoad2F_h
	map_header_bank VermilionTradeHouse_h
	map_header_bank DiglettsCave_h
	map_header_bank VictoryRoad3F_h
	map_header_bank RocketHideoutB1F_h
	map_header_bank RocketHideoutB2F_h
	map_header_bank RocketHideoutB3F_h
	map_header_bank RocketHideoutB4F_h
	map_header_bank RocketHideoutElevator_h
	map_header_bank SilphCo2F_h
	map_header_bank SilphCo3F_h
	map_header_bank SilphCo4F_h
	map_header_bank SilphCo5F_h
	map_header_bank SilphCo6F_h
	map_header_bank SilphCo7F_h
	map_header_bank SilphCo8F_h
	map_header_bank PokemonMansion2F_h
	map_header_bank PokemonMansion3F_h
	map_header_bank PokemonMansionB1F_h
	map_header_bank SafariZoneEast_h
	map_header_bank SafariZoneNorth_h
	map_header_bank SafariZoneWest_h
	map_header_bank SafariZoneCenter_h
	map_header_bank SafariZoneCenterRestHouse_h
	map_header_bank SafariZoneSecretHouse_h
	map_header_bank SafariZoneWestRestHouse_h
	map_header_bank SafariZoneEastRestHouse_h
	map_header_bank SafariZoneNorthRestHouse_h
	map_header_bank CeruleanCave2F_h
	map_header_bank CeruleanCaveB1F_h
	map_header_bank CeruleanCave1F_h
	map_header_bank NameRatersHouse_h
	map_header_bank CeruleanBadgeHouse_h
	map_header_bank RockTunnelB1F_h
	map_header_bank SilphCo9F_h
	map_header_bank SilphCo10F_h
	map_header_bank SilphCo11F_h
	map_header_bank SilphCoElevator_h
	db $11 ; UNUSED_MAP_EE
	map_header_bank TradeCenter_h
	map_header_bank Colosseum_h
	db $11 ; UNUSED_MAP_F1
	db $11 ; UNUSED_MAP_F2
	db $11 ; UNUSED_MAP_F3
	db $11 ; UNUSED_MAP_F4
	map_header_bank LoreleisRoom_h
	map_header_bank BrunosRoom_h
	map_header_bank AgathasRoom_h
	assert_table_length NUM_MAPS


; Region 2 map header banks.
; Initial test: map $00 uses Silent Hill's existing header.
Region2MapHeaderBanks::
;    db BANK(PalletTown_h)
;    db BANK(Route1Kanto_h)
;    db BANK(PalletHouse_h)

; Return the ROM bank containing the requested map header.
; Input:  c = map ID
; Output: a = map header ROM bank
; Requires ROM bank 3 to be selected.

GetMapHeaderBankByGroup::
    ld a, [wCurMapGroup]
    cp MAPGROUP_REGION_2
    jr z, .region2

    ; Nihon: original map bank table.
    ld hl, MapHeaderBanks
    jr .lookup

.region2
    ; Region 2: independent map bank table.
    ld hl, Region2MapHeaderBanks

.lookup
    add hl, bc
    ld a, [hl]
    ret
