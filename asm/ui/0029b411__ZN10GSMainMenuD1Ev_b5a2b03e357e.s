/* _ZN10GSMainMenuD1Ev
 * GSMainMenu::~GSMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47425
 * Address: 0x0029b411  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: GSMainMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47425
 * Status: analysis listing
 */

0029b410 <_ZN10GSMainMenuD1Ev>:
  29b410:	4b03      	ldr	r3, [pc, #12]	(29b420 <_ZN10GSMainMenuD1Ev+0x10>)
  29b412:	4a04      	ldr	r2, [pc, #16]	(29b424 <_ZN10GSMainMenuD1Ev+0x14>)
  29b414:	447b      	add	r3, pc
  29b416:	589a      	ldr	r2, [r3, r2]
  29b418:	3208      	adds	r2, #8
  29b41a:	6002      	str	r2, [r0, #0]
  29b41c:	4770      	bx	lr
  29b41e:	46c0      	nop			(mov r8, r8)
  29b420:	003d8770 	.word	0x003d8770
  29b424:	00000a94 	.word	0x00000a94
