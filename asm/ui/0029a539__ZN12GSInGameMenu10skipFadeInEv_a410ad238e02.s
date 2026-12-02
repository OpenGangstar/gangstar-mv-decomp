/* _ZN12GSInGameMenu10skipFadeInEv
 * GSInGameMenu::skipFadeIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60770
 * Address: 0x0029a539  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60770
 * Status: analysis listing
 */

0029a538 <_ZN12GSInGameMenu10skipFadeInEv>:
  29a538:	4b03      	ldr	r3, [pc, #12]	(29a548 <_ZN12GSInGameMenu10skipFadeInEv+0x10>)
  29a53a:	4a04      	ldr	r2, [pc, #16]	(29a54c <_ZN12GSInGameMenu10skipFadeInEv+0x14>)
  29a53c:	447b      	add	r3, pc
  29a53e:	589b      	ldr	r3, [r3, r2]
  29a540:	2201      	movs	r2, #1
  29a542:	701a      	strb	r2, [r3, #0]
  29a544:	4770      	bx	lr
  29a546:	46c0      	nop			(mov r8, r8)
  29a548:	003d9648 	.word	0x003d9648
  29a54c:	00001430 	.word	0x00001430
