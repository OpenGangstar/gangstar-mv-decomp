/* _ZN12GSInGameMenu12switchFadeinEb
 * GSInGameMenu::switchFadein(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61301
 * Address: 0x0029a551  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61301
 * Status: analysis listing
 */

0029a550 <_ZN12GSInGameMenu12switchFadeinEb>:
  29a550:	4b02      	ldr	r3, [pc, #8]	(29a55c <_ZN12GSInGameMenu12switchFadeinEb+0xc>)
  29a552:	4a03      	ldr	r2, [pc, #12]	(29a560 <_ZN12GSInGameMenu12switchFadeinEb+0x10>)
  29a554:	447b      	add	r3, pc
  29a556:	589b      	ldr	r3, [r3, r2]
  29a558:	7018      	strb	r0, [r3, #0]
  29a55a:	4770      	bx	lr
  29a55c:	003d9630 	.word	0x003d9630
  29a560:	000018d0 	.word	0x000018d0
