SECTION "Sprite Buffers", SRAM

sPictureScratchStart::
IF GEN_2_GRAPHICS
; Available for future use; keep exactly the old allocation so all
; existing Hall of Fame and other SRAM offsets remain unchanged.
sFreePictureScratch:: ds 3 * SPRITEBUFFERSIZE
ELSE
sSpriteBuffer0:: ds SPRITEBUFFERSIZE
sSpriteBuffer1:: ds SPRITEBUFFERSIZE
sSpriteBuffer2:: ds SPRITEBUFFERSIZE
ENDC
sPictureScratchEnd::

	ds $100

sHallOfFame:: ds HOF_TEAM * HOF_TEAM_CAPACITY
ASSERT sHallOfFame - sPictureScratchStart == $598


SECTION "Save Data", SRAM

	ds $598

sGameData::
sPlayerName::  ds NAME_LENGTH
sMainData::    ds wMainDataEnd - wMainDataStart
sSpriteData::  ds wSpriteDataEnd - wSpriteDataStart
sPartyData::   ds wPartyDataEnd - wPartyDataStart
sCurBoxData::  ds wBoxDataEnd - wBoxDataStart
sTileAnimations:: db
sGameDataEnd::
sMainDataCheckSum:: db
; Extended PACK save data.
; Kept outside the original main data checksum.

sPackSaveStart::

sPackSignature:: ds 2
sPackSaveVersion:: db

sPackData:: ds PACK_DATA_SIZE

sPackCheckSum:: dw

sPackSaveEnd::

ASSERT sPackSaveEnd <= $c000

; Optional weather extension, after PACK and outside all existing checksums.
sWeatherSaveStart::
sWeatherSignature:: ds 2
sWeatherSaveVersion:: db
sWeatherPlayerID:: ds 2
sWeatherRegionData:: ds WEATHER_SAVE_PAYLOAD_SIZE
sWeatherChecksum:: db
sWeatherSaveEnd::
ASSERT WEATHER_SAVE_PAYLOAD_SIZE == NUM_MAP_GROUPS * WEATHER_REGION_SIZE
ASSERT sWeatherSaveEnd - sWeatherSaveStart == 6 + WEATHER_SAVE_PAYLOAD_SIZE
ASSERT sWeatherSaveEnd <= $c000

; The PC boxes will not fit into one SRAM bank,
; so they use multiple SECTIONs
DEF box_n = 0
MACRO boxes
	REPT \1
		DEF box_n += 1
	sBox{d:box_n}:: ds wBoxDataEnd - wBoxDataStart
	ENDR
ENDM

SECTION "Saved Boxes 1", SRAM

; sBox1 - sBox6
	boxes 6
sBank2AllBoxesChecksum:: db
sBank2IndividualBoxChecksums:: ds 6

SECTION "Saved Boxes 2", SRAM

; sBox7 - sBox12
	boxes 6
sBank3AllBoxesChecksum:: db
sBank3IndividualBoxChecksums:: ds 6

; All 12 boxes fit within 2 SRAM banks
	ASSERT box_n == NUM_BOXES, \
		"boxes: Expected {d:NUM_BOXES} total boxes, got {d:box_n}"

ENDSECTION
