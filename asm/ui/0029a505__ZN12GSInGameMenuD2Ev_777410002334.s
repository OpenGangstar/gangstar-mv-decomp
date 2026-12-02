/* _ZN12GSInGameMenuD2Ev
 * GSInGameMenu::~GSInGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56601
 * Address: 0x0029a505  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56601
 * Status: analysis listing
 */

0029a504 <_ZN12GSInGameMenuD2Ev>:
  29a504:	4b03      	ldr	r3, [pc, #12]	(29a514 <_ZN12GSInGameMenuD2Ev+0x10>)
  29a506:	4a04      	ldr	r2, [pc, #16]	(29a518 <_ZN12GSInGameMenuD2Ev+0x14>)
  29a508:	447b      	add	r3, pc
  29a50a:	589a      	ldr	r2, [r3, r2]
  29a50c:	3208      	adds	r2, #8
  29a50e:	6002      	str	r2, [r0, #0]
  29a510:	4770      	bx	lr
  29a512:	46c0      	nop			(mov r8, r8)
  29a514:	003d967c 	.word	0x003d967c
  29a518:	00000a94 	.word	0x00000a94
