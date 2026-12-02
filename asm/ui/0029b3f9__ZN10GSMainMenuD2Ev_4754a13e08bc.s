/* _ZN10GSMainMenuD2Ev
 * GSMainMenu::~GSMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71678
 * Address: 0x0029b3f9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: GSMainMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71678
 * Status: analysis listing
 */

0029b3f8 <_ZN10GSMainMenuD2Ev>:
  29b3f8:	4b03      	ldr	r3, [pc, #12]	(29b408 <_ZN10GSMainMenuD2Ev+0x10>)
  29b3fa:	4a04      	ldr	r2, [pc, #16]	(29b40c <_ZN10GSMainMenuD2Ev+0x14>)
  29b3fc:	447b      	add	r3, pc
  29b3fe:	589a      	ldr	r2, [r3, r2]
  29b400:	3208      	adds	r2, #8
  29b402:	6002      	str	r2, [r0, #0]
  29b404:	4770      	bx	lr
  29b406:	46c0      	nop			(mov r8, r8)
  29b408:	003d8788 	.word	0x003d8788
  29b40c:	00000a94 	.word	0x00000a94
