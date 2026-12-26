db DEX_KURUSU ; pokedex id

	db  55,  45,  50,  55,  55
	;   hp   atk  def  spd  spc

	db WATER, WATER ; type
	db 45 ; catch rate
	db 64 ; base exp

	INCBIN "gfx/pokemon/kurusu/front.pic", 0, 1 ; sprite dimensions
	dw KurusuPicFront, KurusuPicBack

	db TACKLE, TAIL_WHIP, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_PUNCH,   MEGA_KICK,    TOXIC,        BODY_SLAM,    TAKE_DOWN,    \
	     DOUBLE_EDGE,  BUBBLEBEAM,   WATER_GUN,    ICE_BEAM,     BLIZZARD,     \
	     SUBMISSION,   COUNTER,      SEISMIC_TOSS, RAGE,         DIG,          \
	     MIMIC,        DOUBLE_TEAM,  REFLECT,      BIDE,         SKULL_BASH,   \
	     REST,         SUBSTITUTE,   SURF,         STRENGTH
	; end
	mon_pic_banks KurusuPicFront, KurusuPicBack
