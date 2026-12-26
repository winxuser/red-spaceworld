; Keep the full MBC5 bank beside the existing map pointer tables.
PUSHS
SECTION "Map Header Banks", ROMX, BANK[$45]

; See also MapHeaderPointers. Each entry is a little-endian bank word.
MapHeaderBanks::
	table_width 2
	dw BANK(SilentHill_h)
	dw BANK(OldCity_h)
	dw BANK(WestCity_h)
	dw BANK(Birdon_h)
	dw BANK(Font_h)
	dw BANK(SouthCity_h)
	dw BANK(HighTech_h)
	dw BANK(NewType_h)
	dw BANK(Prince_h)
	dw BANK(Kanto_h)
	dw BANK(Stand_h)
	dw BANK(BlueForest_h) ; UNUSED_MAP_0B
	dw BANK(NorthCity_h)  ; UNUSED_MAP_6E
	dw BANK(Sugar_h)      ; UNUSED_MAP_6F
	dw BANK(MtFuji_h)  ; UNUSED_MAP_ED
	dw BANK(Route1_h)
	dw BANK(Route1P2_h)   ; UNUSED_MAP_6A
	dw BANK(Route2_h)
	dw BANK(Route3_h)
	dw BANK(Route4_h)
	dw BANK(Route5_h)
	dw BANK(Route6_h)
	dw BANK(Route7_h)
	dw BANK(Route8_h)
	dw BANK(Route9_h)
	dw BANK(Route10_h)
	dw BANK(Route11_h)
	dw BANK(Route12_h)
	dw BANK(Route13_h)
	dw BANK(Route14_h)
	dw BANK(Route15_h)
	dw BANK(Route16_h)
	dw BANK(Route17_h)
	dw BANK(Route18_h)
	dw BANK(Route19_h)
	dw BANK(Route20_h)
	dw BANK(Route21_h)
	dw BANK(Route22_h)
	dw BANK(Route23_h)
	dw BANK(Route24_h)
	dw BANK(Route25_h)
	dw BANK(Route26_h)                 ; UNUSED_MAP_CD
	dw BANK(Route29_h)                 ; UNUSED_MAP_CE
	dw BANK(Route30_h)                 ; UNUSED_MAP_E7
	dw BANK(RedsHouse1F_h)
	dw BANK(RedsHouse2F_h)
	dw BANK(BluesHouse_h)
	dw BANK(OaksLab_h)
	dw BANK(SilentHillPokecenter_h)    ; UNUSED_MAP_69
	dw BANK(Route1Gate1F_h)            ; UNUSED_MAP_6B
	dw BANK(Route23Gate_h)             ; UNUSED_MAP_75
	dw BANK(SilentHills_h)             ; UNUSED_MAP_6D
	dw BANK(OldCityPokecenter1F_h)
	dw BANK(OldCityMart_h)
	dw BANK(OldCitySchool_h)
	dw BANK(OldCityHouse_h)
	dw BANK(OldCityGym_h)
	dw BANK(OldCityMuseum_h)
	dw BANK(OldCityTower1F_h)
	dw BANK(OldCityTower2F_h)
	dw BANK(OldCityTower3F_h)
	dw BANK(OldCityTower4F_h)
	dw BANK(OldCityTower5F_h)
	dw BANK(OldCityKurtsHouse_h)
	dw BANK(OldCityPokecenter2F_h)
	dw BANK(BillsHouse_h)
	dw BANK(Route2Gate_h)
	dw BANK(Route2House_h)
	dw BANK(ViridianForestSouthGate_h)
	dw BANK(Museum2F_h)
	dw BANK(PewterGym_h)
	dw BANK(PewterNidoranHouse_h)
	dw BANK(PewterMart_h)
	dw BANK(PewterSpeechHouse_h)
	dw BANK(PewterPokecenter_h)
	dw BANK(WestGate_h)                ; UNUSED_MAP_70
	dw BANK(MtMoon1F_h)
	dw BANK(MtMoonB1F_h)
	dw BANK(MtMoonB2F_h)
	dw BANK(CeruleanTrashedHouse_h)
	dw BANK(CeruleanTradeHouse_h)
	dw BANK(CeruleanPokecenter_h)
	dw BANK(CeruleanGym_h)
	dw BANK(BikeShop_h)
	dw BANK(CeruleanMart_h)
	dw BANK(Route14Gate_h)
	dw BANK(MtMoonPokecenter_h)
	dw BANK(CeruleanTrashedHouse_h)
	dw BANK(Route5Gate_h)
	dw BANK(UndergroundPathRoute5_h)
	dw BANK(Daycare_h)
	dw BANK(Route6Gate_h)
	dw BANK(UndergroundPathRoute6_h)
	dw BANK(UndergroundPathRoute6_h) ; UNDERGROUND_PATH_ROUTE_6_COPY
	dw BANK(Route7Gate_h)
	dw BANK(UndergroundPathRoute7_h)
	dw BANK(UndergroundPathRoute7Copy_h)
	dw BANK(Route8Gate_h)
	dw BANK(UndergroundPathRoute8_h)
	dw BANK(RockTunnelPokecenter_h)
	dw BANK(RockTunnel1F_h)
	dw BANK(PowerPlant_h)
	dw BANK(Route11Gate1F_h)
	dw BANK(DiglettsCaveRoute11_h)
	dw BANK(Route11Gate2F_h)
	dw BANK(VermilionPokecenter_h)
	dw BANK(PokemonFanClub_h)
	dw BANK(VermilionMart_h)
	dw BANK(VermilionGym_h)
	dw BANK(VermilionPidgeyHouse_h)
	dw BANK(VermilionDock_h)
	dw BANK(SSAnne1F_h)
	dw BANK(SSAnne2F_h)
	dw BANK(SSAnne3F_h)
	dw BANK(SSAnneB1F_h)
	dw BANK(SSAnneBow_h)
	dw BANK(SSAnneKitchen_h)
	dw BANK(SSAnneCaptainsRoom_h)
	dw BANK(SSAnne1FRooms_h)
	dw BANK(SSAnne2FRooms_h)
	dw BANK(SSAnneB1FRooms_h)
	dw BANK(VictoryRoad1F_h)
	dw BANK(LancesRoom_h)
	dw BANK(HallOfFame_h)
	dw BANK(UndergroundPathNorthSouth_h)
	dw BANK(ChampionsRoom_h)
	dw BANK(UndergroundPathWestEast_h)
	dw BANK(CeladonMart1F_h)
	dw BANK(CeladonMart2F_h)
	dw BANK(CeladonMart3F_h)
	dw BANK(CeladonMart4F_h)
	dw BANK(CeladonMartRoof_h)
	dw BANK(CeladonMartElevator_h)
	dw BANK(CeladonMansion1F_h)
	dw BANK(CeladonMansion2F_h)
	dw BANK(CeladonMansion3F_h)
	dw BANK(CeladonMansionRoof_h)
	dw BANK(CeladonMansionRoofHouse_h)
	dw BANK(CeladonPokecenter_h)
	dw BANK(CeladonGym_h)
	dw BANK(GameCorner_h)
	dw BANK(CeladonMart5F_h)
	dw BANK(GameCornerPrizeRoom_h)
	dw BANK(CeladonDiner_h)
	dw BANK(CeladonChiefHouse_h)
	dw BANK(CeladonHotel_h)
	dw BANK(LavenderPokecenter_h)
	dw BANK(Route9Gate_h) ; UNUSED_MAP_72
	dw BANK(Route12Gate_h)
	dw BANK(Route24Gate_h) ; UNUSED_MAP_CC
	dw BANK(PokemonTower6F_h)
	dw BANK(PokemonTower7F_h)
	dw BANK(MrFujisHouse_h)
	dw BANK(LavenderMart_h)
	dw BANK(LavenderCuboneHouse_h)
	dw BANK(FuchsiaMart_h)
	dw BANK(FuchsiaBillsGrandpasHouse_h)
	dw BANK(FuchsiaPokecenter_h)
	dw BANK(WardensHouse_h)
	dw BANK(Route16Gate_h)
	dw BANK(Route18Gate_h)
	dw BANK(SafariZoneGate_h)
	dw BANK(FuchsiaGym_h)
	dw BANK(FuchsiaMeetingRoom_h)
	dw BANK(SeafoamIslandsB1F_h)
	dw BANK(SeafoamIslandsB2F_h)
	dw BANK(SeafoamIslandsB3F_h)
	dw BANK(SeafoamIslandsB4F_h)
	dw BANK(VermilionOldRodHouse_h)
	dw BANK(FuchsiaGoodRodHouse_h)
	dw BANK(PokemonMansion1F_h)
	dw BANK(CinnabarGym_h)
	dw BANK(CinnabarLab_h)
	dw BANK(CinnabarLabTradeRoom_h)
	dw BANK(CinnabarLabMetronomeRoom_h)
	dw BANK(CinnabarLabFossilRoom_h)
	dw BANK(CinnabarPokecenter_h)
	dw BANK(CinnabarMart_h)
	dw BANK(CinnabarMart_h)
	dw BANK(IndigoPlateauLobby_h)
	dw BANK(CopycatsHouse1F_h)
	dw BANK(CopycatsHouse2F_h)
	dw BANK(FightingDojo_h)
	dw BANK(SaffronGym_h)
	dw BANK(SaffronPidgeyHouse_h)
	dw BANK(SaffronMart_h)
	dw BANK(SilphCo1F_h)
	dw BANK(SaffronPokecenter_h)
	dw BANK(MrPsychicsHouse_h)
	dw BANK(Route20Gate_h) ; UNUSED_MAP_73
	dw BANK(Route21Gate_h) ; UNUSED_MAP_74
	dw BANK(Route15Gate2F_h)
	dw BANK(Route16Gate2F_h)
	dw BANK(Route16FlyHouse_h)
	dw BANK(Route12SuperRodHouse_h)
	dw BANK(Route18Gate2F_h)
	dw BANK(SeafoamIslands1F_h)
	dw BANK(Route22Gate_h)
	dw BANK(VictoryRoad2F_h)
	dw BANK(VermilionTradeHouse_h)
	dw BANK(DiglettsCave_h)
	dw BANK(VictoryRoad3F_h)
	dw BANK(RocketHideoutB1F_h)
	dw BANK(RocketHideoutB2F_h)
	dw BANK(RocketHideoutB3F_h)
	dw BANK(RocketHideoutB4F_h)
	dw BANK(RocketHideoutElevator_h)
	dw BANK(SilphCo2F_h)
	dw BANK(SilphCo3F_h)
	dw BANK(SilphCo4F_h)
	dw BANK(SilphCo5F_h)
	dw BANK(SilphCo6F_h)
	dw BANK(SilphCo7F_h)
	dw BANK(SilphCo8F_h)
	dw BANK(PokemonMansion2F_h)
	dw BANK(PokemonMansion3F_h)
	dw BANK(PokemonMansionB1F_h)
	dw BANK(SafariZoneEast_h)
	dw BANK(SafariZoneNorth_h)
	dw BANK(SafariZoneWest_h)
	dw BANK(SafariZoneCenter_h)
	dw BANK(SafariZoneCenterRestHouse_h)
	dw BANK(SafariZoneSecretHouse_h)
	dw BANK(SafariZoneWestRestHouse_h)
	dw BANK(SafariZoneEastRestHouse_h)
	dw BANK(SafariZoneNorthRestHouse_h)
	dw BANK(CeruleanCave2F_h)
	dw BANK(CeruleanCaveB1F_h)
	dw BANK(CeruleanCave1F_h)
	dw BANK(NameRatersHouse_h)
	dw BANK(CeruleanBadgeHouse_h)
	dw BANK(RockTunnelB1F_h)
	dw BANK(SilphCo9F_h)
	dw BANK(SilphCo10F_h)
	dw BANK(SilphCo11F_h)
	dw BANK(SilphCoElevator_h)
	ASSERT @ - MapHeaderBanks == UNUSED_MAP_EE * 2
IF DEF(_MBC5_TEST)
	dw $1ff ; diagnostic only: no game map is moved
ELSE
	dw $11 ; UNUSED_MAP_EE
ENDC
	dw BANK(TradeCenter_h)
	dw BANK(Colosseum_h)
	ASSERT @ - MapHeaderBanks == UNUSED_MAP_F1 * 2
IF DEF(_MBC5_TEST)
	dw $100 ; diagnostic only: no game map is moved
ELSE
	dw $11 ; UNUSED_MAP_F1
ENDC
	dw $11 ; UNUSED_MAP_F2
	dw $11 ; UNUSED_MAP_F3
	dw $11 ; UNUSED_MAP_F4
	dw BANK(LoreleisRoom_h)
	dw BANK(BrunosRoom_h)
	dw BANK(AgathasRoom_h)
	assert_table_length NUM_MAPS


; Region 2 map header banks (same two-byte format).
Region2MapHeaderBanks::
;    dw BANK(PalletTown_h)
;    dw BANK(Route1Kanto_h)
;    dw BANK(PalletHouse_h)
    ASSERT @ - Region2MapHeaderBanks == NUM_REGION2_MAPS * 2

; Return the ROM bank containing the requested map header.
; Input:  BC = zero-extended map ID
; Output: A = bank low byte, B = bank high bit
; Requires BANK(MapHeaderBanks) to be selected.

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
    add hl, bc
    ld a, [hli]
    ld b, [hl]
    ret

ASSERT BANK(MapHeaderBanks) == BANK(GetMapHeaderBankByGroup)
ASSERT BANK(Region2MapHeaderBanks) == BANK(GetMapHeaderBankByGroup)
ASSERT BANK(GetMapHeaderBankByGroup) < $100

POPS
