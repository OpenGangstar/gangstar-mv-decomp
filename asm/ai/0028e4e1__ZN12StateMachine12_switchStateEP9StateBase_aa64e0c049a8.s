/* _ZN12StateMachine12_switchStateEP9StateBase
 * StateMachine::_switchState(StateBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68546
 * Address: 0x0028e4e1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68546
 * Status: analysis listing
 */

0028e4e0 <_ZN12StateMachine12_switchStateEP9StateBase>:
  28e4e0:	b570      	push	{r4, r5, r6, lr}
  28e4e2:	6903      	ldr	r3, [r0, #16]
  28e4e4:	68c2      	ldr	r2, [r0, #12]
  28e4e6:	1c04      	adds	r4, r0, #0
  28e4e8:	1c0d      	adds	r5, r1, #0
  28e4ea:	1a9a      	subs	r2, r3, r2
  28e4ec:	1092      	asrs	r2, r2, #2
  28e4ee:	2a00      	cmp	r2, #0
  28e4f0:	d015      	beq.n	28e51e <_ZN12StateMachine12_switchStateEP9StateBase+0x3e>
  28e4f2:	3b04      	subs	r3, #4
  28e4f4:	6818      	ldr	r0, [r3, #0]
  28e4f6:	1c21      	adds	r1, r4, #0
  28e4f8:	6803      	ldr	r3, [r0, #0]
  28e4fa:	68db      	ldr	r3, [r3, #12]
  28e4fc:	4798      	blx	r3
  28e4fe:	6923      	ldr	r3, [r4, #16]
  28e500:	3b04      	subs	r3, #4
  28e502:	6818      	ldr	r0, [r3, #0]
  28e504:	2800      	cmp	r0, #0
  28e506:	d004      	beq.n	28e512 <_ZN12StateMachine12_switchStateEP9StateBase+0x32>
  28e508:	6803      	ldr	r3, [r0, #0]
  28e50a:	685b      	ldr	r3, [r3, #4]
  28e50c:	4798      	blx	r3
  28e50e:	6923      	ldr	r3, [r4, #16]
  28e510:	3b04      	subs	r3, #4
  28e512:	68e2      	ldr	r2, [r4, #12]
  28e514:	6123      	str	r3, [r4, #16]
  28e516:	1a9a      	subs	r2, r3, r2
  28e518:	1092      	asrs	r2, r2, #2
  28e51a:	2a00      	cmp	r2, #0
  28e51c:	d1e9      	bne.n	28e4f2 <_ZN12StateMachine12_switchStateEP9StateBase+0x12>
  28e51e:	1c29      	adds	r1, r5, #0
  28e520:	1c20      	adds	r0, r4, #0
  28e522:	f7ff ff95 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  28e526:	bd70      	pop	{r4, r5, r6, pc}
