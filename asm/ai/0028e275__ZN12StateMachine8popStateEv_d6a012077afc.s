/* _ZN12StateMachine8popStateEv
 * StateMachine::popState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50395
 * Address: 0x0028e275  Size: 0x66
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50395
 * Status: analysis listing
 */

0028e274 <_ZN12StateMachine8popStateEv>:
  28e274:	b570      	push	{r4, r5, r6, lr}
  28e276:	6903      	ldr	r3, [r0, #16]
  28e278:	68c2      	ldr	r2, [r0, #12]
  28e27a:	1c04      	adds	r4, r0, #0
  28e27c:	1a9a      	subs	r2, r3, r2
  28e27e:	1092      	asrs	r2, r2, #2
  28e280:	2a00      	cmp	r2, #0
  28e282:	d100      	bne.n	28e286 <_ZN12StateMachine8popStateEv+0x12>
  28e284:	bd70      	pop	{r4, r5, r6, pc}
  28e286:	3b04      	subs	r3, #4
  28e288:	6818      	ldr	r0, [r3, #0]
  28e28a:	2105      	movs	r1, #5
  28e28c:	6803      	ldr	r3, [r0, #0]
  28e28e:	6adb      	ldr	r3, [r3, #44]
  28e290:	4798      	blx	r3
  28e292:	6923      	ldr	r3, [r4, #16]
  28e294:	1c05      	adds	r5, r0, #0
  28e296:	1c21      	adds	r1, r4, #0
  28e298:	3b04      	subs	r3, #4
  28e29a:	6818      	ldr	r0, [r3, #0]
  28e29c:	6803      	ldr	r3, [r0, #0]
  28e29e:	68db      	ldr	r3, [r3, #12]
  28e2a0:	4798      	blx	r3
  28e2a2:	6923      	ldr	r3, [r4, #16]
  28e2a4:	3b04      	subs	r3, #4
  28e2a6:	6818      	ldr	r0, [r3, #0]
  28e2a8:	2800      	cmp	r0, #0
  28e2aa:	d004      	beq.n	28e2b6 <_ZN12StateMachine8popStateEv+0x42>
  28e2ac:	6803      	ldr	r3, [r0, #0]
  28e2ae:	685b      	ldr	r3, [r3, #4]
  28e2b0:	4798      	blx	r3
  28e2b2:	6923      	ldr	r3, [r4, #16]
  28e2b4:	3b04      	subs	r3, #4
  28e2b6:	68e2      	ldr	r2, [r4, #12]
  28e2b8:	6123      	str	r3, [r4, #16]
  28e2ba:	1a9a      	subs	r2, r3, r2
  28e2bc:	1092      	asrs	r2, r2, #2
  28e2be:	2a00      	cmp	r2, #0
  28e2c0:	d104      	bne.n	28e2cc <_ZN12StateMachine8popStateEv+0x58>
  28e2c2:	2d00      	cmp	r5, #0
  28e2c4:	d0de      	beq.n	28e284 <_ZN12StateMachine8popStateEv+0x10>
  28e2c6:	f7f8 ffdb 	bl	287280 <_Z24ResumeStateFromInterruptv>
  28e2ca:	e7db      	b.n	28e284 <_ZN12StateMachine8popStateEv+0x10>
  28e2cc:	3b04      	subs	r3, #4
  28e2ce:	6818      	ldr	r0, [r3, #0]
  28e2d0:	1c21      	adds	r1, r4, #0
  28e2d2:	6803      	ldr	r3, [r0, #0]
  28e2d4:	695b      	ldr	r3, [r3, #20]
  28e2d6:	4798      	blx	r3
  28e2d8:	e7f3      	b.n	28e2c2 <_ZN12StateMachine8popStateEv+0x4e>
