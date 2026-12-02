/* _ZN4Item6UpdateEi
 * Item::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72391
 * Address: 0x003226d1  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72391
 * Status: analysis listing
 */

003226d0 <_ZN4Item6UpdateEi>:
  3226d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3226d2:	4647      	mov	r7, r8
  3226d4:	b480      	push	{r7}
  3226d6:	6902      	ldr	r2, [r0, #16]
  3226d8:	b084      	sub	sp, #16
  3226da:	1c04      	adds	r4, r0, #0
  3226dc:	1c0d      	adds	r5, r1, #0
  3226de:	2a00      	cmp	r2, #0
  3226e0:	d004      	beq.n	3226ec <_ZN4Item6UpdateEi+0x1c>
  3226e2:	238e      	movs	r3, #142
  3226e4:	005b      	lsls	r3, r3, #1
  3226e6:	58d3      	ldr	r3, [r2, r3]
  3226e8:	07da      	lsls	r2, r3, #31
  3226ea:	d458      	bmi.n	32279e <_ZN4Item6UpdateEi+0xce>
  3226ec:	1c20      	adds	r0, r4, #0
  3226ee:	f7ff fc6b 	bl	321fc8 <_ZNK4Item8unlockedEv>
  3226f2:	2800      	cmp	r0, #0
  3226f4:	d044      	beq.n	322780 <_ZN4Item6UpdateEi+0xb0>
  3226f6:	6d23      	ldr	r3, [r4, #80]
  3226f8:	2b05      	cmp	r3, #5
  3226fa:	d053      	beq.n	3227a4 <_ZN4Item6UpdateEi+0xd4>
  3226fc:	6823      	ldr	r3, [r4, #0]
  3226fe:	ae01      	add	r6, sp, #4
  322700:	1c21      	adds	r1, r4, #0
  322702:	6ddb      	ldr	r3, [r3, #92]
  322704:	1c30      	adds	r0, r6, #0
  322706:	4798      	blx	r3
  322708:	f02e fbb0 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32270c:	6800      	ldr	r0, [r0, #0]
  32270e:	23a0      	movs	r3, #160
  322710:	6802      	ldr	r2, [r0, #0]
  322712:	58d3      	ldr	r3, [r2, r3]
  322714:	4798      	blx	r3
  322716:	1c05      	adds	r5, r0, #0
  322718:	6829      	ldr	r1, [r5, #0]
  32271a:	9801      	ldr	r0, [sp, #4]
  32271c:	f75c e8c2 	blx	27e8a4 <_stack+0x1fe8a4>
  322720:	6869      	ldr	r1, [r5, #4]
  322722:	1c07      	adds	r7, r0, #0
  322724:	6870      	ldr	r0, [r6, #4]
  322726:	f75c e8be 	blx	27e8a4 <_stack+0x1fe8a4>
  32272a:	68a9      	ldr	r1, [r5, #8]
  32272c:	4680      	mov	r8, r0
  32272e:	68b0      	ldr	r0, [r6, #8]
  322730:	f75c e8b8 	blx	27e8a4 <_stack+0x1fe8a4>
  322734:	1c39      	adds	r1, r7, #0
  322736:	1c05      	adds	r5, r0, #0
  322738:	1c38      	adds	r0, r7, #0
  32273a:	f75c ed28 	blx	27f18c <_stack+0x1ff18c>
  32273e:	4641      	mov	r1, r8
  322740:	1c06      	adds	r6, r0, #0
  322742:	4640      	mov	r0, r8
  322744:	f75c ed22 	blx	27f18c <_stack+0x1ff18c>
  322748:	1c01      	adds	r1, r0, #0
  32274a:	1c30      	adds	r0, r6, #0
  32274c:	f75c ec46 	blx	27efdc <_stack+0x1fefdc>
  322750:	1c29      	adds	r1, r5, #0
  322752:	1c06      	adds	r6, r0, #0
  322754:	1c28      	adds	r0, r5, #0
  322756:	f75c ed1a 	blx	27f18c <_stack+0x1ff18c>
  32275a:	1c01      	adds	r1, r0, #0
  32275c:	1c30      	adds	r0, r6, #0
  32275e:	f75c ec3e 	blx	27efdc <_stack+0x1fefdc>
  322762:	88a3      	ldrh	r3, [r4, #4]
  322764:	079a      	lsls	r2, r3, #30
  322766:	d42f      	bmi.n	3227c8 <_ZN4Item6UpdateEi+0xf8>
  322768:	491c      	ldr	r1, [pc, #112]	(3227dc <_ZN4Item6UpdateEi+0x10c>)
  32276a:	f75c eb30 	blx	27edcc <_stack+0x1fedcc>
  32276e:	2800      	cmp	r0, #0
  322770:	d002      	beq.n	322778 <_ZN4Item6UpdateEi+0xa8>
  322772:	1c20      	adds	r0, r4, #0
  322774:	f7ff ff7c 	bl	322670 <_ZN4Item4showEv>
  322778:	b004      	add	sp, #16
  32277a:	bc04      	pop	{r2}
  32277c:	4690      	mov	r8, r2
  32277e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  322780:	6d23      	ldr	r3, [r4, #80]
  322782:	2b05      	cmp	r3, #5
  322784:	d01a      	beq.n	3227bc <_ZN4Item6UpdateEi+0xec>
  322786:	6da3      	ldr	r3, [r4, #88]
  322788:	18ed      	adds	r5, r5, r3
  32278a:	6d63      	ldr	r3, [r4, #84]
  32278c:	65a5      	str	r5, [r4, #88]
  32278e:	429d      	cmp	r5, r3
  322790:	d3f2      	bcc.n	322778 <_ZN4Item6UpdateEi+0xa8>
  322792:	2b00      	cmp	r3, #0
  322794:	d0f0      	beq.n	322778 <_ZN4Item6UpdateEi+0xa8>
  322796:	1c20      	adds	r0, r4, #0
  322798:	f7ff fc12 	bl	321fc0 <_ZN4Item6unlockEv>
  32279c:	e7ec      	b.n	322778 <_ZN4Item6UpdateEi+0xa8>
  32279e:	f77c ff9b 	bl	29f6d8 <_ZN11LevelObject6UpdateEi>
  3227a2:	e7a3      	b.n	3226ec <_ZN4Item6UpdateEi+0x1c>
  3227a4:	f765 ff3a 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3227a8:	6843      	ldr	r3, [r0, #4]
  3227aa:	2b00      	cmp	r3, #0
  3227ac:	d1a6      	bne.n	3226fc <_ZN4Item6UpdateEi+0x2c>
  3227ae:	1c20      	adds	r0, r4, #0
  3227b0:	f7ff ff26 	bl	322600 <_ZN4Item4lockEv>
  3227b4:	6d63      	ldr	r3, [r4, #84]
  3227b6:	3b01      	subs	r3, #1
  3227b8:	65a3      	str	r3, [r4, #88]
  3227ba:	e7dd      	b.n	322778 <_ZN4Item6UpdateEi+0xa8>
  3227bc:	f765 ff2e 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3227c0:	6843      	ldr	r3, [r0, #4]
  3227c2:	2b00      	cmp	r3, #0
  3227c4:	d0d8      	beq.n	322778 <_ZN4Item6UpdateEi+0xa8>
  3227c6:	e7de      	b.n	322786 <_ZN4Item6UpdateEi+0xb6>
  3227c8:	4904      	ldr	r1, [pc, #16]	(3227dc <_ZN4Item6UpdateEi+0x10c>)
  3227ca:	f75c e836 	blx	27e838 <_stack+0x1fe838>
  3227ce:	2800      	cmp	r0, #0
  3227d0:	d0d2      	beq.n	322778 <_ZN4Item6UpdateEi+0xa8>
  3227d2:	1c20      	adds	r0, r4, #0
  3227d4:	f7ff feea 	bl	3225ac <_ZN4Item4hideEv>
  3227d8:	e7ce      	b.n	322778 <_ZN4Item6UpdateEi+0xa8>
  3227da:	46c0      	nop			(mov r8, r8)
  3227dc:	4bbebc20 	.word	0x4bbebc20
