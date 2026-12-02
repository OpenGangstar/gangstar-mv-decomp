/* _ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Boat::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64941
 * Address: 0x00337471  Size: 0x21c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64941
 * Status: analysis listing
 */

00337470 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  337470:	b5f0      	push	{r4, r5, r6, r7, lr}
  337472:	4657      	mov	r7, sl
  337474:	464e      	mov	r6, r9
  337476:	4645      	mov	r5, r8
  337478:	b4e0      	push	{r5, r6, r7}
  33747a:	b086      	sub	sp, #24
  33747c:	ab03      	add	r3, sp, #12
  33747e:	4698      	mov	r8, r3
  337480:	6803      	ldr	r3, [r0, #0]
  337482:	1c04      	adds	r4, r0, #0
  337484:	1c0d      	adds	r5, r1, #0
  337486:	6e9b      	ldr	r3, [r3, #104]
  337488:	4640      	mov	r0, r8
  33748a:	1c21      	adds	r1, r4, #0
  33748c:	1c17      	adds	r7, r2, #0
  33748e:	4798      	blx	r3
  337490:	20fe      	movs	r0, #254
  337492:	1c39      	adds	r1, r7, #0
  337494:	0580      	lsls	r0, r0, #22
  337496:	f747 ee0e 	blx	27f0b4 <_stack+0x1ff0b4>
  33749a:	6829      	ldr	r1, [r5, #0]
  33749c:	1c06      	adds	r6, r0, #0
  33749e:	f747 ee76 	blx	27f18c <_stack+0x1ff18c>
  3374a2:	9903      	ldr	r1, [sp, #12]
  3374a4:	f747 ee72 	blx	27f18c <_stack+0x1ff18c>
  3374a8:	6869      	ldr	r1, [r5, #4]
  3374aa:	4682      	mov	sl, r0
  3374ac:	1c30      	adds	r0, r6, #0
  3374ae:	f747 ee6e 	blx	27f18c <_stack+0x1ff18c>
  3374b2:	4643      	mov	r3, r8
  3374b4:	6859      	ldr	r1, [r3, #4]
  3374b6:	f747 ee6a 	blx	27f18c <_stack+0x1ff18c>
  3374ba:	1c01      	adds	r1, r0, #0
  3374bc:	4650      	mov	r0, sl
  3374be:	f747 ed8e 	blx	27efdc <_stack+0x1fefdc>
  3374c2:	68a9      	ldr	r1, [r5, #8]
  3374c4:	4682      	mov	sl, r0
  3374c6:	1c30      	adds	r0, r6, #0
  3374c8:	f747 ee60 	blx	27f18c <_stack+0x1ff18c>
  3374cc:	4643      	mov	r3, r8
  3374ce:	6899      	ldr	r1, [r3, #8]
  3374d0:	f747 ee5c 	blx	27f18c <_stack+0x1ff18c>
  3374d4:	1c01      	adds	r1, r0, #0
  3374d6:	4650      	mov	r0, sl
  3374d8:	f747 ed80 	blx	27efdc <_stack+0x1fefdc>
  3374dc:	6823      	ldr	r3, [r4, #0]
  3374de:	4682      	mov	sl, r0
  3374e0:	1c21      	adds	r1, r4, #0
  3374e2:	6e5b      	ldr	r3, [r3, #100]
  3374e4:	4668      	mov	r0, sp
  3374e6:	4798      	blx	r3
  3374e8:	6829      	ldr	r1, [r5, #0]
  3374ea:	1c30      	adds	r0, r6, #0
  3374ec:	f747 ee4e 	blx	27f18c <_stack+0x1ff18c>
  3374f0:	9900      	ldr	r1, [sp, #0]
  3374f2:	f747 ee4c 	blx	27f18c <_stack+0x1ff18c>
  3374f6:	6869      	ldr	r1, [r5, #4]
  3374f8:	4681      	mov	r9, r0
  3374fa:	1c30      	adds	r0, r6, #0
  3374fc:	f747 ee46 	blx	27f18c <_stack+0x1ff18c>
  337500:	466b      	mov	r3, sp
  337502:	6859      	ldr	r1, [r3, #4]
  337504:	f747 ee42 	blx	27f18c <_stack+0x1ff18c>
  337508:	1c01      	adds	r1, r0, #0
  33750a:	4648      	mov	r0, r9
  33750c:	f747 ed66 	blx	27efdc <_stack+0x1fefdc>
  337510:	68a9      	ldr	r1, [r5, #8]
  337512:	4681      	mov	r9, r0
  337514:	1c30      	adds	r0, r6, #0
  337516:	f747 ee3a 	blx	27f18c <_stack+0x1ff18c>
  33751a:	466b      	mov	r3, sp
  33751c:	6899      	ldr	r1, [r3, #8]
  33751e:	f747 ee36 	blx	27f18c <_stack+0x1ff18c>
  337522:	1c01      	adds	r1, r0, #0
  337524:	4648      	mov	r0, r9
  337526:	f747 ed5a 	blx	27efdc <_stack+0x1fefdc>
  33752a:	2388      	movs	r3, #136
  33752c:	58e3      	ldr	r3, [r4, r3]
  33752e:	4651      	mov	r1, sl
  337530:	1c06      	adds	r6, r0, #0
  337532:	4698      	mov	r8, r3
  337534:	6b1b      	ldr	r3, [r3, #48]
  337536:	4699      	mov	r9, r3
  337538:	f747 e9b4 	blx	27e8a4 <_stack+0x1fe8a4>
  33753c:	1c39      	adds	r1, r7, #0
  33753e:	f747 ee26 	blx	27f18c <_stack+0x1ff18c>
  337542:	4950      	ldr	r1, [pc, #320]	(337684 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  337544:	f747 ee22 	blx	27f18c <_stack+0x1ff18c>
  337548:	2100      	movs	r1, #0
  33754a:	1c05      	adds	r5, r0, #0
  33754c:	f747 eb48 	blx	27ebe0 <_stack+0x1febe0>
  337550:	2800      	cmp	r0, #0
  337552:	d100      	bne.n	337556 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe6>
  337554:	e073      	b.n	33763e <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1ce>
  337556:	2500      	movs	r5, #0
  337558:	1c29      	adds	r1, r5, #0
  33755a:	4648      	mov	r0, r9
  33755c:	f747 ed3e 	blx	27efdc <_stack+0x1fefdc>
  337560:	4643      	mov	r3, r8
  337562:	6318      	str	r0, [r3, #48]
  337564:	2388      	movs	r3, #136
  337566:	58e3      	ldr	r3, [r4, r3]
  337568:	1c31      	adds	r1, r6, #0
  33756a:	3348      	adds	r3, #72
  33756c:	4698      	mov	r8, r3
  33756e:	6b1b      	ldr	r3, [r3, #48]
  337570:	4699      	mov	r9, r3
  337572:	2380      	movs	r3, #128
  337574:	061b      	lsls	r3, r3, #24
  337576:	1c18      	adds	r0, r3, #0
  337578:	4450      	add	r0, sl
  33757a:	f747 e994 	blx	27e8a4 <_stack+0x1fe8a4>
  33757e:	1c39      	adds	r1, r7, #0
  337580:	f747 ee04 	blx	27f18c <_stack+0x1ff18c>
  337584:	493f      	ldr	r1, [pc, #252]	(337684 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  337586:	f747 ee02 	blx	27f18c <_stack+0x1ff18c>
  33758a:	2100      	movs	r1, #0
  33758c:	1c05      	adds	r5, r0, #0
  33758e:	f747 eb28 	blx	27ebe0 <_stack+0x1febe0>
  337592:	2800      	cmp	r0, #0
  337594:	d06c      	beq.n	337670 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x200>
  337596:	2500      	movs	r5, #0
  337598:	1c29      	adds	r1, r5, #0
  33759a:	4648      	mov	r0, r9
  33759c:	f747 ed1e 	blx	27efdc <_stack+0x1fefdc>
  3375a0:	4643      	mov	r3, r8
  3375a2:	6318      	str	r0, [r3, #48]
  3375a4:	2388      	movs	r3, #136
  3375a6:	58e3      	ldr	r3, [r4, r3]
  3375a8:	1c31      	adds	r1, r6, #0
  3375aa:	4650      	mov	r0, sl
  3375ac:	3390      	adds	r3, #144
  3375ae:	4698      	mov	r8, r3
  3375b0:	6b1b      	ldr	r3, [r3, #48]
  3375b2:	4699      	mov	r9, r3
  3375b4:	f747 ed12 	blx	27efdc <_stack+0x1fefdc>
  3375b8:	1c39      	adds	r1, r7, #0
  3375ba:	f747 ede8 	blx	27f18c <_stack+0x1ff18c>
  3375be:	4931      	ldr	r1, [pc, #196]	(337684 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  3375c0:	f747 ede4 	blx	27f18c <_stack+0x1ff18c>
  3375c4:	2100      	movs	r1, #0
  3375c6:	1c05      	adds	r5, r0, #0
  3375c8:	f747 eb0a 	blx	27ebe0 <_stack+0x1febe0>
  3375cc:	2800      	cmp	r0, #0
  3375ce:	d047      	beq.n	337660 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1f0>
  3375d0:	2500      	movs	r5, #0
  3375d2:	1c29      	adds	r1, r5, #0
  3375d4:	4648      	mov	r0, r9
  3375d6:	f747 ed02 	blx	27efdc <_stack+0x1fefdc>
  3375da:	4643      	mov	r3, r8
  3375dc:	6318      	str	r0, [r3, #48]
  3375de:	2388      	movs	r3, #136
  3375e0:	58e5      	ldr	r5, [r4, r3]
  3375e2:	1c31      	adds	r1, r6, #0
  3375e4:	4650      	mov	r0, sl
  3375e6:	35d8      	adds	r5, #216
  3375e8:	6b2b      	ldr	r3, [r5, #48]
  3375ea:	4698      	mov	r8, r3
  3375ec:	f747 e95a 	blx	27e8a4 <_stack+0x1fe8a4>
  3375f0:	1c39      	adds	r1, r7, #0
  3375f2:	f747 edcc 	blx	27f18c <_stack+0x1ff18c>
  3375f6:	4923      	ldr	r1, [pc, #140]	(337684 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  3375f8:	f747 edc8 	blx	27f18c <_stack+0x1ff18c>
  3375fc:	2100      	movs	r1, #0
  3375fe:	1c06      	adds	r6, r0, #0
  337600:	f747 eaee 	blx	27ebe0 <_stack+0x1febe0>
  337604:	2800      	cmp	r0, #0
  337606:	d023      	beq.n	337650 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1e0>
  337608:	2600      	movs	r6, #0
  33760a:	1c31      	adds	r1, r6, #0
  33760c:	4640      	mov	r0, r8
  33760e:	f747 ece6 	blx	27efdc <_stack+0x1fefdc>
  337612:	2288      	movs	r2, #136
  337614:	6328      	str	r0, [r5, #48]
  337616:	58a0      	ldr	r0, [r4, r2]
  337618:	2300      	movs	r3, #0
  33761a:	2134      	movs	r1, #52
  33761c:	5443      	strb	r3, [r0, r1]
  33761e:	58a0      	ldr	r0, [r4, r2]
  337620:	217c      	movs	r1, #124
  337622:	b006      	add	sp, #24
  337624:	5443      	strb	r3, [r0, r1]
  337626:	58a1      	ldr	r1, [r4, r2]
  337628:	31c4      	adds	r1, #196
  33762a:	700b      	strb	r3, [r1, #0]
  33762c:	58a2      	ldr	r2, [r4, r2]
  33762e:	320d      	adds	r2, #13
  337630:	32ff      	adds	r2, #255
  337632:	7013      	strb	r3, [r2, #0]
  337634:	bc1c      	pop	{r2, r3, r4}
  337636:	4690      	mov	r8, r2
  337638:	4699      	mov	r9, r3
  33763a:	46a2      	mov	sl, r4
  33763c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33763e:	1c28      	adds	r0, r5, #0
  337640:	4911      	ldr	r1, [pc, #68]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  337642:	f747 eace 	blx	27ebe0 <_stack+0x1febe0>
  337646:	2800      	cmp	r0, #0
  337648:	d000      	beq.n	33764c <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1dc>
  33764a:	e785      	b.n	337558 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe8>
  33764c:	4d0e      	ldr	r5, [pc, #56]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33764e:	e783      	b.n	337558 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe8>
  337650:	1c30      	adds	r0, r6, #0
  337652:	490d      	ldr	r1, [pc, #52]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  337654:	f747 eac4 	blx	27ebe0 <_stack+0x1febe0>
  337658:	2800      	cmp	r0, #0
  33765a:	d1d6      	bne.n	33760a <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x19a>
  33765c:	4e0a      	ldr	r6, [pc, #40]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33765e:	e7d4      	b.n	33760a <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x19a>
  337660:	1c28      	adds	r0, r5, #0
  337662:	4909      	ldr	r1, [pc, #36]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  337664:	f747 eabc 	blx	27ebe0 <_stack+0x1febe0>
  337668:	2800      	cmp	r0, #0
  33766a:	d1b2      	bne.n	3375d2 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x162>
  33766c:	4d06      	ldr	r5, [pc, #24]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33766e:	e7b0      	b.n	3375d2 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x162>
  337670:	1c28      	adds	r0, r5, #0
  337672:	4905      	ldr	r1, [pc, #20]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  337674:	f747 eab4 	blx	27ebe0 <_stack+0x1febe0>
  337678:	2800      	cmp	r0, #0
  33767a:	d000      	beq.n	33767e <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x20e>
  33767c:	e78c      	b.n	337598 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x128>
  33767e:	4d02      	ldr	r5, [pc, #8]	(337688 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  337680:	e78a      	b.n	337598 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x128>
  337682:	46c0      	nop			(mov r8, r8)
  337684:	41700000 	.word	0x41700000
  337688:	442f0000 	.word	0x442f0000
