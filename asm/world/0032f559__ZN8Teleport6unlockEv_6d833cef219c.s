/* _ZN8Teleport6unlockEv
 * Teleport::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49419
 * Address: 0x0032f559  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49419
 * Status: analysis listing
 */

0032f558 <_ZN8Teleport6unlockEv>:
  32f558:	b5f0      	push	{r4, r5, r6, r7, lr}
  32f55a:	4657      	mov	r7, sl
  32f55c:	4646      	mov	r6, r8
  32f55e:	b4c0      	push	{r6, r7}
  32f560:	6803      	ldr	r3, [r0, #0]
  32f562:	b085      	sub	sp, #20
  32f564:	ae01      	add	r6, sp, #4
  32f566:	1c04      	adds	r4, r0, #0
  32f568:	1c21      	adds	r1, r4, #0
  32f56a:	6ddb      	ldr	r3, [r3, #92]
  32f56c:	1c30      	adds	r0, r6, #0
  32f56e:	4798      	blx	r3
  32f570:	f021 fc7c 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32f574:	6800      	ldr	r0, [r0, #0]
  32f576:	23a0      	movs	r3, #160
  32f578:	4d2a      	ldr	r5, [pc, #168]	(32f624 <_ZN8Teleport6unlockEv+0xcc>)
  32f57a:	6802      	ldr	r2, [r0, #0]
  32f57c:	447d      	add	r5, pc
  32f57e:	58d3      	ldr	r3, [r2, r3]
  32f580:	4798      	blx	r3
  32f582:	1c07      	adds	r7, r0, #0
  32f584:	6839      	ldr	r1, [r7, #0]
  32f586:	9801      	ldr	r0, [sp, #4]
  32f588:	f74f e98c 	blx	27e8a4 <_stack+0x1fe8a4>
  32f58c:	6879      	ldr	r1, [r7, #4]
  32f58e:	4680      	mov	r8, r0
  32f590:	6870      	ldr	r0, [r6, #4]
  32f592:	f74f e988 	blx	27e8a4 <_stack+0x1fe8a4>
  32f596:	68b9      	ldr	r1, [r7, #8]
  32f598:	4682      	mov	sl, r0
  32f59a:	68b0      	ldr	r0, [r6, #8]
  32f59c:	f74f e982 	blx	27e8a4 <_stack+0x1fe8a4>
  32f5a0:	4641      	mov	r1, r8
  32f5a2:	1c06      	adds	r6, r0, #0
  32f5a4:	4640      	mov	r0, r8
  32f5a6:	f74f edf2 	blx	27f18c <_stack+0x1ff18c>
  32f5aa:	4651      	mov	r1, sl
  32f5ac:	1c07      	adds	r7, r0, #0
  32f5ae:	4650      	mov	r0, sl
  32f5b0:	f74f edec 	blx	27f18c <_stack+0x1ff18c>
  32f5b4:	1c01      	adds	r1, r0, #0
  32f5b6:	1c38      	adds	r0, r7, #0
  32f5b8:	f74f ed10 	blx	27efdc <_stack+0x1fefdc>
  32f5bc:	1c31      	adds	r1, r6, #0
  32f5be:	1c07      	adds	r7, r0, #0
  32f5c0:	1c30      	adds	r0, r6, #0
  32f5c2:	f74f ede4 	blx	27f18c <_stack+0x1ff18c>
  32f5c6:	1c01      	adds	r1, r0, #0
  32f5c8:	1c38      	adds	r0, r7, #0
  32f5ca:	f74f ed08 	blx	27efdc <_stack+0x1fefdc>
  32f5ce:	4916      	ldr	r1, [pc, #88]	(32f628 <_ZN8Teleport6unlockEv+0xd0>)
  32f5d0:	f74f e932 	blx	27e838 <_stack+0x1fe838>
  32f5d4:	2800      	cmp	r0, #0
  32f5d6:	d01f      	beq.n	32f618 <_ZN8Teleport6unlockEv+0xc0>
  32f5d8:	88a2      	ldrh	r2, [r4, #4]
  32f5da:	2301      	movs	r3, #1
  32f5dc:	1c21      	adds	r1, r4, #0
  32f5de:	4313      	orrs	r3, r2
  32f5e0:	80a3      	strh	r3, [r4, #4]
  32f5e2:	4b12      	ldr	r3, [pc, #72]	(32f62c <_ZN8Teleport6unlockEv+0xd4>)
  32f5e4:	58ee      	ldr	r6, [r5, r3]
  32f5e6:	6830      	ldr	r0, [r6, #0]
  32f5e8:	6803      	ldr	r3, [r0, #0]
  32f5ea:	689b      	ldr	r3, [r3, #8]
  32f5ec:	4798      	blx	r3
  32f5ee:	6830      	ldr	r0, [r6, #0]
  32f5f0:	1c21      	adds	r1, r4, #0
  32f5f2:	2201      	movs	r2, #1
  32f5f4:	f76e fa4c 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  32f5f8:	4b0d      	ldr	r3, [pc, #52]	(32f630 <_ZN8Teleport6unlockEv+0xd8>)
  32f5fa:	58eb      	ldr	r3, [r5, r3]
  32f5fc:	681a      	ldr	r2, [r3, #0]
  32f5fe:	239c      	movs	r3, #156
  32f600:	58d0      	ldr	r0, [r2, r3]
  32f602:	2800      	cmp	r0, #0
  32f604:	d003      	beq.n	32f60e <_ZN8Teleport6unlockEv+0xb6>
  32f606:	1c21      	adds	r1, r4, #0
  32f608:	2200      	movs	r2, #0
  32f60a:	f78c fb5b 	bl	2bbcc4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  32f60e:	b005      	add	sp, #20
  32f610:	bc0c      	pop	{r2, r3}
  32f612:	4690      	mov	r8, r2
  32f614:	469a      	mov	sl, r3
  32f616:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32f618:	6822      	ldr	r2, [r4, #0]
  32f61a:	23a8      	movs	r3, #168
  32f61c:	1c20      	adds	r0, r4, #0
  32f61e:	58d3      	ldr	r3, [r2, r3]
  32f620:	4798      	blx	r3
  32f622:	e7e9      	b.n	32f5f8 <_ZN8Teleport6unlockEv+0xa0>
  32f624:	00344608 	.word	0x00344608
  32f628:	4cbebc20 	.word	0x4cbebc20
  32f62c:	000021ac 	.word	0x000021ac
  32f630:	000034a4 	.word	0x000034a4
