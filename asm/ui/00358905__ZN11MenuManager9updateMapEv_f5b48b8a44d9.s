/* _ZN11MenuManager9updateMapEv
 * MenuManager::updateMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66069
 * Address: 0x00358905  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66069
 * Status: analysis listing
 */

00358904 <_ZN11MenuManager9updateMapEv>:
  358904:	b5f0      	push	{r4, r5, r6, r7, lr}
  358906:	4657      	mov	r7, sl
  358908:	464e      	mov	r6, r9
  35890a:	4645      	mov	r5, r8
  35890c:	b4e0      	push	{r5, r6, r7}
  35890e:	b086      	sub	sp, #24
  358910:	4c66      	ldr	r4, [pc, #408]	(358aac <_ZN11MenuManager9updateMapEv+0x1a8>)
  358912:	1c06      	adds	r6, r0, #0
  358914:	f729 fd78 	bl	282408 <_ZN11Application11GetInstanceEv>
  358918:	2300      	movs	r3, #0
  35891a:	a905      	add	r1, sp, #20
  35891c:	aa04      	add	r2, sp, #16
  35891e:	9305      	str	r3, [sp, #20]
  358920:	9304      	str	r3, [sp, #16]
  358922:	f72a fee1 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  358926:	4b62      	ldr	r3, [pc, #392]	(358ab0 <_ZN11MenuManager9updateMapEv+0x1ac>)
  358928:	447c      	add	r4, pc
  35892a:	a902      	add	r1, sp, #8
  35892c:	58e3      	ldr	r3, [r4, r3]
  35892e:	1c08      	adds	r0, r1, #0
  358930:	4688      	mov	r8, r1
  358932:	681d      	ldr	r5, [r3, #0]
  358934:	466f      	mov	r7, sp
  358936:	682b      	ldr	r3, [r5, #0]
  358938:	1c29      	adds	r1, r5, #0
  35893a:	6d5b      	ldr	r3, [r3, #84]
  35893c:	4798      	blx	r3
  35893e:	9c02      	ldr	r4, [sp, #8]
  358940:	9700      	str	r7, [sp, #0]
  358942:	9701      	str	r7, [sp, #4]
  358944:	4544      	cmp	r4, r8
  358946:	d018      	beq.n	35897a <_ZN11MenuManager9updateMapEv+0x76>
  358948:	682b      	ldr	r3, [r5, #0]
  35894a:	68a1      	ldr	r1, [r4, #8]
  35894c:	1c28      	adds	r0, r5, #0
  35894e:	6c5b      	ldr	r3, [r3, #68]
  358950:	4798      	blx	r3
  358952:	2204      	movs	r2, #4
  358954:	5e83      	ldrsh	r3, [r0, r2]
  358956:	69f2      	ldr	r2, [r6, #28]
  358958:	4293      	cmp	r3, r2
  35895a:	dd0b      	ble.n	358974 <_ZN11MenuManager9updateMapEv+0x70>
  35895c:	6871      	ldr	r1, [r6, #4]
  35895e:	1852      	adds	r2, r2, r1
  358960:	4293      	cmp	r3, r2
  358962:	da07      	bge.n	358974 <_ZN11MenuManager9updateMapEv+0x70>
  358964:	88c3      	ldrh	r3, [r0, #6]
  358966:	041b      	lsls	r3, r3, #16
  358968:	141b      	asrs	r3, r3, #16
  35896a:	2b00      	cmp	r3, #0
  35896c:	dd02      	ble.n	358974 <_ZN11MenuManager9updateMapEv+0x70>
  35896e:	68b2      	ldr	r2, [r6, #8]
  358970:	4293      	cmp	r3, r2
  358972:	db3b      	blt.n	3589ec <_ZN11MenuManager9updateMapEv+0xe8>
  358974:	6824      	ldr	r4, [r4, #0]
  358976:	4544      	cmp	r4, r8
  358978:	d1e6      	bne.n	358948 <_ZN11MenuManager9updateMapEv+0x44>
  35897a:	9900      	ldr	r1, [sp, #0]
  35897c:	2200      	movs	r2, #0
  35897e:	1c0c      	adds	r4, r1, #0
  358980:	42b9      	cmp	r1, r7
  358982:	d004      	beq.n	35898e <_ZN11MenuManager9updateMapEv+0x8a>
  358984:	1c0b      	adds	r3, r1, #0
  358986:	681b      	ldr	r3, [r3, #0]
  358988:	3201      	adds	r2, #1
  35898a:	42bb      	cmp	r3, r7
  35898c:	d1fb      	bne.n	358986 <_ZN11MenuManager9updateMapEv+0x82>
  35898e:	6bf3      	ldr	r3, [r6, #60]
  358990:	429a      	cmp	r2, r3
  358992:	d047      	beq.n	358a24 <_ZN11MenuManager9updateMapEv+0x120>
  358994:	42b9      	cmp	r1, r7
  358996:	d100      	bne.n	35899a <_ZN11MenuManager9updateMapEv+0x96>
  358998:	e07e      	b.n	358a98 <_ZN11MenuManager9updateMapEv+0x194>
  35899a:	2300      	movs	r3, #0
  35899c:	6824      	ldr	r4, [r4, #0]
  35899e:	3301      	adds	r3, #1
  3589a0:	42bc      	cmp	r4, r7
  3589a2:	d1fb      	bne.n	35899c <_ZN11MenuManager9updateMapEv+0x98>
  3589a4:	63f3      	str	r3, [r6, #60]
  3589a6:	2b01      	cmp	r3, #1
  3589a8:	d032      	beq.n	358a10 <_ZN11MenuManager9updateMapEv+0x10c>
  3589aa:	2b02      	cmp	r3, #2
  3589ac:	d044      	beq.n	358a38 <_ZN11MenuManager9updateMapEv+0x134>
  3589ae:	1c0c      	adds	r4, r1, #0
  3589b0:	1c20      	adds	r0, r4, #0
  3589b2:	42bc      	cmp	r4, r7
  3589b4:	d101      	bne.n	3589ba <_ZN11MenuManager9updateMapEv+0xb6>
  3589b6:	e006      	b.n	3589c6 <_ZN11MenuManager9updateMapEv+0xc2>
  3589b8:	1c28      	adds	r0, r5, #0
  3589ba:	6805      	ldr	r5, [r0, #0]
  3589bc:	2100      	movs	r1, #0
  3589be:	f728 fcfb 	bl	2813b8 <_Z10CustomFreePvi>
  3589c2:	42bd      	cmp	r5, r7
  3589c4:	d1f8      	bne.n	3589b8 <_ZN11MenuManager9updateMapEv+0xb4>
  3589c6:	9802      	ldr	r0, [sp, #8]
  3589c8:	4540      	cmp	r0, r8
  3589ca:	d009      	beq.n	3589e0 <_ZN11MenuManager9updateMapEv+0xdc>
  3589cc:	9700      	str	r7, [sp, #0]
  3589ce:	607f      	str	r7, [r7, #4]
  3589d0:	e000      	b.n	3589d4 <_ZN11MenuManager9updateMapEv+0xd0>
  3589d2:	1c20      	adds	r0, r4, #0
  3589d4:	6804      	ldr	r4, [r0, #0]
  3589d6:	2100      	movs	r1, #0
  3589d8:	f728 fcee 	bl	2813b8 <_Z10CustomFreePvi>
  3589dc:	4544      	cmp	r4, r8
  3589de:	d1f8      	bne.n	3589d2 <_ZN11MenuManager9updateMapEv+0xce>
  3589e0:	b006      	add	sp, #24
  3589e2:	bc1c      	pop	{r2, r3, r4}
  3589e4:	4690      	mov	r8, r2
  3589e6:	4699      	mov	r9, r3
  3589e8:	46a2      	mov	sl, r4
  3589ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3589ec:	682b      	ldr	r3, [r5, #0]
  3589ee:	68a1      	ldr	r1, [r4, #8]
  3589f0:	1c28      	adds	r0, r5, #0
  3589f2:	6c1b      	ldr	r3, [r3, #64]
  3589f4:	4798      	blx	r3
  3589f6:	4682      	mov	sl, r0
  3589f8:	200c      	movs	r0, #12
  3589fa:	f728 fe55 	bl	2816a8 <_Z11CustomAllocj>
  3589fe:	4653      	mov	r3, sl
  358a00:	6083      	str	r3, [r0, #8]
  358a02:	687b      	ldr	r3, [r7, #4]
  358a04:	6007      	str	r7, [r0, #0]
  358a06:	6018      	str	r0, [r3, #0]
  358a08:	6043      	str	r3, [r0, #4]
  358a0a:	6824      	ldr	r4, [r4, #0]
  358a0c:	6078      	str	r0, [r7, #4]
  358a0e:	e7b2      	b.n	358976 <_ZN11MenuManager9updateMapEv+0x72>
  358a10:	6823      	ldr	r3, [r4, #0]
  358a12:	689b      	ldr	r3, [r3, #8]
  358a14:	2106      	movs	r1, #6
  358a16:	5e5a      	ldrsh	r2, [r3, r1]
  358a18:	2104      	movs	r1, #4
  358a1a:	5e5b      	ldrsh	r3, [r3, r1]
  358a1c:	6372      	str	r2, [r6, #52]
  358a1e:	6333      	str	r3, [r6, #48]
  358a20:	6824      	ldr	r4, [r4, #0]
  358a22:	e7c5      	b.n	3589b0 <_ZN11MenuManager9updateMapEv+0xac>
  358a24:	2a01      	cmp	r2, #1
  358a26:	d03a      	beq.n	358a9e <_ZN11MenuManager9updateMapEv+0x19a>
  358a28:	2a02      	cmp	r2, #2
  358a2a:	d1c1      	bne.n	3589b0 <_ZN11MenuManager9updateMapEv+0xac>
  358a2c:	1c30      	adds	r0, r6, #0
  358a2e:	4669      	mov	r1, sp
  358a30:	f7ff fafe 	bl	358030 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>
  358a34:	9c00      	ldr	r4, [sp, #0]
  358a36:	e7bb      	b.n	3589b0 <_ZN11MenuManager9updateMapEv+0xac>
  358a38:	6823      	ldr	r3, [r4, #0]
  358a3a:	689d      	ldr	r5, [r3, #8]
  358a3c:	6863      	ldr	r3, [r4, #4]
  358a3e:	2204      	movs	r2, #4
  358a40:	5ea8      	ldrsh	r0, [r5, r2]
  358a42:	689b      	ldr	r3, [r3, #8]
  358a44:	469a      	mov	sl, r3
  358a46:	2104      	movs	r1, #4
  358a48:	5e5b      	ldrsh	r3, [r3, r1]
  358a4a:	1ac0      	subs	r0, r0, r3
  358a4c:	f726 e9a0 	blx	27ed90 <_stack+0x1fed90>
  358a50:	4651      	mov	r1, sl
  358a52:	2206      	movs	r2, #6
  358a54:	5e8b      	ldrsh	r3, [r1, r2]
  358a56:	4681      	mov	r9, r0
  358a58:	2206      	movs	r2, #6
  358a5a:	5ea8      	ldrsh	r0, [r5, r2]
  358a5c:	1ac0      	subs	r0, r0, r3
  358a5e:	f726 e998 	blx	27ed90 <_stack+0x1fed90>
  358a62:	9904      	ldr	r1, [sp, #16]
  358a64:	f726 eb26 	blx	27f0b4 <_stack+0x1ff0b4>
  358a68:	9905      	ldr	r1, [sp, #20]
  358a6a:	1c05      	adds	r5, r0, #0
  358a6c:	4648      	mov	r0, r9
  358a6e:	f726 eb22 	blx	27f0b4 <_stack+0x1ff0b4>
  358a72:	1c01      	adds	r1, r0, #0
  358a74:	f726 eb8a 	blx	27f18c <_stack+0x1ff18c>
  358a78:	1c29      	adds	r1, r5, #0
  358a7a:	4682      	mov	sl, r0
  358a7c:	1c28      	adds	r0, r5, #0
  358a7e:	f726 eb86 	blx	27f18c <_stack+0x1ff18c>
  358a82:	1c01      	adds	r1, r0, #0
  358a84:	4650      	mov	r0, sl
  358a86:	f726 eaaa 	blx	27efdc <_stack+0x1fefdc>
  358a8a:	f725 ee16 	blx	27e6b8 <_stack+0x1fe6b8>
  358a8e:	f725 ef82 	blx	27e994 <_stack+0x1fe994>
  358a92:	63b0      	str	r0, [r6, #56]
  358a94:	6824      	ldr	r4, [r4, #0]
  358a96:	e78b      	b.n	3589b0 <_ZN11MenuManager9updateMapEv+0xac>
  358a98:	2300      	movs	r3, #0
  358a9a:	63f3      	str	r3, [r6, #60]
  358a9c:	e787      	b.n	3589ae <_ZN11MenuManager9updateMapEv+0xaa>
  358a9e:	1c30      	adds	r0, r6, #0
  358aa0:	4669      	mov	r1, sp
  358aa2:	f7ff fe21 	bl	3586e8 <_ZN11MenuManager10_scrollMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>
  358aa6:	9c00      	ldr	r4, [sp, #0]
  358aa8:	e782      	b.n	3589b0 <_ZN11MenuManager9updateMapEv+0xac>
  358aaa:	46c0      	nop			(mov r8, r8)
  358aac:	0031b25c 	.word	0x0031b25c
  358ab0:	00000554 	.word	0x00000554
