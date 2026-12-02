/* _ZN12GSInGameMenuC1Ev
 * GSInGameMenu::GSInGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60443
 * Address: 0x0029a4e5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60443
 * Status: analysis listing
 */

0029a4e4 <_ZN12GSInGameMenuC1Ev>:
  29a4e4:	4b05      	ldr	r3, [pc, #20]	(29a4fc <_ZN12GSInGameMenuC1Ev+0x18>)
  29a4e6:	4a06      	ldr	r2, [pc, #24]	(29a500 <_ZN12GSInGameMenuC1Ev+0x1c>)
  29a4e8:	447b      	add	r3, pc
  29a4ea:	589a      	ldr	r2, [r3, r2]
  29a4ec:	2300      	movs	r3, #0
  29a4ee:	6043      	str	r3, [r0, #4]
  29a4f0:	3208      	adds	r2, #8
  29a4f2:	6002      	str	r2, [r0, #0]
  29a4f4:	6083      	str	r3, [r0, #8]
  29a4f6:	60c3      	str	r3, [r0, #12]
  29a4f8:	6103      	str	r3, [r0, #16]
  29a4fa:	4770      	bx	lr
  29a4fc:	003d969c 	.word	0x003d969c
  29a500:	000030f4 	.word	0x000030f4
