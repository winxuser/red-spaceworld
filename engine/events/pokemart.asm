DisplayPokemartDialogue_::
	ld a, [wListScrollOffset]
	ld [wSavedListScrollOffset], a
	call UpdateSprites
	xor a
	ld [wBoughtOrSoldItemInMart], a
.loop
	xor a
	ld [wListScrollOffset], a
	ld [wCurrentMenuItem], a
	ld [wPlayerMonNumber], a
	inc a
	ld [wPrintItemPrices], a

	ld a, MONEY_BOX
	ld [wTextBoxID], a
	call DisplayTextBoxID
	ld a, BUY_SELL_QUIT_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID

	ld a, [wMenuExitMethod]
	cp CANCELLED_MENU
	jp z, .done
	ld a, [wChosenMenuItem]
	and a ; buying?
	jp z, .buyMenu
	dec a ; selling?
	jr z, .sellMenu
	dec a ; quitting?
	jp z, .done

.sellMenu
	farcall IsPackEmpty
	jp c, .bagEmpty
	ld hl, PokemonSellingGreetingText
	rst _PrintText
	call SaveScreenTilesToBuffer1

.sellMenuLoop
	; Clear any previous item selection.
	farcall ClearPackSelection

	; Load the currently selected pocket.
	farcall LoadCurrentPackPocket

	xor a
	ld [wPrintItemPrices], a

	ld a, ITEMLISTMENU
	ld [wListMenuID], a

	; Enable extended PACK mode.
	ld a, 2
	ld [wPackMenuActive], a

	; Restore the current pocket position.
	farcall RestorePackPocketPosition

	; Prepare the PACK graphics.
	call ClearSprites
	call DelayFrame
	call ClearScreen
	farcall LoadPackGraphics

	; Display the six-pocket inventory.
	call DisplayListMenuID

	; Preserve the menu result while saving
	; the current pocket position.
	push af
	farcall SavePackPocketPosition

	xor a
	ld [wPackMenuActive], a

	pop af
	jp c, .returnToMainPokemartMenu

	; Remember the selected inventory stack.
	farcall SavePackSelection
	jp nc, .sellMenuLoop

.confirmItemSale
	call IsKeyItem
	ld a, [wIsKeyItem]
	and a
	jr nz, .unsellableItem
	ld a, [wCurItem]
	call IsItemHM
	jr c, .unsellableItem

	ld a, PRICEDITEMLISTMENU
	ld [wListMenuID], a
	ldh [hHalveItemPrices], a
	call DisplayChooseQuantityMenu
	inc a
	jr z, .sellMenuLoop

	ld hl, PokemartTellSellPriceText
	rst _PrintText
	hlcoord 14, 7
	lb bc, 8, 15
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID

	ld a, [wMenuExitMethod]
	cp CHOSE_SECOND_ITEM
	jp z, .sellMenuLoop
	ld a, [wChosenMenuItem]
	dec a
	jp z, .sellMenuLoop

; sell item
	; Remove the selected quantity first.
	farcall RemoveSelectedPackItem
	jp nc, .sellMenuLoop

	; Only pay the player if removal succeeded.
	ld a, [wBoughtOrSoldItemInMart]
	and a
	jr nz, .skipSettingFlag1
	inc a
	ld [wBoughtOrSoldItemInMart], a

.skipSettingFlag1
	call AddAmountSoldToMoney
	jp .sellMenuLoop

.unsellableItem
	ld hl, PokemartUnsellableItemText
	rst _PrintText
	jp .returnToMainPokemartMenu

.bagEmpty
	ld hl, PokemartItemBagEmptyText
	rst _PrintText
	call SaveScreenTilesToBuffer1
	jp .returnToMainPokemartMenu

.buyMenu
	ld a, 1
	ld [wPrintItemPrices], a
	ld a, INIT_OTHER_ITEM_LIST
	ld [wInitListType], a
	callfar InitList

	ld hl, PokemartBuyingGreetingText
	rst _PrintText
	call SaveScreenTilesToBuffer1

.buyMenuLoop
	call LoadScreenTilesFromBuffer1
	ld a, MONEY_BOX
	ld [wTextBoxID], a
	call DisplayTextBoxID

	ld hl, wItemList
	ld a, l
	ld [wListPointer], a
	ld a, h
	ld [wListPointer + 1], a

	xor a
	ld [wCurrentMenuItem], a
	inc a
	ld [wPrintItemPrices], a
	inc a
	ld [wListMenuID], a
	call DisplayListMenuID
	jr c, .returnToMainPokemartMenu

	ld a, 99
	ld [wMaxItemQuantity], a
	xor a
	ldh [hHalveItemPrices], a
	call DisplayChooseQuantityMenu
	inc a
	jr z, .buyMenuLoop

	ld a, [wCurItem]
	ld [wNamedObjectIndex], a
	call GetItemName
	call CopyToStringBuffer

	ld hl, PokemartTellBuyPriceText
	rst _PrintText
	hlcoord 14, 7
	lb bc, 8, 15
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID

	ld a, [wMenuExitMethod]
	cp CHOSE_SECOND_ITEM
	jr z, .buyMenuLoop
	ld a, [wChosenMenuItem]
	dec a
	jr z, .buyMenuLoop

; buy item
	call .isThereEnoughMoney
	jr c, .notEnoughMoney
	ld hl, wNumBagItems
	call AddItemToInventory
	jr nc, .bagFull
	call SubtractAmountPaidFromMoney

	ld a, [wBoughtOrSoldItemInMart]
	and a
	jr nz, .skipSettingFlag2
	ld a, 1
	ld [wBoughtOrSoldItemInMart], a
.skipSettingFlag2
	ld a, SFX_PURCHASE
	call PlaySoundWaitForCurrent
	call WaitForSoundToFinish
	ld hl, PokemartBoughtItemText
	rst _PrintText
	jp .buyMenuLoop

.returnToMainPokemartMenu
	farcall ClearPackSelection
	xor a
	ld [wPackMenuActive], a

	call LoadScreenTilesFromBuffer1
	call ReloadMapData
	call LoadTextBoxTilePatterns
	call UpdateSprites

	ld a, MONEY_BOX
	ld [wTextBoxID], a
	call DisplayTextBoxID

	ld hl, PokemartAnythingElseText
	rst _PrintText
	jp .loop

.isThereEnoughMoney
	ld de, wPlayerMoney
	ld hl, hMoney
	ld c, 3
	jp StringCmp

.notEnoughMoney
	ld hl, PokemartNotEnoughMoneyText
	rst _PrintText
	jr .returnToMainPokemartMenu

.bagFull
	ld hl, PokemartItemBagFullText
	rst _PrintText
	jr .returnToMainPokemartMenu

.done
	ld hl, PokemartThankYouText
	rst _PrintText
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	call UpdateSprites
	ld a, [wSavedListScrollOffset]
	ld [wListScrollOffset], a
	ret

PokemartBuyingGreetingText:
	text_far _PokemartBuyingGreetingText
	text_end

PokemartTellBuyPriceText:
	text_far _PokemartTellBuyPriceText
	text_end

PokemartBoughtItemText:
	text_far _PokemartBoughtItemText
	text_end

PokemartNotEnoughMoneyText:
	text_far _PokemartNotEnoughMoneyText
	text_end

PokemartItemBagFullText:
	text_far _PokemartItemBagFullText
	text_end

PokemonSellingGreetingText:
	text_far _PokemonSellingGreetingText
	text_end

PokemartTellSellPriceText:
	text_far _PokemartTellSellPriceText
	text_end

PokemartItemBagEmptyText:
	text_far _PokemartItemBagEmptyText
	text_end

PokemartUnsellableItemText:
	text_far _PokemartUnsellableItemText
	text_end

PokemartThankYouText:
	text_far _PokemartThankYouText
	text_end

PokemartAnythingElseText:
	text_far _PokemartAnythingElseText
	text_end
