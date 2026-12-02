/* _ZNK9Character8canBurstEv
 * Character::canBurst() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58196
 * Address: 0x003164e5  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58196
 * Status: analysis listing
 */

003164e4 <_ZNK9Character8canBurstEv>:
  3164e4:	b570      	push	{r4, r5, r6, lr}
  3164e6:	1c04      	adds	r4, r0, #0
  3164e8:	f76b ff8e 	bl	282408 <_ZN11Application11GetInstanceEv>
  3164ec:	4b14      	ldr	r3, [pc, #80]	(316540 <_ZNK9Character8canBurstEv+0x5c>)
  3164ee:	58c3      	ldr	r3, [r0, r3]
  3164f0:	6a18      	ldr	r0, [r3, #32]
  3164f2:	6803      	ldr	r3, [r0, #0]
  3164f4:	691b      	ldr	r3, [r3, #16]
  3164f6:	4798      	blx	r3
  3164f8:	23d2      	movs	r3, #210
  3164fa:	00db      	lsls	r3, r3, #3
  3164fc:	58e3      	ldr	r3, [r4, r3]
  3164fe:	1c05      	adds	r5, r0, #0
  316500:	2b00      	cmp	r3, #0
  316502:	d004      	beq.n	31650e <_ZNK9Character8canBurstEv+0x2a>
  316504:	4a0f      	ldr	r2, [pc, #60]	(316544 <_ZNK9Character8canBurstEv+0x60>)
  316506:	58a2      	ldr	r2, [r4, r2]
  316508:	189b      	adds	r3, r3, r2
  31650a:	4298      	cmp	r0, r3
  31650c:	d201      	bcs.n	316512 <_ZNK9Character8canBurstEv+0x2e>
  31650e:	2001      	movs	r0, #1
  316510:	bd70      	pop	{r4, r5, r6, pc}
  316512:	1c20      	adds	r0, r4, #0
  316514:	f778 f91c 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  316518:	2201      	movs	r2, #1
  31651a:	2800      	cmp	r0, #0
  31651c:	d000      	beq.n	316520 <_ZNK9Character8canBurstEv+0x3c>
  31651e:	2205      	movs	r2, #5
  316520:	4908      	ldr	r1, [pc, #32]	(316544 <_ZNK9Character8canBurstEv+0x60>)
  316522:	23d2      	movs	r3, #210
  316524:	00db      	lsls	r3, r3, #3
  316526:	58e3      	ldr	r3, [r4, r3]
  316528:	5860      	ldr	r0, [r4, r1]
  31652a:	18c0      	adds	r0, r0, r3
  31652c:	23d8      	movs	r3, #216
  31652e:	00db      	lsls	r3, r3, #3
  316530:	58e3      	ldr	r3, [r4, r3]
  316532:	435a      	muls	r2, r3
  316534:	1882      	adds	r2, r0, r2
  316536:	42aa      	cmp	r2, r5
  316538:	41ad      	sbcs	r5, r5
  31653a:	4268      	negs	r0, r5
  31653c:	e7e8      	b.n	316510 <_ZNK9Character8canBurstEv+0x2c>
  31653e:	46c0      	nop			(mov r8, r8)
  316540:	000179bc 	.word	0x000179bc
  316544:	000006bc 	.word	0x000006bc
