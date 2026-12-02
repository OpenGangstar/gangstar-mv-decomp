/* _ZN10GSMainMenuC2Ev
 * GSMainMenu::GSMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61882
 * Address: 0x0029b3b9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: GSMainMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61882
 * Status: analysis listing
 */

0029b3b8 <_ZN10GSMainMenuC2Ev>:
  29b3b8:	4b05      	ldr	r3, [pc, #20]	(29b3d0 <_ZN10GSMainMenuC2Ev+0x18>)
  29b3ba:	4a06      	ldr	r2, [pc, #24]	(29b3d4 <_ZN10GSMainMenuC2Ev+0x1c>)
  29b3bc:	447b      	add	r3, pc
  29b3be:	589a      	ldr	r2, [r3, r2]
  29b3c0:	2300      	movs	r3, #0
  29b3c2:	6043      	str	r3, [r0, #4]
  29b3c4:	3208      	adds	r2, #8
  29b3c6:	6002      	str	r2, [r0, #0]
  29b3c8:	6083      	str	r3, [r0, #8]
  29b3ca:	60c3      	str	r3, [r0, #12]
  29b3cc:	6103      	str	r3, [r0, #16]
  29b3ce:	4770      	bx	lr
  29b3d0:	003d87c8 	.word	0x003d87c8
  29b3d4:	00003460 	.word	0x00003460
