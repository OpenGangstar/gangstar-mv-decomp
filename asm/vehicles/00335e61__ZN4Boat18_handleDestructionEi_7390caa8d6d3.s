/* _ZN4Boat18_handleDestructionEi
 * Boat::_handleDestruction(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53320
 * Address: 0x00335e61  Size: 0x344
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53320
 * Status: analysis listing
 */

00335e60 <_ZN4Boat18_handleDestructionEi>:
  335e60:	b5f0      	push	{r4, r5, r6, r7, lr}
  335e62:	4657      	mov	r7, sl
  335e64:	464e      	mov	r6, r9
  335e66:	4645      	mov	r5, r8
  335e68:	b4e0      	push	{r5, r6, r7}
  335e6a:	23b2      	movs	r3, #178
  335e6c:	009b      	lsls	r3, r3, #2
  335e6e:	58c3      	ldr	r3, [r0, r3]
  335e70:	b092      	sub	sp, #72
  335e72:	1c04      	adds	r4, r0, #0
  335e74:	1c0d      	adds	r5, r1, #0
  335e76:	2b00      	cmp	r3, #0
  335e78:	d100      	bne.n	335e7c <_ZN4Boat18_handleDestructionEi+0x1c>
  335e7a:	e0c6      	b.n	33600a <_ZN4Boat18_handleDestructionEi+0x1aa>
  335e7c:	6802      	ldr	r2, [r0, #0]
  335e7e:	2388      	movs	r3, #136
  335e80:	58d3      	ldr	r3, [r2, r3]
  335e82:	4798      	blx	r3
  335e84:	2800      	cmp	r0, #0
  335e86:	d100      	bne.n	335e8a <_ZN4Boat18_handleDestructionEi+0x2a>
  335e88:	e0bf      	b.n	33600a <_ZN4Boat18_handleDestructionEi+0x1aa>
  335e8a:	23e9      	movs	r3, #233
  335e8c:	009b      	lsls	r3, r3, #2
  335e8e:	58e2      	ldr	r2, [r4, r3]
  335e90:	18ad      	adds	r5, r5, r2
  335e92:	4ac3      	ldr	r2, [pc, #780]	(3361a0 <_ZN4Boat18_handleDestructionEi+0x340>)
  335e94:	50e5      	str	r5, [r4, r3]
  335e96:	4295      	cmp	r5, r2
  335e98:	dd00      	ble.n	335e9c <_ZN4Boat18_handleDestructionEi+0x3c>
  335e9a:	e14d      	b.n	336138 <_ZN4Boat18_handleDestructionEi+0x2d8>
  335e9c:	25b2      	movs	r5, #178
  335e9e:	00ad      	lsls	r5, r5, #2
  335ea0:	5960      	ldr	r0, [r4, r5]
  335ea2:	2101      	movs	r1, #1
  335ea4:	6803      	ldr	r3, [r0, #0]
  335ea6:	6c9b      	ldr	r3, [r3, #72]
  335ea8:	4798      	blx	r3
  335eaa:	5960      	ldr	r0, [r4, r5]
  335eac:	f0b3 fb22 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  335eb0:	6803      	ldr	r3, [r0, #0]
  335eb2:	6898      	ldr	r0, [r3, #8]
  335eb4:	6803      	ldr	r3, [r0, #0]
  335eb6:	6c5b      	ldr	r3, [r3, #68]
  335eb8:	4798      	blx	r3
  335eba:	1e05      	subs	r5, r0, #0
  335ebc:	d015      	beq.n	335eea <_ZN4Boat18_handleDestructionEi+0x8a>
  335ebe:	692b      	ldr	r3, [r5, #16]
  335ec0:	6968      	ldr	r0, [r5, #20]
  335ec2:	682e      	ldr	r6, [r5, #0]
  335ec4:	18c0      	adds	r0, r0, r3
  335ec6:	f748 ef64 	blx	27ed90 <_stack+0x1fed90>
  335eca:	21fc      	movs	r1, #252
  335ecc:	0589      	lsls	r1, r1, #22
  335ece:	f749 e95e 	blx	27f18c <_stack+0x1ff18c>
  335ed2:	f748 ed60 	blx	27e994 <_stack+0x1fe994>
  335ed6:	68f3      	ldr	r3, [r6, #12]
  335ed8:	1c01      	adds	r1, r0, #0
  335eda:	1c28      	adds	r0, r5, #0
  335edc:	4798      	blx	r3
  335ede:	682b      	ldr	r3, [r5, #0]
  335ee0:	21fe      	movs	r1, #254
  335ee2:	1c28      	adds	r0, r5, #0
  335ee4:	6c9b      	ldr	r3, [r3, #72]
  335ee6:	0589      	lsls	r1, r1, #22
  335ee8:	4798      	blx	r3
  335eea:	25ad      	movs	r5, #173
  335eec:	00ad      	lsls	r5, r5, #2
  335eee:	5d63      	ldrb	r3, [r4, r5]
  335ef0:	2b00      	cmp	r3, #0
  335ef2:	d100      	bne.n	335ef6 <_ZN4Boat18_handleDestructionEi+0x96>
  335ef4:	e0f0      	b.n	3360d8 <_ZN4Boat18_handleDestructionEi+0x278>
  335ef6:	f74f f851 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  335efa:	23ac      	movs	r3, #172
  335efc:	009b      	lsls	r3, r3, #2
  335efe:	58e7      	ldr	r7, [r4, r3]
  335f00:	6823      	ldr	r3, [r4, #0]
  335f02:	ad07      	add	r5, sp, #28
  335f04:	1c06      	adds	r6, r0, #0
  335f06:	6ddb      	ldr	r3, [r3, #92]
  335f08:	1c28      	adds	r0, r5, #0
  335f0a:	1c21      	adds	r1, r4, #0
  335f0c:	4798      	blx	r3
  335f0e:	2190      	movs	r1, #144
  335f10:	1c30      	adds	r0, r6, #0
  335f12:	0049      	lsls	r1, r1, #1
  335f14:	1c3a      	adds	r2, r7, #0
  335f16:	1c2b      	adds	r3, r5, #0
  335f18:	f038 fb04 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  335f1c:	25af      	movs	r5, #175
  335f1e:	00ad      	lsls	r5, r5, #2
  335f20:	5960      	ldr	r0, [r4, r5]
  335f22:	6803      	ldr	r3, [r0, #0]
  335f24:	6c9b      	ldr	r3, [r3, #72]
  335f26:	2101      	movs	r1, #1
  335f28:	4798      	blx	r3
  335f2a:	5960      	ldr	r0, [r4, r5]
  335f2c:	f0b3 fae2 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  335f30:	6803      	ldr	r3, [r0, #0]
  335f32:	6898      	ldr	r0, [r3, #8]
  335f34:	6803      	ldr	r3, [r0, #0]
  335f36:	6c5b      	ldr	r3, [r3, #68]
  335f38:	4798      	blx	r3
  335f3a:	1e05      	subs	r5, r0, #0
  335f3c:	d015      	beq.n	335f6a <_ZN4Boat18_handleDestructionEi+0x10a>
  335f3e:	692b      	ldr	r3, [r5, #16]
  335f40:	6968      	ldr	r0, [r5, #20]
  335f42:	682e      	ldr	r6, [r5, #0]
  335f44:	18c0      	adds	r0, r0, r3
  335f46:	f748 ef24 	blx	27ed90 <_stack+0x1fed90>
  335f4a:	21fc      	movs	r1, #252
  335f4c:	0589      	lsls	r1, r1, #22
  335f4e:	f749 e91e 	blx	27f18c <_stack+0x1ff18c>
  335f52:	f748 ed20 	blx	27e994 <_stack+0x1fe994>
  335f56:	68f3      	ldr	r3, [r6, #12]
  335f58:	1c01      	adds	r1, r0, #0
  335f5a:	1c28      	adds	r0, r5, #0
  335f5c:	4798      	blx	r3
  335f5e:	682b      	ldr	r3, [r5, #0]
  335f60:	21fe      	movs	r1, #254
  335f62:	1c28      	adds	r0, r5, #0
  335f64:	6c9b      	ldr	r3, [r3, #72]
  335f66:	0589      	lsls	r1, r1, #22
  335f68:	4798      	blx	r3
  335f6a:	23e4      	movs	r3, #228
  335f6c:	005b      	lsls	r3, r3, #1
  335f6e:	5ce5      	ldrb	r5, [r4, r3]
  335f70:	2d00      	cmp	r5, #0
  335f72:	d144      	bne.n	335ffe <_ZN4Boat18_handleDestructionEi+0x19e>
  335f74:	23e7      	movs	r3, #231
  335f76:	009b      	lsls	r3, r3, #2
  335f78:	58e0      	ldr	r0, [r4, r3]
  335f7a:	f748 ef0a 	blx	27ed90 <_stack+0x1fed90>
  335f7e:	23e6      	movs	r3, #230
  335f80:	009b      	lsls	r3, r3, #2
  335f82:	1c06      	adds	r6, r0, #0
  335f84:	58e0      	ldr	r0, [r4, r3]
  335f86:	f748 ef04 	blx	27ed90 <_stack+0x1fed90>
  335f8a:	1c01      	adds	r1, r0, #0
  335f8c:	1c30      	adds	r0, r6, #0
  335f8e:	f749 e892 	blx	27f0b4 <_stack+0x1ff0b4>
  335f92:	f748 eea4 	blx	27ecdc <_stack+0x1fecdc>
  335f96:	4b81      	ldr	r3, [pc, #516]	(33619c <_ZN4Boat18_handleDestructionEi+0x33c>)
  335f98:	4a7f      	ldr	r2, [pc, #508]	(336198 <_ZN4Boat18_handleDestructionEi+0x338>)
  335f9a:	f748 ee34 	blx	27ec04 <_stack+0x1fec04>
  335f9e:	2800      	cmp	r0, #0
  335fa0:	d02d      	beq.n	335ffe <_ZN4Boat18_handleDestructionEi+0x19e>
  335fa2:	23e2      	movs	r3, #226
  335fa4:	005b      	lsls	r3, r3, #1
  335fa6:	58e1      	ldr	r1, [r4, r3]
  335fa8:	9511      	str	r5, [sp, #68]
  335faa:	2900      	cmp	r1, #0
  335fac:	d100      	bne.n	335fb0 <_ZN4Boat18_handleDestructionEi+0x150>
  335fae:	e0d0      	b.n	336152 <_ZN4Boat18_handleDestructionEi+0x2f2>
  335fb0:	680a      	ldr	r2, [r1, #0]
  335fb2:	ad10      	add	r5, sp, #64
  335fb4:	2384      	movs	r3, #132
  335fb6:	58d3      	ldr	r3, [r2, r3]
  335fb8:	1c28      	adds	r0, r5, #0
  335fba:	2200      	movs	r2, #0
  335fbc:	4798      	blx	r3
  335fbe:	9b10      	ldr	r3, [sp, #64]
  335fc0:	2200      	movs	r2, #0
  335fc2:	930e      	str	r3, [sp, #56]
  335fc4:	2b00      	cmp	r3, #0
  335fc6:	d003      	beq.n	335fd0 <_ZN4Boat18_handleDestructionEi+0x170>
  335fc8:	681a      	ldr	r2, [r3, #0]
  335fca:	3201      	adds	r2, #1
  335fcc:	601a      	str	r2, [r3, #0]
  335fce:	9a0e      	ldr	r2, [sp, #56]
  335fd0:	9b11      	ldr	r3, [sp, #68]
  335fd2:	a80e      	add	r0, sp, #56
  335fd4:	9211      	str	r2, [sp, #68]
  335fd6:	930e      	str	r3, [sp, #56]
  335fd8:	f74d fdf4 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  335fdc:	1c28      	adds	r0, r5, #0
  335fde:	f74d fdf1 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  335fe2:	23e0      	movs	r3, #224
  335fe4:	005b      	lsls	r3, r3, #1
  335fe6:	ad11      	add	r5, sp, #68
  335fe8:	18e1      	adds	r1, r4, r3
  335fea:	1c28      	adds	r0, r5, #0
  335fec:	f75a fd24 	bl	290a38 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE>
  335ff0:	23e4      	movs	r3, #228
  335ff2:	005b      	lsls	r3, r3, #1
  335ff4:	2201      	movs	r2, #1
  335ff6:	54e2      	strb	r2, [r4, r3]
  335ff8:	1c28      	adds	r0, r5, #0
  335ffa:	f74d fde3 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  335ffe:	b012      	add	sp, #72
  336000:	bc1c      	pop	{r2, r3, r4}
  336002:	4690      	mov	r8, r2
  336004:	4699      	mov	r9, r3
  336006:	46a2      	mov	sl, r4
  336008:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33600a:	25af      	movs	r5, #175
  33600c:	00ad      	lsls	r5, r5, #2
  33600e:	5966      	ldr	r6, [r4, r5]
  336010:	2e00      	cmp	r6, #0
  336012:	d017      	beq.n	336044 <_ZN4Boat18_handleDestructionEi+0x1e4>
  336014:	23e7      	movs	r3, #231
  336016:	009b      	lsls	r3, r3, #2
  336018:	58e0      	ldr	r0, [r4, r3]
  33601a:	f748 eeba 	blx	27ed90 <_stack+0x1fed90>
  33601e:	23e6      	movs	r3, #230
  336020:	009b      	lsls	r3, r3, #2
  336022:	1c07      	adds	r7, r0, #0
  336024:	58e0      	ldr	r0, [r4, r3]
  336026:	f748 eeb4 	blx	27ed90 <_stack+0x1fed90>
  33602a:	1c01      	adds	r1, r0, #0
  33602c:	1c38      	adds	r0, r7, #0
  33602e:	f749 e842 	blx	27f0b4 <_stack+0x1ff0b4>
  336032:	1c07      	adds	r7, r0, #0
  336034:	f748 ee52 	blx	27ecdc <_stack+0x1fecdc>
  336038:	4b58      	ldr	r3, [pc, #352]	(33619c <_ZN4Boat18_handleDestructionEi+0x33c>)
  33603a:	4a57      	ldr	r2, [pc, #348]	(336198 <_ZN4Boat18_handleDestructionEi+0x338>)
  33603c:	f748 ede2 	blx	27ec04 <_stack+0x1fec04>
  336040:	2800      	cmp	r0, #0
  336042:	d13f      	bne.n	3360c4 <_ZN4Boat18_handleDestructionEi+0x264>
  336044:	1c30      	adds	r0, r6, #0
  336046:	f0b3 fa55 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  33604a:	6803      	ldr	r3, [r0, #0]
  33604c:	6898      	ldr	r0, [r3, #8]
  33604e:	6803      	ldr	r3, [r0, #0]
  336050:	6c5b      	ldr	r3, [r3, #68]
  336052:	4798      	blx	r3
  336054:	1e05      	subs	r5, r0, #0
  336056:	d009      	beq.n	33606c <_ZN4Boat18_handleDestructionEi+0x20c>
  336058:	682b      	ldr	r3, [r5, #0]
  33605a:	6929      	ldr	r1, [r5, #16]
  33605c:	1c28      	adds	r0, r5, #0
  33605e:	68db      	ldr	r3, [r3, #12]
  336060:	4798      	blx	r3
  336062:	682b      	ldr	r3, [r5, #0]
  336064:	1c28      	adds	r0, r5, #0
  336066:	2100      	movs	r1, #0
  336068:	6c9b      	ldr	r3, [r3, #72]
  33606a:	4798      	blx	r3
  33606c:	23b2      	movs	r3, #178
  33606e:	009b      	lsls	r3, r3, #2
  336070:	58e0      	ldr	r0, [r4, r3]
  336072:	f0b3 fa3f 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  336076:	6803      	ldr	r3, [r0, #0]
  336078:	6898      	ldr	r0, [r3, #8]
  33607a:	6803      	ldr	r3, [r0, #0]
  33607c:	6c5b      	ldr	r3, [r3, #68]
  33607e:	4798      	blx	r3
  336080:	1e05      	subs	r5, r0, #0
  336082:	d009      	beq.n	336098 <_ZN4Boat18_handleDestructionEi+0x238>
  336084:	682b      	ldr	r3, [r5, #0]
  336086:	6929      	ldr	r1, [r5, #16]
  336088:	1c28      	adds	r0, r5, #0
  33608a:	68db      	ldr	r3, [r3, #12]
  33608c:	4798      	blx	r3
  33608e:	682b      	ldr	r3, [r5, #0]
  336090:	1c28      	adds	r0, r5, #0
  336092:	2100      	movs	r1, #0
  336094:	6c9b      	ldr	r3, [r3, #72]
  336096:	4798      	blx	r3
  336098:	25ad      	movs	r5, #173
  33609a:	00ad      	lsls	r5, r5, #2
  33609c:	5d63      	ldrb	r3, [r4, r5]
  33609e:	2b00      	cmp	r3, #0
  3360a0:	d100      	bne.n	3360a4 <_ZN4Boat18_handleDestructionEi+0x244>
  3360a2:	e762      	b.n	335f6a <_ZN4Boat18_handleDestructionEi+0x10a>
  3360a4:	26ac      	movs	r6, #172
  3360a6:	f74e ff79 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3360aa:	00b6      	lsls	r6, r6, #2
  3360ac:	2190      	movs	r1, #144
  3360ae:	2300      	movs	r3, #0
  3360b0:	59a2      	ldr	r2, [r4, r6]
  3360b2:	0049      	lsls	r1, r1, #1
  3360b4:	f039 facc 	bl	36f650 <_ZN12SoundManager4stopEiif>
  3360b8:	2301      	movs	r3, #1
  3360ba:	425b      	negs	r3, r3
  3360bc:	51a3      	str	r3, [r4, r6]
  3360be:	2300      	movs	r3, #0
  3360c0:	5563      	strb	r3, [r4, r5]
  3360c2:	e752      	b.n	335f6a <_ZN4Boat18_handleDestructionEi+0x10a>
  3360c4:	1c38      	adds	r0, r7, #0
  3360c6:	2100      	movs	r1, #0
  3360c8:	f748 ebb6 	blx	27e838 <_stack+0x1fe838>
  3360cc:	2800      	cmp	r0, #0
  3360ce:	d0b9      	beq.n	336044 <_ZN4Boat18_handleDestructionEi+0x1e4>
  3360d0:	6833      	ldr	r3, [r6, #0]
  3360d2:	1c30      	adds	r0, r6, #0
  3360d4:	6c9b      	ldr	r3, [r3, #72]
  3360d6:	e726      	b.n	335f26 <_ZN4Boat18_handleDestructionEi+0xc6>
  3360d8:	33ca      	adds	r3, #202
  3360da:	33ff      	adds	r3, #255
  3360dc:	5ce6      	ldrb	r6, [r4, r3]
  3360de:	2e00      	cmp	r6, #0
  3360e0:	d000      	beq.n	3360e4 <_ZN4Boat18_handleDestructionEi+0x284>
  3360e2:	e71b      	b.n	335f1c <_ZN4Boat18_handleDestructionEi+0xbc>
  3360e4:	f74e ff5a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3360e8:	6823      	ldr	r3, [r4, #0]
  3360ea:	aa0a      	add	r2, sp, #40
  3360ec:	4680      	mov	r8, r0
  3360ee:	6ddb      	ldr	r3, [r3, #92]
  3360f0:	1c10      	adds	r0, r2, #0
  3360f2:	1c21      	adds	r1, r4, #0
  3360f4:	279f      	movs	r7, #159
  3360f6:	4691      	mov	r9, r2
  3360f8:	00bf      	lsls	r7, r7, #2
  3360fa:	4798      	blx	r3
  3360fc:	2301      	movs	r3, #1
  3360fe:	4642      	mov	r2, r8
  336100:	55d3      	strb	r3, [r2, r7]
  336102:	469a      	mov	sl, r3
  336104:	23fe      	movs	r3, #254
  336106:	059b      	lsls	r3, r3, #22
  336108:	4652      	mov	r2, sl
  33610a:	2190      	movs	r1, #144
  33610c:	9300      	str	r3, [sp, #0]
  33610e:	9202      	str	r2, [sp, #8]
  336110:	9303      	str	r3, [sp, #12]
  336112:	4640      	mov	r0, r8
  336114:	2301      	movs	r3, #1
  336116:	0049      	lsls	r1, r1, #1
  336118:	464a      	mov	r2, r9
  33611a:	9601      	str	r6, [sp, #4]
  33611c:	9604      	str	r6, [sp, #16]
  33611e:	f03a fa1b 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  336122:	4643      	mov	r3, r8
  336124:	55de      	strb	r6, [r3, r7]
  336126:	23ac      	movs	r3, #172
  336128:	009b      	lsls	r3, r3, #2
  33612a:	50e0      	str	r0, [r4, r3]
  33612c:	3001      	adds	r0, #1
  33612e:	d100      	bne.n	336132 <_ZN4Boat18_handleDestructionEi+0x2d2>
  336130:	e6f4      	b.n	335f1c <_ZN4Boat18_handleDestructionEi+0xbc>
  336132:	4652      	mov	r2, sl
  336134:	5562      	strb	r2, [r4, r5]
  336136:	e6f1      	b.n	335f1c <_ZN4Boat18_handleDestructionEi+0xbc>
  336138:	2200      	movs	r2, #0
  33613a:	50e2      	str	r2, [r4, r3]
  33613c:	f7ed fa62 	bl	323604 <_ZN4Lock11getInstanceEv>
  336140:	6843      	ldr	r3, [r0, #4]
  336142:	429c      	cmp	r4, r3
  336144:	d022      	beq.n	33618c <_ZN4Boat18_handleDestructionEi+0x32c>
  336146:	1c20      	adds	r0, r4, #0
  336148:	2101      	movs	r1, #1
  33614a:	2201      	movs	r2, #1
  33614c:	f019 f968 	bl	34f420 <_ZN7Vehicle7explodeEbb>
  336150:	e6a4      	b.n	335e9c <_ZN4Boat18_handleDestructionEi+0x3c>
  336152:	239e      	movs	r3, #158
  336154:	009b      	lsls	r3, r3, #2
  336156:	58e1      	ldr	r1, [r4, r3]
  336158:	ad0f      	add	r5, sp, #60
  33615a:	2384      	movs	r3, #132
  33615c:	680a      	ldr	r2, [r1, #0]
  33615e:	1c28      	adds	r0, r5, #0
  336160:	58d3      	ldr	r3, [r2, r3]
  336162:	2200      	movs	r2, #0
  336164:	4798      	blx	r3
  336166:	9b0f      	ldr	r3, [sp, #60]
  336168:	2200      	movs	r2, #0
  33616a:	930d      	str	r3, [sp, #52]
  33616c:	2b00      	cmp	r3, #0
  33616e:	d003      	beq.n	336178 <_ZN4Boat18_handleDestructionEi+0x318>
  336170:	681a      	ldr	r2, [r3, #0]
  336172:	3201      	adds	r2, #1
  336174:	601a      	str	r2, [r3, #0]
  336176:	9a0d      	ldr	r2, [sp, #52]
  336178:	9b11      	ldr	r3, [sp, #68]
  33617a:	a80d      	add	r0, sp, #52
  33617c:	9211      	str	r2, [sp, #68]
  33617e:	930d      	str	r3, [sp, #52]
  336180:	f74d fd20 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  336184:	1c28      	adds	r0, r5, #0
  336186:	f74d fd1d 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  33618a:	e72a      	b.n	335fe2 <_ZN4Boat18_handleDestructionEi+0x182>
  33618c:	f7ed fa3a 	bl	323604 <_ZN4Lock11getInstanceEv>
  336190:	2100      	movs	r1, #0
  336192:	f7ec ffd3 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  336196:	e7d6      	b.n	336146 <_ZN4Boat18_handleDestructionEi+0x2e6>
  336198:	33333333 	.word	0x33333333
  33619c:	3fd33333 	.word	0x3fd33333
  3361a0:	0000176f 	.word	0x0000176f
