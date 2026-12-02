/* _ZN12GSInGameMenuC2Ev
 * GSInGameMenu::GSInGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68934
 * Address: 0x0029a4c5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68934
 * Status: analysis listing
 */

0029a4c4 <_ZN12GSInGameMenuC2Ev>:
  29a4c4:	4b05      	ldr	r3, [pc, #20]	(29a4dc <_ZN12GSInGameMenuC2Ev+0x18>)
  29a4c6:	4a06      	ldr	r2, [pc, #24]	(29a4e0 <_ZN12GSInGameMenuC2Ev+0x1c>)
  29a4c8:	447b      	add	r3, pc
  29a4ca:	589a      	ldr	r2, [r3, r2]
  29a4cc:	2300      	movs	r3, #0
  29a4ce:	6043      	str	r3, [r0, #4]
  29a4d0:	3208      	adds	r2, #8
  29a4d2:	6002      	str	r2, [r0, #0]
  29a4d4:	6083      	str	r3, [r0, #8]
  29a4d6:	60c3      	str	r3, [r0, #12]
  29a4d8:	6103      	str	r3, [r0, #16]
  29a4da:	4770      	bx	lr
  29a4dc:	003d96bc 	.word	0x003d96bc
  29a4e0:	000030f4 	.word	0x000030f4
