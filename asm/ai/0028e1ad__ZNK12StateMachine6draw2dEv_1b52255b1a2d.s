/* _ZNK12StateMachine6draw2dEv
 * StateMachine::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51942
 * Address: 0x0028e1ad  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51942
 * Status: analysis listing
 */

0028e1ac <_ZNK12StateMachine6draw2dEv>:
  28e1ac:	b570      	push	{r4, r5, r6, lr}
  28e1ae:	6903      	ldr	r3, [r0, #16]
  28e1b0:	68c2      	ldr	r2, [r0, #12]
  28e1b2:	1c04      	adds	r4, r0, #0
  28e1b4:	1a9a      	subs	r2, r3, r2
  28e1b6:	1092      	asrs	r2, r2, #2
  28e1b8:	2a00      	cmp	r2, #0
  28e1ba:	d00a      	beq.n	28e1d2 <_ZNK12StateMachine6draw2dEv+0x26>
  28e1bc:	2524      	movs	r5, #36
  28e1be:	2201      	movs	r2, #1
  28e1c0:	5542      	strb	r2, [r0, r5]
  28e1c2:	3b04      	subs	r3, #4
  28e1c4:	6818      	ldr	r0, [r3, #0]
  28e1c6:	1c21      	adds	r1, r4, #0
  28e1c8:	6803      	ldr	r3, [r0, #0]
  28e1ca:	6a1b      	ldr	r3, [r3, #32]
  28e1cc:	4798      	blx	r3
  28e1ce:	2300      	movs	r3, #0
  28e1d0:	5563      	strb	r3, [r4, r5]
  28e1d2:	bd70      	pop	{r4, r5, r6, pc}
