# MBC5 1bpp graphics, trainer teams and prices

* FarCopyDataDouble9 takes A = low bank, carry = bit 8, HL source, DE destination,
  BC nonzero bytes. CopyVideoDataDouble9 uses B low / carry high, C tiles,
  DE source and HL destination. Both share the existing copy loops and preserve
  complete caller banks. The legacy low-bank entry points remain available.
* Font, textbox, HUD/status, ledge shadow, Town Map cursor/habitat icon,
  naming screen, title graphics, diploma and link textbox transfers use the
  full bank. HP/EXP loader code moved from bank $01 to bank $47 to recover
  space; graphics remain in their original sections. No ROM size increase.
* All 47 trainer class entries encode a low bank byte and address with high
  bank bit in bit 15. Team data bytes, class order, trainer numbers, terminators,
  special moves and prize calculations are unchanged. The class bank is saved
  on the stack through team construction; individual class data must remain
  within one ROMX bank. It can now be placed independently from the dispatcher.
* Item and machine-price lookups use complete bank values. The legacy unused
  MOVESLISTMENU bank choice and wItemPrices field are retained.
* Shared ROM0 tails and reclaimed font padding offset added entry points.
  No WRAM or save fields added or moved. Normal gameplay tests only.

Check boot/title, fonts, textboxes with LCD on/off, both status/HUD paths,
walk across ledges, naming screen, both town maps and habitat, HP/EXP display,
ordinary and special trainer teams (including rivals and gym leaders), shops,
item sale/quantity selection, HM/TM prices, link textbox and diploma.
