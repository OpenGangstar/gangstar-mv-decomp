/* _ZN5Metro14updateSoundPosEv
 * Metro::updateSoundPos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68075
 * Address: 0x003245d5  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68075
 * Status: analysis listing
 */

003245d4 <_ZN5Metro14updateSoundPosEv>:
  3245d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3245d6:	4657      	mov	r7, sl
  3245d8:	4646      	mov	r6, r8
  3245da:	b4c0      	push	{r6, r7}
  3245dc:	6803      	ldr	r3, [r0, #0]
  3245de:	b08d      	sub	sp, #52
  3245e0:	1c05      	adds	r5, r0, #0
  3245e2:	6fdb      	ldr	r3, [r3, #124]
  3245e4:	4798      	blx	r3
  3245e6:	4c46      	ldr	r4, [pc, #280]	(324700 <_ZN5Metro14updateSoundPosEv+0x12c>)
  3245e8:	4b46      	ldr	r3, [pc, #280]	(324704 <_ZN5Metro14updateSoundPosEv+0x130>)
  3245ea:	1c06      	adds	r6, r0, #0
  3245ec:	447c      	add	r4, pc
  3245ee:	58e3      	ldr	r3, [r4, r3]
  3245f0:	795b      	ldrb	r3, [r3, #5]
  3245f2:	2b00      	cmp	r3, #0
  3245f4:	d029      	beq.n	32464a <_ZN5Metro14updateSoundPosEv+0x76>
  3245f6:	2800      	cmp	r0, #0
  3245f8:	d027      	beq.n	32464a <_ZN5Metro14updateSoundPosEv+0x76>
  3245fa:	f760 fccf 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3245fe:	682b      	ldr	r3, [r5, #0]
  324600:	af09      	add	r7, sp, #36
  324602:	1c29      	adds	r1, r5, #0
  324604:	6ddb      	ldr	r3, [r3, #92]
  324606:	4682      	mov	sl, r0
  324608:	1c38      	adds	r0, r7, #0
  32460a:	4798      	blx	r3
  32460c:	6c31      	ldr	r1, [r6, #64]
  32460e:	6c73      	ldr	r3, [r6, #68]
  324610:	1c08      	adds	r0, r1, #0
  324612:	4698      	mov	r8, r3
  324614:	f75a edba 	blx	27f18c <_stack+0x1ff18c>
  324618:	4641      	mov	r1, r8
  32461a:	1c06      	adds	r6, r0, #0
  32461c:	4640      	mov	r0, r8
  32461e:	f75a edb6 	blx	27f18c <_stack+0x1ff18c>
  324622:	1c01      	adds	r1, r0, #0
  324624:	1c30      	adds	r0, r6, #0
  324626:	f75a ecda 	blx	27efdc <_stack+0x1fefdc>
  32462a:	4937      	ldr	r1, [pc, #220]	(324708 <_ZN5Metro14updateSoundPosEv+0x134>)
  32462c:	f75a e904 	blx	27e838 <_stack+0x1fe838>
  324630:	2800      	cmp	r0, #0
  324632:	d10f      	bne.n	324654 <_ZN5Metro14updateSoundPosEv+0x80>
  324634:	6eea      	ldr	r2, [r5, #108]
  324636:	1c53      	adds	r3, r2, #1
  324638:	d007      	beq.n	32464a <_ZN5Metro14updateSoundPosEv+0x76>
  32463a:	4b34      	ldr	r3, [pc, #208]	(32470c <_ZN5Metro14updateSoundPosEv+0x138>)
  32463c:	4650      	mov	r0, sl
  32463e:	217c      	movs	r1, #124
  324640:	f04b f806 	bl	36f650 <_ZN12SoundManager4stopEiif>
  324644:	2301      	movs	r3, #1
  324646:	425b      	negs	r3, r3
  324648:	66eb      	str	r3, [r5, #108]
  32464a:	b00d      	add	sp, #52
  32464c:	bc0c      	pop	{r2, r3}
  32464e:	4690      	mov	r8, r2
  324650:	469a      	mov	sl, r3
  324652:	bdf0      	pop	{r4, r5, r6, r7, pc}
  324654:	4b2e      	ldr	r3, [pc, #184]	(324710 <_ZN5Metro14updateSoundPosEv+0x13c>)
  324656:	58e3      	ldr	r3, [r4, r3]
  324658:	ac06      	add	r4, sp, #24
  32465a:	1c20      	adds	r0, r4, #0
  32465c:	681b      	ldr	r3, [r3, #0]
  32465e:	1d19      	adds	r1, r3, #4
  324660:	685b      	ldr	r3, [r3, #4]
  324662:	6ddb      	ldr	r3, [r3, #92]
  324664:	4798      	blx	r3
  324666:	9909      	ldr	r1, [sp, #36]
  324668:	9806      	ldr	r0, [sp, #24]
  32466a:	f75a e91c 	blx	27e8a4 <_stack+0x1fe8a4>
  32466e:	6879      	ldr	r1, [r7, #4]
  324670:	1c06      	adds	r6, r0, #0
  324672:	6860      	ldr	r0, [r4, #4]
  324674:	f75a e916 	blx	27e8a4 <_stack+0x1fe8a4>
  324678:	68b9      	ldr	r1, [r7, #8]
  32467a:	4680      	mov	r8, r0
  32467c:	68a0      	ldr	r0, [r4, #8]
  32467e:	f75a e912 	blx	27e8a4 <_stack+0x1fe8a4>
  324682:	1c31      	adds	r1, r6, #0
  324684:	1c04      	adds	r4, r0, #0
  324686:	1c30      	adds	r0, r6, #0
  324688:	f75a ed80 	blx	27f18c <_stack+0x1ff18c>
  32468c:	4641      	mov	r1, r8
  32468e:	1c06      	adds	r6, r0, #0
  324690:	4640      	mov	r0, r8
  324692:	f75a ed7c 	blx	27f18c <_stack+0x1ff18c>
  324696:	1c01      	adds	r1, r0, #0
  324698:	1c30      	adds	r0, r6, #0
  32469a:	f75a eca0 	blx	27efdc <_stack+0x1fefdc>
  32469e:	1c21      	adds	r1, r4, #0
  3246a0:	1c06      	adds	r6, r0, #0
  3246a2:	1c20      	adds	r0, r4, #0
  3246a4:	f75a ed72 	blx	27f18c <_stack+0x1ff18c>
  3246a8:	1c01      	adds	r1, r0, #0
  3246aa:	1c30      	adds	r0, r6, #0
  3246ac:	f75a ec96 	blx	27efdc <_stack+0x1fefdc>
  3246b0:	4918      	ldr	r1, [pc, #96]	(324714 <_ZN5Metro14updateSoundPosEv+0x140>)
  3246b2:	f75a ea96 	blx	27ebe0 <_stack+0x1febe0>
  3246b6:	2800      	cmp	r0, #0
  3246b8:	d0bc      	beq.n	324634 <_ZN5Metro14updateSoundPosEv+0x60>
  3246ba:	6eea      	ldr	r2, [r5, #108]
  3246bc:	1c53      	adds	r3, r2, #1
  3246be:	d118      	bne.n	3246f2 <_ZN5Metro14updateSoundPosEv+0x11e>
  3246c0:	249f      	movs	r4, #159
  3246c2:	2101      	movs	r1, #1
  3246c4:	00a4      	lsls	r4, r4, #2
  3246c6:	4653      	mov	r3, sl
  3246c8:	5519      	strb	r1, [r3, r4]
  3246ca:	22fe      	movs	r2, #254
  3246cc:	23fa      	movs	r3, #250
  3246ce:	0592      	lsls	r2, r2, #22
  3246d0:	009b      	lsls	r3, r3, #2
  3246d2:	9200      	str	r2, [sp, #0]
  3246d4:	9301      	str	r3, [sp, #4]
  3246d6:	9102      	str	r1, [sp, #8]
  3246d8:	9203      	str	r2, [sp, #12]
  3246da:	2600      	movs	r6, #0
  3246dc:	2301      	movs	r3, #1
  3246de:	4650      	mov	r0, sl
  3246e0:	217c      	movs	r1, #124
  3246e2:	1c3a      	adds	r2, r7, #0
  3246e4:	9604      	str	r6, [sp, #16]
  3246e6:	f04b ff37 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  3246ea:	4653      	mov	r3, sl
  3246ec:	551e      	strb	r6, [r3, r4]
  3246ee:	66e8      	str	r0, [r5, #108]
  3246f0:	e7ab      	b.n	32464a <_ZN5Metro14updateSoundPosEv+0x76>
  3246f2:	4650      	mov	r0, sl
  3246f4:	217c      	movs	r1, #124
  3246f6:	1c3b      	adds	r3, r7, #0
  3246f8:	f049 ff14 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  3246fc:	e7a5      	b.n	32464a <_ZN5Metro14updateSoundPosEv+0x76>
  3246fe:	46c0      	nop			(mov r8, r8)
  324700:	0034f598 	.word	0x0034f598
  324704:	00001354 	.word	0x00001354
  324708:	41200000 	.word	0x41200000
  32470c:	447a0000 	.word	0x447a0000
  324710:	00002844 	.word	0x00002844
  324714:	4b9a7ec8 	.word	0x4b9a7ec8
