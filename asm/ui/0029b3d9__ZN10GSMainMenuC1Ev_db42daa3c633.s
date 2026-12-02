/* _ZN10GSMainMenuC1Ev
 * GSMainMenu::GSMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59839
 * Address: 0x0029b3d9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: GSMainMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59839
 * Status: analysis listing
 */

0029b3d8 <_ZN10GSMainMenuC1Ev>:
  29b3d8:	4b05      	ldr	r3, [pc, #20]	(29b3f0 <_ZN10GSMainMenuC1Ev+0x18>)
  29b3da:	4a06      	ldr	r2, [pc, #24]	(29b3f4 <_ZN10GSMainMenuC1Ev+0x1c>)
  29b3dc:	447b      	add	r3, pc
  29b3de:	589a      	ldr	r2, [r3, r2]
  29b3e0:	2300      	movs	r3, #0
  29b3e2:	6043      	str	r3, [r0, #4]
  29b3e4:	3208      	adds	r2, #8
  29b3e6:	6002      	str	r2, [r0, #0]
  29b3e8:	6083      	str	r3, [r0, #8]
  29b3ea:	60c3      	str	r3, [r0, #12]
  29b3ec:	6103      	str	r3, [r0, #16]
  29b3ee:	4770      	bx	lr
  29b3f0:	003d87a8 	.word	0x003d87a8
  29b3f4:	00003460 	.word	0x00003460
