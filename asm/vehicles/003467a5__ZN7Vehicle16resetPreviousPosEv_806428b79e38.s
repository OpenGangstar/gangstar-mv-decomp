/* _ZN7Vehicle16resetPreviousPosEv
 * Vehicle::resetPreviousPos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59322
 * Address: 0x003467a5  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59322
 * Status: analysis listing
 */

003467a4 <_ZN7Vehicle16resetPreviousPosEv>:
  3467a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3467a6:	4657      	mov	r7, sl
  3467a8:	464e      	mov	r6, r9
  3467aa:	4645      	mov	r5, r8
  3467ac:	b4e0      	push	{r5, r6, r7}
  3467ae:	1c07      	adds	r7, r0, #0
  3467b0:	6900      	ldr	r0, [r0, #16]
  3467b2:	258e      	movs	r5, #142
  3467b4:	00ad      	lsls	r5, r5, #2
  3467b6:	6803      	ldr	r3, [r0, #0]
  3467b8:	268f      	movs	r6, #143
  3467ba:	00b6      	lsls	r6, r6, #2
  3467bc:	6b9b      	ldr	r3, [r3, #56]
  3467be:	4798      	blx	r3
  3467c0:	2291      	movs	r2, #145
  3467c2:	1c04      	adds	r4, r0, #0
  3467c4:	0093      	lsls	r3, r2, #2
  3467c6:	6821      	ldr	r1, [r4, #0]
  3467c8:	5978      	ldr	r0, [r7, r5]
  3467ca:	469a      	mov	sl, r3
  3467cc:	f738 ecde 	blx	27f18c <_stack+0x1ff18c>
  3467d0:	6921      	ldr	r1, [r4, #16]
  3467d2:	4680      	mov	r8, r0
  3467d4:	59b8      	ldr	r0, [r7, r6]
  3467d6:	f738 ecda 	blx	27f18c <_stack+0x1ff18c>
  3467da:	1c01      	adds	r1, r0, #0
  3467dc:	4640      	mov	r0, r8
  3467de:	f738 ebfe 	blx	27efdc <_stack+0x1fefdc>
  3467e2:	2290      	movs	r2, #144
  3467e4:	0093      	lsls	r3, r2, #2
  3467e6:	6a21      	ldr	r1, [r4, #32]
  3467e8:	4681      	mov	r9, r0
  3467ea:	58f8      	ldr	r0, [r7, r3]
  3467ec:	4698      	mov	r8, r3
  3467ee:	f738 ecce 	blx	27f18c <_stack+0x1ff18c>
  3467f2:	1c01      	adds	r1, r0, #0
  3467f4:	4648      	mov	r0, r9
  3467f6:	f738 ebf2 	blx	27efdc <_stack+0x1fefdc>
  3467fa:	4652      	mov	r2, sl
  3467fc:	2392      	movs	r3, #146
  3467fe:	50b8      	str	r0, [r7, r2]
  346800:	6861      	ldr	r1, [r4, #4]
  346802:	009a      	lsls	r2, r3, #2
  346804:	5978      	ldr	r0, [r7, r5]
  346806:	4692      	mov	sl, r2
  346808:	f738 ecc0 	blx	27f18c <_stack+0x1ff18c>
  34680c:	6961      	ldr	r1, [r4, #20]
  34680e:	4681      	mov	r9, r0
  346810:	59b8      	ldr	r0, [r7, r6]
  346812:	f738 ecbc 	blx	27f18c <_stack+0x1ff18c>
  346816:	1c01      	adds	r1, r0, #0
  346818:	4648      	mov	r0, r9
  34681a:	f738 ebe0 	blx	27efdc <_stack+0x1fefdc>
  34681e:	4643      	mov	r3, r8
  346820:	6a61      	ldr	r1, [r4, #36]
  346822:	4681      	mov	r9, r0
  346824:	58f8      	ldr	r0, [r7, r3]
  346826:	f738 ecb2 	blx	27f18c <_stack+0x1ff18c>
  34682a:	1c01      	adds	r1, r0, #0
  34682c:	4648      	mov	r0, r9
  34682e:	f738 ebd6 	blx	27efdc <_stack+0x1fefdc>
  346832:	4652      	mov	r2, sl
  346834:	50b8      	str	r0, [r7, r2]
  346836:	68a1      	ldr	r1, [r4, #8]
  346838:	5978      	ldr	r0, [r7, r5]
  34683a:	f738 eca8 	blx	27f18c <_stack+0x1ff18c>
  34683e:	69a1      	ldr	r1, [r4, #24]
  346840:	1c05      	adds	r5, r0, #0
  346842:	59b8      	ldr	r0, [r7, r6]
  346844:	f738 eca2 	blx	27f18c <_stack+0x1ff18c>
  346848:	1c01      	adds	r1, r0, #0
  34684a:	1c28      	adds	r0, r5, #0
  34684c:	f738 ebc6 	blx	27efdc <_stack+0x1fefdc>
  346850:	4643      	mov	r3, r8
  346852:	6aa1      	ldr	r1, [r4, #40]
  346854:	1c05      	adds	r5, r0, #0
  346856:	58f8      	ldr	r0, [r7, r3]
  346858:	f738 ec98 	blx	27f18c <_stack+0x1ff18c>
  34685c:	1c01      	adds	r1, r0, #0
  34685e:	1c28      	adds	r0, r5, #0
  346860:	f738 ebbc 	blx	27efdc <_stack+0x1fefdc>
  346864:	2393      	movs	r3, #147
  346866:	009b      	lsls	r3, r3, #2
  346868:	50f8      	str	r0, [r7, r3]
  34686a:	2384      	movs	r3, #132
  34686c:	58fb      	ldr	r3, [r7, r3]
  34686e:	4682      	mov	sl, r0
  346870:	2600      	movs	r6, #0
  346872:	4698      	mov	r8, r3
  346874:	2b00      	cmp	r3, #0
  346876:	dd0c      	ble.n	346892 <_ZN7Vehicle16resetPreviousPosEv+0xee>
  346878:	2388      	movs	r3, #136
  34687a:	58fd      	ldr	r5, [r7, r3]
  34687c:	2400      	movs	r4, #0
  34687e:	2600      	movs	r6, #0
  346880:	1c30      	adds	r0, r6, #0
  346882:	6969      	ldr	r1, [r5, #20]
  346884:	f738 ebaa 	blx	27efdc <_stack+0x1fefdc>
  346888:	3401      	adds	r4, #1
  34688a:	1c06      	adds	r6, r0, #0
  34688c:	3548      	adds	r5, #72
  34688e:	4544      	cmp	r4, r8
  346890:	d1f6      	bne.n	346880 <_ZN7Vehicle16resetPreviousPosEv+0xdc>
  346892:	2394      	movs	r3, #148
  346894:	009b      	lsls	r3, r3, #2
  346896:	58fc      	ldr	r4, [r7, r3]
  346898:	4910      	ldr	r1, [pc, #64]	(3468dc <_ZN7Vehicle16resetPreviousPosEv+0x138>)
  34689a:	6860      	ldr	r0, [r4, #4]
  34689c:	f738 ec76 	blx	27f18c <_stack+0x1ff18c>
  3468a0:	490e      	ldr	r1, [pc, #56]	(3468dc <_ZN7Vehicle16resetPreviousPosEv+0x138>)
  3468a2:	1c05      	adds	r5, r0, #0
  3468a4:	68a0      	ldr	r0, [r4, #8]
  3468a6:	f738 ec72 	blx	27f18c <_stack+0x1ff18c>
  3468aa:	1c04      	adds	r4, r0, #0
  3468ac:	4640      	mov	r0, r8
  3468ae:	f738 ea70 	blx	27ed90 <_stack+0x1fed90>
  3468b2:	1c01      	adds	r1, r0, #0
  3468b4:	1c30      	adds	r0, r6, #0
  3468b6:	f738 ebfe 	blx	27f0b4 <_stack+0x1ff0b4>
  3468ba:	4651      	mov	r1, sl
  3468bc:	f737 eff2 	blx	27e8a4 <_stack+0x1fe8a4>
  3468c0:	2384      	movs	r3, #132
  3468c2:	009b      	lsls	r3, r3, #2
  3468c4:	50fd      	str	r5, [r7, r3]
  3468c6:	2385      	movs	r3, #133
  3468c8:	009b      	lsls	r3, r3, #2
  3468ca:	50fc      	str	r4, [r7, r3]
  3468cc:	2386      	movs	r3, #134
  3468ce:	009b      	lsls	r3, r3, #2
  3468d0:	50f8      	str	r0, [r7, r3]
  3468d2:	bc1c      	pop	{r2, r3, r4}
  3468d4:	4690      	mov	r8, r2
  3468d6:	4699      	mov	r9, r3
  3468d8:	46a2      	mov	sl, r4
  3468da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3468dc:	42c80000 	.word	0x42c80000
