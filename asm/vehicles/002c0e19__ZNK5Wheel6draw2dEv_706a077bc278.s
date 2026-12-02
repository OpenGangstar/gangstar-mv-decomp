/* _ZNK5Wheel6draw2dEv
 * Wheel::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56477
 * Address: 0x002c0e19  Size: 0x200
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56477
 * Status: analysis listing
 */

002c0e18 <_ZNK5Wheel6draw2dEv>:
  2c0e18:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0e1a:	465f      	mov	r7, fp
  2c0e1c:	4656      	mov	r6, sl
  2c0e1e:	464d      	mov	r5, r9
  2c0e20:	4644      	mov	r4, r8
  2c0e22:	b4f0      	push	{r4, r5, r6, r7}
  2c0e24:	4e7a      	ldr	r6, [pc, #488]	(2c1010 <_ZNK5Wheel6draw2dEv+0x1f8>)
  2c0e26:	68c3      	ldr	r3, [r0, #12]
  2c0e28:	b0ad      	sub	sp, #180
  2c0e2a:	447e      	add	r6, pc
  2c0e2c:	1c05      	adds	r5, r0, #0
  2c0e2e:	07da      	lsls	r2, r3, #31
  2c0e30:	d400      	bmi.n	2c0e34 <_ZNK5Wheel6draw2dEv+0x1c>
  2c0e32:	e0e3      	b.n	2c0ffc <_ZNK5Wheel6draw2dEv+0x1e4>
  2c0e34:	079a      	lsls	r2, r3, #30
  2c0e36:	d400      	bmi.n	2c0e3a <_ZNK5Wheel6draw2dEv+0x22>
  2c0e38:	e0e7      	b.n	2c100a <_ZNK5Wheel6draw2dEv+0x1f2>
  2c0e3a:	6dc3      	ldr	r3, [r0, #92]
  2c0e3c:	469a      	mov	sl, r3
  2c0e3e:	2358      	movs	r3, #88
  2c0e40:	5cc2      	ldrb	r2, [r0, r3]
  2c0e42:	2301      	movs	r3, #1
  2c0e44:	4053      	eors	r3, r2
  2c0e46:	061b      	lsls	r3, r3, #24
  2c0e48:	2b00      	cmp	r3, #0
  2c0e4a:	d004      	beq.n	2c0e56 <_ZNK5Wheel6draw2dEv+0x3e>
  2c0e4c:	2280      	movs	r2, #128
  2c0e4e:	0612      	lsls	r2, r2, #24
  2c0e50:	1c13      	adds	r3, r2, #0
  2c0e52:	4453      	add	r3, sl
  2c0e54:	469a      	mov	sl, r3
  2c0e56:	6b29      	ldr	r1, [r5, #48]
  2c0e58:	6ae8      	ldr	r0, [r5, #44]
  2c0e5a:	f0a2 fb1d 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2c0e5e:	1c03      	adds	r3, r0, #0
  2c0e60:	7d59      	ldrb	r1, [r3, #21]
  2c0e62:	7d1a      	ldrb	r2, [r3, #20]
  2c0e64:	6ae8      	ldr	r0, [r5, #44]
  2c0e66:	0209      	lsls	r1, r1, #8
  2c0e68:	4311      	orrs	r1, r2
  2c0e6a:	0409      	lsls	r1, r1, #16
  2c0e6c:	1409      	asrs	r1, r1, #16
  2c0e6e:	f0a2 fb1b 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2c0e72:	1c04      	adds	r4, r0, #0
  2c0e74:	7861      	ldrb	r1, [r4, #1]
  2c0e76:	7823      	ldrb	r3, [r4, #0]
  2c0e78:	6ae8      	ldr	r0, [r5, #44]
  2c0e7a:	0209      	lsls	r1, r1, #8
  2c0e7c:	4319      	orrs	r1, r3
  2c0e7e:	f0a2 fb19 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2c0e82:	7983      	ldrb	r3, [r0, #6]
  2c0e84:	1c07      	adds	r7, r0, #0
  2c0e86:	79c0      	ldrb	r0, [r0, #7]
  2c0e88:	78a2      	ldrb	r2, [r4, #2]
  2c0e8a:	0200      	lsls	r0, r0, #8
  2c0e8c:	4318      	orrs	r0, r3
  2c0e8e:	78e3      	ldrb	r3, [r4, #3]
  2c0e90:	0400      	lsls	r0, r0, #16
  2c0e92:	1440      	asrs	r0, r0, #17
  2c0e94:	021b      	lsls	r3, r3, #8
  2c0e96:	4313      	orrs	r3, r2
  2c0e98:	041b      	lsls	r3, r3, #16
  2c0e9a:	141b      	asrs	r3, r3, #16
  2c0e9c:	18c0      	adds	r0, r0, r3
  2c0e9e:	f7bd ef78 	blx	27ed90 <_stack+0x1fed90>
  2c0ea2:	9004      	str	r0, [sp, #16]
  2c0ea4:	7a78      	ldrb	r0, [r7, #9]
  2c0ea6:	7a3b      	ldrb	r3, [r7, #8]
  2c0ea8:	7922      	ldrb	r2, [r4, #4]
  2c0eaa:	0200      	lsls	r0, r0, #8
  2c0eac:	4318      	orrs	r0, r3
  2c0eae:	7963      	ldrb	r3, [r4, #5]
  2c0eb0:	0400      	lsls	r0, r0, #16
  2c0eb2:	1440      	asrs	r0, r0, #17
  2c0eb4:	021b      	lsls	r3, r3, #8
  2c0eb6:	4313      	orrs	r3, r2
  2c0eb8:	041b      	lsls	r3, r3, #16
  2c0eba:	141b      	asrs	r3, r3, #16
  2c0ebc:	18c0      	adds	r0, r0, r3
  2c0ebe:	f7bd ef68 	blx	27ed90 <_stack+0x1fed90>
  2c0ec2:	ac18      	add	r4, sp, #96
  2c0ec4:	2340      	movs	r3, #64
  2c0ec6:	469b      	mov	fp, r3
  2c0ec8:	9005      	str	r0, [sp, #20]
  2c0eca:	2100      	movs	r1, #0
  2c0ecc:	1c20      	adds	r0, r4, #0
  2c0ece:	2240      	movs	r2, #64
  2c0ed0:	f7bd ed42 	blx	27e958 <_stack+0x1fe958>
  2c0ed4:	27fe      	movs	r7, #254
  2c0ed6:	2301      	movs	r3, #1
  2c0ed8:	465a      	mov	r2, fp
  2c0eda:	05bf      	lsls	r7, r7, #22
  2c0edc:	54a3      	strb	r3, [r4, r2]
  2c0ede:	a929      	add	r1, sp, #164
  2c0ee0:	2200      	movs	r2, #0
  2c0ee2:	4653      	mov	r3, sl
  2c0ee4:	6167      	str	r7, [r4, #20]
  2c0ee6:	62a7      	str	r7, [r4, #40]
  2c0ee8:	63e7      	str	r7, [r4, #60]
  2c0eea:	9718      	str	r7, [sp, #96]
  2c0eec:	1c20      	adds	r0, r4, #0
  2c0eee:	604a      	str	r2, [r1, #4]
  2c0ef0:	608b      	str	r3, [r1, #8]
  2c0ef2:	4690      	mov	r8, r2
  2c0ef4:	9229      	str	r2, [sp, #164]
  2c0ef6:	f7fe f8bf 	bl	2bf078 <_ZN6glitch4core8CMatrix4IfE18setRotationRadiansERKNS0_8vector3dIfEE>
  2c0efa:	9a04      	ldr	r2, [sp, #16]
  2c0efc:	9b05      	ldr	r3, [sp, #20]
  2c0efe:	9918      	ldr	r1, [sp, #96]
  2c0f00:	4692      	mov	sl, r2
  2c0f02:	2280      	movs	r2, #128
  2c0f04:	0612      	lsls	r2, r2, #24
  2c0f06:	4492      	add	sl, r2
  2c0f08:	4699      	mov	r9, r3
  2c0f0a:	2380      	movs	r3, #128
  2c0f0c:	061b      	lsls	r3, r3, #24
  2c0f0e:	4650      	mov	r0, sl
  2c0f10:	4499      	add	r9, r3
  2c0f12:	f7be e93c 	blx	27f18c <_stack+0x1ff18c>
  2c0f16:	6921      	ldr	r1, [r4, #16]
  2c0f18:	9002      	str	r0, [sp, #8]
  2c0f1a:	4648      	mov	r0, r9
  2c0f1c:	f7be e936 	blx	27f18c <_stack+0x1ff18c>
  2c0f20:	1c01      	adds	r1, r0, #0
  2c0f22:	9802      	ldr	r0, [sp, #8]
  2c0f24:	f7be e85a 	blx	27efdc <_stack+0x1fefdc>
  2c0f28:	4641      	mov	r1, r8
  2c0f2a:	9002      	str	r0, [sp, #8]
  2c0f2c:	6a20      	ldr	r0, [r4, #32]
  2c0f2e:	f7be e92e 	blx	27f18c <_stack+0x1ff18c>
  2c0f32:	1c01      	adds	r1, r0, #0
  2c0f34:	9802      	ldr	r0, [sp, #8]
  2c0f36:	f7be e852 	blx	27efdc <_stack+0x1fefdc>
  2c0f3a:	6861      	ldr	r1, [r4, #4]
  2c0f3c:	9002      	str	r0, [sp, #8]
  2c0f3e:	4650      	mov	r0, sl
  2c0f40:	f7be e924 	blx	27f18c <_stack+0x1ff18c>
  2c0f44:	6961      	ldr	r1, [r4, #20]
  2c0f46:	9003      	str	r0, [sp, #12]
  2c0f48:	4648      	mov	r0, r9
  2c0f4a:	f7be e920 	blx	27f18c <_stack+0x1ff18c>
  2c0f4e:	1c01      	adds	r1, r0, #0
  2c0f50:	9803      	ldr	r0, [sp, #12]
  2c0f52:	f7be e844 	blx	27efdc <_stack+0x1fefdc>
  2c0f56:	4641      	mov	r1, r8
  2c0f58:	9003      	str	r0, [sp, #12]
  2c0f5a:	6a60      	ldr	r0, [r4, #36]
  2c0f5c:	f7be e916 	blx	27f18c <_stack+0x1ff18c>
  2c0f60:	1c01      	adds	r1, r0, #0
  2c0f62:	9803      	ldr	r0, [sp, #12]
  2c0f64:	f7be e83a 	blx	27efdc <_stack+0x1fefdc>
  2c0f68:	68a1      	ldr	r1, [r4, #8]
  2c0f6a:	9003      	str	r0, [sp, #12]
  2c0f6c:	4650      	mov	r0, sl
  2c0f6e:	f7be e90e 	blx	27f18c <_stack+0x1ff18c>
  2c0f72:	69a1      	ldr	r1, [r4, #24]
  2c0f74:	4682      	mov	sl, r0
  2c0f76:	4648      	mov	r0, r9
  2c0f78:	f7be e908 	blx	27f18c <_stack+0x1ff18c>
  2c0f7c:	1c01      	adds	r1, r0, #0
  2c0f7e:	4650      	mov	r0, sl
  2c0f80:	f7be e82c 	blx	27efdc <_stack+0x1fefdc>
  2c0f84:	4641      	mov	r1, r8
  2c0f86:	4682      	mov	sl, r0
  2c0f88:	6aa0      	ldr	r0, [r4, #40]
  2c0f8a:	f7be e900 	blx	27f18c <_stack+0x1ff18c>
  2c0f8e:	1c01      	adds	r1, r0, #0
  2c0f90:	4650      	mov	r0, sl
  2c0f92:	f7be e824 	blx	27efdc <_stack+0x1fefdc>
  2c0f96:	2300      	movs	r3, #0
  2c0f98:	465a      	mov	r2, fp
  2c0f9a:	54a3      	strb	r3, [r4, r2]
  2c0f9c:	9902      	ldr	r1, [sp, #8]
  2c0f9e:	4682      	mov	sl, r0
  2c0fa0:	9804      	ldr	r0, [sp, #16]
  2c0fa2:	f7be e81c 	blx	27efdc <_stack+0x1fefdc>
  2c0fa6:	6320      	str	r0, [r4, #48]
  2c0fa8:	9903      	ldr	r1, [sp, #12]
  2c0faa:	9805      	ldr	r0, [sp, #20]
  2c0fac:	f7be e816 	blx	27efdc <_stack+0x1fefdc>
  2c0fb0:	4641      	mov	r1, r8
  2c0fb2:	6360      	str	r0, [r4, #52]
  2c0fb4:	4650      	mov	r0, sl
  2c0fb6:	f7be e812 	blx	27efdc <_stack+0x1fefdc>
  2c0fba:	4b16      	ldr	r3, [pc, #88]	(2c1014 <_ZNK5Wheel6draw2dEv+0x1fc>)
  2c0fbc:	63a0      	str	r0, [r4, #56]
  2c0fbe:	1c21      	adds	r1, r4, #0
  2c0fc0:	58f6      	ldr	r6, [r6, r3]
  2c0fc2:	2241      	movs	r2, #65
  2c0fc4:	ac07      	add	r4, sp, #28
  2c0fc6:	1c30      	adds	r0, r6, #0
  2c0fc8:	f7bd ee70 	blx	27ecac <_stack+0x1fecac>
  2c0fcc:	2200      	movs	r2, #0
  2c0fce:	2300      	movs	r3, #0
  2c0fd0:	6ae8      	ldr	r0, [r5, #44]
  2c0fd2:	6b29      	ldr	r1, [r5, #48]
  2c0fd4:	9200      	str	r2, [sp, #0]
  2c0fd6:	f0a3 fbf5 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2c0fda:	2100      	movs	r1, #0
  2c0fdc:	2240      	movs	r2, #64
  2c0fde:	1c20      	adds	r0, r4, #0
  2c0fe0:	f7bd ecba 	blx	27e958 <_stack+0x1fe958>
  2c0fe4:	2201      	movs	r2, #1
  2c0fe6:	465b      	mov	r3, fp
  2c0fe8:	54e2      	strb	r2, [r4, r3]
  2c0fea:	6167      	str	r7, [r4, #20]
  2c0fec:	62a7      	str	r7, [r4, #40]
  2c0fee:	63e7      	str	r7, [r4, #60]
  2c0ff0:	1c30      	adds	r0, r6, #0
  2c0ff2:	1c21      	adds	r1, r4, #0
  2c0ff4:	2241      	movs	r2, #65
  2c0ff6:	9707      	str	r7, [sp, #28]
  2c0ff8:	f7bd ee58 	blx	27ecac <_stack+0x1fecac>
  2c0ffc:	b02d      	add	sp, #180
  2c0ffe:	bc3c      	pop	{r2, r3, r4, r5}
  2c1000:	4690      	mov	r8, r2
  2c1002:	4699      	mov	r9, r3
  2c1004:	46a2      	mov	sl, r4
  2c1006:	46ab      	mov	fp, r5
  2c1008:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c100a:	f7f9 fdad 	bl	2bab68 <_ZNK10HudElement6draw2dEv>
  2c100e:	e7f5      	b.n	2c0ffc <_ZNK5Wheel6draw2dEv+0x1e4>
  2c1010:	003b2d5a 	.word	0x003b2d5a
  2c1014:	00001020 	.word	0x00001020
