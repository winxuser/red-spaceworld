TrainerAIPointers:
	table_width 5
	; one entry per trainer class
	; first byte, number of times (per Pokémon) it can occur
	; next four bytes: 16-bit bank and 16-bit handler address
	; subroutines are defined in engine/battle/trainer_ai.asm
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr JugglerAI ; unused_juggler
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr JugglerAI ; juggler
	db 3
	mbc5_farptr GenericAI
	db 3
	mbc5_farptr GenericAI
	db 2
	mbc5_farptr BlackbeltAI ; blackbelt
	db 3
	mbc5_farptr GenericAI ; rival1
	db 3
	mbc5_farptr GenericAI
	db 1
	mbc5_farptr GenericAI ; chief
	db 3
	mbc5_farptr GenericAI
	db 1
	mbc5_farptr GiovanniAI ; giovanni
	db 3
	mbc5_farptr GenericAI
	db 2
	mbc5_farptr CooltrainerMAI ; cooltrainerm
	db 1
	mbc5_farptr CooltrainerFAI ; cooltrainerf
	db 2
	mbc5_farptr BrunoAI ; bruno
	db 5
	mbc5_farptr BrockAI ; brock
	db 1
	mbc5_farptr MistyAI ; misty
	db 1
	mbc5_farptr LtSurgeAI ; surge
	db 1
	mbc5_farptr ErikaAI ; erika
	db 2
	mbc5_farptr KogaAI ; koga
	db 2
	mbc5_farptr BlaineAI ; blaine
	db 1
	mbc5_farptr SabrinaAI ; sabrina
	db 3
	mbc5_farptr GenericAI
	db 1
	mbc5_farptr Rival2AI ; rival2
	db 1
	mbc5_farptr Rival3AI ; rival3
	db 2
	mbc5_farptr LoreleiAI ; lorelei
	db 3
	mbc5_farptr GenericAI
	db 2
	mbc5_farptr AgathaAI ; agatha
	db 1
	mbc5_farptr LanceAI ; lance
	assert_table_length NUM_TRAINERS
TrainerAIPointersEnd::
