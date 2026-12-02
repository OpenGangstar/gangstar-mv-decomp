/* _ZN12MetroManager9MetroPath14updateVelocityERKjS2_
 * MetroManager::MetroPath::updateVelocity(unsigned int const&, unsigned int const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49463
 * Address: 0x00323755  Size: 0x1a8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49463
 * Status: analysis listing
 */

00323754 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_>:
  323754:	b5f0      	push	{r4, r5, r6, r7, lr}
  323756:	465f      	mov	r7, fp
  323758:	4656      	mov	r6, sl
  32375a:	464d      	mov	r5, r9
  32375c:	4644      	mov	r4, r8
  32375e:	b4f0      	push	{r4, r5, r6, r7}
  323760:	b08d      	sub	sp, #52
  323762:	2300      	movs	r3, #0
  323764:	1c16      	adds	r6, r2, #0
  323766:	aa07      	add	r2, sp, #28
  323768:	6053      	str	r3, [r2, #4]
  32376a:	6093      	str	r3, [r2, #8]
  32376c:	4692      	mov	sl, r2
  32376e:	aa04      	add	r2, sp, #16
  323770:	6053      	str	r3, [r2, #4]
  323772:	6093      	str	r3, [r2, #8]
  323774:	9307      	str	r3, [sp, #28]
  323776:	9304      	str	r3, [sp, #16]
  323778:	1c04      	adds	r4, r0, #0
  32377a:	4690      	mov	r8, r2
  32377c:	1c0f      	adds	r7, r1, #0
  32377e:	4652      	mov	r2, sl
  323780:	6809      	ldr	r1, [r1, #0]
  323782:	6840      	ldr	r0, [r0, #4]
  323784:	f003 fb08 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323788:	6831      	ldr	r1, [r6, #0]
  32378a:	4642      	mov	r2, r8
  32378c:	6860      	ldr	r0, [r4, #4]
  32378e:	f003 fb03 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323792:	4652      	mov	r2, sl
  323794:	4643      	mov	r3, r8
  323796:	6851      	ldr	r1, [r2, #4]
  323798:	6858      	ldr	r0, [r3, #4]
  32379a:	f75b e884 	blx	27e8a4 <_stack+0x1fe8a4>
  32379e:	9907      	ldr	r1, [sp, #28]
  3237a0:	4681      	mov	r9, r0
  3237a2:	9804      	ldr	r0, [sp, #16]
  3237a4:	f75b e87e 	blx	27e8a4 <_stack+0x1fe8a4>
  3237a8:	ad0a      	add	r5, sp, #40
  3237aa:	464b      	mov	r3, r9
  3237ac:	900a      	str	r0, [sp, #40]
  3237ae:	1c28      	adds	r0, r5, #0
  3237b0:	606b      	str	r3, [r5, #4]
  3237b2:	f779 fba7 	bl	29cf04 <_ZN6b2Vec29NormalizeEv>
  3237b6:	6aa1      	ldr	r1, [r4, #40]
  3237b8:	6ae0      	ldr	r0, [r4, #44]
  3237ba:	68e2      	ldr	r2, [r4, #12]
  3237bc:	1a40      	subs	r0, r0, r1
  3237be:	1080      	asrs	r0, r0, #2
  3237c0:	4691      	mov	r9, r2
  3237c2:	2800      	cmp	r0, #0
  3237c4:	d012      	beq.n	3237ec <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x98>
  3237c6:	680a      	ldr	r2, [r1, #0]
  3237c8:	6836      	ldr	r6, [r6, #0]
  3237ca:	42b2      	cmp	r2, r6
  3237cc:	d033      	beq.n	323836 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0xe2>
  3237ce:	683f      	ldr	r7, [r7, #0]
  3237d0:	2300      	movs	r3, #0
  3237d2:	42ba      	cmp	r2, r7
  3237d4:	d107      	bne.n	3237e6 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x92>
  3237d6:	e07b      	b.n	3238d0 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x17c>
  3237d8:	009a      	lsls	r2, r3, #2
  3237da:	5852      	ldr	r2, [r2, r1]
  3237dc:	42b2      	cmp	r2, r6
  3237de:	d02a      	beq.n	323836 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0xe2>
  3237e0:	4297      	cmp	r7, r2
  3237e2:	d100      	bne.n	3237e6 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x92>
  3237e4:	e074      	b.n	3238d0 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x17c>
  3237e6:	3301      	adds	r3, #1
  3237e8:	4283      	cmp	r3, r0
  3237ea:	d3f5      	bcc.n	3237d8 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x84>
  3237ec:	2300      	movs	r3, #0
  3237ee:	63a3      	str	r3, [r4, #56]
  3237f0:	4648      	mov	r0, r9
  3237f2:	493f      	ldr	r1, [pc, #252]	(3238f0 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x19c>)
  3237f4:	f75b ecca 	blx	27f18c <_stack+0x1ff18c>
  3237f8:	990a      	ldr	r1, [sp, #40]
  3237fa:	1c06      	adds	r6, r0, #0
  3237fc:	f75b ecc6 	blx	27f18c <_stack+0x1ff18c>
  323800:	6869      	ldr	r1, [r5, #4]
  323802:	900a      	str	r0, [sp, #40]
  323804:	1c30      	adds	r0, r6, #0
  323806:	f75b ecc2 	blx	27f18c <_stack+0x1ff18c>
  32380a:	6068      	str	r0, [r5, #4]
  32380c:	6820      	ldr	r0, [r4, #0]
  32380e:	6803      	ldr	r3, [r0, #0]
  323810:	6fdb      	ldr	r3, [r3, #124]
  323812:	4798      	blx	r3
  323814:	9b0a      	ldr	r3, [sp, #40]
  323816:	6403      	str	r3, [r0, #64]
  323818:	686b      	ldr	r3, [r5, #4]
  32381a:	6443      	str	r3, [r0, #68]
  32381c:	6820      	ldr	r0, [r4, #0]
  32381e:	6803      	ldr	r3, [r0, #0]
  323820:	6fdb      	ldr	r3, [r3, #124]
  323822:	4798      	blx	r3
  323824:	2300      	movs	r3, #0
  323826:	b00d      	add	sp, #52
  323828:	6483      	str	r3, [r0, #72]
  32382a:	bc3c      	pop	{r2, r3, r4, r5}
  32382c:	4690      	mov	r8, r2
  32382e:	4699      	mov	r9, r3
  323830:	46a2      	mov	sl, r4
  323832:	46ab      	mov	fp, r5
  323834:	bdf0      	pop	{r4, r5, r6, r7, pc}
  323836:	4643      	mov	r3, r8
  323838:	4642      	mov	r2, r8
  32383a:	685b      	ldr	r3, [r3, #4]
  32383c:	6892      	ldr	r2, [r2, #8]
  32383e:	9f04      	ldr	r7, [sp, #16]
  323840:	469b      	mov	fp, r3
  323842:	4692      	mov	sl, r2
  323844:	6821      	ldr	r1, [r4, #0]
  323846:	ae01      	add	r6, sp, #4
  323848:	1c30      	adds	r0, r6, #0
  32384a:	680b      	ldr	r3, [r1, #0]
  32384c:	6ddb      	ldr	r3, [r3, #92]
  32384e:	4798      	blx	r3
  323850:	1c38      	adds	r0, r7, #0
  323852:	9901      	ldr	r1, [sp, #4]
  323854:	f75b e826 	blx	27e8a4 <_stack+0x1fe8a4>
  323858:	6871      	ldr	r1, [r6, #4]
  32385a:	1c07      	adds	r7, r0, #0
  32385c:	4658      	mov	r0, fp
  32385e:	f75b e822 	blx	27e8a4 <_stack+0x1fe8a4>
  323862:	68b1      	ldr	r1, [r6, #8]
  323864:	4680      	mov	r8, r0
  323866:	4650      	mov	r0, sl
  323868:	f75b e81c 	blx	27e8a4 <_stack+0x1fe8a4>
  32386c:	1c39      	adds	r1, r7, #0
  32386e:	1c06      	adds	r6, r0, #0
  323870:	1c38      	adds	r0, r7, #0
  323872:	f75b ec8c 	blx	27f18c <_stack+0x1ff18c>
  323876:	4641      	mov	r1, r8
  323878:	1c07      	adds	r7, r0, #0
  32387a:	4640      	mov	r0, r8
  32387c:	f75b ec86 	blx	27f18c <_stack+0x1ff18c>
  323880:	1c01      	adds	r1, r0, #0
  323882:	1c38      	adds	r0, r7, #0
  323884:	f75b ebaa 	blx	27efdc <_stack+0x1fefdc>
  323888:	1c31      	adds	r1, r6, #0
  32388a:	1c07      	adds	r7, r0, #0
  32388c:	1c30      	adds	r0, r6, #0
  32388e:	f75b ec7e 	blx	27f18c <_stack+0x1ff18c>
  323892:	1c01      	adds	r1, r0, #0
  323894:	1c38      	adds	r0, r7, #0
  323896:	f75b eba2 	blx	27efdc <_stack+0x1fefdc>
  32389a:	4916      	ldr	r1, [pc, #88]	(3238f4 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x1a0>)
  32389c:	f75b ec0a 	blx	27f0b4 <_stack+0x1ff0b4>
  3238a0:	21fe      	movs	r1, #254
  3238a2:	0589      	lsls	r1, r1, #22
  3238a4:	1c06      	adds	r6, r0, #0
  3238a6:	f75a efc8 	blx	27e838 <_stack+0x1fe838>
  3238aa:	2800      	cmp	r0, #0
  3238ac:	d118      	bne.n	3238e0 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x18c>
  3238ae:	1c30      	adds	r0, r6, #0
  3238b0:	4911      	ldr	r1, [pc, #68]	(3238f8 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x1a4>)
  3238b2:	f75b e996 	blx	27ebe0 <_stack+0x1febe0>
  3238b6:	2800      	cmp	r0, #0
  3238b8:	d014      	beq.n	3238e4 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x190>
  3238ba:	6b62      	ldr	r2, [r4, #52]
  3238bc:	6ba3      	ldr	r3, [r4, #56]
  3238be:	2600      	movs	r6, #0
  3238c0:	1092      	asrs	r2, r2, #2
  3238c2:	4293      	cmp	r3, r2
  3238c4:	db01      	blt.n	3238ca <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x176>
  3238c6:	26fc      	movs	r6, #252
  3238c8:	05b6      	lsls	r6, r6, #22
  3238ca:	3301      	adds	r3, #1
  3238cc:	63a3      	str	r3, [r4, #56]
  3238ce:	e009      	b.n	3238e4 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x190>
  3238d0:	4653      	mov	r3, sl
  3238d2:	4652      	mov	r2, sl
  3238d4:	685b      	ldr	r3, [r3, #4]
  3238d6:	6892      	ldr	r2, [r2, #8]
  3238d8:	9f07      	ldr	r7, [sp, #28]
  3238da:	469b      	mov	fp, r3
  3238dc:	4692      	mov	sl, r2
  3238de:	e7b1      	b.n	323844 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0xf0>
  3238e0:	26fe      	movs	r6, #254
  3238e2:	05b6      	lsls	r6, r6, #22
  3238e4:	4648      	mov	r0, r9
  3238e6:	1c31      	adds	r1, r6, #0
  3238e8:	f75b ec50 	blx	27f18c <_stack+0x1ff18c>
  3238ec:	4681      	mov	r9, r0
  3238ee:	e77f      	b.n	3237f0 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_+0x9c>
  3238f0:	3c23d70a 	.word	0x3c23d70a
  3238f4:	4a742400 	.word	0x4a742400
  3238f8:	3dcccccd 	.word	0x3dcccccd
