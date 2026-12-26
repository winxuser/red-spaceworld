    db DEX_PUDI ; pokedex id

	db  35,  50,  25,  40,  30
	;   hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 255 ; catch rate
	db 50 ; base exp

	INCBIN "gfx/pokemon/pudi/front.pic", 0, 1 ; sprite dimensions
	dw PudiPicFront, PudiPicBack

	db BITE, ROAR, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC,        BODY_SLAM,    TAKE_DOWN,    DOUBLE_EDGE,  RAGE,         \
	     MIMIC,        DOUBLE_TEAM,  REFLECT,      BIDE,         FIRE_BLAST,   \
	     SWIFT,        REST,         SUBSTITUTE
	; end
	mon_pic_banks PudiPicFront, PudiPicBack
