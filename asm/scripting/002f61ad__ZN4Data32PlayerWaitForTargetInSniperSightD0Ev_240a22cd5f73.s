/* _ZN4Data32PlayerWaitForTargetInSniperSightD0Ev
 * Data::PlayerWaitForTargetInSniperSight::~PlayerWaitForTargetInSniperSight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69458
 * Address: 0x002f61ad  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerWaitForTargetInSniperSight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69458
 * Status: analysis listing
 */

002f61ac <_ZN4Data32PlayerWaitForTargetInSniperSightD0Ev>:
  2f61ac:	b510      	push	{r4, lr}
  2f61ae:	4b08      	ldr	r3, [pc, #32]	(2f61d0 <_ZN4Data32PlayerWaitForTargetInSniperSightD0Ev+0x24>)
  2f61b0:	4a08      	ldr	r2, [pc, #32]	(2f61d4 <_ZN4Data32PlayerWaitForTargetInSniperSightD0Ev+0x28>)
  2f61b2:	1c04      	adds	r4, r0, #0
  2f61b4:	447b      	add	r3, pc
  2f61b6:	589a      	ldr	r2, [r3, r2]
  2f61b8:	3208      	adds	r2, #8
  2f61ba:	6002      	str	r2, [r0, #0]
  2f61bc:	68c0      	ldr	r0, [r0, #12]
  2f61be:	2800      	cmp	r0, #0
  2f61c0:	d001      	beq.n	2f61c6 <_ZN4Data32PlayerWaitForTargetInSniperSightD0Ev+0x1a>
  2f61c2:	f78b f929 	bl	281418 <_ZdaPv>
  2f61c6:	1c20      	adds	r0, r4, #0
  2f61c8:	f78b f92c 	bl	281424 <_ZdlPv>
  2f61cc:	1c20      	adds	r0, r4, #0
  2f61ce:	bd10      	pop	{r4, pc}
  2f61d0:	0037d9d0 	.word	0x0037d9d0
  2f61d4:	0000064c 	.word	0x0000064c
