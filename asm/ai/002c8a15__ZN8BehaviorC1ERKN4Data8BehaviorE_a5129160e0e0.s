/* _ZN8BehaviorC1ERKN4Data8BehaviorE
 * Behavior::Behavior(Data::Behavior const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60753
 * Address: 0x002c8a15  Size: 0x204
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60753
 * Status: analysis listing
 */

002c8a14 <_ZN8BehaviorC1ERKN4Data8BehaviorE>:
  2c8a14:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c8a16:	465f      	mov	r7, fp
  2c8a18:	4656      	mov	r6, sl
  2c8a1a:	464d      	mov	r5, r9
  2c8a1c:	4644      	mov	r4, r8
  2c8a1e:	b4f0      	push	{r4, r5, r6, r7}
  2c8a20:	4a7a      	ldr	r2, [pc, #488]	(2c8c0c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1f8>)
  2c8a22:	4b7b      	ldr	r3, [pc, #492]	(2c8c10 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1fc>)
  2c8a24:	1c06      	adds	r6, r0, #0
  2c8a26:	4691      	mov	r9, r2
  2c8a28:	44f9      	add	r9, pc
  2c8a2a:	4648      	mov	r0, r9
  2c8a2c:	58c3      	ldr	r3, [r0, r3]
  2c8a2e:	2201      	movs	r2, #1
  2c8a30:	4252      	negs	r2, r2
  2c8a32:	3308      	adds	r3, #8
  2c8a34:	6033      	str	r3, [r6, #0]
  2c8a36:	2300      	movs	r3, #0
  2c8a38:	6073      	str	r3, [r6, #4]
  2c8a3a:	60b3      	str	r3, [r6, #8]
  2c8a3c:	61f3      	str	r3, [r6, #28]
  2c8a3e:	6233      	str	r3, [r6, #32]
  2c8a40:	6273      	str	r3, [r6, #36]
  2c8a42:	62b2      	str	r2, [r6, #40]
  2c8a44:	62f3      	str	r3, [r6, #44]
  2c8a46:	69c8      	ldr	r0, [r1, #28]
  2c8a48:	b087      	sub	sp, #28
  2c8a4a:	1c0c      	adds	r4, r1, #0
  2c8a4c:	2800      	cmp	r0, #0
  2c8a4e:	d004      	beq.n	2c8a5a <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x46>
  2c8a50:	6a0b      	ldr	r3, [r1, #32]
  2c8a52:	681b      	ldr	r3, [r3, #0]
  2c8a54:	2b00      	cmp	r3, #0
  2c8a56:	d000      	beq.n	2c8a5a <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x46>
  2c8a58:	e0c9      	b.n	2c8bee <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1da>
  2c8a5a:	6a60      	ldr	r0, [r4, #36]
  2c8a5c:	2800      	cmp	r0, #0
  2c8a5e:	d004      	beq.n	2c8a6a <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x56>
  2c8a60:	6aa3      	ldr	r3, [r4, #40]
  2c8a62:	681b      	ldr	r3, [r3, #0]
  2c8a64:	2b00      	cmp	r3, #0
  2c8a66:	d000      	beq.n	2c8a6a <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x56>
  2c8a68:	e0b3      	b.n	2c8bd2 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1be>
  2c8a6a:	1c32      	adds	r2, r6, #0
  2c8a6c:	320c      	adds	r2, #12
  2c8a6e:	2300      	movs	r3, #0
  2c8a70:	60f3      	str	r3, [r6, #12]
  2c8a72:	6053      	str	r3, [r2, #4]
  2c8a74:	6922      	ldr	r2, [r4, #16]
  2c8a76:	2a00      	cmp	r2, #0
  2c8a78:	d014      	beq.n	2c8aa4 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x90>
  2c8a7a:	2100      	movs	r1, #0
  2c8a7c:	0048      	lsls	r0, r1, #1
  2c8a7e:	1841      	adds	r1, r0, r1
  2c8a80:	6960      	ldr	r0, [r4, #20]
  2c8a82:	00c9      	lsls	r1, r1, #3
  2c8a84:	1841      	adds	r1, r0, r1
  2c8a86:	6848      	ldr	r0, [r1, #4]
  2c8a88:	3001      	adds	r0, #1
  2c8a8a:	d007      	beq.n	2c8a9c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x88>
  2c8a8c:	694a      	ldr	r2, [r1, #20]
  2c8a8e:	3202      	adds	r2, #2
  2c8a90:	0092      	lsls	r2, r2, #2
  2c8a92:	18b2      	adds	r2, r6, r2
  2c8a94:	6851      	ldr	r1, [r2, #4]
  2c8a96:	3101      	adds	r1, #1
  2c8a98:	6051      	str	r1, [r2, #4]
  2c8a9a:	6922      	ldr	r2, [r4, #16]
  2c8a9c:	3301      	adds	r3, #1
  2c8a9e:	1c19      	adds	r1, r3, #0
  2c8aa0:	429a      	cmp	r2, r3
  2c8aa2:	d8eb      	bhi.n	2c8a7c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x68>
  2c8aa4:	1c32      	adds	r2, r6, #0
  2c8aa6:	2300      	movs	r3, #0
  2c8aa8:	a904      	add	r1, sp, #16
  2c8aaa:	3214      	adds	r2, #20
  2c8aac:	6173      	str	r3, [r6, #20]
  2c8aae:	6053      	str	r3, [r2, #4]
  2c8ab0:	604b      	str	r3, [r1, #4]
  2c8ab2:	68f0      	ldr	r0, [r6, #12]
  2c8ab4:	468a      	mov	sl, r1
  2c8ab6:	9304      	str	r3, [sp, #16]
  2c8ab8:	2800      	cmp	r0, #0
  2c8aba:	d000      	beq.n	2c8abe <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xaa>
  2c8abc:	e080      	b.n	2c8bc0 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1ac>
  2c8abe:	6930      	ldr	r0, [r6, #16]
  2c8ac0:	2800      	cmp	r0, #0
  2c8ac2:	d000      	beq.n	2c8ac6 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xb2>
  2c8ac4:	e073      	b.n	2c8bae <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x19a>
  2c8ac6:	6922      	ldr	r2, [r4, #16]
  2c8ac8:	2a00      	cmp	r2, #0
  2c8aca:	d03e      	beq.n	2c8b4a <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x136>
  2c8acc:	4951      	ldr	r1, [pc, #324]	(2c8c14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x200>)
  2c8ace:	2300      	movs	r3, #0
  2c8ad0:	2700      	movs	r7, #0
  2c8ad2:	468b      	mov	fp, r1
  2c8ad4:	44cb      	add	fp, r9
  2c8ad6:	005d      	lsls	r5, r3, #1
  2c8ad8:	18ed      	adds	r5, r5, r3
  2c8ada:	6963      	ldr	r3, [r4, #20]
  2c8adc:	00ed      	lsls	r5, r5, #3
  2c8ade:	195b      	adds	r3, r3, r5
  2c8ae0:	685b      	ldr	r3, [r3, #4]
  2c8ae2:	3301      	adds	r3, #1
  2c8ae4:	d02d      	beq.n	2c8b42 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x12e>
  2c8ae6:	4659      	mov	r1, fp
  2c8ae8:	2249      	movs	r2, #73
  2c8aea:	2301      	movs	r3, #1
  2c8aec:	2014      	movs	r0, #20
  2c8aee:	f7b8 fd17 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8af2:	4680      	mov	r8, r0
  2c8af4:	f7ff fe2e 	bl	2c8754 <_ZN8Behavior5ChildC1Ev>
  2c8af8:	6963      	ldr	r3, [r4, #20]
  2c8afa:	195b      	adds	r3, r3, r5
  2c8afc:	6959      	ldr	r1, [r3, #20]
  2c8afe:	4653      	mov	r3, sl
  2c8b00:	008a      	lsls	r2, r1, #2
  2c8b02:	3104      	adds	r1, #4
  2c8b04:	0089      	lsls	r1, r1, #2
  2c8b06:	9201      	str	r2, [sp, #4]
  2c8b08:	1871      	adds	r1, r6, r1
  2c8b0a:	589a      	ldr	r2, [r3, r2]
  2c8b0c:	6849      	ldr	r1, [r1, #4]
  2c8b0e:	4643      	mov	r3, r8
  2c8b10:	0090      	lsls	r0, r2, #2
  2c8b12:	5043      	str	r3, [r0, r1]
  2c8b14:	9901      	ldr	r1, [sp, #4]
  2c8b16:	3201      	adds	r2, #1
  2c8b18:	4650      	mov	r0, sl
  2c8b1a:	5042      	str	r2, [r0, r1]
  2c8b1c:	6963      	ldr	r3, [r4, #20]
  2c8b1e:	4642      	mov	r2, r8
  2c8b20:	195b      	adds	r3, r3, r5
  2c8b22:	685b      	ldr	r3, [r3, #4]
  2c8b24:	6013      	str	r3, [r2, #0]
  2c8b26:	6963      	ldr	r3, [r4, #20]
  2c8b28:	195b      	adds	r3, r3, r5
  2c8b2a:	691b      	ldr	r3, [r3, #16]
  2c8b2c:	6053      	str	r3, [r2, #4]
  2c8b2e:	6963      	ldr	r3, [r4, #20]
  2c8b30:	195b      	adds	r3, r3, r5
  2c8b32:	6898      	ldr	r0, [r3, #8]
  2c8b34:	2800      	cmp	r0, #0
  2c8b36:	d003      	beq.n	2c8b40 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x12c>
  2c8b38:	68db      	ldr	r3, [r3, #12]
  2c8b3a:	681b      	ldr	r3, [r3, #0]
  2c8b3c:	2b00      	cmp	r3, #0
  2c8b3e:	d126      	bne.n	2c8b8e <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x17a>
  2c8b40:	6922      	ldr	r2, [r4, #16]
  2c8b42:	3701      	adds	r7, #1
  2c8b44:	1c3b      	adds	r3, r7, #0
  2c8b46:	42ba      	cmp	r2, r7
  2c8b48:	d8c5      	bhi.n	2c8ad6 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xc2>
  2c8b4a:	6ae3      	ldr	r3, [r4, #44]
  2c8b4c:	6333      	str	r3, [r6, #48]
  2c8b4e:	6b63      	ldr	r3, [r4, #52]
  2c8b50:	6373      	str	r3, [r6, #52]
  2c8b52:	6b23      	ldr	r3, [r4, #48]
  2c8b54:	63b3      	str	r3, [r6, #56]
  2c8b56:	6863      	ldr	r3, [r4, #4]
  2c8b58:	62b3      	str	r3, [r6, #40]
  2c8b5a:	68a0      	ldr	r0, [r4, #8]
  2c8b5c:	2800      	cmp	r0, #0
  2c8b5e:	d00e      	beq.n	2c8b7e <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x16a>
  2c8b60:	492c      	ldr	r1, [pc, #176]	(2c8c14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x200>)
  2c8b62:	225e      	movs	r2, #94
  2c8b64:	2302      	movs	r3, #2
  2c8b66:	4449      	add	r1, r9
  2c8b68:	3001      	adds	r0, #1
  2c8b6a:	f7b8 fcd9 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8b6e:	63f0      	str	r0, [r6, #60]
  2c8b70:	68e1      	ldr	r1, [r4, #12]
  2c8b72:	f7b5 ef46 	blx	27ea00 <_stack+0x1fea00>
  2c8b76:	6bf2      	ldr	r2, [r6, #60]
  2c8b78:	68a3      	ldr	r3, [r4, #8]
  2c8b7a:	2100      	movs	r1, #0
  2c8b7c:	54d1      	strb	r1, [r2, r3]
  2c8b7e:	b007      	add	sp, #28
  2c8b80:	1c30      	adds	r0, r6, #0
  2c8b82:	bc3c      	pop	{r2, r3, r4, r5}
  2c8b84:	4690      	mov	r8, r2
  2c8b86:	4699      	mov	r9, r3
  2c8b88:	46a2      	mov	sl, r4
  2c8b8a:	46ab      	mov	fp, r5
  2c8b8c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c8b8e:	4659      	mov	r1, fp
  2c8b90:	2250      	movs	r2, #80
  2c8b92:	2302      	movs	r3, #2
  2c8b94:	0080      	lsls	r0, r0, #2
  2c8b96:	f7b8 fcc3 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8b9a:	4643      	mov	r3, r8
  2c8b9c:	60d8      	str	r0, [r3, #12]
  2c8b9e:	6963      	ldr	r3, [r4, #20]
  2c8ba0:	195d      	adds	r5, r3, r5
  2c8ba2:	68aa      	ldr	r2, [r5, #8]
  2c8ba4:	68e9      	ldr	r1, [r5, #12]
  2c8ba6:	0092      	lsls	r2, r2, #2
  2c8ba8:	f7b6 e880 	blx	27ecac <_stack+0x1fecac>
  2c8bac:	e7c8      	b.n	2c8b40 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x12c>
  2c8bae:	4919      	ldr	r1, [pc, #100]	(2c8c14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x200>)
  2c8bb0:	0080      	lsls	r0, r0, #2
  2c8bb2:	2242      	movs	r2, #66
  2c8bb4:	4449      	add	r1, r9
  2c8bb6:	2302      	movs	r3, #2
  2c8bb8:	f7b8 fcb2 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8bbc:	61b0      	str	r0, [r6, #24]
  2c8bbe:	e782      	b.n	2c8ac6 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xb2>
  2c8bc0:	4914      	ldr	r1, [pc, #80]	(2c8c14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x200>)
  2c8bc2:	0080      	lsls	r0, r0, #2
  2c8bc4:	2242      	movs	r2, #66
  2c8bc6:	4449      	add	r1, r9
  2c8bc8:	2302      	movs	r3, #2
  2c8bca:	f7b8 fca9 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8bce:	6170      	str	r0, [r6, #20]
  2c8bd0:	e775      	b.n	2c8abe <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xaa>
  2c8bd2:	4910      	ldr	r1, [pc, #64]	(2c8c14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x200>)
  2c8bd4:	2229      	movs	r2, #41
  2c8bd6:	2302      	movs	r3, #2
  2c8bd8:	4449      	add	r1, r9
  2c8bda:	0080      	lsls	r0, r0, #2
  2c8bdc:	f7b8 fca0 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8be0:	60b0      	str	r0, [r6, #8]
  2c8be2:	6a62      	ldr	r2, [r4, #36]
  2c8be4:	6aa1      	ldr	r1, [r4, #40]
  2c8be6:	0092      	lsls	r2, r2, #2
  2c8be8:	f7b6 e860 	blx	27ecac <_stack+0x1fecac>
  2c8bec:	e73d      	b.n	2c8a6a <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x56>
  2c8bee:	4909      	ldr	r1, [pc, #36]	(2c8c14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x200>)
  2c8bf0:	2224      	movs	r2, #36
  2c8bf2:	2302      	movs	r3, #2
  2c8bf4:	4449      	add	r1, r9
  2c8bf6:	0080      	lsls	r0, r0, #2
  2c8bf8:	f7b8 fc92 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8bfc:	6070      	str	r0, [r6, #4]
  2c8bfe:	69e2      	ldr	r2, [r4, #28]
  2c8c00:	6a21      	ldr	r1, [r4, #32]
  2c8c02:	0092      	lsls	r2, r2, #2
  2c8c04:	f7b6 e852 	blx	27ecac <_stack+0x1fecac>
  2c8c08:	e727      	b.n	2c8a5a <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x46>
  2c8c0a:	46c0      	nop			(mov r8, r8)
  2c8c0c:	003ab15c 	.word	0x003ab15c
  2c8c10:	000016a0 	.word	0x000016a0
  2c8c14:	fff46c40 	.word	0xfff46c40
