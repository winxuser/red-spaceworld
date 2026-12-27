; Prepared pictures contain dimensions, 784 normal bytes and 784 mirrored bytes.
; Classic back pictures use the old planar record only in the alternate mode.
DEF RAW_CLASSIC_PIC_SIZE EQU 1 + 2 * SPRITEBUFFERSIZE
DEF RAW_PREPARED_PIC_SIZE EQU 1 + 4 * SPRITEBUFFERSIZE
IF GEN_2_GRAPHICS
	DEF RAW_BACK_PIC_OFFSET EQU RAW_CLASSIC_PIC_SIZE
	DEF RAW_BACK_PIC_SIZE EQU RAW_PREPARED_PIC_SIZE
ELSE
	DEF RAW_BACK_PIC_OFFSET EQU 0
	DEF RAW_BACK_PIC_SIZE EQU RAW_CLASSIC_PIC_SIZE
ENDC

; Ten prepared pictures per 16 KiB bank (15,690 bytes max).

SECTION "Raw Pictures 01", ROMX

MoltresPicFront::    INCBIN "gfx/pokemon/moltres/front.pic"
MoltresPicBack::     INCBIN "gfx/pokemon/moltres/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TentacoolPicFront::  INCBIN "gfx/pokemon/tentacool/front.pic"
TentacoolPicBack::   INCBIN "gfx/pokemon/tentacool/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ScytherPicFront::    INCBIN "gfx/pokemon/scyther/front.pic"
ScytherPicBack::     INCBIN "gfx/pokemon/scyther/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
StaryuPicFront::     INCBIN "gfx/pokemon/staryu/front.pic"
StaryuPicBack::      INCBIN "gfx/pokemon/staryu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BlastoisePicFront::  INCBIN "gfx/pokemon/blastoise/front.pic"
BlastoisePicBack::   INCBIN "gfx/pokemon/blastoise/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 02", ROMX

PinsirPicFront::     INCBIN "gfx/pokemon/pinsir/front.pic"
PinsirPicBack::      INCBIN "gfx/pokemon/pinsir/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TangelaPicFront::    INCBIN "gfx/pokemon/tangela/front.pic"
TangelaPicBack::     INCBIN "gfx/pokemon/tangela/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
JolteonPicFront::    INCBIN "gfx/pokemon/jolteon/front.pic"
JolteonPicBack::     INCBIN "gfx/pokemon/jolteon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VaporeonPicFront::   INCBIN "gfx/pokemon/vaporeon/front.pic"
VaporeonPicBack::    INCBIN "gfx/pokemon/vaporeon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MachopPicFront::     INCBIN "gfx/pokemon/machop/front.pic"
MachopPicBack::      INCBIN "gfx/pokemon/machop/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 03", ROMX

ZubatPicFront::      INCBIN "gfx/pokemon/zubat/front.pic"
ZubatPicBack::       INCBIN "gfx/pokemon/zubat/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
EkansPicFront::      INCBIN "gfx/pokemon/ekans/front.pic"
EkansPicBack::       INCBIN "gfx/pokemon/ekans/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ParasPicFront::      INCBIN "gfx/pokemon/paras/front.pic"
ParasPicBack::       INCBIN "gfx/pokemon/paras/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PoliwhirlPicFront::  INCBIN "gfx/pokemon/poliwhirl/front.pic"
PoliwhirlPicBack::   INCBIN "gfx/pokemon/poliwhirl/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PoliwrathPicFront::  INCBIN "gfx/pokemon/poliwrath/front.pic"
PoliwrathPicBack::   INCBIN "gfx/pokemon/poliwrath/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 04", ROMX

WeedlePicFront::     INCBIN "gfx/pokemon/weedle/front.pic"
WeedlePicBack::      INCBIN "gfx/pokemon/weedle/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KakunaPicFront::     INCBIN "gfx/pokemon/kakuna/front.pic"
KakunaPicBack::      INCBIN "gfx/pokemon/kakuna/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BeedrillPicFront::   INCBIN "gfx/pokemon/beedrill/front.pic"
BeedrillPicBack::    INCBIN "gfx/pokemon/beedrill/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HaunterPicFront::    INCBIN "gfx/pokemon/haunter/front.pic"
HaunterPicBack::     INCBIN "gfx/pokemon/haunter/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
AbraPicFront::       INCBIN "gfx/pokemon/abra/front.pic"
AbraPicBack::        INCBIN "gfx/pokemon/abra/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 05", ROMX

AlakazamPicFront::   INCBIN "gfx/pokemon/alakazam/front.pic"
AlakazamPicBack::    INCBIN "gfx/pokemon/alakazam/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PidgeottoPicFront::  INCBIN "gfx/pokemon/pidgeotto/front.pic"
PidgeottoPicBack::   INCBIN "gfx/pokemon/pidgeotto/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PidgeotPicFront::    INCBIN "gfx/pokemon/pidgeot/front.pic"
PidgeotPicBack::     INCBIN "gfx/pokemon/pidgeot/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
StarmiePicFront::    INCBIN "gfx/pokemon/starmie/front.pic"
StarmiePicBack::     INCBIN "gfx/pokemon/starmie/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RedPicBack::         INCBIN "gfx/gstrainers/redb.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GreenPicBack::       INCBIN "gfx/gstrainers/kris_back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 06", ROMX

OldManPicBack::      INCBIN "gfx/gstrainers/oldmanb.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GastlyPicFront::     INCBIN "gfx/pokemon/gastly/front.pic"
GastlyPicBack::      INCBIN "gfx/pokemon/gastly/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VileplumePicFront::  INCBIN "gfx/pokemon/vileplume/front.pic"
VileplumePicBack::   INCBIN "gfx/pokemon/vileplume/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TrainerPics::
YoungsterPic::     INCBIN "gfx/gstrainers/youngster.pic"
BugCatcherPic::    INCBIN "gfx/gstrainers/bugcatcher.pic"
LassPic::          INCBIN "gfx/gstrainers/lass.pic"
SailorPic::        INCBIN "gfx/gstrainers/sailor.pic"
JrTrainerMPic::    INCBIN "gfx/gstrainers/jr.trainerm.pic"

SECTION "Raw Pictures 07", ROMX

JrTrainerFPic::    INCBIN "gfx/gstrainers/jr.trainerf.pic"
PokemaniacPic::    INCBIN "gfx/gstrainers/pokemaniac.pic"
SuperNerdPic::     INCBIN "gfx/gstrainers/supernerd.pic"
HikerPic::         INCBIN "gfx/gstrainers/hiker.pic"
BikerPic::         INCBIN "gfx/gstrainers/biker.pic"
BurglarPic::       INCBIN "gfx/gstrainers/burglar.pic"
EngineerPic::      INCBIN "gfx/gstrainers/engineer.pic"
FisherPic::        INCBIN "gfx/gstrainers/fisher.pic"
SwimmerPic::       INCBIN "gfx/gstrainers/swimmer.pic"
CueBallPic::       INCBIN "gfx/gstrainers/cueball.pic"

SECTION "Raw Pictures 08", ROMX

GamblerPic::       INCBIN "gfx/gstrainers/gambler.pic"
BeautyPic::        INCBIN "gfx/gstrainers/beauty.pic"
PsychicPic::       INCBIN "gfx/gstrainers/psychic.pic"
RockerPic::        INCBIN "gfx/gstrainers/rocker.pic"
JugglerPic::       INCBIN "gfx/gstrainers/juggler.pic"
TamerPic::         INCBIN "gfx/gstrainers/tamer.pic"
BirdKeeperPic::    INCBIN "gfx/gstrainers/birdkeeper.pic"
BlackbeltPic::     INCBIN "gfx/gstrainers/blackbelt.pic"
Rival1Pic::        INCBIN "gfx/gstrainers/rival1.pic"
ProfOakPic::       INCBIN "gfx/gstrainers/prof.oak.pic"

SECTION "Raw Pictures 09", ROMX

ChiefPic::
ScientistPic::     INCBIN "gfx/gstrainers/scientist.pic"
GiovanniPic::      INCBIN "gfx/gstrainers/giovanni.pic"
RocketPic::        INCBIN "gfx/gstrainers/rocket.pic"
CooltrainerMPic::  INCBIN "gfx/gstrainers/cooltrainerm.pic"
CooltrainerFPic::  INCBIN "gfx/gstrainers/cooltrainerf.pic"
BrunoPic::         INCBIN "gfx/gstrainers/bruno.pic"
BrockPic::         INCBIN "gfx/gstrainers/brock.pic"
MistyPic::         INCBIN "gfx/gstrainers/misty.pic"
LtSurgePic::       INCBIN "gfx/gstrainers/lt.surge.pic"
ErikaPic::         INCBIN "gfx/gstrainers/erika.pic"

SECTION "Raw Pictures 10", ROMX

KogaPic::          INCBIN "gfx/gstrainers/koga.pic"
BlainePic::        INCBIN "gfx/gstrainers/blaine.pic"
SabrinaPic::       INCBIN "gfx/gstrainers/sabrina.pic"
GentlemanPic::     INCBIN "gfx/gstrainers/gentleman.pic"
Rival2Pic::        INCBIN "gfx/gstrainers/rival2.pic"
Rival3Pic::        INCBIN "gfx/gstrainers/rival3.pic"
LoreleiPic::       INCBIN "gfx/gstrainers/lorelei.pic"
ChannelerPic::     INCBIN "gfx/gstrainers/channeler.pic"
AgathaPic::        INCBIN "gfx/gstrainers/agatha.pic"
LancePic::         INCBIN "gfx/gstrainers/lance.pic"

SECTION "Raw Pictures 11", ROMX

SwimmerFPic::      INCBIN "gfx/gstrainers/swimmer_f.pic" ; unused
SwimmermPc::       INCBIN "gfx/gstrainers/swimmer_m.pic" ; unused
MikanPic::         INCBIN "gfx/gstrainers/mikan.pic" ; unused
GrowlithePicFront::   INCBIN "gfx/pokemon/growlithe/front.pic"
GrowlithePicBack::    INCBIN "gfx/pokemon/growlithe/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
OnixPicFront::        INCBIN "gfx/pokemon/onix/front.pic"
OnixPicBack::         INCBIN "gfx/pokemon/onix/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
FearowPicFront::      INCBIN "gfx/pokemon/fearow/front.pic"
FearowPicBack::       INCBIN "gfx/pokemon/fearow/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PidgeyPicFront::      INCBIN "gfx/pokemon/pidgey/front.pic"

SECTION "Raw Pictures 12", ROMX

PidgeyPicBack::       INCBIN "gfx/pokemon/pidgey/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SlowpokePicFront::    INCBIN "gfx/pokemon/slowpoke/front.pic"
SlowpokePicBack::     INCBIN "gfx/pokemon/slowpoke/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KadabraPicFront::     INCBIN "gfx/pokemon/kadabra/front.pic"
KadabraPicBack::      INCBIN "gfx/pokemon/kadabra/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GravelerPicFront::    INCBIN "gfx/pokemon/graveler/front.pic"
GravelerPicBack::     INCBIN "gfx/pokemon/graveler/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ChanseyPicFront::     INCBIN "gfx/pokemon/chansey/front.pic"
ChanseyPicBack::      INCBIN "gfx/pokemon/chansey/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MachokePicFront::     INCBIN "gfx/pokemon/machoke/front.pic"

SECTION "Raw Pictures 13", ROMX

MachokePicBack::      INCBIN "gfx/pokemon/machoke/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MrMimePicFront::      INCBIN "gfx/pokemon/mr.mime/front.pic"
MrMimePicBack::       INCBIN "gfx/pokemon/mr.mime/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HitmonleePicFront::   INCBIN "gfx/pokemon/hitmonlee/front.pic"
HitmonleePicBack::    INCBIN "gfx/pokemon/hitmonlee/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HitmonchanPicFront::  INCBIN "gfx/pokemon/hitmonchan/front.pic"
HitmonchanPicBack::   INCBIN "gfx/pokemon/hitmonchan/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ArbokPicFront::       INCBIN "gfx/pokemon/arbok/front.pic"
ArbokPicBack::        INCBIN "gfx/pokemon/arbok/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ParasectPicFront::    INCBIN "gfx/pokemon/parasect/front.pic"

SECTION "Raw Pictures 14", ROMX

ParasectPicBack::     INCBIN "gfx/pokemon/parasect/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PsyduckPicFront::     INCBIN "gfx/pokemon/psyduck/front.pic"
PsyduckPicBack::      INCBIN "gfx/pokemon/psyduck/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DrowzeePicFront::     INCBIN "gfx/pokemon/drowzee/front.pic"
DrowzeePicBack::      INCBIN "gfx/pokemon/drowzee/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GolemPicFront::       INCBIN "gfx/pokemon/golem/front.pic"
GolemPicBack::        INCBIN "gfx/pokemon/golem/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MagmarPicFront::      INCBIN "gfx/pokemon/magmar/front.pic"
MagmarPicBack::       INCBIN "gfx/pokemon/magmar/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ElectabuzzPicFront::  INCBIN "gfx/pokemon/electabuzz/front.pic"

SECTION "Raw Pictures 15", ROMX

ElectabuzzPicBack::   INCBIN "gfx/pokemon/electabuzz/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MagnetonPicFront::    INCBIN "gfx/pokemon/magneton/front.pic"
MagnetonPicBack::     INCBIN "gfx/pokemon/magneton/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KoffingPicFront::     INCBIN "gfx/pokemon/koffing/front.pic"
KoffingPicBack::      INCBIN "gfx/pokemon/koffing/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MankeyPicFront::      INCBIN "gfx/pokemon/mankey/front.pic"
MankeyPicBack::       INCBIN "gfx/pokemon/mankey/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SeelPicFront::        INCBIN "gfx/pokemon/seel/front.pic"
SeelPicBack::         INCBIN "gfx/pokemon/seel/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DiglettPicFront::     INCBIN "gfx/pokemon/diglett/front.pic"

SECTION "Raw Pictures 16", ROMX

DiglettPicBack::      INCBIN "gfx/pokemon/diglett/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TaurosPicFront::      INCBIN "gfx/pokemon/tauros/front.pic"
TaurosPicBack::       INCBIN "gfx/pokemon/tauros/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RhydonPicFront::      INCBIN "gfx/pokemon/rhydon/front.pic"
RhydonPicBack::       INCBIN "gfx/pokemon/rhydon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KangaskhanPicFront::  INCBIN "gfx/pokemon/kangaskhan/front.pic"
KangaskhanPicBack::   INCBIN "gfx/pokemon/kangaskhan/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NidoranMPicFront::    INCBIN "gfx/pokemon/nidoranm/front.pic"
NidoranMPicBack::     INCBIN "gfx/pokemon/nidoranm/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ClefairyPicFront::    INCBIN "gfx/pokemon/clefairy/front.pic"

SECTION "Raw Pictures 17", ROMX

ClefairyPicBack::     INCBIN "gfx/pokemon/clefairy/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SpearowPicFront::     INCBIN "gfx/pokemon/spearow/front.pic"
SpearowPicBack::      INCBIN "gfx/pokemon/spearow/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VoltorbPicFront::     INCBIN "gfx/pokemon/voltorb/front.pic"
VoltorbPicBack::      INCBIN "gfx/pokemon/voltorb/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NidokingPicFront::    INCBIN "gfx/pokemon/nidoking/front.pic"
NidokingPicBack::     INCBIN "gfx/pokemon/nidoking/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SlowbroPicFront::     INCBIN "gfx/pokemon/slowbro/front.pic"
SlowbroPicBack::      INCBIN "gfx/pokemon/slowbro/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
IvysaurPicFront::     INCBIN "gfx/pokemon/ivysaur/front.pic"

SECTION "Raw Pictures 18", ROMX

IvysaurPicBack::      INCBIN "gfx/pokemon/ivysaur/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ExeggutorPicFront::   INCBIN "gfx/pokemon/exeggutor/front.pic"
ExeggutorPicBack::    INCBIN "gfx/pokemon/exeggutor/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
LickitungPicFront::   INCBIN "gfx/pokemon/lickitung/front.pic"
LickitungPicBack::    INCBIN "gfx/pokemon/lickitung/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ExeggcutePicFront::   INCBIN "gfx/pokemon/exeggcute/front.pic"
ExeggcutePicBack::    INCBIN "gfx/pokemon/exeggcute/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GrimerPicFront::      INCBIN "gfx/pokemon/grimer/front.pic"
GrimerPicBack::       INCBIN "gfx/pokemon/grimer/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GengarPicFront::      INCBIN "gfx/pokemon/gengar/front.pic"

SECTION "Raw Pictures 19", ROMX

GengarPicBack::       INCBIN "gfx/pokemon/gengar/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NidoranFPicFront::    INCBIN "gfx/pokemon/nidoranf/front.pic"
NidoranFPicBack::     INCBIN "gfx/pokemon/nidoranf/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NidoqueenPicFront::   INCBIN "gfx/pokemon/nidoqueen/front.pic"
NidoqueenPicBack::    INCBIN "gfx/pokemon/nidoqueen/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
CubonePicFront::      INCBIN "gfx/pokemon/cubone/front.pic"
CubonePicBack::       INCBIN "gfx/pokemon/cubone/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RhyhornPicFront::     INCBIN "gfx/pokemon/rhyhorn/front.pic"
RhyhornPicBack::      INCBIN "gfx/pokemon/rhyhorn/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
LaprasPicFront::      INCBIN "gfx/pokemon/lapras/front.pic"

SECTION "Raw Pictures 20", ROMX

LaprasPicBack::       INCBIN "gfx/pokemon/lapras/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ArcaninePicFront::    INCBIN "gfx/pokemon/arcanine/front.pic"
ArcaninePicBack::     INCBIN "gfx/pokemon/arcanine/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GyaradosPicFront::    INCBIN "gfx/pokemon/gyarados/front.pic"
GyaradosPicBack::     INCBIN "gfx/pokemon/gyarados/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ShellderPicFront::    INCBIN "gfx/pokemon/shellder/front.pic"
ShellderPicBack::     INCBIN "gfx/pokemon/shellder/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ArticunoPicFront::    INCBIN "gfx/pokemon/articuno/front.pic"
ArticunoPicBack::     INCBIN "gfx/pokemon/articuno/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ZapdosPicFront::      INCBIN "gfx/pokemon/zapdos/front.pic"

SECTION "Raw Pictures 21", ROMX

ZapdosPicBack::       INCBIN "gfx/pokemon/zapdos/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DittoPicFront::       INCBIN "gfx/pokemon/ditto/front.pic"
DittoPicBack::        INCBIN "gfx/pokemon/ditto/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MeowthPicFront::      INCBIN "gfx/pokemon/meowth/front.pic"
MeowthPicBack::       INCBIN "gfx/pokemon/meowth/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KrabbyPicFront::      INCBIN "gfx/pokemon/krabby/front.pic"
KrabbyPicBack::       INCBIN "gfx/pokemon/krabby/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VulpixPicFront::      INCBIN "gfx/pokemon/vulpix/front.pic"
VulpixPicBack::       INCBIN "gfx/pokemon/vulpix/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NinetalesPicFront::   INCBIN "gfx/pokemon/ninetales/front.pic"

SECTION "Raw Pictures 22", ROMX

NinetalesPicBack::    INCBIN "gfx/pokemon/ninetales/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PikachuPicFront::     INCBIN "gfx/pokemon/pikachu/front.pic"
PikachuPicBack::      INCBIN "gfx/pokemon/pikachu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RaichuPicFront::      INCBIN "gfx/pokemon/raichu/front.pic"
RaichuPicBack::       INCBIN "gfx/pokemon/raichu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DratiniPicFront::     INCBIN "gfx/pokemon/dratini/front.pic"
DratiniPicBack::      INCBIN "gfx/pokemon/dratini/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DragonairPicFront::   INCBIN "gfx/pokemon/dragonair/front.pic"
DragonairPicBack::    INCBIN "gfx/pokemon/dragonair/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KabutoPicFront::      INCBIN "gfx/pokemon/kabuto/front.pic"

SECTION "Raw Pictures 23", ROMX

KabutoPicBack::       INCBIN "gfx/pokemon/kabuto/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KabutopsPicFront::    INCBIN "gfx/pokemon/kabutops/front.pic"
KabutopsPicBack::     INCBIN "gfx/pokemon/kabutops/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HorseaPicFront::      INCBIN "gfx/pokemon/horsea/front.pic"
HorseaPicBack::       INCBIN "gfx/pokemon/horsea/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SeadraPicFront::      INCBIN "gfx/pokemon/seadra/front.pic"
SeadraPicBack::       INCBIN "gfx/pokemon/seadra/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SandshrewPicFront::   INCBIN "gfx/pokemon/sandshrew/front.pic"
SandshrewPicBack::    INCBIN "gfx/pokemon/sandshrew/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SandslashPicFront::   INCBIN "gfx/pokemon/sandslash/front.pic"

SECTION "Raw Pictures 24", ROMX

SandslashPicBack::    INCBIN "gfx/pokemon/sandslash/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
OmanytePicFront::     INCBIN "gfx/pokemon/omanyte/front.pic"
OmanytePicBack::      INCBIN "gfx/pokemon/omanyte/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
OmastarPicFront::     INCBIN "gfx/pokemon/omastar/front.pic"
OmastarPicBack::      INCBIN "gfx/pokemon/omastar/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
JigglypuffPicFront::  INCBIN "gfx/pokemon/jigglypuff/front.pic"
JigglypuffPicBack::   INCBIN "gfx/pokemon/jigglypuff/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
WigglytuffPicFront::  INCBIN "gfx/pokemon/wigglytuff/front.pic"
WigglytuffPicBack::   INCBIN "gfx/pokemon/wigglytuff/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
EeveePicFront::       INCBIN "gfx/pokemon/eevee/front.pic"

SECTION "Raw Pictures 25", ROMX

EeveePicBack::        INCBIN "gfx/pokemon/eevee/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
FlareonPicFront::     INCBIN "gfx/pokemon/flareon/front.pic"
FlareonPicBack::      INCBIN "gfx/pokemon/flareon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DodrioPicFront::      INCBIN "gfx/pokemon/dodrio/front.pic"
DodrioPicBack::       INCBIN "gfx/pokemon/dodrio/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PrimeapePicFront::    INCBIN "gfx/pokemon/primeape/front.pic"
PrimeapePicBack::     INCBIN "gfx/pokemon/primeape/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DugtrioPicFront::     INCBIN "gfx/pokemon/dugtrio/front.pic"
DugtrioPicBack::      INCBIN "gfx/pokemon/dugtrio/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VenomothPicFront::    INCBIN "gfx/pokemon/venomoth/front.pic"

SECTION "Raw Pictures 26", ROMX

VenomothPicBack::     INCBIN "gfx/pokemon/venomoth/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DewgongPicFront::     INCBIN "gfx/pokemon/dewgong/front.pic"
DewgongPicBack::      INCBIN "gfx/pokemon/dewgong/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
CaterpiePicFront::    INCBIN "gfx/pokemon/caterpie/front.pic"
CaterpiePicBack::     INCBIN "gfx/pokemon/caterpie/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MetapodPicFront::     INCBIN "gfx/pokemon/metapod/front.pic"
MetapodPicBack::      INCBIN "gfx/pokemon/metapod/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ButterfreePicFront::  INCBIN "gfx/pokemon/butterfree/front.pic"
ButterfreePicBack::   INCBIN "gfx/pokemon/butterfree/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MachampPicFront::     INCBIN "gfx/pokemon/machamp/front.pic"

SECTION "Raw Pictures 27", ROMX

MachampPicBack::      INCBIN "gfx/pokemon/machamp/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GolduckPicFront::     INCBIN "gfx/pokemon/golduck/front.pic"
GolduckPicBack::      INCBIN "gfx/pokemon/golduck/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HypnoPicFront::       INCBIN "gfx/pokemon/hypno/front.pic"
HypnoPicBack::        INCBIN "gfx/pokemon/hypno/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GolbatPicFront::      INCBIN "gfx/pokemon/golbat/front.pic"
GolbatPicBack::       INCBIN "gfx/pokemon/golbat/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MewtwoPicFront::      INCBIN "gfx/pokemon/mewtwo/front.pic"
MewtwoPicBack::       INCBIN "gfx/pokemon/mewtwo/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SnorlaxPicFront::     INCBIN "gfx/pokemon/snorlax/front.pic"

SECTION "Raw Pictures 28", ROMX

SnorlaxPicBack::      INCBIN "gfx/pokemon/snorlax/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MagikarpPicFront::    INCBIN "gfx/pokemon/magikarp/front.pic"
MagikarpPicBack::     INCBIN "gfx/pokemon/magikarp/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MukPicFront::         INCBIN "gfx/pokemon/muk/front.pic"
MukPicBack::          INCBIN "gfx/pokemon/muk/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KinglerPicFront::     INCBIN "gfx/pokemon/kingler/front.pic"
KinglerPicBack::      INCBIN "gfx/pokemon/kingler/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
CloysterPicFront::    INCBIN "gfx/pokemon/cloyster/front.pic"
CloysterPicBack::     INCBIN "gfx/pokemon/cloyster/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ElectrodePicFront::   INCBIN "gfx/pokemon/electrode/front.pic"

SECTION "Raw Pictures 29", ROMX

ElectrodePicBack::    INCBIN "gfx/pokemon/electrode/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ClefablePicFront::    INCBIN "gfx/pokemon/clefable/front.pic"
ClefablePicBack::     INCBIN "gfx/pokemon/clefable/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
WeezingPicFront::     INCBIN "gfx/pokemon/weezing/front.pic"
WeezingPicBack::      INCBIN "gfx/pokemon/weezing/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PersianPicFront::     INCBIN "gfx/pokemon/persian/front.pic"
PersianPicBack::      INCBIN "gfx/pokemon/persian/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BulbasaurPicFront::   INCBIN "gfx/pokemon/bulbasaur/front.pic"
BulbasaurPicBack::    INCBIN "gfx/pokemon/bulbasaur/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VenusaurPicFront::    INCBIN "gfx/pokemon/venusaur/front.pic"

SECTION "Raw Pictures 30", ROMX

VenusaurPicBack::     INCBIN "gfx/pokemon/venusaur/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TentacruelPicFront::  INCBIN "gfx/pokemon/tentacruel/front.pic"
TentacruelPicBack::   INCBIN "gfx/pokemon/tentacruel/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GoldeenPicFront::     INCBIN "gfx/pokemon/goldeen/front.pic"
GoldeenPicBack::      INCBIN "gfx/pokemon/goldeen/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SeakingPicFront::     INCBIN "gfx/pokemon/seaking/front.pic"
SeakingPicBack::      INCBIN "gfx/pokemon/seaking/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PonytaPicFront::      INCBIN "gfx/pokemon/ponyta/front.pic"
RapidashPicFront::    INCBIN "gfx/pokemon/rapidash/front.pic"
PonytaPicBack::       INCBIN "gfx/pokemon/ponyta/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 31", ROMX

RapidashPicBack::     INCBIN "gfx/pokemon/rapidash/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RattataPicFront::     INCBIN "gfx/pokemon/rattata/front.pic"
RattataPicBack::      INCBIN "gfx/pokemon/rattata/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RaticatePicFront::    INCBIN "gfx/pokemon/raticate/front.pic"
RaticatePicBack::     INCBIN "gfx/pokemon/raticate/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NidorinoPicFront::    INCBIN "gfx/pokemon/nidorino/front.pic"
NidorinoPicBack::     INCBIN "gfx/pokemon/nidorino/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NidorinaPicFront::    INCBIN "gfx/pokemon/nidorina/front.pic"
NidorinaPicBack::     INCBIN "gfx/pokemon/nidorina/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GeodudePicFront::     INCBIN "gfx/pokemon/geodude/front.pic"

SECTION "Raw Pictures 32", ROMX

GeodudePicBack::      INCBIN "gfx/pokemon/geodude/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PorygonPicFront::     INCBIN "gfx/pokemon/porygon/front.pic"
PorygonPicBack::      INCBIN "gfx/pokemon/porygon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
AerodactylPicFront::  INCBIN "gfx/pokemon/aerodactyl/front.pic"
AerodactylPicBack::   INCBIN "gfx/pokemon/aerodactyl/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MagnemitePicFront::   INCBIN "gfx/pokemon/magnemite/front.pic"
MagnemitePicBack::    INCBIN "gfx/pokemon/magnemite/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
CharmanderPicFront::  INCBIN "gfx/pokemon/charmander/front.pic"
CharmanderPicBack::   INCBIN "gfx/pokemon/charmander/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SquirtlePicFront::    INCBIN "gfx/pokemon/squirtle/front.pic"

SECTION "Raw Pictures 33", ROMX

SquirtlePicBack::     INCBIN "gfx/pokemon/squirtle/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
CharmeleonPicFront::  INCBIN "gfx/pokemon/charmeleon/front.pic"
CharmeleonPicBack::   INCBIN "gfx/pokemon/charmeleon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
WartortlePicFront::   INCBIN "gfx/pokemon/wartortle/front.pic"
WartortlePicBack::    INCBIN "gfx/pokemon/wartortle/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
CharizardPicFront::   INCBIN "gfx/pokemon/charizard/front.pic"
CharizardPicBack::    INCBIN "gfx/pokemon/charizard/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
FossilKabutopsPic::   INCBIN "gfx/pokemon/front/fossilkabutops.pic"
FossilAerodactylPic:: INCBIN "gfx/pokemon/front/fossilaerodactyl.pic"
GhostPic::            INCBIN "gfx/battle/ghost.pic"

SECTION "Raw Pictures 34", ROMX

OddishPicFront::      INCBIN "gfx/pokemon/oddish/front.pic"
OddishPicBack::       INCBIN "gfx/pokemon/oddish/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GloomPicFront::       INCBIN "gfx/pokemon/gloom/front.pic"
GloomPicBack::        INCBIN "gfx/pokemon/gloom/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BellsproutPicFront::  INCBIN "gfx/pokemon/bellsprout/front.pic"
BellsproutPicBack::   INCBIN "gfx/pokemon/bellsprout/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
WeepinbellPicFront::  INCBIN "gfx/pokemon/weepinbell/front.pic"
WeepinbellPicBack::   INCBIN "gfx/pokemon/weepinbell/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VictreebelPicFront::  INCBIN "gfx/pokemon/victreebel/front.pic"
VictreebelPicBack::   INCBIN "gfx/pokemon/victreebel/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 35", ROMX

MewPicFront::         INCBIN "gfx/pokemon/mew/front.pic"
MewPicBack::          INCBIN "gfx/pokemon/mew/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
FarfetchdPicFront::   INCBIN "gfx/pokemon/farfetchd/front.pic"
FarfetchdPicBack::    INCBIN "gfx/pokemon/farfetchd/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
VenonatPicFront::     INCBIN "gfx/pokemon/venonat/front.pic"
VenonatPicBack::      INCBIN "gfx/pokemon/venonat/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DragonitePicFront::   INCBIN "gfx/pokemon/dragonite/front.pic"
DragonitePicBack::    INCBIN "gfx/pokemon/dragonite/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DoduoPicFront::       INCBIN "gfx/pokemon/doduo/front.pic"
DoduoPicBack::        INCBIN "gfx/pokemon/doduo/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 36", ROMX

PoliwagPicFront::     INCBIN "gfx/pokemon/poliwag/front.pic"
PoliwagPicBack::      INCBIN "gfx/pokemon/poliwag/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
JynxPicFront::        INCBIN "gfx/pokemon/jynx/front.pic"
JynxPicBack::         INCBIN "gfx/pokemon/jynx/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MarowakPicFront::     INCBIN "gfx/pokemon/marowak/front.pic"
MarowakPicBack::      INCBIN "gfx/pokemon/marowak/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HappaPicFront::       INCBIN "gfx/pokemon/happa/front.pic"
HappaPicBack::        INCBIN "gfx/pokemon/happa/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HanamoguraPicFront::  INCBIN "gfx/pokemon/hanamogura/front.pic"
HanamoguraPicBack::   INCBIN "gfx/pokemon/hanamogura/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 37", ROMX

HanaryuPicFront::     INCBIN "gfx/pokemon/hanaryu/front.pic"
HanaryuPicBack::      INCBIN "gfx/pokemon/hanaryu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HonogumaPicFront::    INCBIN "gfx/pokemon/honoguma/front.pic"
HonogumaPicBack::     INCBIN "gfx/pokemon/honoguma/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BorubeaPicFront::     INCBIN "gfx/pokemon/borubea/front.pic"
BorubeaPicBack::      INCBIN "gfx/pokemon/borubea/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DainabeaPicFront::    INCBIN "gfx/pokemon/dainabea/front.pic"
DainabeaPicBack::     INCBIN "gfx/pokemon/dainabea/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KurusuPicFront::      INCBIN "gfx/pokemon/kurusu/front.pic"
KurusuPicBack::       INCBIN "gfx/pokemon/kurusu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 38", ROMX

AkuaPicFront::        INCBIN "gfx/pokemon/akua/front.pic"
AkuaPicBack::         INCBIN "gfx/pokemon/akua/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
AkueriaPicFront::     INCBIN "gfx/pokemon/akueria/front.pic"
AkueriaPicBack::      INCBIN "gfx/pokemon/akueria/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HohoPicFront::        INCBIN "gfx/pokemon/hoho/front.pic"
HohoPicBack::         INCBIN "gfx/pokemon/hoho/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BoboPicFront::        INCBIN "gfx/pokemon/bobo/front.pic"
BoboPicBack::         INCBIN "gfx/pokemon/bobo/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PachimePicFront::     INCBIN "gfx/pokemon/pachime/front.pic"
PachimePicBack::      INCBIN "gfx/pokemon/pachime/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 39", ROMX

MokokoPicFront::      INCBIN "gfx/pokemon/mokoko/front.pic"
MokokoPicBack::       INCBIN "gfx/pokemon/mokoko/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DenryuPicFront::      INCBIN "gfx/pokemon/denryu/front.pic"
DenryuPicBack::       INCBIN "gfx/pokemon/denryu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MikonPicFront::       INCBIN "gfx/pokemon/mikon/front.pic"
MikonPicBack::        INCBIN "gfx/pokemon/mikon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MonjaPicFront::       INCBIN "gfx/pokemon/monja/front.pic"
MonjaPicBack::        INCBIN "gfx/pokemon/monja/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
JaranraPicFront::     INCBIN "gfx/pokemon/jaranra/front.pic"
JaranraPicBack::      INCBIN "gfx/pokemon/jaranra/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 40", ROMX

HaneiPicFront::       INCBIN "gfx/pokemon/hanei/front.pic"
HaneiPicBack::        INCBIN "gfx/pokemon/hanei/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PukuPicFront::        INCBIN "gfx/pokemon/puku/front.pic"
PukuPicBack::         INCBIN "gfx/pokemon/puku/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ShibirefuguPicFront:: INCBIN "gfx/pokemon/shibirefugu/front.pic"
ShibirefuguPicBack::  INCBIN "gfx/pokemon/shibirefugu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PichuPicFront::       INCBIN "gfx/pokemon/pichu/front.pic"
PichuPicBack::        INCBIN "gfx/pokemon/pichu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PyPicFront::          INCBIN "gfx/pokemon/py/front.pic"
PyPicBack::           INCBIN "gfx/pokemon/py/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 41", ROMX

PupurinPicFront::     INCBIN "gfx/pokemon/pupurin/front.pic"
PupurinPicBack::      INCBIN "gfx/pokemon/pupurin/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MizuoPicFront::       INCBIN "gfx/pokemon/mizuo/front.pic"
MizuoPicBack::        INCBIN "gfx/pokemon/mizuo/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NeitiPicFront::       INCBIN "gfx/pokemon/neiti/front.pic"
NeitiPicBack::        INCBIN "gfx/pokemon/neiti/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NatioPicFront::       INCBIN "gfx/pokemon/natio/front.pic"
NatioPicBack::        INCBIN "gfx/pokemon/natio/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GyopinPicFront::      INCBIN "gfx/pokemon/gyopin/front.pic"
GyopinPicBack::       INCBIN "gfx/pokemon/gyopin/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 42", ROMX

MariruPicFront::      INCBIN "gfx/pokemon/mariru/front.pic"
MariruPicBack::       INCBIN "gfx/pokemon/mariru/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
Manbo1PicFront::      INCBIN "gfx/pokemon/manbo1/front.pic"
Manbo1PicBack::       INCBIN "gfx/pokemon/manbo1/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
IkariPicFront::       INCBIN "gfx/pokemon/ikari/front.pic"
IkariPicBack::        INCBIN "gfx/pokemon/ikari/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GurotesuPicFront::    INCBIN "gfx/pokemon/gurotesu/front.pic"
GurotesuPicBack::     INCBIN "gfx/pokemon/gurotesu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
EkushinguPicFront::   INCBIN "gfx/pokemon/ekushingu/front.pic"
EkushinguPicBack::    INCBIN "gfx/pokemon/ekushingu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 43", ROMX

ParaPicFront::        INCBIN "gfx/pokemon/para/front.pic"
ParaPicBack::         INCBIN "gfx/pokemon/para/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KokumoPicFront::      INCBIN "gfx/pokemon/kokumo/front.pic"
KokumoPicBack::       INCBIN "gfx/pokemon/kokumo/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TsuheddoPicFront::    INCBIN "gfx/pokemon/tsuheddo/front.pic"
TsuheddoPicBack::     INCBIN "gfx/pokemon/tsuheddo/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
YoroidoriPicFront::   INCBIN "gfx/pokemon/yoroidori/front.pic"
YoroidoriPicBack::    INCBIN "gfx/pokemon/yoroidori/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
AnimonPicFront::      INCBIN "gfx/pokemon/animon/front.pic"
AnimonPicBack::       INCBIN "gfx/pokemon/animon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 44", ROMX

HinazuPicFront::      INCBIN "gfx/pokemon/hinazu/front.pic"
HinazuPicBack::       INCBIN "gfx/pokemon/hinazu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SaniPicFront::        INCBIN "gfx/pokemon/sani/front.pic"
SaniPicBack::         INCBIN "gfx/pokemon/sani/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PaonPicFront::        INCBIN "gfx/pokemon/paon/front.pic"
PaonPicBack::         INCBIN "gfx/pokemon/paon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DonfanPicFront::      INCBIN "gfx/pokemon/donfan/front.pic"
DonfanPicBack::       INCBIN "gfx/pokemon/donfan/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TsuinzuPicFront::     INCBIN "gfx/pokemon/tsuinzu/front.pic"
TsuinzuPicBack::      INCBIN "gfx/pokemon/tsuinzu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 45", ROMX

KirinrikiPicFront::   INCBIN "gfx/pokemon/kirinriki/front.pic"
KirinrikiPicBack::    INCBIN "gfx/pokemon/kirinriki/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PeintaPicFront::      INCBIN "gfx/pokemon/peinta/front.pic"
PeintaPicBack::       INCBIN "gfx/pokemon/peinta/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KonyaPicFront::       INCBIN "gfx/pokemon/konya/front.pic"
KonyaPicBack::        INCBIN "gfx/pokemon/konya/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RinrinPicFront::      INCBIN "gfx/pokemon/rinrin/front.pic"
RinrinPicBack::       INCBIN "gfx/pokemon/rinrin/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BerurunPicFront::     INCBIN "gfx/pokemon/berurun/front.pic"
BerurunPicBack::      INCBIN "gfx/pokemon/berurun/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 46", ROMX

NyorotonoPicFront::   INCBIN "gfx/pokemon/nyorotono/front.pic"
NyorotonoPicBack::    INCBIN "gfx/pokemon/nyorotono/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
YadokinguPicFront::   INCBIN "gfx/pokemon/yadokingu/front.pic"
YadokinguPicBack::    INCBIN "gfx/pokemon/yadokingu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
AnnonPicFront::       INCBIN "gfx/pokemon/annon/front.pic"
AnnonPicBack::        INCBIN "gfx/pokemon/annon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RedibaPicFront::      INCBIN "gfx/pokemon/rediba/front.pic"
RedibaPicBack::       INCBIN "gfx/pokemon/rediba/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MitsuboshiPicFront::  INCBIN "gfx/pokemon/mitsuboshi/front.pic"
MitsuboshiPicBack::   INCBIN "gfx/pokemon/mitsuboshi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 47", ROMX

PuchikonPicFront::    INCBIN "gfx/pokemon/puchikon/front.pic"
PuchikonPicBack::     INCBIN "gfx/pokemon/puchikon/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
EfiPicFront::         INCBIN "gfx/pokemon/efi/front.pic"
EfiPicBack::          INCBIN "gfx/pokemon/efi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BurakkiPicFront::     INCBIN "gfx/pokemon/burakki/front.pic"
BurakkiPicBack::      INCBIN "gfx/pokemon/burakki/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TabanPicFront::       INCBIN "gfx/pokemon/taban/front.pic"
TabanPicBack::        INCBIN "gfx/pokemon/taban/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BetobebiPicFront::    INCBIN "gfx/pokemon/betobebi/front.pic"
BetobebiPicBack::     INCBIN "gfx/pokemon/betobebi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 48", ROMX

TeppouoPicFront::     INCBIN "gfx/pokemon/teppouo/front.pic"
TeppouoPicBack::      INCBIN "gfx/pokemon/teppouo/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
OkutanPicFront::      INCBIN "gfx/pokemon/okutan/front.pic"
OkutanPicBack::       INCBIN "gfx/pokemon/okutan/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GonguPicFront::       INCBIN "gfx/pokemon/gongu/front.pic"
GonguPicBack::        INCBIN "gfx/pokemon/gongu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KapoeraPicFront::     INCBIN "gfx/pokemon/kapoera/front.pic"
KapoeraPicBack::      INCBIN "gfx/pokemon/kapoera/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PudiPicFront::        INCBIN "gfx/pokemon/pudi/front.pic"
PudiPicBack::         INCBIN "gfx/pokemon/pudi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 49", ROMX

HanekoPicFront::      INCBIN "gfx/pokemon/haneko/front.pic"
HanekoPicBack::       INCBIN "gfx/pokemon/haneko/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
PoponekoPicFront::    INCBIN "gfx/pokemon/poponeko/front.pic"
PoponekoPicBack::     INCBIN "gfx/pokemon/poponeko/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
WatanekoPicFront::    INCBIN "gfx/pokemon/wataneko/front.pic"
WatanekoPicBack::     INCBIN "gfx/pokemon/wataneko/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BaririnaPicFront::    INCBIN "gfx/pokemon/baririna/front.pic"
BaririnaPicBack::     INCBIN "gfx/pokemon/baririna/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RippuPicFront::       INCBIN "gfx/pokemon/rippu/front.pic"
RippuPicBack::        INCBIN "gfx/pokemon/rippu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 50", ROMX

ErebebiPicFront::     INCBIN "gfx/pokemon/erebebi/front.pic"
ErebebiPicBack::      INCBIN "gfx/pokemon/erebebi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
BubyiPicFront::       INCBIN "gfx/pokemon/bubyi/front.pic"
BubyiPicBack::        INCBIN "gfx/pokemon/bubyi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KireihanaPicFront::   INCBIN "gfx/pokemon/kireihana/front.pic"
KireihanaPicBack::    INCBIN "gfx/pokemon/kireihana/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TsubomittoPicFront::  INCBIN "gfx/pokemon/tsubomitto/front.pic"
TsubomittoPicBack::   INCBIN "gfx/pokemon/tsubomitto/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MirutankuPicFront::   INCBIN "gfx/pokemon/mirutanku/front.pic"
MirutankuPicBack::    INCBIN "gfx/pokemon/mirutanku/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 51", ROMX

BomushikaPicFront::   INCBIN "gfx/pokemon/bomushika/front.pic"
BomushikaPicBack::    INCBIN "gfx/pokemon/bomushika/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
GifutoPicFront::      INCBIN "gfx/pokemon/gifuto/front.pic"
GifutoPicBack::       INCBIN "gfx/pokemon/gifuto/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KotoraPicFront::      INCBIN "gfx/pokemon/kotora/front.pic"
KotoraPicBack::       INCBIN "gfx/pokemon/kotora/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RaitoraPicFront::     INCBIN "gfx/pokemon/raitora/front.pic"
RaitoraPicBack::      INCBIN "gfx/pokemon/raitora/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
MadamuPicFront::      INCBIN "gfx/pokemon/madamu/front.pic"
MadamuPicBack::       INCBIN "gfx/pokemon/madamu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 52", ROMX

NorowaraPicFront::    INCBIN "gfx/pokemon/norowara/front.pic"
NorowaraPicBack::     INCBIN "gfx/pokemon/norowara/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KyonpanPicFront::     INCBIN "gfx/pokemon/kyonpan/front.pic"
KyonpanPicBack::      INCBIN "gfx/pokemon/kyonpan/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
YamikarasuPicFront::  INCBIN "gfx/pokemon/yamikarasu/front.pic"
YamikarasuPicBack::   INCBIN "gfx/pokemon/yamikarasu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HappiPicFront::       INCBIN "gfx/pokemon/happi/front.pic"
HappiPicBack::        INCBIN "gfx/pokemon/happi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
ShizasuPicFront::     INCBIN "gfx/pokemon/shizasu/front.pic"
ShizasuPicBack::      INCBIN "gfx/pokemon/shizasu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 53", ROMX

PurakkusuPicFront::   INCBIN "gfx/pokemon/purakkusu/front.pic"
PurakkusuPicBack::    INCBIN "gfx/pokemon/purakkusu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
DebiruPicFront::      INCBIN "gfx/pokemon/debiru/front.pic"
DebiruPicBack::       INCBIN "gfx/pokemon/debiru/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HerugaPicFront::      INCBIN "gfx/pokemon/heruga/front.pic"
HerugaPicBack::       INCBIN "gfx/pokemon/heruga/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
UrufumanPicFront::    INCBIN "gfx/pokemon/urufuman/front.pic"
UrufumanPicBack::     INCBIN "gfx/pokemon/urufuman/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
WaurufuPicFront::     INCBIN "gfx/pokemon/waurufu/front.pic"
WaurufuPicBack::      INCBIN "gfx/pokemon/waurufu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 54", ROMX

Porigon2PicFront::    INCBIN "gfx/pokemon/porigon2/front.pic"
Porigon2PicBack::     INCBIN "gfx/pokemon/porigon2/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NameruPicFront::      INCBIN "gfx/pokemon/nameru/front.pic"
NameruPicBack::       INCBIN "gfx/pokemon/nameru/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HaganeruPicFront::    INCBIN "gfx/pokemon/haganeru/front.pic"
HaganeruPicBack::     INCBIN "gfx/pokemon/haganeru/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
KingudoraPicFront::   INCBIN "gfx/pokemon/kingudora/front.pic"
KingudoraPicBack::    INCBIN "gfx/pokemon/kingudora/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RaiPicFront::         INCBIN "gfx/pokemon/rai/front.pic"
RaiPicBack::          INCBIN "gfx/pokemon/rai/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 55", ROMX

EnPicFront::          INCBIN "gfx/pokemon/en/front.pic"
EnPicBack::           INCBIN "gfx/pokemon/en/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
SuiPicFront::         INCBIN "gfx/pokemon/sui/front.pic"
SuiPicBack::          INCBIN "gfx/pokemon/sui/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
NyuraPicFront::       INCBIN "gfx/pokemon/nyura/front.pic"
NyuraPicBack::        INCBIN "gfx/pokemon/nyura/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
HououPicFront::       INCBIN "gfx/pokemon/houou/front.pic"
HououPicBack::        INCBIN "gfx/pokemon/houou/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TogepiPicFront::      INCBIN "gfx/pokemon/togepi/front.pic"
TogepiPicBack::       INCBIN "gfx/pokemon/togepi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 56", ROMX

BuluPicFront::        INCBIN "gfx/pokemon/bulu/front.pic"
BuluPicBack::         INCBIN "gfx/pokemon/bulu/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
TeiruPicFront::       INCBIN "gfx/pokemon/teiru/front.pic"
TeiruPicBack::        INCBIN "gfx/pokemon/teiru/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE
RiifiPicFront::       INCBIN "gfx/pokemon/riifi/front.pic"
RiifiPicBack::        INCBIN "gfx/pokemon/riifi/back.pic", RAW_BACK_PIC_OFFSET, RAW_BACK_PIC_SIZE

SECTION "Raw Pictures 57", ROMX

INCLUDE "gfx/player.asm"
