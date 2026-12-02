/* _ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE
 * CollisionMesh::transform(glitch::core::CMatrix4<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49645
 * Address: 0x002a38c1  Size: 0x180
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49645
 * Status: analysis listing
 */

002a38c0 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>:
  2a38c0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a38c2:	465f      	mov	r7, fp
  2a38c4:	4656      	mov	r6, sl
  2a38c6:	464d      	mov	r5, r9
  2a38c8:	4644      	mov	r4, r8
  2a38ca:	b4f0      	push	{r4, r5, r6, r7}
  2a38cc:	4b59      	ldr	r3, [pc, #356]	(2a3a34 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x174>)
  2a38ce:	6806      	ldr	r6, [r0, #0]
  2a38d0:	6842      	ldr	r2, [r0, #4]
  2a38d2:	6243      	str	r3, [r0, #36]
  2a38d4:	6283      	str	r3, [r0, #40]
  2a38d6:	62c3      	str	r3, [r0, #44]
  2a38d8:	4b57      	ldr	r3, [pc, #348]	(2a3a38 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x178>)
  2a38da:	1b92      	subs	r2, r2, r6
  2a38dc:	1092      	asrs	r2, r2, #2
  2a38de:	6303      	str	r3, [r0, #48]
  2a38e0:	6343      	str	r3, [r0, #52]
  2a38e2:	6383      	str	r3, [r0, #56]
  2a38e4:	4b55      	ldr	r3, [pc, #340]	(2a3a3c <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x17c>)
  2a38e6:	1c04      	adds	r4, r0, #0
  2a38e8:	1c0d      	adds	r5, r1, #0
  2a38ea:	435a      	muls	r2, r3
  2a38ec:	2a00      	cmp	r2, #0
  2a38ee:	d100      	bne.n	2a38f2 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x32>
  2a38f0:	e099      	b.n	2a3a26 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x166>
  2a38f2:	68c2      	ldr	r2, [r0, #12]
  2a38f4:	2700      	movs	r7, #0
  2a38f6:	46bb      	mov	fp, r7
  2a38f8:	4691      	mov	r9, r2
  2a38fa:	19f6      	adds	r6, r6, r7
  2a38fc:	6829      	ldr	r1, [r5, #0]
  2a38fe:	6830      	ldr	r0, [r6, #0]
  2a3900:	f7db ec44 	blx	27f18c <_stack+0x1ff18c>
  2a3904:	6929      	ldr	r1, [r5, #16]
  2a3906:	4682      	mov	sl, r0
  2a3908:	6870      	ldr	r0, [r6, #4]
  2a390a:	f7db ec40 	blx	27f18c <_stack+0x1ff18c>
  2a390e:	1c01      	adds	r1, r0, #0
  2a3910:	4650      	mov	r0, sl
  2a3912:	f7db eb64 	blx	27efdc <_stack+0x1fefdc>
  2a3916:	6a29      	ldr	r1, [r5, #32]
  2a3918:	4682      	mov	sl, r0
  2a391a:	68b0      	ldr	r0, [r6, #8]
  2a391c:	f7db ec36 	blx	27f18c <_stack+0x1ff18c>
  2a3920:	1c01      	adds	r1, r0, #0
  2a3922:	4650      	mov	r0, sl
  2a3924:	f7db eb5a 	blx	27efdc <_stack+0x1fefdc>
  2a3928:	6b29      	ldr	r1, [r5, #48]
  2a392a:	f7db eb58 	blx	27efdc <_stack+0x1fefdc>
  2a392e:	46b8      	mov	r8, r7
  2a3930:	44c8      	add	r8, r9
  2a3932:	4642      	mov	r2, r8
  2a3934:	6010      	str	r0, [r2, #0]
  2a3936:	6869      	ldr	r1, [r5, #4]
  2a3938:	6830      	ldr	r0, [r6, #0]
  2a393a:	f7db ec28 	blx	27f18c <_stack+0x1ff18c>
  2a393e:	6969      	ldr	r1, [r5, #20]
  2a3940:	4682      	mov	sl, r0
  2a3942:	6870      	ldr	r0, [r6, #4]
  2a3944:	f7db ec22 	blx	27f18c <_stack+0x1ff18c>
  2a3948:	1c01      	adds	r1, r0, #0
  2a394a:	4650      	mov	r0, sl
  2a394c:	f7db eb46 	blx	27efdc <_stack+0x1fefdc>
  2a3950:	6a69      	ldr	r1, [r5, #36]
  2a3952:	4682      	mov	sl, r0
  2a3954:	68b0      	ldr	r0, [r6, #8]
  2a3956:	f7db ec1a 	blx	27f18c <_stack+0x1ff18c>
  2a395a:	1c01      	adds	r1, r0, #0
  2a395c:	4650      	mov	r0, sl
  2a395e:	f7db eb3e 	blx	27efdc <_stack+0x1fefdc>
  2a3962:	6b69      	ldr	r1, [r5, #52]
  2a3964:	f7db eb3a 	blx	27efdc <_stack+0x1fefdc>
  2a3968:	4643      	mov	r3, r8
  2a396a:	6058      	str	r0, [r3, #4]
  2a396c:	68a9      	ldr	r1, [r5, #8]
  2a396e:	6830      	ldr	r0, [r6, #0]
  2a3970:	f7db ec0c 	blx	27f18c <_stack+0x1ff18c>
  2a3974:	69a9      	ldr	r1, [r5, #24]
  2a3976:	4682      	mov	sl, r0
  2a3978:	6870      	ldr	r0, [r6, #4]
  2a397a:	f7db ec08 	blx	27f18c <_stack+0x1ff18c>
  2a397e:	1c01      	adds	r1, r0, #0
  2a3980:	4650      	mov	r0, sl
  2a3982:	f7db eb2c 	blx	27efdc <_stack+0x1fefdc>
  2a3986:	6aa9      	ldr	r1, [r5, #40]
  2a3988:	4682      	mov	sl, r0
  2a398a:	68b0      	ldr	r0, [r6, #8]
  2a398c:	f7db ebfe 	blx	27f18c <_stack+0x1ff18c>
  2a3990:	1c01      	adds	r1, r0, #0
  2a3992:	4650      	mov	r0, sl
  2a3994:	f7db eb22 	blx	27efdc <_stack+0x1fefdc>
  2a3998:	6ba9      	ldr	r1, [r5, #56]
  2a399a:	f7db eb20 	blx	27efdc <_stack+0x1fefdc>
  2a399e:	4642      	mov	r2, r8
  2a39a0:	6090      	str	r0, [r2, #8]
  2a39a2:	68e3      	ldr	r3, [r4, #12]
  2a39a4:	6b21      	ldr	r1, [r4, #48]
  2a39a6:	4699      	mov	r9, r3
  2a39a8:	19db      	adds	r3, r3, r7
  2a39aa:	681e      	ldr	r6, [r3, #0]
  2a39ac:	685a      	ldr	r2, [r3, #4]
  2a39ae:	689b      	ldr	r3, [r3, #8]
  2a39b0:	1c30      	adds	r0, r6, #0
  2a39b2:	4690      	mov	r8, r2
  2a39b4:	469a      	mov	sl, r3
  2a39b6:	f7da ef40 	blx	27e838 <_stack+0x1fe838>
  2a39ba:	2800      	cmp	r0, #0
  2a39bc:	d000      	beq.n	2a39c0 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x100>
  2a39be:	6326      	str	r6, [r4, #48]
  2a39c0:	4640      	mov	r0, r8
  2a39c2:	6b61      	ldr	r1, [r4, #52]
  2a39c4:	f7da ef38 	blx	27e838 <_stack+0x1fe838>
  2a39c8:	2800      	cmp	r0, #0
  2a39ca:	d001      	beq.n	2a39d0 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x110>
  2a39cc:	4643      	mov	r3, r8
  2a39ce:	6363      	str	r3, [r4, #52]
  2a39d0:	4650      	mov	r0, sl
  2a39d2:	6ba1      	ldr	r1, [r4, #56]
  2a39d4:	f7da ef30 	blx	27e838 <_stack+0x1fe838>
  2a39d8:	2800      	cmp	r0, #0
  2a39da:	d001      	beq.n	2a39e0 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x120>
  2a39dc:	4652      	mov	r2, sl
  2a39de:	63a2      	str	r2, [r4, #56]
  2a39e0:	1c30      	adds	r0, r6, #0
  2a39e2:	6a61      	ldr	r1, [r4, #36]
  2a39e4:	f7db e8fc 	blx	27ebe0 <_stack+0x1febe0>
  2a39e8:	2800      	cmp	r0, #0
  2a39ea:	d000      	beq.n	2a39ee <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x12e>
  2a39ec:	6266      	str	r6, [r4, #36]
  2a39ee:	4640      	mov	r0, r8
  2a39f0:	6aa1      	ldr	r1, [r4, #40]
  2a39f2:	f7db e8f6 	blx	27ebe0 <_stack+0x1febe0>
  2a39f6:	2800      	cmp	r0, #0
  2a39f8:	d001      	beq.n	2a39fe <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x13e>
  2a39fa:	4643      	mov	r3, r8
  2a39fc:	62a3      	str	r3, [r4, #40]
  2a39fe:	4650      	mov	r0, sl
  2a3a00:	6ae1      	ldr	r1, [r4, #44]
  2a3a02:	f7db e8ee 	blx	27ebe0 <_stack+0x1febe0>
  2a3a06:	2800      	cmp	r0, #0
  2a3a08:	d001      	beq.n	2a3a0e <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x14e>
  2a3a0a:	4652      	mov	r2, sl
  2a3a0c:	62e2      	str	r2, [r4, #44]
  2a3a0e:	2301      	movs	r3, #1
  2a3a10:	449b      	add	fp, r3
  2a3a12:	6826      	ldr	r6, [r4, #0]
  2a3a14:	6863      	ldr	r3, [r4, #4]
  2a3a16:	4a09      	ldr	r2, [pc, #36]	(2a3a3c <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x17c>)
  2a3a18:	370c      	adds	r7, #12
  2a3a1a:	1b9b      	subs	r3, r3, r6
  2a3a1c:	109b      	asrs	r3, r3, #2
  2a3a1e:	4353      	muls	r3, r2
  2a3a20:	459b      	cmp	fp, r3
  2a3a22:	d200      	bcs.n	2a3a26 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x166>
  2a3a24:	e769      	b.n	2a38fa <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x3a>
  2a3a26:	bc3c      	pop	{r2, r3, r4, r5}
  2a3a28:	4690      	mov	r8, r2
  2a3a2a:	4699      	mov	r9, r3
  2a3a2c:	46a2      	mov	sl, r4
  2a3a2e:	46ab      	mov	fp, r5
  2a3a30:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a3a32:	46c0      	nop			(mov r8, r8)
  2a3a34:	7f7fffff 	.word	0x7f7fffff
  2a3a38:	ff7fffff 	.word	0xff7fffff
  2a3a3c:	aaaaaaab 	.word	0xaaaaaaab
