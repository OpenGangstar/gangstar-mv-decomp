/* _ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE
 * SpawnZone::Load(Structs::SpawnZone const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52068
 * Address: 0x0032e72d  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52068
 * Status: analysis listing
 */

0032e72c <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE>:
  32e72c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32e72e:	465f      	mov	r7, fp
  32e730:	4656      	mov	r6, sl
  32e732:	464d      	mov	r5, r9
  32e734:	4644      	mov	r4, r8
  32e736:	b4f0      	push	{r4, r5, r6, r7}
  32e738:	684f      	ldr	r7, [r1, #4]
  32e73a:	b085      	sub	sp, #20
  32e73c:	1c04      	adds	r4, r0, #0
  32e73e:	1c38      	adds	r0, r7, #0
  32e740:	1c0d      	adds	r5, r1, #0
  32e742:	f74f eea6 	blx	27e490 <_stack+0x1fe490>
  32e746:	1c23      	adds	r3, r4, #0
  32e748:	3358      	adds	r3, #88
  32e74a:	183a      	adds	r2, r7, r0
  32e74c:	1c39      	adds	r1, r7, #0
  32e74e:	1c18      	adds	r0, r3, #0
  32e750:	f75c f99c 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  32e754:	4e3d      	ldr	r6, [pc, #244]	(32e84c <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x120>)
  32e756:	1c20      	adds	r0, r4, #0
  32e758:	1c29      	adds	r1, r5, #0
  32e75a:	f7ff fe09 	bl	32e370 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE>
  32e75e:	4b3c      	ldr	r3, [pc, #240]	(32e850 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x124>)
  32e760:	447e      	add	r6, pc
  32e762:	58f0      	ldr	r0, [r6, r3]
  32e764:	6802      	ldr	r2, [r0, #0]
  32e766:	6841      	ldr	r1, [r0, #4]
  32e768:	4690      	mov	r8, r2
  32e76a:	1a8b      	subs	r3, r1, r2
  32e76c:	109b      	asrs	r3, r3, #2
  32e76e:	2200      	movs	r2, #0
  32e770:	1e5f      	subs	r7, r3, #1
  32e772:	4694      	mov	ip, r2
  32e774:	9202      	str	r2, [sp, #8]
  32e776:	429f      	cmp	r7, r3
  32e778:	d243      	bcs.n	32e802 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xd6>
  32e77a:	00bf      	lsls	r7, r7, #2
  32e77c:	4643      	mov	r3, r8
  32e77e:	19da      	adds	r2, r3, r7
  32e780:	4291      	cmp	r1, r2
  32e782:	d000      	beq.n	32e786 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x5a>
  32e784:	6042      	str	r2, [r0, #4]
  32e786:	6ea8      	ldr	r0, [r5, #104]
  32e788:	f750 eb02 	blx	27ed90 <_stack+0x1fed90>
  32e78c:	1c07      	adds	r7, r0, #0
  32e78e:	6ee8      	ldr	r0, [r5, #108]
  32e790:	f750 eafe 	blx	27ed90 <_stack+0x1fed90>
  32e794:	4680      	mov	r8, r0
  32e796:	6f28      	ldr	r0, [r5, #112]
  32e798:	f750 eafa 	blx	27ed90 <_stack+0x1fed90>
  32e79c:	4682      	mov	sl, r0
  32e79e:	6de8      	ldr	r0, [r5, #92]
  32e7a0:	f750 eaf6 	blx	27ed90 <_stack+0x1fed90>
  32e7a4:	4681      	mov	r9, r0
  32e7a6:	6e28      	ldr	r0, [r5, #96]
  32e7a8:	f750 eaf2 	blx	27ed90 <_stack+0x1fed90>
  32e7ac:	4683      	mov	fp, r0
  32e7ae:	6e68      	ldr	r0, [r5, #100]
  32e7b0:	f750 eaee 	blx	27ed90 <_stack+0x1fed90>
  32e7b4:	4642      	mov	r2, r8
  32e7b6:	4653      	mov	r3, sl
  32e7b8:	6362      	str	r2, [r4, #52]
  32e7ba:	63a3      	str	r3, [r4, #56]
  32e7bc:	464a      	mov	r2, r9
  32e7be:	465b      	mov	r3, fp
  32e7c0:	63e2      	str	r2, [r4, #60]
  32e7c2:	6327      	str	r7, [r4, #48]
  32e7c4:	6423      	str	r3, [r4, #64]
  32e7c6:	6460      	str	r0, [r4, #68]
  32e7c8:	6ceb      	ldr	r3, [r5, #76]
  32e7ca:	2288      	movs	r2, #136
  32e7cc:	62a3      	str	r3, [r4, #40]
  32e7ce:	6d69      	ldr	r1, [r5, #84]
  32e7d0:	3b03      	subs	r3, #3
  32e7d2:	50a1      	str	r1, [r4, r2]
  32e7d4:	6da9      	ldr	r1, [r5, #88]
  32e7d6:	228c      	movs	r2, #140
  32e7d8:	50a1      	str	r1, [r4, r2]
  32e7da:	2b0e      	cmp	r3, #14
  32e7dc:	d807      	bhi.n	32e7ee <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xc2>
  32e7de:	4a1d      	ldr	r2, [pc, #116]	(32e854 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x128>)
  32e7e0:	009b      	lsls	r3, r3, #2
  32e7e2:	18b6      	adds	r6, r6, r2
  32e7e4:	58f3      	ldr	r3, [r6, r3]
  32e7e6:	199e      	adds	r6, r3, r6
  32e7e8:	46b7      	mov	pc, r6
  32e7ea:	2300      	movs	r3, #0
  32e7ec:	64a3      	str	r3, [r4, #72]
  32e7ee:	23fa      	movs	r3, #250
  32e7f0:	00db      	lsls	r3, r3, #3
  32e7f2:	b005      	add	sp, #20
  32e7f4:	84a3      	strh	r3, [r4, #36]
  32e7f6:	bc3c      	pop	{r2, r3, r4, r5}
  32e7f8:	4690      	mov	r8, r2
  32e7fa:	4699      	mov	r9, r3
  32e7fc:	46a2      	mov	sl, r4
  32e7fe:	46ab      	mov	fp, r5
  32e800:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32e802:	6883      	ldr	r3, [r0, #8]
  32e804:	1a5b      	subs	r3, r3, r1
  32e806:	109b      	asrs	r3, r3, #2
  32e808:	1c5a      	adds	r2, r3, #1
  32e80a:	d009      	beq.n	32e820 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xf4>
  32e80c:	2301      	movs	r3, #1
  32e80e:	425b      	negs	r3, r3
  32e810:	9300      	str	r3, [sp, #0]
  32e812:	4663      	mov	r3, ip
  32e814:	9301      	str	r3, [sp, #4]
  32e816:	aa02      	add	r2, sp, #8
  32e818:	ab03      	add	r3, sp, #12
  32e81a:	f7ff fccb 	bl	32e1b4 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  32e81e:	e7b2      	b.n	32e786 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x5a>
  32e820:	1c08      	adds	r0, r1, #0
  32e822:	aa02      	add	r2, sp, #8
  32e824:	1c19      	adds	r1, r3, #0
  32e826:	f7fe fe99 	bl	32d55c <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE18_M_fill_insert_auxEPS1_jRKS1_RKSt12__false_type.clone.9>
  32e82a:	e7ac      	b.n	32e786 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x5a>
  32e82c:	2301      	movs	r3, #1
  32e82e:	64a3      	str	r3, [r4, #72]
  32e830:	e7dd      	b.n	32e7ee <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xc2>
  32e832:	2303      	movs	r3, #3
  32e834:	64a3      	str	r3, [r4, #72]
  32e836:	e7da      	b.n	32e7ee <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xc2>
  32e838:	2305      	movs	r3, #5
  32e83a:	64a3      	str	r3, [r4, #72]
  32e83c:	e7d7      	b.n	32e7ee <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xc2>
  32e83e:	2306      	movs	r3, #6
  32e840:	64a3      	str	r3, [r4, #72]
  32e842:	e7d4      	b.n	32e7ee <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xc2>
  32e844:	2302      	movs	r3, #2
  32e846:	64a3      	str	r3, [r4, #72]
  32e848:	e7d1      	b.n	32e7ee <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xc2>
  32e84a:	46c0      	nop			(mov r8, r8)
  32e84c:	00345424 	.word	0x00345424
  32e850:	00001c28 	.word	0x00001c28
  32e854:	fff4a58c 	.word	0xfff4a58c
