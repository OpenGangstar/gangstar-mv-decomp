/* _ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv
 * SceneNodeManager::grab(int, LevelObject*, int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63891
 * Address: 0x002b3f61  Size: 0x1c8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63891
 * Status: analysis listing
 */

002b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>:
  2b3f60:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b3f62:	465f      	mov	r7, fp
  2b3f64:	4656      	mov	r6, sl
  2b3f66:	464d      	mov	r5, r9
  2b3f68:	4644      	mov	r4, r8
  2b3f6a:	b4f0      	push	{r4, r5, r6, r7}
  2b3f6c:	b08b      	sub	sp, #44
  2b3f6e:	4c69      	ldr	r4, [pc, #420]	(2b4114 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x1b4>)
  2b3f70:	1c0e      	adds	r6, r1, #0
  2b3f72:	9914      	ldr	r1, [sp, #80]
  2b3f74:	447c      	add	r4, pc
  2b3f76:	4690      	mov	r8, r2
  2b3f78:	1c1f      	adds	r7, r3, #0
  2b3f7a:	468a      	mov	sl, r1
  2b3f7c:	2e00      	cmp	r6, #0
  2b3f7e:	db46      	blt.n	2b400e <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xae>
  2b3f80:	69c2      	ldr	r2, [r0, #28]
  2b3f82:	6983      	ldr	r3, [r0, #24]
  2b3f84:	1ad2      	subs	r2, r2, r3
  2b3f86:	1092      	asrs	r2, r2, #2
  2b3f88:	4296      	cmp	r6, r2
  2b3f8a:	d240      	bcs.n	2b400e <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xae>
  2b3f8c:	2200      	movs	r2, #0
  2b3f8e:	9208      	str	r2, [sp, #32]
  2b3f90:	00b2      	lsls	r2, r6, #2
  2b3f92:	58d5      	ldr	r5, [r2, r3]
  2b3f94:	69aa      	ldr	r2, [r5, #24]
  2b3f96:	69eb      	ldr	r3, [r5, #28]
  2b3f98:	1a9b      	subs	r3, r3, r2
  2b3f9a:	109b      	asrs	r3, r3, #2
  2b3f9c:	2b00      	cmp	r3, #0
  2b3f9e:	dd03      	ble.n	2b3fa8 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x48>
  2b3fa0:	6810      	ldr	r0, [r2, #0]
  2b3fa2:	7802      	ldrb	r2, [r0, #0]
  2b3fa4:	2a00      	cmp	r2, #0
  2b3fa6:	d13a      	bne.n	2b401e <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xbe>
  2b3fa8:	6828      	ldr	r0, [r5, #0]
  2b3faa:	f060 fdd5 	bl	314b58 <_Z12grabAllInOnePKc>
  2b3fae:	4681      	mov	r9, r0
  2b3fb0:	2800      	cmp	r0, #0
  2b3fb2:	d06c      	beq.n	2b408e <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x12e>
  2b3fb4:	4958      	ldr	r1, [pc, #352]	(2b4118 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x1b8>)
  2b3fb6:	4a59      	ldr	r2, [pc, #356]	(2b411c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x1bc>)
  2b3fb8:	2301      	movs	r3, #1
  2b3fba:	1861      	adds	r1, r4, r1
  2b3fbc:	2014      	movs	r0, #20
  2b3fbe:	f7cd faaf 	bl	281520 <_Z11CustomAllocjPKcii>
  2b3fc2:	4649      	mov	r1, r9
  2b3fc4:	1c04      	adds	r4, r0, #0
  2b3fc6:	f7ff fab5 	bl	2b3534 <_ZN4NodeC1EPN6glitch5scene10ISceneNodeE>
  2b3fca:	9408      	str	r4, [sp, #32]
  2b3fcc:	1c20      	adds	r0, r4, #0
  2b3fce:	1c39      	adds	r1, r7, #0
  2b3fd0:	f7ff fbba 	bl	2b3748 <_ZN4Node14setupUnmanagedEi>
  2b3fd4:	4642      	mov	r2, r8
  2b3fd6:	2a00      	cmp	r2, #0
  2b3fd8:	d00d      	beq.n	2b3ff6 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x96>
  2b3fda:	9b08      	ldr	r3, [sp, #32]
  2b3fdc:	4699      	mov	r9, r3
  2b3fde:	4648      	mov	r0, r9
  2b3fe0:	6881      	ldr	r1, [r0, #8]
  2b3fe2:	6813      	ldr	r3, [r2, #0]
  2b3fe4:	6842      	ldr	r2, [r0, #4]
  2b3fe6:	9100      	str	r1, [sp, #0]
  2b3fe8:	689c      	ldr	r4, [r3, #8]
  2b3fea:	1c31      	adds	r1, r6, #0
  2b3fec:	4640      	mov	r0, r8
  2b3fee:	1c3b      	adds	r3, r7, #0
  2b3ff0:	47a0      	blx	r4
  2b3ff2:	4649      	mov	r1, r9
  2b3ff4:	6108      	str	r0, [r1, #16]
  2b3ff6:	69e9      	ldr	r1, [r5, #28]
  2b3ff8:	6a2b      	ldr	r3, [r5, #32]
  2b3ffa:	4299      	cmp	r1, r3
  2b3ffc:	d100      	bne.n	2b4000 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xa0>
  2b3ffe:	e077      	b.n	2b40f0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x190>
  2b4000:	9b08      	ldr	r3, [sp, #32]
  2b4002:	600b      	str	r3, [r1, #0]
  2b4004:	69eb      	ldr	r3, [r5, #28]
  2b4006:	3304      	adds	r3, #4
  2b4008:	61eb      	str	r3, [r5, #28]
  2b400a:	9808      	ldr	r0, [sp, #32]
  2b400c:	e010      	b.n	2b4030 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xd0>
  2b400e:	2000      	movs	r0, #0
  2b4010:	b00b      	add	sp, #44
  2b4012:	bc3c      	pop	{r2, r3, r4, r5}
  2b4014:	4690      	mov	r8, r2
  2b4016:	4699      	mov	r9, r3
  2b4018:	46a2      	mov	sl, r4
  2b401a:	46ab      	mov	fp, r5
  2b401c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b401e:	9008      	str	r0, [sp, #32]
  2b4020:	692a      	ldr	r2, [r5, #16]
  2b4022:	1e59      	subs	r1, r3, #1
  2b4024:	4291      	cmp	r1, r2
  2b4026:	dc1f      	bgt.n	2b4068 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x108>
  2b4028:	2f00      	cmp	r7, #0
  2b402a:	d115      	bne.n	2b4058 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xf8>
  2b402c:	2800      	cmp	r0, #0
  2b402e:	d0bb      	beq.n	2b3fa8 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x48>
  2b4030:	2300      	movs	r3, #0
  2b4032:	7003      	strb	r3, [r0, #0]
  2b4034:	692b      	ldr	r3, [r5, #16]
  2b4036:	4652      	mov	r2, sl
  2b4038:	3301      	adds	r3, #1
  2b403a:	612b      	str	r3, [r5, #16]
  2b403c:	2a00      	cmp	r2, #0
  2b403e:	d024      	beq.n	2b408a <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x12a>
  2b4040:	9b08      	ldr	r3, [sp, #32]
  2b4042:	4650      	mov	r0, sl
  2b4044:	689a      	ldr	r2, [r3, #8]
  2b4046:	6002      	str	r2, [r0, #0]
  2b4048:	6858      	ldr	r0, [r3, #4]
  2b404a:	2101      	movs	r1, #1
  2b404c:	6803      	ldr	r3, [r0, #0]
  2b404e:	6c9b      	ldr	r3, [r3, #72]
  2b4050:	4798      	blx	r3
  2b4052:	9b08      	ldr	r3, [sp, #32]
  2b4054:	6858      	ldr	r0, [r3, #4]
  2b4056:	e7db      	b.n	2b4010 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xb0>
  2b4058:	6883      	ldr	r3, [r0, #8]
  2b405a:	2b00      	cmp	r3, #0
  2b405c:	d1e6      	bne.n	2b402c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xcc>
  2b405e:	1c39      	adds	r1, r7, #0
  2b4060:	f7ff fb72 	bl	2b3748 <_ZN4Node14setupUnmanagedEi>
  2b4064:	9808      	ldr	r0, [sp, #32]
  2b4066:	e7e1      	b.n	2b402c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xcc>
  2b4068:	69a9      	ldr	r1, [r5, #24]
  2b406a:	43d2      	mvns	r2, r2
  2b406c:	18d2      	adds	r2, r2, r3
  2b406e:	0092      	lsls	r2, r2, #2
  2b4070:	5852      	ldr	r2, [r2, r1]
  2b4072:	600a      	str	r2, [r1, #0]
  2b4074:	692a      	ldr	r2, [r5, #16]
  2b4076:	9908      	ldr	r1, [sp, #32]
  2b4078:	43d2      	mvns	r2, r2
  2b407a:	18d3      	adds	r3, r2, r3
  2b407c:	69aa      	ldr	r2, [r5, #24]
  2b407e:	009b      	lsls	r3, r3, #2
  2b4080:	5099      	str	r1, [r3, r2]
  2b4082:	9808      	ldr	r0, [sp, #32]
  2b4084:	2f00      	cmp	r7, #0
  2b4086:	d0d1      	beq.n	2b402c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xcc>
  2b4088:	e7e6      	b.n	2b4058 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xf8>
  2b408a:	9b08      	ldr	r3, [sp, #32]
  2b408c:	e7dc      	b.n	2b4048 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xe8>
  2b408e:	4b24      	ldr	r3, [pc, #144]	(2b4120 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x1c0>)
  2b4090:	aa06      	add	r2, sp, #24
  2b4092:	9006      	str	r0, [sp, #24]
  2b4094:	58e3      	ldr	r3, [r4, r3]
  2b4096:	4693      	mov	fp, r2
  2b4098:	6053      	str	r3, [r2, #4]
  2b409a:	686a      	ldr	r2, [r5, #4]
  2b409c:	2a00      	cmp	r2, #0
  2b409e:	d032      	beq.n	2b4106 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x1a6>
  2b40a0:	6829      	ldr	r1, [r5, #0]
  2b40a2:	a804      	add	r0, sp, #16
  2b40a4:	4681      	mov	r9, r0
  2b40a6:	f1b8 fe31 	bl	46cd0c <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  2b40aa:	4649      	mov	r1, r9
  2b40ac:	4658      	mov	r0, fp
  2b40ae:	f7ff fb11 	bl	2b36d4 <_ZN6glitch7collada16CColladaDatabaseaSERKS1_>
  2b40b2:	4648      	mov	r0, r9
  2b40b4:	f1bf fff8 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  2b40b8:	f7ce f9a6 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b40bc:	4b19      	ldr	r3, [pc, #100]	(2b4124 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x1c4>)
  2b40be:	2201      	movs	r2, #1
  2b40c0:	58c3      	ldr	r3, [r0, r3]
  2b40c2:	4658      	mov	r0, fp
  2b40c4:	6919      	ldr	r1, [r3, #16]
  2b40c6:	f1c1 fc61 	bl	47598c <_ZNK6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEb>
  2b40ca:	4913      	ldr	r1, [pc, #76]	(2b4118 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x1b8>)
  2b40cc:	22d2      	movs	r2, #210
  2b40ce:	0052      	lsls	r2, r2, #1
  2b40d0:	1861      	adds	r1, r4, r1
  2b40d2:	2301      	movs	r3, #1
  2b40d4:	4681      	mov	r9, r0
  2b40d6:	2014      	movs	r0, #20
  2b40d8:	f7cd fa22 	bl	281520 <_Z11CustomAllocjPKcii>
  2b40dc:	4649      	mov	r1, r9
  2b40de:	1c04      	adds	r4, r0, #0
  2b40e0:	f7ff fa28 	bl	2b3534 <_ZN4NodeC1EPN6glitch5scene10ISceneNodeE>
  2b40e4:	4658      	mov	r0, fp
  2b40e6:	9408      	str	r4, [sp, #32]
  2b40e8:	f1bf ffde 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  2b40ec:	9c08      	ldr	r4, [sp, #32]
  2b40ee:	e76d      	b.n	2b3fcc <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x6c>
  2b40f0:	2301      	movs	r3, #1
  2b40f2:	1c28      	adds	r0, r5, #0
  2b40f4:	3018      	adds	r0, #24
  2b40f6:	9300      	str	r3, [sp, #0]
  2b40f8:	9301      	str	r3, [sp, #4]
  2b40fa:	aa08      	add	r2, sp, #32
  2b40fc:	ab09      	add	r3, sp, #36
  2b40fe:	f7ff fedb 	bl	2b3eb8 <_ZNSt6vectorIP4Node13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  2b4102:	9808      	ldr	r0, [sp, #32]
  2b4104:	e794      	b.n	2b4030 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0xd0>
  2b4106:	a902      	add	r1, sp, #8
  2b4108:	4689      	mov	r9, r1
  2b410a:	4648      	mov	r0, r9
  2b410c:	6829      	ldr	r1, [r5, #0]
  2b410e:	1c1a      	adds	r2, r3, #0
  2b4110:	e7c9      	b.n	2b40a6 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv+0x146>
  2b4112:	46c0      	nop			(mov r8, r8)
  2b4114:	003bfc10 	.word	0x003bfc10
  2b4118:	fff45a00 	.word	0xfff45a00
  2b411c:	0000018d 	.word	0x0000018d
  2b4120:	00003310 	.word	0x00003310
  2b4124:	000179bc 	.word	0x000179bc
