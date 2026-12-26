; Evos+moves data structure:
; - Evolution methods (targets use internal species IDs, never DEX_* IDs):
;    * db EVOLVE_LEVEL, level, species
;    * db EVOLVE_ITEM, used item, min level (1), species
;    * db EVOLVE_TRADE, min level (1), species
; - db 0 ; no more evolutions
; - Learnset (in increasing level order):
;    * db level, move
; - db 0 ; no more level-up moves

; Derive an evolution graph from the same records used by gameplay.
; The pointer index is the internal species ID, not the Pokédex number.
DEF _dex_evo_graph_species = 1
MACRO dex_evo_pointer
	DEF \1_GRAPH_ID EQU _dex_evo_graph_species
	DEF _dex_evo_graph_species += 1
	dw \1
ENDM

; Graph records: source, method, requirement, minimum level, destination.
; The extra section is dedicated to the Pokédex. The original evolution
; bytes remain in their original bank and order. Use dex_evo_pointer for
; new species and dex_evo_record for new evolutions so the graph stays in sync.
PUSHS
SECTION FRAGMENT "Pokedex Evolution Edges", ROMX
PokedexEvolutionEdges::
POPS

MACRO dex_evo_record
	PUSHS
	SECTION FRAGMENT "Pokedex Evolution Edges", ROMX
	IF \2 == EVOLVE_ITEM
		db \1_GRAPH_ID, \2, \3, \4, \5
	ELSE
		db \1_GRAPH_ID, \2, \3, 1, \4
	ENDC
	POPS
	SHIFT
	db \#
ENDM

EvosMovesPointerTable:
	table_width 2
	dex_evo_pointer RhydonEvosMoves
	dex_evo_pointer KangaskhanEvosMoves
	dex_evo_pointer NidoranMEvosMoves
	dex_evo_pointer ClefairyEvosMoves
	dex_evo_pointer SpearowEvosMoves
	dex_evo_pointer VoltorbEvosMoves
	dex_evo_pointer NidokingEvosMoves
	dex_evo_pointer SlowbroEvosMoves
	dex_evo_pointer IvysaurEvosMoves
	dex_evo_pointer ExeggutorEvosMoves
	dex_evo_pointer LickitungEvosMoves
	dex_evo_pointer ExeggcuteEvosMoves
	dex_evo_pointer GrimerEvosMoves
	dex_evo_pointer GengarEvosMoves
	dex_evo_pointer NidoranFEvosMoves
	dex_evo_pointer NidoqueenEvosMoves
	dex_evo_pointer CuboneEvosMoves
	dex_evo_pointer RhyhornEvosMoves
	dex_evo_pointer LaprasEvosMoves
	dex_evo_pointer ArcanineEvosMoves
	dex_evo_pointer MewEvosMoves
	dex_evo_pointer GyaradosEvosMoves
	dex_evo_pointer ShellderEvosMoves
	dex_evo_pointer TentacoolEvosMoves
	dex_evo_pointer GastlyEvosMoves
	dex_evo_pointer ScytherEvosMoves
	dex_evo_pointer StaryuEvosMoves
	dex_evo_pointer BlastoiseEvosMoves
	dex_evo_pointer PinsirEvosMoves
	dex_evo_pointer TangelaEvosMoves
	dex_evo_pointer HappaEvosMoves
	dex_evo_pointer HanamoguraEvosMoves
	dex_evo_pointer GrowlitheEvosMoves
	dex_evo_pointer OnixEvosMoves
	dex_evo_pointer FearowEvosMoves
	dex_evo_pointer PidgeyEvosMoves
	dex_evo_pointer SlowpokeEvosMoves
	dex_evo_pointer KadabraEvosMoves
	dex_evo_pointer GravelerEvosMoves
	dex_evo_pointer ChanseyEvosMoves
	dex_evo_pointer MachokeEvosMoves
	dex_evo_pointer MrMimeEvosMoves
	dex_evo_pointer HitmonleeEvosMoves
	dex_evo_pointer HitmonchanEvosMoves
	dex_evo_pointer ArbokEvosMoves
	dex_evo_pointer ParasectEvosMoves
	dex_evo_pointer PsyduckEvosMoves
	dex_evo_pointer DrowzeeEvosMoves
	dex_evo_pointer GolemEvosMoves
	dex_evo_pointer HanaryuEvosMoves
	dex_evo_pointer MagmarEvosMoves
	dex_evo_pointer HonogumaEvosMoves
	dex_evo_pointer ElectabuzzEvosMoves
	dex_evo_pointer MagnetonEvosMoves
	dex_evo_pointer KoffingEvosMoves
	dex_evo_pointer BorubeaEvosMoves
	dex_evo_pointer MankeyEvosMoves
	dex_evo_pointer SeelEvosMoves
	dex_evo_pointer DiglettEvosMoves
	dex_evo_pointer TaurosEvosMoves
	dex_evo_pointer DainabeaEvosMoves
	dex_evo_pointer KurusuEvosMoves
	dex_evo_pointer AkuaEvosMoves
	dex_evo_pointer FarfetchdEvosMoves
	dex_evo_pointer VenonatEvosMoves
	dex_evo_pointer DragoniteEvosMoves
	dex_evo_pointer AkueriaEvosMoves
	dex_evo_pointer HohoEvosMoves
	dex_evo_pointer BoboEvosMoves
	dex_evo_pointer DoduoEvosMoves
	dex_evo_pointer PoliwagEvosMoves
	dex_evo_pointer JynxEvosMoves
	dex_evo_pointer MoltresEvosMoves
	dex_evo_pointer ArticunoEvosMoves
	dex_evo_pointer ZapdosEvosMoves
	dex_evo_pointer DittoEvosMoves
	dex_evo_pointer MeowthEvosMoves
	dex_evo_pointer KrabbyEvosMoves
	dex_evo_pointer PachimeEvosMoves
	dex_evo_pointer MokokoEvosMoves
	dex_evo_pointer DenryuEvosMoves
	dex_evo_pointer VulpixEvosMoves
	dex_evo_pointer NinetalesEvosMoves
	dex_evo_pointer PikachuEvosMoves
	dex_evo_pointer RaichuEvosMoves
	dex_evo_pointer MikonEvosMoves
	dex_evo_pointer MonjaEvosMoves
	dex_evo_pointer DratiniEvosMoves
	dex_evo_pointer DragonairEvosMoves
	dex_evo_pointer KabutoEvosMoves
	dex_evo_pointer KabutopsEvosMoves
	dex_evo_pointer HorseaEvosMoves
	dex_evo_pointer SeadraEvosMoves
	dex_evo_pointer JaranraEvosMoves
	dex_evo_pointer HaneiEvosMoves
	dex_evo_pointer SandshrewEvosMoves
	dex_evo_pointer SandslashEvosMoves
	dex_evo_pointer OmanyteEvosMoves
	dex_evo_pointer OmastarEvosMoves
	dex_evo_pointer JigglypuffEvosMoves
	dex_evo_pointer WigglytuffEvosMoves
	dex_evo_pointer EeveeEvosMoves
	dex_evo_pointer FlareonEvosMoves
	dex_evo_pointer JolteonEvosMoves
	dex_evo_pointer VaporeonEvosMoves
	dex_evo_pointer MachopEvosMoves
	dex_evo_pointer ZubatEvosMoves
	dex_evo_pointer EkansEvosMoves
	dex_evo_pointer ParasEvosMoves
	dex_evo_pointer PoliwhirlEvosMoves
	dex_evo_pointer PoliwrathEvosMoves
	dex_evo_pointer WeedleEvosMoves
	dex_evo_pointer KakunaEvosMoves
	dex_evo_pointer BeedrillEvosMoves
	dex_evo_pointer PukuEvosMoves
	dex_evo_pointer DodrioEvosMoves
	dex_evo_pointer PrimeapeEvosMoves
	dex_evo_pointer DugtrioEvosMoves
	dex_evo_pointer VenomothEvosMoves
	dex_evo_pointer DewgongEvosMoves
	dex_evo_pointer ShibirfuguEvosMoves
	dex_evo_pointer PichuEvosMoves
	dex_evo_pointer CaterpieEvosMoves
	dex_evo_pointer MetapodEvosMoves
	dex_evo_pointer ButterfreeEvosMoves
	dex_evo_pointer MachampEvosMoves
	dex_evo_pointer PyEvosMoves
	dex_evo_pointer GolduckEvosMoves
	dex_evo_pointer HypnoEvosMoves
	dex_evo_pointer GolbatEvosMoves
	dex_evo_pointer MewtwoEvosMoves
	dex_evo_pointer SnorlaxEvosMoves
	dex_evo_pointer MagikarpEvosMoves
	dex_evo_pointer PupurinEvosMoves
	dex_evo_pointer MizuoEvosMoves
	dex_evo_pointer MukEvosMoves
	dex_evo_pointer NeitiEvosMoves
	dex_evo_pointer KinglerEvosMoves
	dex_evo_pointer CloysterEvosMoves
	dex_evo_pointer NatioEvosMoves
	dex_evo_pointer ElectrodeEvosMoves
	dex_evo_pointer ClefableEvosMoves
	dex_evo_pointer WeezingEvosMoves
	dex_evo_pointer PersianEvosMoves
	dex_evo_pointer MarowakEvosMoves
	dex_evo_pointer GyopinEvosMoves
	dex_evo_pointer HaunterEvosMoves
	dex_evo_pointer AbraEvosMoves
	dex_evo_pointer AlakazamEvosMoves
	dex_evo_pointer PidgeottoEvosMoves
	dex_evo_pointer PidgeotEvosMoves
	dex_evo_pointer StarmieEvosMoves
	dex_evo_pointer BulbasaurEvosMoves
	dex_evo_pointer VenusaurEvosMoves
	dex_evo_pointer TentacruelEvosMoves
	dex_evo_pointer MariruEvosMoves
	dex_evo_pointer GoldeenEvosMoves
	dex_evo_pointer SeakingEvosMoves
	dex_evo_pointer Manbo1EvosMoves
	dex_evo_pointer IkariEvosMoves
	dex_evo_pointer GurotesuEvosMoves
	dex_evo_pointer EkushinguEvosMoves
	dex_evo_pointer PonytaEvosMoves
	dex_evo_pointer RapidashEvosMoves
	dex_evo_pointer RattataEvosMoves
	dex_evo_pointer RaticateEvosMoves
	dex_evo_pointer NidorinoEvosMoves
	dex_evo_pointer NidorinaEvosMoves
	dex_evo_pointer GeodudeEvosMoves
	dex_evo_pointer PorygonEvosMoves
	dex_evo_pointer AerodactylEvosMoves
	dex_evo_pointer ParaEvosMoves
	dex_evo_pointer MagnemiteEvosMoves
	dex_evo_pointer KokumoEvosMoves
	dex_evo_pointer TsuheddoEvosMoves
	dex_evo_pointer CharmanderEvosMoves
	dex_evo_pointer SquirtleEvosMoves
	dex_evo_pointer CharmeleonEvosMoves
	dex_evo_pointer WartortleEvosMoves
	dex_evo_pointer CharizardEvosMoves
	dex_evo_pointer YoroidoriEvosMoves
	dex_evo_pointer FossilKabutopsEvosMoves
	dex_evo_pointer FossilAerodactylEvosMoves
	dex_evo_pointer MonGhostEvosMoves
	dex_evo_pointer OddishEvosMoves
	dex_evo_pointer GloomEvosMoves
	dex_evo_pointer VileplumeEvosMoves
	dex_evo_pointer BellsproutEvosMoves
	dex_evo_pointer WeepinbellEvosMoves
	dex_evo_pointer VictreebelEvosMoves
	dex_evo_pointer AnimonEvosMoves
	dex_evo_pointer HinazuEvosMoves
	dex_evo_pointer SaniEvosMoves
	dex_evo_pointer PaonEvosMoves
	dex_evo_pointer DonfanEvosMoves
	dex_evo_pointer TsuinzuEvosMoves
	dex_evo_pointer KirinrikiEvosMoves
	dex_evo_pointer PeintaEvosMoves
	dex_evo_pointer KonyaEvosMoves
	dex_evo_pointer RinrinEvosMoves
	dex_evo_pointer BerurunEvosMoves
	dex_evo_pointer NyorotonoEvosMoves
	dex_evo_pointer YadokinguEvosMoves
	dex_evo_pointer AnnonEvosMoves
	dex_evo_pointer RedibaEvosMoves
	dex_evo_pointer MitsuboshiEvosMoves
	dex_evo_pointer PuchikonEvosMoves
	dex_evo_pointer EfiEvosMoves
	dex_evo_pointer BurakkiEvosMoves
	dex_evo_pointer TabanEvosMoves
	dex_evo_pointer BetobebiEvosMoves
	dex_evo_pointer TeppouoEvosMoves
	dex_evo_pointer OkutanEvosMoves
	dex_evo_pointer GonguEvosMoves
	dex_evo_pointer KapoeraEvosMoves
	dex_evo_pointer PudiEvosMoves
	dex_evo_pointer HanekoEvosMoves
	dex_evo_pointer PoponekoEvosMoves
	dex_evo_pointer WatanekoEvosMoves
	dex_evo_pointer BaririnaEvosMoves
	dex_evo_pointer RippuEvosMoves
	dex_evo_pointer ErebebiEvosMoves
	dex_evo_pointer BubyiEvosMoves
	dex_evo_pointer KireihanaEvosMoves
	dex_evo_pointer TsubomittoEvosMoves
	dex_evo_pointer MirutankuEvosMoves
	dex_evo_pointer BomushikaEvosMoves
	dex_evo_pointer GifutoEvosMoves
	dex_evo_pointer KotoraEvosMoves
	dex_evo_pointer RaitoraEvosMoves
	dex_evo_pointer MadamuEvosMoves
	dex_evo_pointer NorowaraEvosMoves
	dex_evo_pointer KyonpanEvosMoves
	dex_evo_pointer YamikarasuEvosMoves
	dex_evo_pointer HappiEvosMoves
	dex_evo_pointer ShizasuEvosMoves
	dex_evo_pointer PurakkusuEvosMoves
	dex_evo_pointer DebiruEvosMoves
	dex_evo_pointer HerugaEvosMoves
	dex_evo_pointer UrufumanEvosMoves
	dex_evo_pointer WaurufuEvosMoves
	dex_evo_pointer Porigon2EvosMoves
	dex_evo_pointer NameruEvosMoves
	dex_evo_pointer HaganeruEvosMoves
	dex_evo_pointer KingudoraEvosMoves
	dex_evo_pointer RaiEvosMoves
	dex_evo_pointer EnEvosMoves
	dex_evo_pointer SuiEvosMoves
	dex_evo_pointer NyuraEvosMoves
	dex_evo_pointer HououEvosMoves
	dex_evo_pointer TogepiEvosMoves
	dex_evo_pointer BuluEvosMoves
	dex_evo_pointer TeiruEvosMoves
	dex_evo_pointer RiifiEvosMoves
	assert_table_length NUM_POKEMON_INDEXES

RhydonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, STOMP
	db 35, TAIL_WHIP
	db 40, FURY_ATTACK
	db 48, HORN_DRILL
	db 55, LEER
	db 64, TAKE_DOWN
	db 0

KangaskhanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 26, BITE
	db 31, TAIL_WHIP
	db 36, MEGA_PUNCH
	db 41, LEER
	db 46, DIZZY_PUNCH
	db 0

NidoranMEvosMoves:
; Evolutions
	dex_evo_record NidoranMEvosMoves, EVOLVE_LEVEL, 16, NIDORINO
	db 0
; Learnset
	db 8, HORN_ATTACK
	db 14, POISON_STING
	db 21, FOCUS_ENERGY
	db 29, FURY_ATTACK
	db 36, HORN_DRILL
	db 43, DOUBLE_KICK
	db 0

ClefairyEvosMoves:
; Evolutions
	dex_evo_record ClefairyEvosMoves, EVOLVE_ITEM, MOON_STONE, 1, CLEFABLE
	db 0
; Learnset
	db 13, SING
	db 18, DOUBLESLAP
	db 24, MINIMIZE
	db 31, METRONOME
	db 39, DEFENSE_CURL
	db 48, LIGHT_SCREEN
	db 0

SpearowEvosMoves:
; Evolutions
	dex_evo_record SpearowEvosMoves, EVOLVE_LEVEL, 20, FEAROW
	db 0
; Learnset
	db 9, LEER
	db 15, FURY_ATTACK
	db 22, MIRROR_MOVE
	db 29, DRILL_PECK
	db 36, AGILITY
	db 0

VoltorbEvosMoves:
; Evolutions
	dex_evo_record VoltorbEvosMoves, EVOLVE_LEVEL, 30, ELECTRODE
	db 0
; Learnset
	db 17, SONICBOOM
	db 22, SELFDESTRUCT
	db 29, LIGHT_SCREEN
	db 36, SWIFT
	db 43, EXPLOSION
	db 0

NidokingEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, HORN_ATTACK
	db 14, POISON_STING
	db 23, THRASH
	db 0

SlowbroEvosMoves:
; Evolutions
	db 0
; Learnset
	db 18, DISABLE
	db 22, HEADBUTT
	db 27, GROWL
	db 33, WATER_GUN
	db 37, WITHDRAW
	db 44, AMNESIA
	db 55, PSYCHIC_M
	db 0

IvysaurEvosMoves:
; Evolutions
	dex_evo_record IvysaurEvosMoves, EVOLVE_LEVEL, 32, VENUSAUR
	db 0
; Learnset
	db 7, LEECH_SEED
	db 13, VINE_WHIP
	db 22, POISONPOWDER
	db 30, RAZOR_LEAF
	db 38, GROWTH
	db 46, SLEEP_POWDER
	db 54, SOLARBEAM
	db 0

ExeggutorEvosMoves:
; Evolutions
	db 0
; Learnset
	db 28, STOMP
	db 0

LickitungEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, STOMP
	db 15, DISABLE
	db 23, DEFENSE_CURL
	db 31, SLAM
	db 39, SCREECH
	db 0

ExeggcuteEvosMoves:
; Evolutions
	dex_evo_record ExeggcuteEvosMoves, EVOLVE_ITEM, LEAF_STONE, 1, EXEGGUTOR
	db 0
; Learnset
	db 25, REFLECT
	db 28, LEECH_SEED
	db 32, STUN_SPORE
	db 37, POISONPOWDER
	db 42, SOLARBEAM
	db 48, SLEEP_POWDER
	db 0

GrimerEvosMoves:
; Evolutions
	dex_evo_record GrimerEvosMoves, EVOLVE_LEVEL, 38, MUK
	db 0
; Learnset
	db 30, POISON_GAS
	db 33, MINIMIZE
	db 37, SLUDGE
	db 42, HARDEN
	db 48, SCREECH
	db 55, ACID_ARMOR
	db 0

GengarEvosMoves:
; Evolutions
	db 0
; Learnset
	db 29, HYPNOSIS
	db 38, DREAM_EATER
	db 0

NidoranFEvosMoves:
; Evolutions
	dex_evo_record NidoranFEvosMoves, EVOLVE_LEVEL, 16, NIDORINA
	db 0
; Learnset
	db 8, SCRATCH
	db 14, POISON_STING
	db 21, TAIL_WHIP
	db 29, BITE
	db 36, FURY_SWIPES
	db 43, DOUBLE_KICK
	db 0

NidoqueenEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, SCRATCH
	db 14, POISON_STING
	db 23, BODY_SLAM
	db 0

CuboneEvosMoves:
; Evolutions
	dex_evo_record CuboneEvosMoves, EVOLVE_LEVEL, 28, MAROWAK
	db 0
; Learnset
	db 25, LEER
	db 31, FOCUS_ENERGY
	db 38, THRASH
	db 43, BONEMERANG
	db 46, RAGE
	db 0

RhyhornEvosMoves:
; Evolutions
	dex_evo_record RhyhornEvosMoves, EVOLVE_LEVEL, 42, RHYDON
	db 0
; Learnset
	db 30, STOMP
	db 35, TAIL_WHIP
	db 40, FURY_ATTACK
	db 45, HORN_DRILL
	db 50, LEER
	db 55, TAKE_DOWN
	db 0

LaprasEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, SING
	db 20, MIST
	db 25, BODY_SLAM
	db 31, CONFUSE_RAY
	db 38, ICE_BEAM
	db 46, HYDRO_PUMP
	db 0

ArcanineEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MewEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, TRANSFORM
	db 20, MEGA_PUNCH
	db 30, METRONOME
	db 40, PSYCHIC_M
	db 0

GyaradosEvosMoves:
; Evolutions
	db 0
; Learnset
	db 20, BITE
	db 25, DRAGON_RAGE
	db 32, LEER
	db 41, HYDRO_PUMP
	db 52, HYPER_BEAM
	db 0

ShellderEvosMoves:
; Evolutions
	dex_evo_record ShellderEvosMoves, EVOLVE_ITEM, WATER_STONE, 1, CLOYSTER
	db 0
; Learnset
	db 18, SUPERSONIC
	db 23, CLAMP
	db 30, AURORA_BEAM
	db 39, LEER
	db 50, ICE_BEAM
	db 0

TentacoolEvosMoves:
; Evolutions
	dex_evo_record TentacoolEvosMoves, EVOLVE_LEVEL, 30, TENTACRUEL
	db 0
; Learnset
	db 7, SUPERSONIC
	db 13, WRAP
	db 18, POISON_STING
	db 22, WATER_GUN
	db 27, CONSTRICT
	db 33, BARRIER
	db 40, SCREECH
	db 48, HYDRO_PUMP
	db 0

GastlyEvosMoves:
; Evolutions
	dex_evo_record GastlyEvosMoves, EVOLVE_LEVEL, 25, HAUNTER
	db 0
; Learnset
	db 27, HYPNOSIS
	db 35, DREAM_EATER
	db 0

ScytherEvosMoves:
; Evolutions
	db 0
; Learnset
	db 17, LEER
	db 20, FOCUS_ENERGY
	db 24, DOUBLE_TEAM
	db 29, SLASH
	db 35, SWORDS_DANCE
	db 42, AGILITY
	db 0

StaryuEvosMoves:
; Evolutions
	dex_evo_record StaryuEvosMoves, EVOLVE_ITEM, WATER_STONE, 1, STARMIE
	db 0
; Learnset
	db 17, WATER_GUN
	db 22, HARDEN
	db 27, RECOVER
	db 32, SWIFT
	db 37, MINIMIZE
	db 42, LIGHT_SCREEN
	db 47, HYDRO_PUMP
	db 0

BlastoiseEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, BUBBLE
	db 15, WATER_GUN
	db 24, BITE
	db 31, WITHDRAW
	db 42, SKULL_BASH
	db 52, HYDRO_PUMP
	db 0

PinsirEvosMoves:
; Evolutions
	db 0
; Learnset
	db 25, SEISMIC_TOSS
	db 30, GUILLOTINE
	db 36, FOCUS_ENERGY
	db 43, HARDEN
	db 49, SLASH
	db 54, SWORDS_DANCE
	db 0

TangelaEvosMoves:
; Evolutions
	dex_evo_record TangelaEvosMoves, EVOLVE_LEVEL, 44, JARANRA
	db 0
; Learnset
	db 29, ABSORB
	db 32, POISONPOWDER
	db 36, STUN_SPORE
	db 39, SLEEP_POWDER
	db 45, SLAM
	db 49, GROWTH
	db 0

HappaEvosMoves:
; Evolutions
	dex_evo_record HappaEvosMoves, EVOLVE_LEVEL, 16, HANAMOGURA
	db 0 ; no more evolutions
; Learnset
	db  1, TACKLE
	db  3, GROWTH
	db  6, LEECH_SEED
	db 10, RAZOR_LEAF
	db 15, STUN_SPORE
	db 21, SLEEP_POWDER
	db 28, SLAM
	db 36, POISONPOWDER
	db 55, SOLARBEAM
	db 0 ; no more level-up moves

HanamoguraEvosMoves:
; Evolutions
	dex_evo_record HanamoguraEvosMoves, EVOLVE_LEVEL, 31, HANARYU
	db 0 ; no more evolutions
; Learnset
	db  1, TACKLE
	db  3, GROWTH
	db  6, LEECH_SEED
	db 10, RAZOR_LEAF
	db 15, STUN_SPORE
	db 21, SLEEP_POWDER
	db 28, SLAM
	db 36, POISONPOWDER
	db 55, SOLARBEAM
	db 0 ; no more level-up moves

GrowlitheEvosMoves:
; Evolutions
	dex_evo_record GrowlitheEvosMoves, EVOLVE_ITEM, FIRE_STONE, 1, ARCANINE
	db 0
; Learnset
	db 18, EMBER
	db 23, LEER
	db 30, TAKE_DOWN
	db 39, AGILITY
	db 50, FLAMETHROWER
	db 0

OnixEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, BIND
	db 19, ROCK_THROW
	db 25, RAGE
	db 33, SLAM
	db 43, HARDEN
	db 0

FearowEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, LEER
	db 15, FURY_ATTACK
	db 25, MIRROR_MOVE
	db 34, DRILL_PECK
	db 43, AGILITY
	db 0

PidgeyEvosMoves:
; Evolutions
	dex_evo_record PidgeyEvosMoves, EVOLVE_LEVEL, 18, PIDGEOTTO
	db 0
; Learnset
	db 5, SAND_ATTACK
	db 12, QUICK_ATTACK
	db 19, WHIRLWIND
	db 28, WING_ATTACK
	db 36, AGILITY
	db 44, MIRROR_MOVE
	db 0

SlowpokeEvosMoves:
; Evolutions
	dex_evo_record SlowpokeEvosMoves, EVOLVE_LEVEL, 37, SLOWBRO
	db 0
; Learnset
	db 18, DISABLE
	db 22, HEADBUTT
	db 27, GROWL
	db 33, WATER_GUN
	db 40, AMNESIA
	db 48, PSYCHIC_M
	db 0

KadabraEvosMoves:
; Evolutions
	dex_evo_record KadabraEvosMoves, EVOLVE_TRADE, 1, ALAKAZAM
	db 0
; Learnset
	db 16, CONFUSION
	db 20, DISABLE
	db 27, PSYBEAM
	db 31, RECOVER
	db 38, PSYCHIC_M
	db 42, REFLECT
	db 0

GravelerEvosMoves:
; Evolutions
	dex_evo_record GravelerEvosMoves, EVOLVE_TRADE, 1, GOLEM
	db 0
; Learnset
	db 11, DEFENSE_CURL
	db 16, ROCK_THROW
	db 21, SELFDESTRUCT
	db 29, HARDEN
	db 36, EARTHQUAKE
	db 43, EXPLOSION
	db 0

ChanseyEvosMoves:
; Evolutions
	db 0
; Learnset
	db 24, SING
	db 30, GROWL
	db 38, MINIMIZE
	db 44, DEFENSE_CURL
	db 48, LIGHT_SCREEN
	db 54, DOUBLE_EDGE
	db 0

MachokeEvosMoves:
; Evolutions
	dex_evo_record MachokeEvosMoves, EVOLVE_TRADE, 1, MACHAMP
	db 0
; Learnset
	db 20, LOW_KICK
	db 25, LEER
	db 36, FOCUS_ENERGY
	db 44, SEISMIC_TOSS
	db 52, SUBMISSION
	db 0

MrMimeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, CONFUSION
	db 23, LIGHT_SCREEN
	db 31, DOUBLESLAP
	db 39, MEDITATE
	db 47, SUBSTITUTE
	db 0

HitmonleeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, ROLLING_KICK
	db 38, JUMP_KICK
	db 43, FOCUS_ENERGY
	db 48, HI_JUMP_KICK
	db 53, MEGA_KICK
	db 0

HitmonchanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, FIRE_PUNCH
	db 38, ICE_PUNCH
	db 43, THUNDERPUNCH
	db 48, MEGA_PUNCH
	db 53, COUNTER
	db 0

ArbokEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, POISON_STING
	db 17, BITE
	db 27, GLARE
	db 36, SCREECH
	db 47, ACID
	db 0

ParasectEvosMoves:
; Evolutions
	db 0
; Learnset
	db 13, STUN_SPORE
	db 20, LEECH_LIFE
	db 30, SPORE
	db 39, SLASH
	db 48, GROWTH
	db 0

PsyduckEvosMoves:
; Evolutions
	dex_evo_record PsyduckEvosMoves, EVOLVE_LEVEL, 33, GOLDUCK
	db 0
; Learnset
	db 28, TAIL_WHIP
	db 31, DISABLE
	db 36, CONFUSION
	db 43, FURY_SWIPES
	db 52, HYDRO_PUMP
	db 0

DrowzeeEvosMoves:
; Evolutions
	dex_evo_record DrowzeeEvosMoves, EVOLVE_LEVEL, 26, HYPNO
	db 0
; Learnset
	db 12, DISABLE
	db 17, CONFUSION
	db 24, HEADBUTT
	db 29, POISON_GAS
	db 32, PSYCHIC_M
	db 37, MEDITATE
	db 0

GolemEvosMoves:
; Evolutions
	db 0
; Learnset
	db 11, DEFENSE_CURL
	db 16, ROCK_THROW
	db 21, SELFDESTRUCT
	db 29, HARDEN
	db 36, EARTHQUAKE
	db 43, EXPLOSION
	db 0

HanaryuEvosMoves:
; Evolutions
	db 0 ; no more evolutions
; Learnset
	db  1, TACKLE
	db  3, GROWTH
	db  6, LEECH_SEED
	db 10, RAZOR_LEAF
	db 15, STUN_SPORE
	db 21, SLEEP_POWDER
	db 28, SLAM
	db 36, POISONPOWDER
	db 55, SOLARBEAM
	db 0 ; no more level-up moves

MagmarEvosMoves:
; Evolutions
	db 0
; Learnset
	db 36, LEER
	db 39, CONFUSE_RAY
	db 43, FIRE_PUNCH
	db 48, SMOKESCREEN
	db 52, SMOG
	db 55, FLAMETHROWER
	db 0

HonogumaEvosMoves:
	dex_evo_record HonogumaEvosMoves, EVOLVE_LEVEL, 16, BORUBEA
	db 0 ; no more evolutions
	db  1, SCRATCH
	db  5, LEER
	db  9, EMBER
	db 14, ROAR
	db 19, BITE
	db 25, REST
	db 45, FURY_SWIPES
	db 53, FLAMETHROWER
	db 0 ; no more level-up moves

ElectabuzzEvosMoves:
; Evolutions
	db 0
; Learnset
	db 34, THUNDERSHOCK
	db 37, SCREECH
	db 42, THUNDERPUNCH
	db 49, LIGHT_SCREEN
	db 54, THUNDER
	db 0

MagnetonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 21, SONICBOOM
	db 25, THUNDERSHOCK
	db 29, SUPERSONIC
	db 38, THUNDER_WAVE
	db 46, SWIFT
	db 54, SCREECH
	db 0

KoffingEvosMoves:
; Evolutions
	dex_evo_record KoffingEvosMoves, EVOLVE_LEVEL, 35, WEEZING
	db 0
; Learnset
	db 32, SLUDGE
	db 37, SMOKESCREEN
	db 40, SELFDESTRUCT
	db 45, HAZE
	db 48, EXPLOSION
	db 0

BorubeaEvosMoves:
;	db EVOLVE_LEVEL, 32, DEX_DYNABEAR
	db 0 ; no more evolutions
	db  1, SCRATCH
	db  6, LEER
	db 11, ROAR
	db 17, EMBER
	db 23, BITE
	db 30, REST
	db 53, FURY_SWIPES
	db 62, FLAMETHROWER
	db 0 ; no more level-up moves

MankeyEvosMoves:
; Evolutions
	dex_evo_record MankeyEvosMoves, EVOLVE_LEVEL, 28, PRIMEAPE
	db 0
; Learnset
	db 15, KARATE_CHOP
	db 21, FURY_SWIPES
	db 27, FOCUS_ENERGY
	db 33, SEISMIC_TOSS
	db 39, THRASH
	db 0

SeelEvosMoves:
; Evolutions
	dex_evo_record SeelEvosMoves, EVOLVE_LEVEL, 34, DEWGONG
	db 0
; Learnset
	db 30, GROWL
	db 35, AURORA_BEAM
	db 40, REST
	db 45, TAKE_DOWN
	db 50, ICE_BEAM
	db 0

DiglettEvosMoves:
; Evolutions
	dex_evo_record DiglettEvosMoves, EVOLVE_LEVEL, 26, DUGTRIO
	db 0
; Learnset
	db 15, GROWL
	db 19, DIG
	db 24, SAND_ATTACK
	db 31, SLASH
	db 40, EARTHQUAKE
	db 0

TaurosEvosMoves:
; Evolutions
	db 0
; Learnset
	db 21, STOMP
	db 28, TAIL_WHIP
	db 35, LEER
	db 44, RAGE
	db 51, TAKE_DOWN
	db 0

DainabeaEvosMoves:
	db 0 ; no more evolutions
	db  1, SCRATCH
	db  7, LEER
	db 13, ROAR
	db 20, EMBER
	db 27, BITE
	db 35, REST
	db 61, FURY_SWIPES
	db 71, FLAMETHROWER
	db 0 ; no more level-up moves

KurusuEvosMoves:
	dex_evo_record KurusuEvosMoves, EVOLVE_LEVEL, 16, AKUA
	db 0 ; no more evolutions
	db  1, TACKLE
	db  4, GROWL
	db  8, WATER_GUN
	db 13, BITE
	db 19, MIST
	db 26, AURORA_BEAM
	db 43, BODY_SLAM
	db 53, HYDRO_PUMP
	db 0 ; no more level-up moves

AkuaEvosMoves:
;	db EVOLVE_LEVEL, 16, DEX_AKUA
	db 0 ; no more evolutions
	db  1, TACKLE
	db  4, GROWL
	db  8, WATER_GUN
	db 13, BITE
	db 19, MIST
	db 26, AURORA_BEAM
	db 43, BODY_SLAM
	db 53, HYDRO_PUMP
	db 0 ; no more level-up moves

FarfetchdEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, LEER
	db 15, FURY_ATTACK
	db 23, SWORDS_DANCE
	db 31, AGILITY
	db 39, SLASH
	db 0

VenonatEvosMoves:
; Evolutions
	dex_evo_record VenonatEvosMoves, EVOLVE_LEVEL, 31, VENOMOTH
	db 0
; Learnset
	db 24, POISONPOWDER
	db 27, LEECH_LIFE
	db 30, STUN_SPORE
	db 35, PSYBEAM
	db 38, SLEEP_POWDER
	db 43, PSYCHIC_M
	db 0

DragoniteEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 20, AGILITY
	db 35, SLAM
	db 45, DRAGON_RAGE
	db 60, HYPER_BEAM
	db 0

AkueriaEvosMoves:
	db 0 ; no more evolutions
	db  1, TACKLE
	db  6, GROWL
	db 12, WATER_GUN
	db 19, BITE
	db 27, MIST
	db 36, AURORA_BEAM
	db 57, BODY_SLAM
	db 69, HYDRO_PUMP
	db 0 ; no more level-up moves

HohoEvosMoves:
	dex_evo_record HohoEvosMoves, EVOLVE_LEVEL, 20, BOBO
	db 0 ; no more evolutions
	db  1, PECK
	db  1, GROWL
	db 12, SAND_ATTACK
	db 21, QUICK_ATTACK
	db 31, WING_ATTACK
	db 40, AGILITY
	db 0 ; no more level-up moves

BoboEvosMoves:
	db 0 ; no more evolutions
	db  1, PECK
	db  1, GROWL
	db 12, SAND_ATTACK
	db 21, QUICK_ATTACK
	db 33, WING_ATTACK
	db 45, AGILITY
	db 0 ; no more level-up moves

DoduoEvosMoves:
; Evolutions
	dex_evo_record DoduoEvosMoves, EVOLVE_LEVEL, 31, DODRIO
	db 0
; Learnset
	db 20, GROWL
	db 24, FURY_ATTACK
	db 30, DRILL_PECK
	db 36, RAGE
	db 40, TRI_ATTACK
	db 44, AGILITY
	db 0

PoliwagEvosMoves:
; Evolutions
	dex_evo_record PoliwagEvosMoves, EVOLVE_LEVEL, 25, POLIWHIRL
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 25, DOUBLESLAP
	db 31, BODY_SLAM
	db 38, AMNESIA
	db 45, HYDRO_PUMP
	db 0

JynxEvosMoves:
; Evolutions
	db 0
; Learnset
	db 18, LICK
	db 23, DOUBLESLAP
	db 31, ICE_PUNCH
	db 39, BODY_SLAM
	db 47, THRASH
	db 58, BLIZZARD
	db 0

MoltresEvosMoves:
; Evolutions
	db 0
; Learnset
	db 51, LEER
	db 55, AGILITY
	db 60, SKY_ATTACK
	db 0

ArticunoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 51, BLIZZARD
	db 55, AGILITY
	db 60, MIST
	db 0

ZapdosEvosMoves:
; Evolutions
	db 0
; Learnset
	db 51, THUNDER
	db 55, AGILITY
	db 60, LIGHT_SCREEN
	db 0

DittoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MeowthEvosMoves:
; Evolutions
	dex_evo_record MeowthEvosMoves, EVOLVE_LEVEL, 28, PERSIAN
	db 0
; Learnset
	db 12, BITE
	db 17, PAY_DAY
	db 24, SCREECH
	db 33, FURY_SWIPES
	db 44, SLASH
	db 0

KrabbyEvosMoves:
; Evolutions
	dex_evo_record KrabbyEvosMoves, EVOLVE_LEVEL, 28, KINGLER
	db 0
; Learnset
	db 20, VICEGRIP
	db 25, GUILLOTINE
	db 30, STOMP
	db 35, CRABHAMMER
	db 40, HARDEN
	db 0

PachimeEvosMoves:
	dex_evo_record PachimeEvosMoves, EVOLVE_LEVEL, 16, MOKOKO
	db 0 ; no more evolutions
	db  1, TACKLE
	db  1, GROWL
	db  9, THUNDERSHOCK
	db 16, THUNDER_WAVE
	db 25, THUNDERBOLT
	db 33, THUNDER
	db 0 ; no more level-up moves

MokokoEvosMoves:
	dex_evo_record MokokoEvosMoves, EVOLVE_LEVEL, 30, DENRYU
	db 0 ; no more evolutions
	db  1, TACKLE
	db  1, GROWL
	db  1, THUNDERSHOCK
	db 18, THUNDER_WAVE
	db 27, THUNDERBOLT
	db 35, THUNDER
	db 0 ; no more level-up moves

DenryuEvosMoves:
	db 0 ; no more evolutions
	db  1, TACKLE
	db  1, GROWL
	db  1, THUNDERSHOCK
	db  1, THUNDER_WAVE
	db 20, THUNDER_WAVE
	db 30, THUNDERBOLT
	db 42, THUNDER
	db 0 ; no more level-up moves

VulpixEvosMoves:
; Evolutions
	dex_evo_record VulpixEvosMoves, EVOLVE_ITEM, FIRE_STONE, 1, NINETALES
	db 0
; Learnset
	db 16, QUICK_ATTACK
	db 21, ROAR
	db 28, CONFUSE_RAY
	db 35, FLAMETHROWER
	db 42, FIRE_SPIN
	db 0

NinetalesEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

PikachuEvosMoves:
; Evolutions
	dex_evo_record PikachuEvosMoves, EVOLVE_ITEM, THUNDER_STONE, 1, RAICHU
	db 0
; Learnset
	db 9, THUNDER_WAVE
	db 16, QUICK_ATTACK
	db 26, SWIFT
	db 33, AGILITY
	db 43, THUNDER
	db 0

RaichuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MikonEvosMoves:
	dex_evo_record MikonEvosMoves, EVOLVE_LEVEL, 13, VULPIX
	db 0 ; no more evolutions
	db  1, SCRATCH
	db  1, LEER
	db  7, EMBER
	db 13, ROAR
	db 0 ; no more level-up moves

MonjaEvosMoves:
	dex_evo_record MonjaEvosMoves, EVOLVE_LEVEL, 22, TANGELA
	db 0 ; no more evolutions
	db  1, CONSTRICT
	db  1, BIND
	db 10, ABSORB
	db 18, VINE_WHIP
	db 26, GROWTH
	db 0 ; no more level-up moves

DratiniEvosMoves:
; Evolutions
	dex_evo_record DratiniEvosMoves, EVOLVE_LEVEL, 30, DRAGONAIR
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 20, AGILITY
	db 30, SLAM
	db 40, DRAGON_RAGE
	db 50, HYPER_BEAM
	db 0

DragonairEvosMoves:
; Evolutions
	dex_evo_record DragonairEvosMoves, EVOLVE_LEVEL, 55, DRAGONITE
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 20, AGILITY
	db 35, SLAM
	db 45, DRAGON_RAGE
	db 55, HYPER_BEAM
	db 0

KabutoEvosMoves:
; Evolutions
	dex_evo_record KabutoEvosMoves, EVOLVE_LEVEL, 40, KABUTOPS
	db 0
; Learnset
	db 34, ABSORB
	db 39, SLASH
	db 44, LEER
	db 49, HYDRO_PUMP
	db 0

KabutopsEvosMoves:
; Evolutions
	db 0
; Learnset
	db 34, ABSORB
	db 39, SLASH
	db 46, LEER
	db 53, HYDRO_PUMP
	db 0

HorseaEvosMoves:
; Evolutions
	dex_evo_record HorseaEvosMoves, EVOLVE_LEVEL, 32, SEADRA
	db 0
; Learnset
	db 19, SMOKESCREEN
	db 24, LEER
	db 30, WATER_GUN
	db 37, AGILITY
	db 45, HYDRO_PUMP
	db 0

SeadraEvosMoves:
; Evolutions
	db 0
; Learnset
	db 19, SMOKESCREEN
	db 24, LEER
	db 30, WATER_GUN
	db 41, AGILITY
	db 52, HYDRO_PUMP
	db 0

JaranraEvosMoves:
	db 0 ; no more evolutions
	db  1, CONSTRICT
	db  1, BIND
	db  1, ABSORB
	db  1, VINE_WHIP
	db 22, GROWTH
	db 32, MEGA_DRAIN
	db 44, SLAM
	db 0 ; no more level-up moves

HaneiEvosMoves:
	db 0 ; no more evolutions
	db  1, TACKLE
	db  1, ABSORB
	db 10, TAIL_WHIP
	db 15, POISONPOWDER
	db 15, STUN_SPORE
	db 15, SLEEP_POWDER
	db 20, LEECH_SEED
	db 25, MEGA_DRAIN
	db 0 ; no more level-up moves

SandshrewEvosMoves:
; Evolutions
	dex_evo_record SandshrewEvosMoves, EVOLVE_LEVEL, 22, SANDSLASH
	db 0
; Learnset
	db 10, SAND_ATTACK
	db 17, SLASH
	db 24, POISON_STING
	db 31, SWIFT
	db 38, FURY_SWIPES
	db 0

SandslashEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, SAND_ATTACK
	db 17, SLASH
	db 27, POISON_STING
	db 36, SWIFT
	db 47, FURY_SWIPES
	db 0

OmanyteEvosMoves:
; Evolutions
	dex_evo_record OmanyteEvosMoves, EVOLVE_LEVEL, 40, OMASTAR
	db 0
; Learnset
	db 34, HORN_ATTACK
	db 39, LEER
	db 46, SPIKE_CANNON
	db 53, HYDRO_PUMP
	db 0

OmastarEvosMoves:
; Evolutions
	db 0
; Learnset
	db 34, HORN_ATTACK
	db 39, LEER
	db 44, SPIKE_CANNON
	db 49, HYDRO_PUMP
	db 0

JigglypuffEvosMoves:
; Evolutions
	dex_evo_record JigglypuffEvosMoves, EVOLVE_ITEM, MOON_STONE, 1, WIGGLYTUFF
	db 0
; Learnset
	db 9, POUND
	db 14, DISABLE
	db 19, DEFENSE_CURL
	db 24, DOUBLESLAP
	db 29, REST
	db 34, BODY_SLAM
	db 39, DOUBLE_EDGE
	db 0

WigglytuffEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

EeveeEvosMoves:
; Evolutions
	dex_evo_record EeveeEvosMoves, EVOLVE_ITEM, FIRE_STONE, 1, FLAREON
	dex_evo_record EeveeEvosMoves, EVOLVE_ITEM, THUNDER_STONE, 1, JOLTEON
	dex_evo_record EeveeEvosMoves, EVOLVE_ITEM, WATER_STONE, 1, VAPOREON
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, TAIL_WHIP
	db 37, BITE
	db 45, TAKE_DOWN
	db 0

FlareonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, EMBER
	db 37, TAIL_WHIP
	db 40, BITE
	db 42, LEER
	db 44, FIRE_SPIN
	db 48, RAGE
	db 54, FLAMETHROWER
	db 0

JolteonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, THUNDERSHOCK
	db 37, TAIL_WHIP
	db 40, THUNDER_WAVE
	db 42, DOUBLE_KICK
	db 44, AGILITY
	db 48, PIN_MISSILE
	db 54, THUNDER
	db 0

VaporeonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, WATER_GUN
	db 37, TAIL_WHIP
	db 40, BITE
	db 42, ACID_ARMOR
	db 44, HAZE
	db 48, MIST
	db 54, HYDRO_PUMP
	db 0

MachopEvosMoves:
; Evolutions
	dex_evo_record MachopEvosMoves, EVOLVE_LEVEL, 28, MACHOKE
	db 0
; Learnset
	db 20, LOW_KICK
	db 25, LEER
	db 32, FOCUS_ENERGY
	db 39, SEISMIC_TOSS
	db 46, SUBMISSION
	db 0

ZubatEvosMoves:
; Evolutions
	dex_evo_record ZubatEvosMoves, EVOLVE_LEVEL, 22, GOLBAT
	db 0
; Learnset
	db 10, SUPERSONIC
	db 15, BITE
	db 21, CONFUSE_RAY
	db 28, WING_ATTACK
	db 36, HAZE
	db 0

EkansEvosMoves:
; Evolutions
	dex_evo_record EkansEvosMoves, EVOLVE_LEVEL, 22, ARBOK
	db 0
; Learnset
	db 10, POISON_STING
	db 17, BITE
	db 24, GLARE
	db 31, SCREECH
	db 38, ACID
	db 0

ParasEvosMoves:
; Evolutions
	dex_evo_record ParasEvosMoves, EVOLVE_LEVEL, 24, PARASECT
	db 0
; Learnset
	db 13, STUN_SPORE
	db 20, LEECH_LIFE
	db 27, SPORE
	db 34, SLASH
	db 41, GROWTH
	db 0

PoliwhirlEvosMoves:
; Evolutions
	dex_evo_record PoliwhirlEvosMoves, EVOLVE_ITEM, WATER_STONE, 1, POLIWRATH
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 26, DOUBLESLAP
	db 33, BODY_SLAM
	db 41, AMNESIA
	db 49, HYDRO_PUMP
	db 0

PoliwrathEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 0

WeedleEvosMoves:
; Evolutions
	dex_evo_record WeedleEvosMoves, EVOLVE_LEVEL, 7, KAKUNA
	db 0
; Learnset
	db 0

KakunaEvosMoves:
; Evolutions
	dex_evo_record KakunaEvosMoves, EVOLVE_LEVEL, 10, BEEDRILL
	db 0
; Learnset
	db 0

BeedrillEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, FURY_ATTACK
	db 16, FOCUS_ENERGY
	db 20, TWINEEDLE
	db 25, RAGE
	db 30, PIN_MISSILE
	db 35, AGILITY
	db 0

PukuEvosMoves:
; Evolutions
	dex_evo_record PukuEvosMoves, EVOLVE_LEVEL, 28, SHIBIRFUGU
	db 0
; Learnset
	db 1, TACKLE
	db 1, WATER_GUN
	db 8, DEFENSE_CURL
	db 15, BUBBLEBEAM
	db 22, SCREECH
	db 29, WATERFALL
	db 36, AMNESIA
	db 0

DodrioEvosMoves:
; Evolutions
	db 0
; Learnset
	db 20, GROWL
	db 24, FURY_ATTACK
	db 30, DRILL_PECK
	db 39, RAGE
	db 45, TRI_ATTACK
	db 51, AGILITY
	db 0

PrimeapeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, KARATE_CHOP
	db 21, FURY_SWIPES
	db 27, FOCUS_ENERGY
	db 37, SEISMIC_TOSS
	db 46, THRASH
	db 0

DugtrioEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, GROWL
	db 19, DIG
	db 24, SAND_ATTACK
	db 35, SLASH
	db 47, EARTHQUAKE
	db 0

VenomothEvosMoves:
; Evolutions
	db 0
; Learnset
	db 24, POISONPOWDER
	db 27, LEECH_LIFE
	db 30, STUN_SPORE
	db 38, PSYBEAM
	db 43, SLEEP_POWDER
	db 50, PSYCHIC_M
	db 0

DewgongEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, GROWL
	db 35, AURORA_BEAM
	db 44, REST
	db 50, TAKE_DOWN
	db 56, ICE_BEAM
	db 0

ShibirfuguEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, WATER_GUN
	db 1, THUNDERSHOCK
	db 1, DEFENSE_CURL
	db 8, DEFENSE_CURL
	db 15, BUBBLEBEAM
	db 22, SCREECH
	db 28, THUNDERPUNCH
	db 33, WATERFALL
	db 41, AMNESIA
	db 49, HYDRO_PUMP
	db 0

PichuEvosMoves:
; Evolutions
	dex_evo_record PichuEvosMoves, EVOLVE_LEVEL, 12, PIKACHU
	db 0
; Learnset
	db 1, THUNDERSHOCK
	db 6, TAIL_WHIP
	db 8, THUNDER_WAVE
	db 11, QUICK_ATTACK
	db 0

CaterpieEvosMoves:
; Evolutions
	dex_evo_record CaterpieEvosMoves, EVOLVE_LEVEL, 7, METAPOD
	db 0
; Learnset
	db 0

MetapodEvosMoves:
; Evolutions
	dex_evo_record MetapodEvosMoves, EVOLVE_LEVEL, 10, BUTTERFREE
	db 0
; Learnset
	db 0

ButterfreeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, CONFUSION
	db 15, POISONPOWDER
	db 16, STUN_SPORE
	db 17, SLEEP_POWDER
	db 21, SUPERSONIC
	db 26, WHIRLWIND
	db 32, PSYBEAM
	db 0

MachampEvosMoves:
; Evolutions
	db 0
; Learnset
	db 20, LOW_KICK
	db 25, LEER
	db 36, FOCUS_ENERGY
	db 44, SEISMIC_TOSS
	db 52, SUBMISSION
	db 0

PyEvosMoves:
; Evolutions
	dex_evo_record PyEvosMoves, EVOLVE_LEVEL, 12, CLEFAIRY
	db 0
; Learnset
	db 1, POUND
	db 8, SING
	db 0

GolduckEvosMoves:
; Evolutions
	db 0
; Learnset
	db 28, TAIL_WHIP
	db 31, DISABLE
	db 39, CONFUSION
	db 48, FURY_SWIPES
	db 59, HYDRO_PUMP
	db 0

HypnoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, DISABLE
	db 17, CONFUSION
	db 24, HEADBUTT
	db 33, POISON_GAS
	db 37, PSYCHIC_M
	db 43, MEDITATE
	db 0

GolbatEvosMoves:
; Evolutions
	dex_evo_record GolbatEvosMoves, EVOLVE_LEVEL, 44, EKUSHINGU
	db 0
; Learnset
	db 10, SUPERSONIC
	db 15, BITE
	db 21, CONFUSE_RAY
	db 32, WING_ATTACK
	db 43, HAZE
	db 0

MewtwoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 63, BARRIER
	db 66, PSYCHIC_M
	db 70, RECOVER
	db 75, MIST
	db 81, AMNESIA
	db 0

SnorlaxEvosMoves:
; Evolutions
	db 0
; Learnset
	db 35, BODY_SLAM
	db 41, HARDEN
	db 48, DOUBLE_EDGE
	db 56, HYPER_BEAM
	db 0

MagikarpEvosMoves:
; Evolutions
	dex_evo_record MagikarpEvosMoves, EVOLVE_LEVEL, 20, GYARADOS
	db 0
; Learnset
	db 15, TACKLE
	db 0

PupurinEvosMoves:
; Evolutions
	dex_evo_record PupurinEvosMoves, EVOLVE_LEVEL, 12, JIGGLYPUFF
	db 0
; Learnset
	db 1, SING
	db 4, DEFENSE_CURL
	db 9, POUND
	db 0

MizuoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, WATER_GUN
	db 1, SUPERSONIC
	db 7, SUPERSONIC
	db 13, BUBBLEBEAM
	db 19, CONFUSE_RAY
	db 26, AGILITY
	db 33, WATERFALL
	db 41, HYDRO_PUMP
	db 0

MukEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, POISON_GAS
	db 33, MINIMIZE
	db 37, SLUDGE
	db 45, HARDEN
	db 53, SCREECH
	db 60, ACID_ARMOR
	db 0

NeitiEvosMoves:
; Evolutions
	dex_evo_record NeitiEvosMoves, EVOLVE_LEVEL, 25, NATIO
	db 0
; Learnset
	db 1, PECK
	db 1, LEER
	db 10, NIGHT_SHADE
	db 20, TELEPORT
	db 30, CONFUSE_RAY
	db 40, PSYCHIC_M
	db 0

KinglerEvosMoves:
; Evolutions
	db 0
; Learnset
	db 20, VICEGRIP
	db 25, GUILLOTINE
	db 34, STOMP
	db 42, CRABHAMMER
	db 49, HARDEN
	db 0

CloysterEvosMoves:
; Evolutions
	db 0
; Learnset
	db 50, SPIKE_CANNON
	db 0

NatioEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, PECK
	db 1, LEER
	db 1, NIGHT_SHADE
	db 10, NIGHT_SHADE
	db 20, TELEPORT
	db 30, CONFUSE_RAY
	db 40, PSYCHIC_M
	db 0

ElectrodeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 17, SONICBOOM
	db 22, SELFDESTRUCT
	db 29, LIGHT_SCREEN
	db 40, SWIFT
	db 50, EXPLOSION
	db 0

ClefableEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

WeezingEvosMoves:
; Evolutions
	db 0
; Learnset
	db 32, SLUDGE
	db 39, SMOKESCREEN
	db 43, SELFDESTRUCT
	db 49, HAZE
	db 53, EXPLOSION
	db 0

PersianEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, BITE
	db 17, PAY_DAY
	db 24, SCREECH
	db 37, FURY_SWIPES
	db 51, SLASH
	db 0

MarowakEvosMoves:
; Evolutions
	db 0
; Learnset
	db 25, LEER
	db 33, FOCUS_ENERGY
	db 41, THRASH
	db 48, BONEMERANG
	db 55, RAGE
	db 0

GyopinEvosMoves:
; Evolutions
	dex_evo_record GyopinEvosMoves, EVOLVE_LEVEL, 33, GOLDEEN
	db 0
; Learnset
	db 7, SUPERSONIC
	db 11, WATER_GUN
	db 16, HORN_ATTACK
	db 22, FURY_ATTACK
	db 29, BUBBLEBEAM
	db 36, AGILITY
	db 43, HORN_DRILL
	db 0

HaunterEvosMoves:
; Evolutions
	dex_evo_record HaunterEvosMoves, EVOLVE_TRADE, 1, GENGAR
	db 0
; Learnset
	db 29, HYPNOSIS
	db 38, DREAM_EATER
	db 0

AbraEvosMoves:
; Evolutions
	dex_evo_record AbraEvosMoves, EVOLVE_LEVEL, 16, KADABRA
	db 0
; Learnset
	db 0

AlakazamEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, CONFUSION
	db 20, DISABLE
	db 27, PSYBEAM
	db 31, RECOVER
	db 38, PSYCHIC_M
	db 42, REFLECT
	db 0

PidgeottoEvosMoves:
; Evolutions
	dex_evo_record PidgeottoEvosMoves, EVOLVE_LEVEL, 36, PIDGEOT
	db 0
; Learnset
	db  5, SAND_ATTACK
	db 12, QUICK_ATTACK
	db 21, WHIRLWIND
	db 31, WING_ATTACK
	db 40, AGILITY
	db 49, MIRROR_MOVE
	db 0

PidgeotEvosMoves:
; Evolutions
	db 0
; Learnset
	db  5, SAND_ATTACK
	db 12, QUICK_ATTACK
	db 21, WHIRLWIND
	db 31, WING_ATTACK
	db 44, AGILITY
	db 54, MIRROR_MOVE
	db 0

StarmieEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

BulbasaurEvosMoves:
; Evolutions
	dex_evo_record BulbasaurEvosMoves, EVOLVE_LEVEL, 16, IVYSAUR
	db 0
; Learnset
	db  7, LEECH_SEED
	db 13, VINE_WHIP
	db 20, POISONPOWDER
	db 27, RAZOR_LEAF
	db 34, GROWTH
	db 41, SLEEP_POWDER
	db 48, SOLARBEAM
	db 0

VenusaurEvosMoves:
; Evolutions
	db 0
; Learnset
	db  7, LEECH_SEED
	db 13, VINE_WHIP
	db 22, POISONPOWDER
	db 30, RAZOR_LEAF
	db 43, GROWTH
	db 55, SLEEP_POWDER
	db 65, SOLARBEAM
	db 0

TentacruelEvosMoves:
; Evolutions
	db 0
; Learnset
	db  7, SUPERSONIC
	db 13, WRAP
	db 18, POISON_STING
	db 22, WATER_GUN
	db 27, CONSTRICT
	db 35, BARRIER
	db 43, SCREECH
	db 50, HYDRO_PUMP
	db 0

MariruEvosMoves:
; Evolutions
	db 0
; Learnset
	db  6, DEFENSE_CURL
	db 10, TAIL_WHIP
	db 15, WATER_GUN
	db 21, BUBBLEBEAM
	db 28, DOUBLE_EDGE
	db 36, HYDRO_PUMP
	db 0

GoldeenEvosMoves:
; Evolutions
	dex_evo_record GoldeenEvosMoves, EVOLVE_LEVEL, 33, SEAKING
	db 0
; Learnset
	db 19, SUPERSONIC
	db 24, HORN_ATTACK
	db 30, FURY_ATTACK
	db 37, WATERFALL
	db 45, HORN_DRILL
	db 54, AGILITY
	db 0

SeakingEvosMoves:
; Evolutions
	db 0
; Learnset
	db 19, SUPERSONIC
	db 24, HORN_ATTACK
	db 30, FURY_ATTACK
	db 39, WATERFALL
	db 48, HORN_DRILL
	db 54, AGILITY
	db 0

Manbo1EvosMoves:
; Evolutions
	dex_evo_record Manbo1EvosMoves, EVOLVE_LEVEL, 29, IKARI ; Evolves into Ikari at Level 29
	db 0
; Learnset
	db  8, SUPERSONIC
	db 13, WATER_GUN
	db 19, DEFENSE_CURL
	db 26, BUBBLEBEAM
	db 34, AMNESIA
	db 43, HYDRO_PUMP
	db 0

IkariEvosMoves:
; Evolutions
	dex_evo_record IkariEvosMoves, EVOLVE_LEVEL, 38, GUROTESU
	db 0
; Learnset
	db  8, SUPERSONIC
	db 13, WATER_GUN
	db 19, DEFENSE_CURL
	db 26, BUBBLEBEAM
	db 29, BITE
	db 35, AMNESIA
	db 44, HYDRO_PUMP
	db 52, SCREECH
	db 0

GurotesuEvosMoves:
; Evolutions
	db 0
; Learnset
	db  8, LEER
	db 14, WATER_GUN
	db 21, BITE
	db 28, SCREECH
	db 35, AGILITY
	db 44, HYDRO_PUMP
	db 53, HYPER_BEAM
	db 0

EkushinguEvosMoves:
; Evolutions
	db 0
; Learnset
	db 21, CONFUSE_RAY
	db 27, WING_ATTACK
	db 36, SCREECH
	db 46, HAZE
	db 55, TOXIC
	db 0

PonytaEvosMoves:
; Evolutions
	dex_evo_record PonytaEvosMoves, EVOLVE_LEVEL, 40, RAPIDASH
	db 0
; Learnset
	db 30, TAIL_WHIP
	db 32, STOMP
	db 35, GROWL
	db 39, FIRE_SPIN
	db 43, TAKE_DOWN
	db 48, AGILITY
	db 0

RapidashEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, TAIL_WHIP
	db 32, STOMP
	db 35, GROWL
	db 39, FIRE_SPIN
	db 47, TAKE_DOWN
	db 55, AGILITY
	db 0

RattataEvosMoves:
; Evolutions
	dex_evo_record RattataEvosMoves, EVOLVE_LEVEL, 20, RATICATE
	db 0
; Learnset
	db 7, QUICK_ATTACK
	db 14, HYPER_FANG
	db 23, FOCUS_ENERGY
	db 34, SUPER_FANG
	db 0

RaticateEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, QUICK_ATTACK
	db 14, HYPER_FANG
	db 27, FOCUS_ENERGY
	db 41, SUPER_FANG
	db 0

NidorinoEvosMoves:
; Evolutions
	dex_evo_record NidorinoEvosMoves, EVOLVE_ITEM, MOON_STONE, 1, NIDOKING
	db 0
; Learnset
	db 8, HORN_ATTACK
	db 14, POISON_STING
	db 23, FOCUS_ENERGY
	db 32, FURY_ATTACK
	db 41, HORN_DRILL
	db 50, DOUBLE_KICK
	db 0

NidorinaEvosMoves:
; Evolutions
	dex_evo_record NidorinaEvosMoves, EVOLVE_ITEM, MOON_STONE, 1, NIDOQUEEN
	db 0
; Learnset
	db 8, SCRATCH
	db 14, POISON_STING
	db 23, TAIL_WHIP
	db 32, BITE
	db 41, FURY_SWIPES
	db 50, DOUBLE_KICK
	db 0

GeodudeEvosMoves:
; Evolutions
	dex_evo_record GeodudeEvosMoves, EVOLVE_LEVEL, 25, GRAVELER
	db 0
; Learnset
	db 11, DEFENSE_CURL
	db 16, ROCK_THROW
	db 21, SELFDESTRUCT
	db 26, HARDEN
	db 31, EARTHQUAKE
	db 36, EXPLOSION
	db 0

PorygonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 23, PSYBEAM
	db 28, RECOVER
	db 35, AGILITY
	db 42, TRI_ATTACK
	db 0

AerodactylEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, SUPERSONIC
	db 38, BITE
	db 45, TAKE_DOWN
	db 54, HYPER_BEAM
	db 0

ParaEvosMoves:
; Evolutions
	dex_evo_record ParaEvosMoves, EVOLVE_LEVEL, 12, PARAS
	db 0
; Learnset
	db 6, STUN_SPORE
	db 10, POISONPOWDER
	db 15, LEECH_LIFE
	db 20, SPORE
	db 25, SLASH
	db 0

MagnemiteEvosMoves:
; Evolutions
	dex_evo_record MagnemiteEvosMoves, EVOLVE_LEVEL, 30, MAGNETON
	db 0
; Learnset
	db 21, SONICBOOM
	db 25, THUNDERSHOCK
	db 29, SUPERSONIC
	db 35, THUNDER_WAVE
	db 41, SWIFT
	db 47, SCREECH
	db 0

KokumoEvosMoves:
; Evolutions
	dex_evo_record KokumoEvosMoves, EVOLVE_LEVEL, 14, TSUHEDDO
	db 0
; Learnset
	db 10, CONSTRICT
	db 15, LEECH_LIFE
	db 19, NIGHT_SHADE
	db 30, AGILITY
	db 0

TsuheddoEvosMoves:
; Evolutions
	db 0 ; no evolutions
; Learnset
	db 11, CONSTRICT
	db 17, NIGHT_SHADE
	db 23, LEECH_LIFE
	db 30, FURY_SWIPES
	db 45, AGILITY
	db 53, PSYBEAM
	db 0 ; end

CharmanderEvosMoves:
; Evolutions
	dex_evo_record CharmanderEvosMoves, EVOLVE_LEVEL, 16, CHARMELEON
	db 0
; Learnset
	db 9, EMBER
	db 15, LEER
	db 22, RAGE
	db 30, SLASH
	db 38, FLAMETHROWER
	db 46, FIRE_SPIN
	db 0

SquirtleEvosMoves:
; Evolutions
	dex_evo_record SquirtleEvosMoves, EVOLVE_LEVEL, 16, WARTORTLE
	db 0
; Learnset
	db 8, BUBBLE
	db 15, WATER_GUN
	db 22, BITE
	db 28, WITHDRAW
	db 35, SKULL_BASH
	db 42, HYDRO_PUMP
	db 0

CharmeleonEvosMoves:
; Evolutions
	dex_evo_record CharmeleonEvosMoves, EVOLVE_LEVEL, 36, CHARIZARD
	db 0
; Learnset
	db 9, EMBER
	db 15, LEER
	db 24, RAGE
	db 33, SLASH
	db 42, FLAMETHROWER
	db 56, FIRE_SPIN
	db 0

WartortleEvosMoves:
; Evolutions
	dex_evo_record WartortleEvosMoves, EVOLVE_LEVEL, 36, BLASTOISE
	db 0
; Learnset
	db 8, BUBBLE
	db 15, WATER_GUN
	db 24, BITE
	db 31, WITHDRAW
	db 39, SKULL_BASH
	db 47, HYDRO_PUMP
	db 0

CharizardEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, EMBER
	db 15, LEER
	db 24, RAGE
	db 36, SLASH
	db 46, FLAMETHROWER
	db 55, FIRE_SPIN
	db 0

YoroidoriEvosMoves:
; Evolutions
	db 0 ; no evolutions
; Learnset
	db 13, SAND_ATTACK
	db 19, SWIFT
	db 25, AGILITY
	db 31, FURY_SWIPES
	db 37, DRILL_PECK
	db 43, SLASH
	db 0 ; end

FossilKabutopsEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

FossilAerodactylEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MonGhostEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

OddishEvosMoves:
; Evolutions
	dex_evo_record OddishEvosMoves, EVOLVE_LEVEL, 21, GLOOM
	db 0
; Learnset
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLEEP_POWDER
	db 24, ACID
	db 33, PETAL_DANCE
	db 46, SOLARBEAM
	db 0

GloomEvosMoves:
; Evolutions
	dex_evo_record GloomEvosMoves, EVOLVE_ITEM, LEAF_STONE, 1, VILEPLUME
	db 0
; Learnset
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLEEP_POWDER
	db 28, ACID
	db 38, PETAL_DANCE
	db 52, SOLARBEAM
	db 0

VileplumeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLEEP_POWDER
	db 0

BellsproutEvosMoves:
; Evolutions
	dex_evo_record BellsproutEvosMoves, EVOLVE_LEVEL, 21, WEEPINBELL
	db 0
; Learnset
	db 13, WRAP
	db 15, POISONPOWDER
	db 18, SLEEP_POWDER
	db 21, STUN_SPORE
	db 26, ACID
	db 33, RAZOR_LEAF
	db 42, SLAM
	db 0

WeepinbellEvosMoves:
; Evolutions
	dex_evo_record WeepinbellEvosMoves, EVOLVE_ITEM, LEAF_STONE, 1, VICTREEBEL
	db 0
; Learnset
	db 13, WRAP
	db 15, POISONPOWDER
	db 18, SLEEP_POWDER
	db 23, STUN_SPORE
	db 29, ACID
	db 38, RAZOR_LEAF
	db 49, SLAM
	db 0

VictreebelEvosMoves:
; Evolutions
	db 0
; Learnset
	db 13, WRAP
	db 15, POISONPOWDER
	db 18, SLEEP_POWDER
	db 0

AnimonEvosMoves:
; Evolutions
	db 0 ; no evolutions
; Learnset
	db 15, SCREECH
	db 24, HARDEN
	db 33, ACID_ARMOR
	db 42, SLAM
	db 0 ; end

HinazuEvosMoves:
; Evolutions
	dex_evo_record HinazuEvosMoves, EVOLVE_LEVEL, 16, DODUO
	db 0
; Learnset
	db 10, QUICK_ATTACK
	db 14, RAGE
	db 24, FURY_ATTACK
	db 30, AGILITY
	db 0 ; end

SaniEvosMoves:
; Evolutions
	db 0 ; no evolutions
; Learnset
	db 4, GROWTH
	db 10, MEGA_DRAIN
	db 43, SOLARBEAM
	db 0 ; end

PaonEvosMoves:
; Evolutions
	dex_evo_record PaonEvosMoves, EVOLVE_LEVEL, 33, DONFAN
	db 0
; Learnset
	db 1, TACKLE
	db 1, GROWL
	db 9, DEFENSE_CURL
	db 25, TAKE_DOWN
	db 41, EARTHQUAKE
	db 0

DonfanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, GROWL
	db 1, DEFENSE_CURL
	db 9, DEFENSE_CURL
	db 25, TAKE_DOWN
	db 41, EARTHQUAKE
	db 49, FISSURE
	db 0

TsuinzuEvosMoves:
; Evolutions
	dex_evo_record TsuinzuEvosMoves, EVOLVE_LEVEL, 29, KIRINRIKI
	db 0
; Learnset
	db 1, LICK
	db 7, HYPNOSIS
	db 13, CONFUSE_RAY
	db 25, NIGHT_SHADE
	db 31, SCREECH
	db 37, AGILITY
	db 0

KirinrikiEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, LICK
	db 1, HYPNOSIS
	db 1, CONFUSE_RAY
	db 7, HYPNOSIS
	db 13, CONFUSE_RAY
	db 25, NIGHT_SHADE
	db 30, PSYBEAM
	db 37, SCREECH
	db 44, AGILITY
	db 51, PSYCHIC_M
	db 0

PeintaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, MIMIC
	db 11, MIMIC
	db 21, MIMIC
	db 31, MIMIC
	db 41, MIMIC
	db 51, MIMIC
	db 0

KonyaEvosMoves:
; Evolutions
	dex_evo_record KonyaEvosMoves, EVOLVE_LEVEL, 14, MEOWTH
	db 0
; Learnset
	db 1, SCRATCH
	db 1, GROWL
	db 4, BITE
	db 8, PAY_DAY
	db 12, SCREECH
	db 16, FURY_SWIPES
	db 0

RinrinEvosMoves:
; Evolutions
	dex_evo_record RinrinEvosMoves, EVOLVE_LEVEL, 28, BERURUN
	db 0
; Learnset
	db 1, SCRATCH
	db 1, GROWL
	db 6, BITE
	db 12, PAY_DAY
	db 18, DEFENSE_CURL
	db 24, SCREECH
	db 30, FURY_SWIPES
	db 36, SLASH
	db 0

BerurunEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, SCRATCH
	db 1, GROWL
	db 1, BITE
	db 1, PAY_DAY
	db 6, BITE
	db 12, PAY_DAY
	db 18, DEFENSE_CURL
	db 24, SCREECH
	db 32, FURY_SWIPES
	db 40, SLASH
	db 0

NyorotonoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, WATER_GUN
	db 1, HYPNOSIS
	db 1, DOUBLESLAP
	db 1, BODY_SLAM
	db 0

YadokinguEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, WATER_GUN
	db 1, CONFUSION
	db 6, WATER_GUN
	db 15, CONFUSION
	db 20, DISABLE
	db 29, HEADBUTT
	db 43, PSYCHIC_M
	db 0

AnnonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TRI_ATTACK
	db 0

RedibaEvosMoves:
; Evolutions
	dex_evo_record RedibaEvosMoves, EVOLVE_LEVEL, 18, MITSUBOSHI
	db 0
; Learnset
	db  1, SCRATCH
	db  8, QUICK_ATTACK
	db 16, SWIFT
	db 24, REFLECT
	db 32, AGILITY
	db 40, FURY_SWIPES
	db 48, DOUBLE_TEAM
	db 56, TRI_ATTACK
	db 0

MitsuboshiEvosMoves:
; Evolutions
	db 0
; Learnset
	db  1, SCRATCH
	db  8, QUICK_ATTACK
	db 16, SWIFT
	db 24, REFLECT
	db 32, AGILITY
	db 40, FURY_SWIPES
	db 48, DOUBLE_TEAM
	db 56, TRI_ATTACK
	db 0

PuchikonEvosMoves:
; Evolutions
	dex_evo_record PuchikonEvosMoves, EVOLVE_LEVEL, 16, PONYTA
	db 0
; Learnset
	db 1, TACKLE
	db 1, GROWL
	db 5, TAIL_WHIP
	db 10, EMBER
	db 15, STOMP
	db 20, AGILITY
	db 25, FIRE_SPIN
	db 0

EfiEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 1, CONFUSION
	db 8, SAND_ATTACK
	db 16, CONFUSION
	db 23, QUICK_ATTACK
	db 30, SWIFT
	db 36, PSYBEAM
	db 47, PSYCHIC_M
	db 0

BurakkiEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 8, SAND_ATTACK
	db 23, QUICK_ATTACK
	db 30, CONFUSE_RAY
	db 47, SCREECH
	db 0

TabanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, BITE
	db 1, WITHDRAW
	db 18, SUPERSONIC
	db 23, CLAMP
	db 31, AURORA_BEAM
	db 39, HARDEN
	db 50, ICE_BEAM
	db 0

BetobebiEvosMoves:
; Evolutions
	dex_evo_record BetobebiEvosMoves, EVOLVE_LEVEL, 19, GRIMER
	db 0
; Learnset
	db 1, POUND
	db 1, POISON_GAS
	db 7, HARDEN
	db 12, SLUDGE
	db 18, MINIMIZE
	db 23, SCREECH
	db 30, ACID_ARMOR
	db 0

TeppouoEvosMoves:
; Evolutions
	dex_evo_record TeppouoEvosMoves, EVOLVE_LEVEL, 25, OKUTAN
	db 0
; Learnset
	db 1, WATER_GUN
	db 22, PSYBEAM
	db 22, AURORA_BEAM
	db 22, BUBBLEBEAM
	db 33, FOCUS_ENERGY
	db 44, ICE_BEAM
	db 55, HYPER_BEAM
	db 0

OkutanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, WATER_GUN
	db 1, CONSTRICT
	db 22, PSYBEAM
	db 22, AURORA_BEAM
	db 22, BUBBLEBEAM
	db 36, FOCUS_ENERGY
	db 48, ICE_BEAM
	db 60, HYPER_BEAM
	db 0

GonguEvosMoves:
; Evolutions
	dex_evo_record GonguEvosMoves, EVOLVE_LEVEL, 25, HITMONCHAN
	dex_evo_record GonguEvosMoves, EVOLVE_LEVEL, 25, HITMONLEE
	dex_evo_record GonguEvosMoves, EVOLVE_LEVEL, 25, KAPOERA
	db 0
; Learnset
	db 1, TACKLE
	db 0

KapoeraEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, ROLLING_KICK
	db 7, FOCUS_ENERGY
	db 19, QUICK_ATTACK
	db 37, AGILITY
	db 0

PudiEvosMoves:
; Evolutions
	dex_evo_record PudiEvosMoves, EVOLVE_LEVEL, 13, GROWLITHE
	db 0
; Learnset
	db 1, BITE
	db 1, ROAR
	db 4, EMBER
	db 9, LEER
	db 12, TAKE_DOWN
	db 17, AGILITY
	db 0

HanekoEvosMoves:
; Evolutions
	dex_evo_record HanekoEvosMoves, EVOLVE_LEVEL, 18, POPONEKO
	db 0
; Learnset
	db 1, TACKLE
	db 1, ABSORB
	db 5, TAIL_WHIP
	db 10, POISONPOWDER
	db 13, STUN_SPORE
	db 15, SLEEP_POWDER
	db 19, LEECH_SEED
	db 25, MEGA_DRAIN
	db 0

PoponekoEvosMoves:
; Evolutions
	dex_evo_record PoponekoEvosMoves, EVOLVE_LEVEL, 27, WATANEKO
	db 0
; Learnset
	db 1, TACKLE
	db 1, ABSORB
	db 1, TAIL_WHIP
	db 1, POISONPOWDER
	db 10, POISONPOWDER
	db 13, STUN_SPORE
	db 15, SLEEP_POWDER
	db 20, LEECH_SEED
	db 27, MEGA_DRAIN
	db 0

WatanekoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, ABSORB
	db 1, TAIL_WHIP
	db 1, POISONPOWDER
	db 10, POISONPOWDER
	db 13, STUN_SPORE
	db 15, SLEEP_POWDER
	db 20, LEECH_SEED
	db 27, MEGA_DRAIN
	db 0

BaririnaEvosMoves:
; Evolutions
	dex_evo_record BaririnaEvosMoves, EVOLVE_LEVEL, 15, MR_MIME
	db 0
; Learnset
	db 1, BARRIER
	db 6, CONFUSION
	db 11, LIGHT_SCREEN
	db 16, MIST
	db 21, PSYBEAM
	db 31, SUBSTITUTE
	db 0

RippuEvosMoves:
; Evolutions
	dex_evo_record RippuEvosMoves, EVOLVE_LEVEL, 15, JYNX
	db 0
; Learnset
	db 1, LICK
	db 1, POUND
	db 21, CONFUSION
	db 25, SING
	db 37, PSYCHIC_M
	db 0

ErebebiEvosMoves:
; Evolutions
	dex_evo_record ErebebiEvosMoves, EVOLVE_LEVEL, 15, ELECTABUZZ
	db 0
; Learnset
	db 1, QUICK_ATTACK
	db 1, LEER
	db 9, THUNDERSHOCK
	db 17, LIGHT_SCREEN
	db 25, THUNDERPUNCH
	db 33, SCREECH
	db 41, THUNDERBOLT
	db 0

BubyiEvosMoves:
; Evolutions
	dex_evo_record BubyiEvosMoves, EVOLVE_LEVEL, 15, MAGMAR
	db 0
; Learnset
	db 1, EMBER
	db 1, LEER
	db 7, SMOG
	db 13, FIRE_PUNCH
	db 19, SMOKESCREEN
	db 31, FLAMETHROWER
	db 37, CONFUSE_RAY
	db 0

KireihanaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, STUN_SPORE
	db 1, SLEEP_POWDER
	db 1, ACID
	db 1, PETAL_DANCE
	db 55, SOLARBEAM
	db 0

TsubomittoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, SLEEP_POWDER
	db 1, STUN_SPORE
	db 1, ACID
	db 1, RAZOR_LEAF
	db 15, GROWTH
	db 18, WRAP
	db 24, POISONPOWDER
	db 33, SLUDGE
	db 42, SLAM
	db 0

MirutankuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, GROWL
	db 8, DEFENSE_CURL
	db 15, STOMP
	db 29, BIDE
	db 36, BODY_SLAM
	db 0

BomushikaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, WATER_GUN
	db 1, EMBER
	db 6, SMOG
	db 11, BUBBLEBEAM
	db 16, FLAMETHROWER
	db 21, AURORA_BEAM
	db 26, TAKE_DOWN
	db 31, HYDRO_PUMP
	db 36, FIRE_BLAST
	db 0

GifutoEvosMoves:
; Evolutions
	db 0
; Learnset
	db  1, POUND
	db 10, PECK
	db 25, ICE_PUNCH
	db 30, AGILITY
	db 40, BLIZZARD
	db 0

KotoraEvosMoves:
; Evolutions
	dex_evo_record KotoraEvosMoves, EVOLVE_LEVEL, 35, RAITORA
	db 0
; Learnset
	db 1, THUNDERSHOCK
	db 1, LEER
	db 9, ROAR
	db 17, QUICK_ATTACK
	db 33, BITE
	db 41, THUNDER_WAVE
	db 49, THUNDERBOLT
	db 0

RaitoraEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, THUNDERSHOCK
	db 1, LEER
	db 1, QUICK_ATTACK
	db 9, ROAR
	db 17, QUICK_ATTACK
	db 36, BITE
	db 45, THUNDER_WAVE
	db 54, THUNDERBOLT
	db 0

MadamuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, PECK
	db 1, SAND_ATTACK
	db 1, LEER
	db 1, FURY_ATTACK
	db 13, SWORDS_DANCE
	db 25, SLASH
	db 33, AGILITY
	db 44, DRILL_PECK
	db 0

NorowaraEvosMoves:
; Evolutions
	dex_evo_record NorowaraEvosMoves, EVOLVE_LEVEL, 1, KYONPAN
	db 0
; Learnset
	db 1, LICK
	db 1, CONFUSE_RAY
	db 1, NIGHT_SHADE
	db 27, HYPNOSIS
	db 35, DREAM_EATER
	db 0

KyonpanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, LICK
	db 1, CONFUSE_RAY
	db 1, NIGHT_SHADE
	db 28, HYPNOSIS
	db 36, DREAM_EATER
	db 0

YamikarasuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, PECK
	db 11, HAZE
	db 16, WING_ATTACK
	db 21, NIGHT_SHADE
	db 0

HappiEvosMoves:
; Evolutions
	dex_evo_record HappiEvosMoves, EVOLVE_LEVEL, 22, CHANSEY
	db 0
; Learnset
	db 1, POUND
	db 24, SING
	db 32, MINIMIZE
	db 0

ShizasuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, QUICK_ATTACK
	db 1, LEER
	db 17, LEER
	db 20, FOCUS_ENERGY
	db 35, AGILITY
	db 42, SLASH
	db 50, SWORDS_DANCE
	db 0

PurakkusuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, VICEGRIP
	db 1, HARDEN
	db 19, BIND
	db 25, SEISMIC_TOSS
	db 30, GUILLOTINE
	db 36, FOCUS_ENERGY
	db 43, SLAM
	db 50, SWORDS_DANCE
	db 0

DebiruEvosMoves:
; Evolutions
	dex_evo_record DebiruEvosMoves, EVOLVE_LEVEL, 24, HERUGA
	db 0
; Learnset
	db 1, LEER
	db 1, EMBER
	db 7, ROAR
	db 13, SMOG
	db 20, BITE
	db 35, FLAMETHROWER
	db 0

HerugaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, LEER
	db 1, EMBER
	db 1, ROAR
	db 1, SMOG
	db 7, ROAR
	db 13, SMOG
	db 20, BITE
	db 38, FLAMETHROWER
	db 0

UrufumanEvosMoves:
; Evolutions
	dex_evo_record UrufumanEvosMoves, EVOLVE_LEVEL, 25, WAURUFU
	db 0
; Learnset
	db 1, SCRATCH
	db 1, LEER
	db 12, LEER
	db 18, FURY_SWIPES
	db 25, KARATE_CHOP
	db 42, SLASH
	db 52, THRASH
	db 0

WaurufuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, SCRATCH
	db 1, LEER
	db 1, FURY_SWIPES
	db 1, KARATE_CHOP
	db 12, LEER
	db 18, FURY_SWIPES
	db 25, KARATE_CHOP
	db 45, SLASH
	db 56, THRASH
	db 0

Porigon2EvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, CONVERSION
	db 1, RECOVER
	db 9, AGILITY
	db 12, PSYBEAM
	db 20, RECOVER
	db 24, DEFENSE_CURL
	db 32, TRI_ATTACK
	db 0

NameruEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, LICK
	db 1, SUPERSONIC
	db 1, DEFENSE_CURL
	db 7, WRAP
	db 14, STOMP
	db 23, DISABLE
	db 31, SLAM
	db 39, SCREECH
	db 56, HYPER_BEAM
	db 0

HaganeruEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, SCREECH
	db 1, BIND
	db 15, ROCK_THROW
	db 22, RAGE
	db 29, SLAM
	db 36, HARDEN
	db 50, EARTHQUAKE
	db 0

KingudoraEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, WATER_GUN
	db 1, SMOKESCREEN
	db 1, LEER
	db 19, SMOKESCREEN
	db 24, LEER
	db 30, WATER_GUN
	db 52, HYDRO_PUMP
	db 62, AGILITY
	db 0

RaiEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, BITE
	db 1, LEER
	db 11, THUNDERSHOCK
	db 21, ROAR
	db 31, QUICK_ATTACK
	db 51, REFLECT
	db 71, THUNDER
	db 0

EnEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, BITE
	db 1, LEER
	db 11, EMBER
	db 21, ROAR
	db 31, FIRE_SPIN
	db 41, STOMP
	db 51, FLAMETHROWER
	db 71, FIRE_BLAST
	db 0

SuiEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, BITE
	db 1, LEER
	db 11, WATER_GUN
	db 21, ROAR
	db 31, BUBBLEBEAM
	db 41, MIST
	db 51, AURORA_BEAM
	db 61, GUST
	db 71, HYDRO_PUMP
	db 0

NyuraEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, SCRATCH
	db 1, LEER
	db 9, QUICK_ATTACK
	db 17, SCREECH
	db 33, FURY_SWIPES
	db 41, AGILITY
	db 49, SLASH
	db 0

HououEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, GUST
	db 1, QUICK_ATTACK
	db 11, WHIRLWIND
	db 44, FLAMETHROWER
	db 55, SWIFT
	db 66, RECOVER
	db 77, SOLARBEAM
	db 88, FIRE_BLAST
	db 0

TogepiEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, GROWL
	db 1, METRONOME
	db 38, DOUBLE_EDGE
	db 0

BuluEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 4, BITE
	db 8, LICK
	db 26, ROAR
	db 34, RAGE
	db 0

TeiruEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, SCRATCH
	db 1, TAIL_WHIP
	db 6, SAND_ATTACK
	db 19, FURY_SWIPES
	db 27, SWIFT
	db 36, SCREECH
	db 46, AGILITY
	db 0

RiifiEvosMoves:
; Evolutions
	db 0
; Learnset
	db 1, TACKLE
	db 1, TAIL_WHIP
	db 8, VINE_WHIP
	db 16, QUICK_ATTACK
	db 23, GROWL
	db 30, RAZOR_LEAF
	db 36, ACID_ARMOR
	db 42, SOLARBEAM
	db 0


PUSHS
SECTION FRAGMENT "Pokedex Evolution Edges", ROMX
	db 0 ; end of evolution graph
PokedexEvolutionEdgesEnd::
	ASSERT (PokedexEvolutionEdgesEnd - PokedexEvolutionEdges - 1) % 5 == 0
POPS
