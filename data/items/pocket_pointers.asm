PocketPointers:
	table_width 3

	dw wNumPocketItems
	db ITEMS_POCKET_CAPACITY

	dw wNumPocketMedicine
	db MEDICINE_POCKET_CAPACITY

	dw wNumPocketBalls
	db BALLS_POCKET_CAPACITY

	dw wNumPocketTMHM
	db TM_HM_POCKET_CAPACITY

	dw wNumPocketBerries
	db BERRIES_POCKET_CAPACITY

	dw wNumPocketKeyItems
	db KEY_ITEMS_POCKET_CAPACITY

	assert_table_length NUM_POCKETS
