/* _ZN11CHudManager10hideSprintEb
 * CHudManager::hideSprint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55358
 * Address: 0x002b66b9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55358
 * Status: analysis listing
 */

002b66b8 <_ZN11CHudManager10hideSprintEb>:
  2b66b8:	b570      	push	{r4, r5, r6, lr}
  2b66ba:	1c04      	adds	r4, r0, #0
  2b66bc:	6840      	ldr	r0, [r0, #4]
  2b66be:	1c0d      	adds	r5, r1, #0
  2b66c0:	6803      	ldr	r3, [r0, #0]
  2b66c2:	68db      	ldr	r3, [r3, #12]
  2b66c4:	4798      	blx	r3
  2b66c6:	2800      	cmp	r0, #0
  2b66c8:	d100      	bne.n	2b66cc <_ZN11CHudManager10hideSprintEb+0x14>
  2b66ca:	bd70      	pop	{r4, r5, r6, pc}
  2b66cc:	6860      	ldr	r0, [r4, #4]
  2b66ce:	2100      	movs	r1, #0
  2b66d0:	f001 fc32 	bl	2b7f38 <_ZN11CWalkingHud10showSprintEb>
  2b66d4:	2d00      	cmp	r5, #0
  2b66d6:	d0f8      	beq.n	2b66ca <_ZN11CHudManager10hideSprintEb+0x12>
  2b66d8:	f7cb fe96 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b66dc:	4b04      	ldr	r3, [pc, #16]	(2b66f0 <_ZN11CHudManager10hideSprintEb+0x38>)
  2b66de:	58c3      	ldr	r3, [r0, r3]
  2b66e0:	6a18      	ldr	r0, [r3, #32]
  2b66e2:	6803      	ldr	r3, [r0, #0]
  2b66e4:	691b      	ldr	r3, [r3, #16]
  2b66e6:	4798      	blx	r3
  2b66e8:	23e4      	movs	r3, #228
  2b66ea:	50e0      	str	r0, [r4, r3]
  2b66ec:	e7ed      	b.n	2b66ca <_ZN11CHudManager10hideSprintEb+0x12>
  2b66ee:	46c0      	nop			(mov r8, r8)
  2b66f0:	000179bc 	.word	0x000179bc
