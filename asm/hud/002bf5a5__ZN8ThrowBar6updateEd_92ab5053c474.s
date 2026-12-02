/* _ZN8ThrowBar6updateEd
 * ThrowBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48928
 * Address: 0x002bf5a5  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: ThrowBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48928
 * Status: analysis listing
 */

002bf5a4 <_ZN8ThrowBar6updateEd>:
  2bf5a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bf5a6:	4647      	mov	r7, r8
  2bf5a8:	b480      	push	{r7}
  2bf5aa:	4929      	ldr	r1, [pc, #164]	(2bf650 <_ZN8ThrowBar6updateEd+0xac>)
  2bf5ac:	1c1f      	adds	r7, r3, #0
  2bf5ae:	4b29      	ldr	r3, [pc, #164]	(2bf654 <_ZN8ThrowBar6updateEd+0xb0>)
  2bf5b0:	4479      	add	r1, pc
  2bf5b2:	1c05      	adds	r5, r0, #0
  2bf5b4:	58cb      	ldr	r3, [r1, r3]
  2bf5b6:	1c16      	adds	r6, r2, #0
  2bf5b8:	681c      	ldr	r4, [r3, #0]
  2bf5ba:	2c00      	cmp	r4, #0
  2bf5bc:	d00d      	beq.n	2bf5da <_ZN8ThrowBar6updateEd+0x36>
  2bf5be:	6823      	ldr	r3, [r4, #0]
  2bf5c0:	1c20      	adds	r0, r4, #0
  2bf5c2:	6c9b      	ldr	r3, [r3, #72]
  2bf5c4:	4798      	blx	r3
  2bf5c6:	2800      	cmp	r0, #0
  2bf5c8:	d007      	beq.n	2bf5da <_ZN8ThrowBar6updateEd+0x36>
  2bf5ca:	6823      	ldr	r3, [r4, #0]
  2bf5cc:	1c20      	adds	r0, r4, #0
  2bf5ce:	6c9b      	ldr	r3, [r3, #72]
  2bf5d0:	4798      	blx	r3
  2bf5d2:	f006 f815 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  2bf5d6:	2800      	cmp	r0, #0
  2bf5d8:	d106      	bne.n	2bf5e8 <_ZN8ThrowBar6updateEd+0x44>
  2bf5da:	68eb      	ldr	r3, [r5, #12]
  2bf5dc:	2201      	movs	r2, #1
  2bf5de:	4393      	bics	r3, r2
  2bf5e0:	60eb      	str	r3, [r5, #12]
  2bf5e2:	bc04      	pop	{r2}
  2bf5e4:	4690      	mov	r8, r2
  2bf5e6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bf5e8:	f7c2 ff0e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bf5ec:	4b1a      	ldr	r3, [pc, #104]	(2bf658 <_ZN8ThrowBar6updateEd+0xb4>)
  2bf5ee:	58c3      	ldr	r3, [r0, r3]
  2bf5f0:	6a18      	ldr	r0, [r3, #32]
  2bf5f2:	6803      	ldr	r3, [r0, #0]
  2bf5f4:	691b      	ldr	r3, [r3, #16]
  2bf5f6:	4798      	blx	r3
  2bf5f8:	4680      	mov	r8, r0
  2bf5fa:	f7c2 ff05 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bf5fe:	4b17      	ldr	r3, [pc, #92]	(2bf65c <_ZN8ThrowBar6updateEd+0xb8>)
  2bf600:	58c0      	ldr	r0, [r0, r3]
  2bf602:	f001 fdff 	bl	2c1204 <_ZN15CControlManager13getThrowTimerEv>
  2bf606:	4643      	mov	r3, r8
  2bf608:	1a1b      	subs	r3, r3, r0
  2bf60a:	4698      	mov	r8, r3
  2bf60c:	6823      	ldr	r3, [r4, #0]
  2bf60e:	1c20      	adds	r0, r4, #0
  2bf610:	6c9b      	ldr	r3, [r3, #72]
  2bf612:	4798      	blx	r3
  2bf614:	f005 ff90 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2bf618:	1c01      	adds	r1, r0, #0
  2bf61a:	4580      	cmp	r8, r0
  2bf61c:	d80d      	bhi.n	2bf63a <_ZN8ThrowBar6updateEd+0x96>
  2bf61e:	4643      	mov	r3, r8
  2bf620:	2b00      	cmp	r3, #0
  2bf622:	d00a      	beq.n	2bf63a <_ZN8ThrowBar6updateEd+0x96>
  2bf624:	68ea      	ldr	r2, [r5, #12]
  2bf626:	6dec      	ldr	r4, [r5, #92]
  2bf628:	2301      	movs	r3, #1
  2bf62a:	4313      	orrs	r3, r2
  2bf62c:	4640      	mov	r0, r8
  2bf62e:	4360      	muls	r0, r4
  2bf630:	60eb      	str	r3, [r5, #12]
  2bf632:	f7bf ed16 	blx	27f060 <_stack+0x1ff060>
  2bf636:	1a24      	subs	r4, r4, r0
  2bf638:	666c      	str	r4, [r5, #100]
  2bf63a:	6d6b      	ldr	r3, [r5, #84]
  2bf63c:	2b00      	cmp	r3, #0
  2bf63e:	d101      	bne.n	2bf644 <_ZN8ThrowBar6updateEd+0xa0>
  2bf640:	6deb      	ldr	r3, [r5, #92]
  2bf642:	666b      	str	r3, [r5, #100]
  2bf644:	1c28      	adds	r0, r5, #0
  2bf646:	1c32      	adds	r2, r6, #0
  2bf648:	1c3b      	adds	r3, r7, #0
  2bf64a:	f7fa fcb5 	bl	2b9fb8 <_ZN5Gauge6updateEd>
  2bf64e:	e7c8      	b.n	2bf5e2 <_ZN8ThrowBar6updateEd+0x3e>
  2bf650:	003b45d4 	.word	0x003b45d4
  2bf654:	00002844 	.word	0x00002844
  2bf658:	000179bc 	.word	0x000179bc
  2bf65c:	000179e4 	.word	0x000179e4
