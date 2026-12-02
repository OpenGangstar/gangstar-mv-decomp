/* _ZN12StateMachine10_pushStateEP9StateBase
 * StateMachine::_pushState(StateBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58923
 * Address: 0x0028e451  Size: 0x8e
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58923
 * Status: analysis listing
 */

0028e450 <_ZN12StateMachine10_pushStateEP9StateBase>:
  28e450:	b5f0      	push	{r4, r5, r6, r7, lr}
  28e452:	4647      	mov	r7, r8
  28e454:	b480      	push	{r7}
  28e456:	6905      	ldr	r5, [r0, #16]
  28e458:	68c3      	ldr	r3, [r0, #12]
  28e45a:	1c04      	adds	r4, r0, #0
  28e45c:	1c0e      	adds	r6, r1, #0
  28e45e:	1aeb      	subs	r3, r5, r3
  28e460:	109b      	asrs	r3, r3, #2
  28e462:	2b00      	cmp	r3, #0
  28e464:	d10f      	bne.n	28e486 <_ZN12StateMachine10_pushStateEP9StateBase+0x36>
  28e466:	6963      	ldr	r3, [r4, #20]
  28e468:	42ab      	cmp	r3, r5
  28e46a:	d016      	beq.n	28e49a <_ZN12StateMachine10_pushStateEP9StateBase+0x4a>
  28e46c:	602e      	str	r6, [r5, #0]
  28e46e:	6925      	ldr	r5, [r4, #16]
  28e470:	3504      	adds	r5, #4
  28e472:	6125      	str	r5, [r4, #16]
  28e474:	3d04      	subs	r5, #4
  28e476:	6828      	ldr	r0, [r5, #0]
  28e478:	1c21      	adds	r1, r4, #0
  28e47a:	6803      	ldr	r3, [r0, #0]
  28e47c:	689b      	ldr	r3, [r3, #8]
  28e47e:	4798      	blx	r3
  28e480:	bc04      	pop	{r2}
  28e482:	4690      	mov	r8, r2
  28e484:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28e486:	3d04      	subs	r5, #4
  28e488:	6828      	ldr	r0, [r5, #0]
  28e48a:	1c21      	adds	r1, r4, #0
  28e48c:	6803      	ldr	r3, [r0, #0]
  28e48e:	691b      	ldr	r3, [r3, #16]
  28e490:	4798      	blx	r3
  28e492:	6925      	ldr	r5, [r4, #16]
  28e494:	6963      	ldr	r3, [r4, #20]
  28e496:	42ab      	cmp	r3, r5
  28e498:	d1e8      	bne.n	28e46c <_ZN12StateMachine10_pushStateEP9StateBase+0x1c>
  28e49a:	68e3      	ldr	r3, [r4, #12]
  28e49c:	2201      	movs	r2, #1
  28e49e:	1aeb      	subs	r3, r5, r3
  28e4a0:	109b      	asrs	r3, r3, #2
  28e4a2:	2b00      	cmp	r3, #0
  28e4a4:	d000      	beq.n	28e4a8 <_ZN12StateMachine10_pushStateEP9StateBase+0x58>
  28e4a6:	1c1a      	adds	r2, r3, #0
  28e4a8:	18d3      	adds	r3, r2, r3
  28e4aa:	009b      	lsls	r3, r3, #2
  28e4ac:	1c18      	adds	r0, r3, #0
  28e4ae:	4698      	mov	r8, r3
  28e4b0:	f7f3 f8fa 	bl	2816a8 <_Z11CustomAllocj>
  28e4b4:	68e1      	ldr	r1, [r4, #12]
  28e4b6:	1c07      	adds	r7, r0, #0
  28e4b8:	1a6d      	subs	r5, r5, r1
  28e4ba:	2d00      	cmp	r5, #0
  28e4bc:	d10a      	bne.n	28e4d4 <_ZN12StateMachine10_pushStateEP9StateBase+0x84>
  28e4be:	1c05      	adds	r5, r0, #0
  28e4c0:	c540      	stmia	r5!, {r6}
  28e4c2:	68e0      	ldr	r0, [r4, #12]
  28e4c4:	2100      	movs	r1, #0
  28e4c6:	f7f2 ff77 	bl	2813b8 <_Z10CustomFreePvi>
  28e4ca:	60e7      	str	r7, [r4, #12]
  28e4cc:	4447      	add	r7, r8
  28e4ce:	6125      	str	r5, [r4, #16]
  28e4d0:	6167      	str	r7, [r4, #20]
  28e4d2:	e7cf      	b.n	28e474 <_ZN12StateMachine10_pushStateEP9StateBase+0x24>
  28e4d4:	1c2a      	adds	r2, r5, #0
  28e4d6:	f7f0 e830 	blx	27e538 <_stack+0x1fe538>
  28e4da:	1940      	adds	r0, r0, r5
  28e4dc:	e7ef      	b.n	28e4be <_ZN12StateMachine10_pushStateEP9StateBase+0x6e>
