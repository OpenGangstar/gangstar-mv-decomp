/* _ZN7Molotov6UpdateEi
 * Molotov::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64242
 * Address: 0x002c45a5  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64242
 * Status: analysis listing
 */

002c45a4 <_ZN7Molotov6UpdateEi>:
  2c45a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c45a6:	465f      	mov	r7, fp
  2c45a8:	4656      	mov	r6, sl
  2c45aa:	464d      	mov	r5, r9
  2c45ac:	4644      	mov	r4, r8
  2c45ae:	b4f0      	push	{r4, r5, r6, r7}
  2c45b0:	6ac3      	ldr	r3, [r0, #44]
  2c45b2:	b08f      	sub	sp, #60
  2c45b4:	1c04      	adds	r4, r0, #0
  2c45b6:	1c0d      	adds	r5, r1, #0
  2c45b8:	2b00      	cmp	r3, #0
  2c45ba:	d046      	beq.n	2c464a <_ZN7Molotov6UpdateEi+0xa6>
  2c45bc:	6d42      	ldr	r2, [r0, #84]
  2c45be:	26b8      	movs	r6, #184
  2c45c0:	27bc      	movs	r7, #188
  2c45c2:	1852      	adds	r2, r2, r1
  2c45c4:	6542      	str	r2, [r0, #84]
  2c45c6:	685a      	ldr	r2, [r3, #4]
  2c45c8:	689b      	ldr	r3, [r3, #8]
  2c45ca:	1c08      	adds	r0, r1, #0
  2c45cc:	4691      	mov	r9, r2
  2c45ce:	469b      	mov	fp, r3
  2c45d0:	f7ba ebde 	blx	27ed90 <_stack+0x1fed90>
  2c45d4:	59a1      	ldr	r1, [r4, r6]
  2c45d6:	4680      	mov	r8, r0
  2c45d8:	f7ba edd8 	blx	27f18c <_stack+0x1ff18c>
  2c45dc:	59e1      	ldr	r1, [r4, r7]
  2c45de:	f7ba ecfe 	blx	27efdc <_stack+0x1fefdc>
  2c45e2:	23c0      	movs	r3, #192
  2c45e4:	58e1      	ldr	r1, [r4, r3]
  2c45e6:	4682      	mov	sl, r0
  2c45e8:	51e0      	str	r0, [r4, r7]
  2c45ea:	4640      	mov	r0, r8
  2c45ec:	f7ba ed62 	blx	27f0b4 <_stack+0x1ff0b4>
  2c45f0:	1c01      	adds	r1, r0, #0
  2c45f2:	59a0      	ldr	r0, [r4, r6]
  2c45f4:	f7ba e956 	blx	27e8a4 <_stack+0x1fe8a4>
  2c45f8:	69a3      	ldr	r3, [r4, #24]
  2c45fa:	51a0      	str	r0, [r4, r6]
  2c45fc:	ae0b      	add	r6, sp, #44
  2c45fe:	4698      	mov	r8, r3
  2c4600:	6823      	ldr	r3, [r4, #0]
  2c4602:	1c30      	adds	r0, r6, #0
  2c4604:	1c21      	adds	r1, r4, #0
  2c4606:	6ddb      	ldr	r3, [r3, #92]
  2c4608:	4798      	blx	r3
  2c460a:	2300      	movs	r3, #0
  2c460c:	1c31      	adds	r1, r6, #0
  2c460e:	4640      	mov	r0, r8
  2c4610:	4a3a      	ldr	r2, [pc, #232]	(2c46fc <_ZN7Molotov6UpdateEi+0x158>)
  2c4612:	9300      	str	r3, [sp, #0]
  2c4614:	f7ea fa0e 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  2c4618:	1c01      	adds	r1, r0, #0
  2c461a:	4650      	mov	r0, sl
  2c461c:	f7ba e90c 	blx	27e838 <_stack+0x1fe838>
  2c4620:	2800      	cmp	r0, #0
  2c4622:	d034      	beq.n	2c468e <_ZN7Molotov6UpdateEi+0xea>
  2c4624:	6823      	ldr	r3, [r4, #0]
  2c4626:	4936      	ldr	r1, [pc, #216]	(2c4700 <_ZN7Molotov6UpdateEi+0x15c>)
  2c4628:	4648      	mov	r0, r9
  2c462a:	6edb      	ldr	r3, [r3, #108]
  2c462c:	59e7      	ldr	r7, [r4, r7]
  2c462e:	ae08      	add	r6, sp, #32
  2c4630:	4698      	mov	r8, r3
  2c4632:	f7ba edac 	blx	27f18c <_stack+0x1ff18c>
  2c4636:	4932      	ldr	r1, [pc, #200]	(2c4700 <_ZN7Molotov6UpdateEi+0x15c>)
  2c4638:	9008      	str	r0, [sp, #32]
  2c463a:	4658      	mov	r0, fp
  2c463c:	f7ba eda6 	blx	27f18c <_stack+0x1ff18c>
  2c4640:	60b7      	str	r7, [r6, #8]
  2c4642:	6070      	str	r0, [r6, #4]
  2c4644:	1c31      	adds	r1, r6, #0
  2c4646:	1c20      	adds	r0, r4, #0
  2c4648:	47c0      	blx	r8
  2c464a:	2665      	movs	r6, #101
  2c464c:	5da3      	ldrb	r3, [r4, r6]
  2c464e:	2b00      	cmp	r3, #0
  2c4650:	d005      	beq.n	2c465e <_ZN7Molotov6UpdateEi+0xba>
  2c4652:	6d23      	ldr	r3, [r4, #80]
  2c4654:	18ed      	adds	r5, r5, r3
  2c4656:	6ce3      	ldr	r3, [r4, #76]
  2c4658:	6525      	str	r5, [r4, #80]
  2c465a:	429d      	cmp	r5, r3
  2c465c:	da46      	bge.n	2c46ec <_ZN7Molotov6UpdateEi+0x148>
  2c465e:	2366      	movs	r3, #102
  2c4660:	5ce3      	ldrb	r3, [r4, r3]
  2c4662:	2b00      	cmp	r3, #0
  2c4664:	d118      	bne.n	2c4698 <_ZN7Molotov6UpdateEi+0xf4>
  2c4666:	2364      	movs	r3, #100
  2c4668:	5ce2      	ldrb	r2, [r4, r3]
  2c466a:	2a00      	cmp	r2, #0
  2c466c:	d005      	beq.n	2c467a <_ZN7Molotov6UpdateEi+0xd6>
  2c466e:	88a1      	ldrh	r1, [r4, #4]
  2c4670:	2210      	movs	r2, #16
  2c4672:	430a      	orrs	r2, r1
  2c4674:	80a2      	strh	r2, [r4, #4]
  2c4676:	2200      	movs	r2, #0
  2c4678:	54e2      	strb	r2, [r4, r3]
  2c467a:	69a0      	ldr	r0, [r4, #24]
  2c467c:	f7de ffaa 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  2c4680:	b00f      	add	sp, #60
  2c4682:	bc3c      	pop	{r2, r3, r4, r5}
  2c4684:	4690      	mov	r8, r2
  2c4686:	4699      	mov	r9, r3
  2c4688:	46a2      	mov	sl, r4
  2c468a:	46ab      	mov	fp, r5
  2c468c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c468e:	1c20      	adds	r0, r4, #0
  2c4690:	2101      	movs	r1, #1
  2c4692:	f7ff ff2b 	bl	2c44ec <_ZN7Molotov7explodeEb>
  2c4696:	e7d8      	b.n	2c464a <_ZN7Molotov6UpdateEi+0xa6>
  2c4698:	6823      	ldr	r3, [r4, #0]
  2c469a:	a805      	add	r0, sp, #20
  2c469c:	1c21      	adds	r1, r4, #0
  2c469e:	6ddb      	ldr	r3, [r3, #92]
  2c46a0:	4798      	blx	r3
  2c46a2:	238c      	movs	r3, #140
  2c46a4:	58e1      	ldr	r1, [r4, r3]
  2c46a6:	9805      	ldr	r0, [sp, #20]
  2c46a8:	f7ba e8fc 	blx	27e8a4 <_stack+0x1fe8a4>
  2c46ac:	1c01      	adds	r1, r0, #0
  2c46ae:	f7ba ed6e 	blx	27f18c <_stack+0x1ff18c>
  2c46b2:	6823      	ldr	r3, [r4, #0]
  2c46b4:	ad02      	add	r5, sp, #8
  2c46b6:	1c06      	adds	r6, r0, #0
  2c46b8:	6ddb      	ldr	r3, [r3, #92]
  2c46ba:	1c28      	adds	r0, r5, #0
  2c46bc:	1c21      	adds	r1, r4, #0
  2c46be:	4798      	blx	r3
  2c46c0:	2390      	movs	r3, #144
  2c46c2:	58e1      	ldr	r1, [r4, r3]
  2c46c4:	6868      	ldr	r0, [r5, #4]
  2c46c6:	f7ba e8ee 	blx	27e8a4 <_stack+0x1fe8a4>
  2c46ca:	1c01      	adds	r1, r0, #0
  2c46cc:	f7ba ed5e 	blx	27f18c <_stack+0x1ff18c>
  2c46d0:	1c01      	adds	r1, r0, #0
  2c46d2:	1c30      	adds	r0, r6, #0
  2c46d4:	f7ba ec82 	blx	27efdc <_stack+0x1fefdc>
  2c46d8:	490a      	ldr	r1, [pc, #40]	(2c4704 <_ZN7Molotov6UpdateEi+0x160>)
  2c46da:	f7ba ea82 	blx	27ebe0 <_stack+0x1febe0>
  2c46de:	2800      	cmp	r0, #0
  2c46e0:	d0c1      	beq.n	2c4666 <_ZN7Molotov6UpdateEi+0xc2>
  2c46e2:	1c20      	adds	r0, r4, #0
  2c46e4:	2101      	movs	r1, #1
  2c46e6:	f7ff ff01 	bl	2c44ec <_ZN7Molotov7explodeEb>
  2c46ea:	e7bc      	b.n	2c4666 <_ZN7Molotov6UpdateEi+0xc2>
  2c46ec:	6b60      	ldr	r0, [r4, #52]
  2c46ee:	f047 ff33 	bl	30c558 <_ZN9Character17onMolotovLaunchedEv>
  2c46f2:	2300      	movs	r3, #0
  2c46f4:	6523      	str	r3, [r4, #80]
  2c46f6:	55a3      	strb	r3, [r4, r6]
  2c46f8:	e7b1      	b.n	2c465e <_ZN7Molotov6UpdateEi+0xba>
  2c46fa:	46c0      	nop			(mov r8, r8)
  2c46fc:	41200000 	.word	0x41200000
  2c4700:	42c80000 	.word	0x42c80000
  2c4704:	44610000 	.word	0x44610000
