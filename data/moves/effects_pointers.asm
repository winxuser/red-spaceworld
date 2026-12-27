MoveEffectPointerTable:
; Entries correspond to *_EFFECT constants. Empty entries are four zero bytes.
	table_width 4
	mbc5_farptr SleepEffect               ; EFFECT_01
	mbc5_farptr PoisonEffect              ; POISON_SIDE_EFFECT1
	mbc5_farptr DrainHPEffect             ; DRAIN_HP_EFFECT
	mbc5_farptr FreezeBurnParalyzeEffect  ; BURN_SIDE_EFFECT1
	mbc5_farptr FreezeBurnParalyzeEffect  ; FREEZE_SIDE_EFFECT1
	mbc5_farptr FreezeBurnParalyzeEffect  ; PARALYZE_SIDE_EFFECT1
	mbc5_farptr ExplodeEffect             ; EXPLODE_EFFECT
	mbc5_farptr DrainHPEffect             ; DREAM_EATER_EFFECT
	dw 0, 0                      ; MIRROR_MOVE_EFFECT
	mbc5_farptr StatModifierUpEffect      ; ATTACK_UP1_EFFECT
	mbc5_farptr StatModifierUpEffect      ; DEFENSE_UP1_EFFECT
	mbc5_farptr StatModifierUpEffect      ; SPEED_UP1_EFFECT
	mbc5_farptr StatModifierUpEffect      ; SPECIAL_UP1_EFFECT
	mbc5_farptr StatModifierUpEffect      ; ACCURACY_UP1_EFFECT
	mbc5_farptr StatModifierUpEffect      ; EVASION_UP1_EFFECT
	mbc5_farptr PayDayEffect              ; PAY_DAY_EFFECT
	dw 0, 0                      ; SWIFT_EFFECT
	mbc5_farptr StatModifierDownEffect    ; ATTACK_DOWN1_EFFECT
	mbc5_farptr StatModifierDownEffect    ; DEFENSE_DOWN1_EFFECT
	mbc5_farptr StatModifierDownEffect    ; SPEED_DOWN1_EFFECT
	mbc5_farptr StatModifierDownEffect    ; SPECIAL_DOWN1_EFFECT
	mbc5_farptr StatModifierDownEffect    ; ACCURACY_DOWN1_EFFECT
	mbc5_farptr StatModifierDownEffect    ; EVASION_DOWN1_EFFECT
	mbc5_farptr ConversionEffect          ; CONVERSION_EFFECT
	mbc5_farptr HazeEffect                ; HAZE_EFFECT
	mbc5_farptr BideEffect                ; BIDE_EFFECT
	mbc5_farptr ThrashPetalDanceEffect    ; THRASH_PETAL_DANCE_EFFECT
	mbc5_farptr SwitchAndTeleportEffect   ; SWITCH_AND_TELEPORT_EFFECT
	mbc5_farptr TwoToFiveAttacksEffect    ; TWO_TO_FIVE_ATTACKS_EFFECT
	mbc5_farptr TwoToFiveAttacksEffect    ; EFFECT_1E
	mbc5_farptr FlinchSideEffect          ; FLINCH_SIDE_EFFECT1
	mbc5_farptr SleepEffect               ; SLEEP_EFFECT
	mbc5_farptr PoisonEffect              ; POISON_SIDE_EFFECT2
	mbc5_farptr FreezeBurnParalyzeEffect  ; BURN_SIDE_EFFECT2
	mbc5_farptr FreezeBurnParalyzeEffect  ; FREEZE_SIDE_EFFECT2
	mbc5_farptr FreezeBurnParalyzeEffect  ; PARALYZE_SIDE_EFFECT2
	mbc5_farptr FlinchSideEffect          ; FLINCH_SIDE_EFFECT2
	mbc5_farptr OneHitKOEffect            ; OHKO_EFFECT
	mbc5_farptr ChargeEffect              ; CHARGE_EFFECT
	dw 0, 0                      ; SUPER_FANG_EFFECT
	dw 0, 0                      ; SPECIAL_DAMAGE_EFFECT
	mbc5_farptr TrappingEffect            ; TRAPPING_EFFECT
	mbc5_farptr ChargeEffect              ; FLY_EFFECT
	mbc5_farptr TwoToFiveAttacksEffect    ; ATTACK_TWICE_EFFECT
	dw 0, 0                      ; JUMP_KICK_EFFECT
	mbc5_farptr MistEffect                ; MIST_EFFECT
	mbc5_farptr FocusEnergyEffect         ; FOCUS_ENERGY_EFFECT
	mbc5_farptr RecoilEffect              ; RECOIL_EFFECT
	mbc5_farptr ConfusionEffect           ; CONFUSION_EFFECT
	mbc5_farptr StatModifierUpEffect      ; ATTACK_UP2_EFFECT
	mbc5_farptr StatModifierUpEffect      ; DEFENSE_UP2_EFFECT
	mbc5_farptr StatModifierUpEffect      ; SPEED_UP2_EFFECT
	mbc5_farptr StatModifierUpEffect      ; SPECIAL_UP2_EFFECT
	mbc5_farptr StatModifierUpEffect      ; ACCURACY_UP2_EFFECT
	mbc5_farptr StatModifierUpEffect      ; EVASION_UP2_EFFECT
	mbc5_farptr HealEffect                ; HEAL_EFFECT
	mbc5_farptr TransformEffect           ; TRANSFORM_EFFECT
	mbc5_farptr StatModifierDownEffect    ; ATTACK_DOWN2_EFFECT
	mbc5_farptr StatModifierDownEffect    ; DEFENSE_DOWN2_EFFECT
	mbc5_farptr StatModifierDownEffect    ; SPEED_DOWN2_EFFECT
	mbc5_farptr StatModifierDownEffect    ; SPECIAL_DOWN2_EFFECT
	mbc5_farptr StatModifierDownEffect    ; ACCURACY_DOWN2_EFFECT
	mbc5_farptr StatModifierDownEffect    ; EVASION_DOWN2_EFFECT
	mbc5_farptr ReflectLightScreenEffect  ; LIGHT_SCREEN_EFFECT
	mbc5_farptr ReflectLightScreenEffect  ; REFLECT_EFFECT
	mbc5_farptr PoisonEffect              ; POISON_EFFECT
	mbc5_farptr ParalyzeEffect            ; PARALYZE_EFFECT
	mbc5_farptr StatModifierDownEffect    ; ATTACK_DOWN_SIDE_EFFECT
	mbc5_farptr StatModifierDownEffect    ; DEFENSE_DOWN_SIDE_EFFECT
	mbc5_farptr StatModifierDownEffect    ; SPEED_DOWN_SIDE_EFFECT
	mbc5_farptr StatModifierDownEffect    ; SPECIAL_DOWN_SIDE_EFFECT
	mbc5_farptr StatModifierDownEffect    ; unused effect
	mbc5_farptr StatModifierDownEffect    ; unused effect
	mbc5_farptr StatModifierDownEffect    ; unused effect
	mbc5_farptr StatModifierDownEffect    ; unused effect
	mbc5_farptr ConfusionSideEffect       ; CONFUSION_SIDE_EFFECT
	mbc5_farptr TwoToFiveAttacksEffect    ; TWINEEDLE_EFFECT
	dw 0, 0                      ; unused effect
	mbc5_farptr SubstituteEffect          ; SUBSTITUTE_EFFECT
	mbc5_farptr HyperBeamEffect           ; HYPER_BEAM_EFFECT
	mbc5_farptr RageEffect                ; RAGE_EFFECT
	mbc5_farptr MimicEffect               ; MIMIC_EFFECT
	dw 0, 0                      ; METRONOME_EFFECT
	mbc5_farptr LeechSeedEffect           ; LEECH_SEED_EFFECT
	mbc5_farptr SplashEffect              ; SPLASH_EFFECT
	mbc5_farptr DisableEffect             ; DISABLE_EFFECT
	assert_table_length NUM_MOVE_EFFECTS
MoveEffectPointerTableEnd::
