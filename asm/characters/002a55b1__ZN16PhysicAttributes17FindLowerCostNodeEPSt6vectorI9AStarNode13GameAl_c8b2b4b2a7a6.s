/* _ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi
 * PhysicAttributes::FindLowerCostNode(std::vector<AStarNode, GameAllocator<AStarNode> >*, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65603
 * Address: 0x002a55b1  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65603
 * Status: analysis listing
 */

002a55b0 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi>:
  2a55b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a55b2:	465f      	mov	r7, fp
  2a55b4:	4656      	mov	r6, sl
  2a55b6:	464d      	mov	r5, r9
  2a55b8:	4644      	mov	r4, r8
  2a55ba:	b4f0      	push	{r4, r5, r6, r7}
  2a55bc:	b083      	sub	sp, #12
  2a55be:	9301      	str	r3, [sp, #4]
  2a55c0:	4683      	mov	fp, r0
  2a55c2:	2301      	movs	r3, #1
  2a55c4:	425b      	negs	r3, r3
  2a55c6:	4690      	mov	r8, r2
  2a55c8:	465a      	mov	r2, fp
  2a55ca:	8093      	strh	r3, [r2, #4]
  2a55cc:	2200      	movs	r2, #0
  2a55ce:	6082      	str	r2, [r0, #8]
  2a55d0:	60c2      	str	r2, [r0, #12]
  2a55d2:	4659      	mov	r1, fp
  2a55d4:	2200      	movs	r2, #0
  2a55d6:	8242      	strh	r2, [r0, #18]
  2a55d8:	8003      	strh	r3, [r0, #0]
  2a55da:	80c3      	strh	r3, [r0, #6]
  2a55dc:	820a      	strh	r2, [r1, #16]
  2a55de:	804b      	strh	r3, [r1, #2]
  2a55e0:	828b      	strh	r3, [r1, #20]
  2a55e2:	4642      	mov	r2, r8
  2a55e4:	6853      	ldr	r3, [r2, #4]
  2a55e6:	6816      	ldr	r6, [r2, #0]
  2a55e8:	4a20      	ldr	r2, [pc, #128]	(2a566c <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0xbc>)
  2a55ea:	469a      	mov	sl, r3
  2a55ec:	1b9b      	subs	r3, r3, r6
  2a55ee:	10db      	asrs	r3, r3, #3
  2a55f0:	4353      	muls	r3, r2
  2a55f2:	2000      	movs	r0, #0
  2a55f4:	9000      	str	r0, [sp, #0]
  2a55f6:	2b00      	cmp	r3, #0
  2a55f8:	d02d      	beq.n	2a5656 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0xa6>
  2a55fa:	491d      	ldr	r1, [pc, #116]	(2a5670 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0xc0>)
  2a55fc:	2300      	movs	r3, #0
  2a55fe:	2400      	movs	r4, #0
  2a5600:	4689      	mov	r9, r1
  2a5602:	e008      	b.n	2a5616 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0x66>
  2a5604:	4650      	mov	r0, sl
  2a5606:	4919      	ldr	r1, [pc, #100]	(2a566c <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0xbc>)
  2a5608:	1b82      	subs	r2, r0, r6
  2a560a:	10d2      	asrs	r2, r2, #3
  2a560c:	434a      	muls	r2, r1
  2a560e:	3401      	adds	r4, #1
  2a5610:	1c23      	adds	r3, r4, #0
  2a5612:	4294      	cmp	r4, r2
  2a5614:	d21f      	bcs.n	2a5656 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0xa6>
  2a5616:	005f      	lsls	r7, r3, #1
  2a5618:	4648      	mov	r0, r9
  2a561a:	18ff      	adds	r7, r7, r3
  2a561c:	f7d9 ebb8 	blx	27ed90 <_stack+0x1fed90>
  2a5620:	00ff      	lsls	r7, r7, #3
  2a5622:	19f5      	adds	r5, r6, r7
  2a5624:	1c01      	adds	r1, r0, #0
  2a5626:	68a8      	ldr	r0, [r5, #8]
  2a5628:	f7d9 eada 	blx	27ebe0 <_stack+0x1febe0>
  2a562c:	2800      	cmp	r0, #0
  2a562e:	d0e9      	beq.n	2a5604 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0x54>
  2a5630:	465b      	mov	r3, fp
  2a5632:	cd07      	ldmia	r5!, {r0, r1, r2}
  2a5634:	c307      	stmia	r3!, {r0, r1, r2}
  2a5636:	cd05      	ldmia	r5!, {r0, r2}
  2a5638:	c305      	stmia	r3!, {r0, r2}
  2a563a:	882a      	ldrh	r2, [r5, #0]
  2a563c:	4641      	mov	r1, r8
  2a563e:	801a      	strh	r2, [r3, #0]
  2a5640:	680e      	ldr	r6, [r1, #0]
  2a5642:	19f7      	adds	r7, r6, r7
  2a5644:	68b8      	ldr	r0, [r7, #8]
  2a5646:	f7d9 e9a6 	blx	27e994 <_stack+0x1fe994>
  2a564a:	9400      	str	r4, [sp, #0]
  2a564c:	4642      	mov	r2, r8
  2a564e:	6852      	ldr	r2, [r2, #4]
  2a5650:	4681      	mov	r9, r0
  2a5652:	4692      	mov	sl, r2
  2a5654:	e7d6      	b.n	2a5604 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi+0x54>
  2a5656:	9a00      	ldr	r2, [sp, #0]
  2a5658:	9b01      	ldr	r3, [sp, #4]
  2a565a:	b003      	add	sp, #12
  2a565c:	4658      	mov	r0, fp
  2a565e:	601a      	str	r2, [r3, #0]
  2a5660:	bc3c      	pop	{r2, r3, r4, r5}
  2a5662:	4690      	mov	r8, r2
  2a5664:	4699      	mov	r9, r3
  2a5666:	46a2      	mov	sl, r4
  2a5668:	46ab      	mov	fp, r5
  2a566a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a566c:	aaaaaaab 	.word	0xaaaaaaab
  2a5670:	3b9ac9ff 	.word	0x3b9ac9ff
