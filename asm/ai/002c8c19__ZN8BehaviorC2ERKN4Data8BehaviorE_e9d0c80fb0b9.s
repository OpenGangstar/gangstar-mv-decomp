/* _ZN8BehaviorC2ERKN4Data8BehaviorE
 * Behavior::Behavior(Data::Behavior const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49657
 * Address: 0x002c8c19  Size: 0x204
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49657
 * Status: analysis listing
 */

002c8c18 <_ZN8BehaviorC2ERKN4Data8BehaviorE>:
  2c8c18:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c8c1a:	465f      	mov	r7, fp
  2c8c1c:	4656      	mov	r6, sl
  2c8c1e:	464d      	mov	r5, r9
  2c8c20:	4644      	mov	r4, r8
  2c8c22:	b4f0      	push	{r4, r5, r6, r7}
  2c8c24:	4a7a      	ldr	r2, [pc, #488]	(2c8e10 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1f8>)
  2c8c26:	4b7b      	ldr	r3, [pc, #492]	(2c8e14 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1fc>)
  2c8c28:	1c06      	adds	r6, r0, #0
  2c8c2a:	4691      	mov	r9, r2
  2c8c2c:	44f9      	add	r9, pc
  2c8c2e:	4648      	mov	r0, r9
  2c8c30:	58c3      	ldr	r3, [r0, r3]
  2c8c32:	2201      	movs	r2, #1
  2c8c34:	4252      	negs	r2, r2
  2c8c36:	3308      	adds	r3, #8
  2c8c38:	6033      	str	r3, [r6, #0]
  2c8c3a:	2300      	movs	r3, #0
  2c8c3c:	6073      	str	r3, [r6, #4]
  2c8c3e:	60b3      	str	r3, [r6, #8]
  2c8c40:	61f3      	str	r3, [r6, #28]
  2c8c42:	6233      	str	r3, [r6, #32]
  2c8c44:	6273      	str	r3, [r6, #36]
  2c8c46:	62b2      	str	r2, [r6, #40]
  2c8c48:	62f3      	str	r3, [r6, #44]
  2c8c4a:	69c8      	ldr	r0, [r1, #28]
  2c8c4c:	b087      	sub	sp, #28
  2c8c4e:	1c0c      	adds	r4, r1, #0
  2c8c50:	2800      	cmp	r0, #0
  2c8c52:	d004      	beq.n	2c8c5e <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x46>
  2c8c54:	6a0b      	ldr	r3, [r1, #32]
  2c8c56:	681b      	ldr	r3, [r3, #0]
  2c8c58:	2b00      	cmp	r3, #0
  2c8c5a:	d000      	beq.n	2c8c5e <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x46>
  2c8c5c:	e0c9      	b.n	2c8df2 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1da>
  2c8c5e:	6a60      	ldr	r0, [r4, #36]
  2c8c60:	2800      	cmp	r0, #0
  2c8c62:	d004      	beq.n	2c8c6e <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x56>
  2c8c64:	6aa3      	ldr	r3, [r4, #40]
  2c8c66:	681b      	ldr	r3, [r3, #0]
  2c8c68:	2b00      	cmp	r3, #0
  2c8c6a:	d000      	beq.n	2c8c6e <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x56>
  2c8c6c:	e0b3      	b.n	2c8dd6 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1be>
  2c8c6e:	1c32      	adds	r2, r6, #0
  2c8c70:	320c      	adds	r2, #12
  2c8c72:	2300      	movs	r3, #0
  2c8c74:	60f3      	str	r3, [r6, #12]
  2c8c76:	6053      	str	r3, [r2, #4]
  2c8c78:	6922      	ldr	r2, [r4, #16]
  2c8c7a:	2a00      	cmp	r2, #0
  2c8c7c:	d014      	beq.n	2c8ca8 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x90>
  2c8c7e:	2100      	movs	r1, #0
  2c8c80:	0048      	lsls	r0, r1, #1
  2c8c82:	1841      	adds	r1, r0, r1
  2c8c84:	6960      	ldr	r0, [r4, #20]
  2c8c86:	00c9      	lsls	r1, r1, #3
  2c8c88:	1841      	adds	r1, r0, r1
  2c8c8a:	6848      	ldr	r0, [r1, #4]
  2c8c8c:	3001      	adds	r0, #1
  2c8c8e:	d007      	beq.n	2c8ca0 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x88>
  2c8c90:	694a      	ldr	r2, [r1, #20]
  2c8c92:	3202      	adds	r2, #2
  2c8c94:	0092      	lsls	r2, r2, #2
  2c8c96:	18b2      	adds	r2, r6, r2
  2c8c98:	6851      	ldr	r1, [r2, #4]
  2c8c9a:	3101      	adds	r1, #1
  2c8c9c:	6051      	str	r1, [r2, #4]
  2c8c9e:	6922      	ldr	r2, [r4, #16]
  2c8ca0:	3301      	adds	r3, #1
  2c8ca2:	1c19      	adds	r1, r3, #0
  2c8ca4:	429a      	cmp	r2, r3
  2c8ca6:	d8eb      	bhi.n	2c8c80 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x68>
  2c8ca8:	1c32      	adds	r2, r6, #0
  2c8caa:	2300      	movs	r3, #0
  2c8cac:	a904      	add	r1, sp, #16
  2c8cae:	3214      	adds	r2, #20
  2c8cb0:	6173      	str	r3, [r6, #20]
  2c8cb2:	6053      	str	r3, [r2, #4]
  2c8cb4:	604b      	str	r3, [r1, #4]
  2c8cb6:	68f0      	ldr	r0, [r6, #12]
  2c8cb8:	468a      	mov	sl, r1
  2c8cba:	9304      	str	r3, [sp, #16]
  2c8cbc:	2800      	cmp	r0, #0
  2c8cbe:	d000      	beq.n	2c8cc2 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xaa>
  2c8cc0:	e080      	b.n	2c8dc4 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1ac>
  2c8cc2:	6930      	ldr	r0, [r6, #16]
  2c8cc4:	2800      	cmp	r0, #0
  2c8cc6:	d000      	beq.n	2c8cca <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xb2>
  2c8cc8:	e073      	b.n	2c8db2 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x19a>
  2c8cca:	6922      	ldr	r2, [r4, #16]
  2c8ccc:	2a00      	cmp	r2, #0
  2c8cce:	d03e      	beq.n	2c8d4e <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x136>
  2c8cd0:	4951      	ldr	r1, [pc, #324]	(2c8e18 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x200>)
  2c8cd2:	2300      	movs	r3, #0
  2c8cd4:	2700      	movs	r7, #0
  2c8cd6:	468b      	mov	fp, r1
  2c8cd8:	44cb      	add	fp, r9
  2c8cda:	005d      	lsls	r5, r3, #1
  2c8cdc:	18ed      	adds	r5, r5, r3
  2c8cde:	6963      	ldr	r3, [r4, #20]
  2c8ce0:	00ed      	lsls	r5, r5, #3
  2c8ce2:	195b      	adds	r3, r3, r5
  2c8ce4:	685b      	ldr	r3, [r3, #4]
  2c8ce6:	3301      	adds	r3, #1
  2c8ce8:	d02d      	beq.n	2c8d46 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x12e>
  2c8cea:	4659      	mov	r1, fp
  2c8cec:	2249      	movs	r2, #73
  2c8cee:	2301      	movs	r3, #1
  2c8cf0:	2014      	movs	r0, #20
  2c8cf2:	f7b8 fc15 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8cf6:	4680      	mov	r8, r0
  2c8cf8:	f7ff fd2c 	bl	2c8754 <_ZN8Behavior5ChildC1Ev>
  2c8cfc:	6963      	ldr	r3, [r4, #20]
  2c8cfe:	195b      	adds	r3, r3, r5
  2c8d00:	6959      	ldr	r1, [r3, #20]
  2c8d02:	4653      	mov	r3, sl
  2c8d04:	008a      	lsls	r2, r1, #2
  2c8d06:	3104      	adds	r1, #4
  2c8d08:	0089      	lsls	r1, r1, #2
  2c8d0a:	9201      	str	r2, [sp, #4]
  2c8d0c:	1871      	adds	r1, r6, r1
  2c8d0e:	589a      	ldr	r2, [r3, r2]
  2c8d10:	6849      	ldr	r1, [r1, #4]
  2c8d12:	4643      	mov	r3, r8
  2c8d14:	0090      	lsls	r0, r2, #2
  2c8d16:	5043      	str	r3, [r0, r1]
  2c8d18:	9901      	ldr	r1, [sp, #4]
  2c8d1a:	3201      	adds	r2, #1
  2c8d1c:	4650      	mov	r0, sl
  2c8d1e:	5042      	str	r2, [r0, r1]
  2c8d20:	6963      	ldr	r3, [r4, #20]
  2c8d22:	4642      	mov	r2, r8
  2c8d24:	195b      	adds	r3, r3, r5
  2c8d26:	685b      	ldr	r3, [r3, #4]
  2c8d28:	6013      	str	r3, [r2, #0]
  2c8d2a:	6963      	ldr	r3, [r4, #20]
  2c8d2c:	195b      	adds	r3, r3, r5
  2c8d2e:	691b      	ldr	r3, [r3, #16]
  2c8d30:	6053      	str	r3, [r2, #4]
  2c8d32:	6963      	ldr	r3, [r4, #20]
  2c8d34:	195b      	adds	r3, r3, r5
  2c8d36:	6898      	ldr	r0, [r3, #8]
  2c8d38:	2800      	cmp	r0, #0
  2c8d3a:	d003      	beq.n	2c8d44 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x12c>
  2c8d3c:	68db      	ldr	r3, [r3, #12]
  2c8d3e:	681b      	ldr	r3, [r3, #0]
  2c8d40:	2b00      	cmp	r3, #0
  2c8d42:	d126      	bne.n	2c8d92 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x17a>
  2c8d44:	6922      	ldr	r2, [r4, #16]
  2c8d46:	3701      	adds	r7, #1
  2c8d48:	1c3b      	adds	r3, r7, #0
  2c8d4a:	42ba      	cmp	r2, r7
  2c8d4c:	d8c5      	bhi.n	2c8cda <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xc2>
  2c8d4e:	6ae3      	ldr	r3, [r4, #44]
  2c8d50:	6333      	str	r3, [r6, #48]
  2c8d52:	6b63      	ldr	r3, [r4, #52]
  2c8d54:	6373      	str	r3, [r6, #52]
  2c8d56:	6b23      	ldr	r3, [r4, #48]
  2c8d58:	63b3      	str	r3, [r6, #56]
  2c8d5a:	6863      	ldr	r3, [r4, #4]
  2c8d5c:	62b3      	str	r3, [r6, #40]
  2c8d5e:	68a0      	ldr	r0, [r4, #8]
  2c8d60:	2800      	cmp	r0, #0
  2c8d62:	d00e      	beq.n	2c8d82 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x16a>
  2c8d64:	492c      	ldr	r1, [pc, #176]	(2c8e18 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x200>)
  2c8d66:	225e      	movs	r2, #94
  2c8d68:	2302      	movs	r3, #2
  2c8d6a:	4449      	add	r1, r9
  2c8d6c:	3001      	adds	r0, #1
  2c8d6e:	f7b8 fbd7 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8d72:	63f0      	str	r0, [r6, #60]
  2c8d74:	68e1      	ldr	r1, [r4, #12]
  2c8d76:	f7b5 ee44 	blx	27ea00 <_stack+0x1fea00>
  2c8d7a:	6bf2      	ldr	r2, [r6, #60]
  2c8d7c:	68a3      	ldr	r3, [r4, #8]
  2c8d7e:	2100      	movs	r1, #0
  2c8d80:	54d1      	strb	r1, [r2, r3]
  2c8d82:	b007      	add	sp, #28
  2c8d84:	1c30      	adds	r0, r6, #0
  2c8d86:	bc3c      	pop	{r2, r3, r4, r5}
  2c8d88:	4690      	mov	r8, r2
  2c8d8a:	4699      	mov	r9, r3
  2c8d8c:	46a2      	mov	sl, r4
  2c8d8e:	46ab      	mov	fp, r5
  2c8d90:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c8d92:	4659      	mov	r1, fp
  2c8d94:	2250      	movs	r2, #80
  2c8d96:	2302      	movs	r3, #2
  2c8d98:	0080      	lsls	r0, r0, #2
  2c8d9a:	f7b8 fbc1 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8d9e:	4643      	mov	r3, r8
  2c8da0:	60d8      	str	r0, [r3, #12]
  2c8da2:	6963      	ldr	r3, [r4, #20]
  2c8da4:	195d      	adds	r5, r3, r5
  2c8da6:	68aa      	ldr	r2, [r5, #8]
  2c8da8:	68e9      	ldr	r1, [r5, #12]
  2c8daa:	0092      	lsls	r2, r2, #2
  2c8dac:	f7b5 ef7e 	blx	27ecac <_stack+0x1fecac>
  2c8db0:	e7c8      	b.n	2c8d44 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x12c>
  2c8db2:	4919      	ldr	r1, [pc, #100]	(2c8e18 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x200>)
  2c8db4:	0080      	lsls	r0, r0, #2
  2c8db6:	2242      	movs	r2, #66
  2c8db8:	4449      	add	r1, r9
  2c8dba:	2302      	movs	r3, #2
  2c8dbc:	f7b8 fbb0 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8dc0:	61b0      	str	r0, [r6, #24]
  2c8dc2:	e782      	b.n	2c8cca <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xb2>
  2c8dc4:	4914      	ldr	r1, [pc, #80]	(2c8e18 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x200>)
  2c8dc6:	0080      	lsls	r0, r0, #2
  2c8dc8:	2242      	movs	r2, #66
  2c8dca:	4449      	add	r1, r9
  2c8dcc:	2302      	movs	r3, #2
  2c8dce:	f7b8 fba7 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8dd2:	6170      	str	r0, [r6, #20]
  2c8dd4:	e775      	b.n	2c8cc2 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xaa>
  2c8dd6:	4910      	ldr	r1, [pc, #64]	(2c8e18 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x200>)
  2c8dd8:	2229      	movs	r2, #41
  2c8dda:	2302      	movs	r3, #2
  2c8ddc:	4449      	add	r1, r9
  2c8dde:	0080      	lsls	r0, r0, #2
  2c8de0:	f7b8 fb9e 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8de4:	60b0      	str	r0, [r6, #8]
  2c8de6:	6a62      	ldr	r2, [r4, #36]
  2c8de8:	6aa1      	ldr	r1, [r4, #40]
  2c8dea:	0092      	lsls	r2, r2, #2
  2c8dec:	f7b5 ef5e 	blx	27ecac <_stack+0x1fecac>
  2c8df0:	e73d      	b.n	2c8c6e <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x56>
  2c8df2:	4909      	ldr	r1, [pc, #36]	(2c8e18 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x200>)
  2c8df4:	2224      	movs	r2, #36
  2c8df6:	2302      	movs	r3, #2
  2c8df8:	4449      	add	r1, r9
  2c8dfa:	0080      	lsls	r0, r0, #2
  2c8dfc:	f7b8 fb90 	bl	281520 <_Z11CustomAllocjPKcii>
  2c8e00:	6070      	str	r0, [r6, #4]
  2c8e02:	69e2      	ldr	r2, [r4, #28]
  2c8e04:	6a21      	ldr	r1, [r4, #32]
  2c8e06:	0092      	lsls	r2, r2, #2
  2c8e08:	f7b5 ef50 	blx	27ecac <_stack+0x1fecac>
  2c8e0c:	e727      	b.n	2c8c5e <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x46>
  2c8e0e:	46c0      	nop			(mov r8, r8)
  2c8e10:	003aaf58 	.word	0x003aaf58
  2c8e14:	000016a0 	.word	0x000016a0
  2c8e18:	fff46c40 	.word	0xfff46c40
