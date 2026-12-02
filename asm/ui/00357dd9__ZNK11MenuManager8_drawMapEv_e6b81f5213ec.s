/* _ZNK11MenuManager8_drawMapEv
 * MenuManager::_drawMap() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49768
 * Address: 0x00357dd9  Size: 0x24c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49768
 * Status: analysis listing
 */

00357dd8 <_ZNK11MenuManager8_drawMapEv>:
  357dd8:	b5f0      	push	{r4, r5, r6, r7, lr}
  357dda:	465f      	mov	r7, fp
  357ddc:	4656      	mov	r6, sl
  357dde:	464d      	mov	r5, r9
  357de0:	4644      	mov	r4, r8
  357de2:	b4f0      	push	{r4, r5, r6, r7}
  357de4:	498b      	ldr	r1, [pc, #556]	(358014 <_ZNK11MenuManager8_drawMapEv+0x23c>)
  357de6:	b093      	sub	sp, #76
  357de8:	1c06      	adds	r6, r0, #0
  357dea:	4689      	mov	r9, r1
  357dec:	f72a fb0c 	bl	282408 <_ZN11Application11GetInstanceEv>
  357df0:	2300      	movs	r3, #0
  357df2:	a911      	add	r1, sp, #68
  357df4:	aa10      	add	r2, sp, #64
  357df6:	9311      	str	r3, [sp, #68]
  357df8:	9310      	str	r3, [sp, #64]
  357dfa:	f72b fc75 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  357dfe:	f763 f917 	bl	2bb030 <_ZN3Map11getInstanceEv>
  357e02:	6b03      	ldr	r3, [r0, #48]
  357e04:	6ac2      	ldr	r2, [r0, #44]
  357e06:	44f9      	add	r9, pc
  357e08:	9307      	str	r3, [sp, #28]
  357e0a:	6b41      	ldr	r1, [r0, #52]
  357e0c:	4693      	mov	fp, r2
  357e0e:	af0d      	add	r7, sp, #52
  357e10:	9105      	str	r1, [sp, #20]
  357e12:	6b80      	ldr	r0, [r0, #56]
  357e14:	900a      	str	r0, [sp, #40]
  357e16:	f763 f90b 	bl	2bb030 <_ZN3Map11getInstanceEv>
  357e1a:	1c03      	adds	r3, r0, #0
  357e1c:	6804      	ldr	r4, [r0, #0]
  357e1e:	20fe      	movs	r0, #254
  357e20:	6899      	ldr	r1, [r3, #8]
  357e22:	0580      	lsls	r0, r0, #22
  357e24:	f727 e946 	blx	27f0b4 <_stack+0x1ff0b4>
  357e28:	1c05      	adds	r5, r0, #0
  357e2a:	6a60      	ldr	r0, [r4, #36]
  357e2c:	f726 efb0 	blx	27ed90 <_stack+0x1fed90>
  357e30:	1c29      	adds	r1, r5, #0
  357e32:	f727 e9ac 	blx	27f18c <_stack+0x1ff18c>
  357e36:	f726 edae 	blx	27e994 <_stack+0x1fe994>
  357e3a:	9004      	str	r0, [sp, #16]
  357e3c:	6aa0      	ldr	r0, [r4, #40]
  357e3e:	f726 efa8 	blx	27ed90 <_stack+0x1fed90>
  357e42:	1c01      	adds	r1, r0, #0
  357e44:	1c28      	adds	r0, r5, #0
  357e46:	f727 e9a2 	blx	27f18c <_stack+0x1ff18c>
  357e4a:	f726 eda4 	blx	27e994 <_stack+0x1fe994>
  357e4e:	4b72      	ldr	r3, [pc, #456]	(358018 <_ZNK11MenuManager8_drawMapEv+0x240>)
  357e50:	464a      	mov	r2, r9
  357e52:	9009      	str	r0, [sp, #36]
  357e54:	58d3      	ldr	r3, [r2, r3]
  357e56:	4971      	ldr	r1, [pc, #452]	(35801c <_ZNK11MenuManager8_drawMapEv+0x244>)
  357e58:	681a      	ldr	r2, [r3, #0]
  357e5a:	239c      	movs	r3, #156
  357e5c:	58d3      	ldr	r3, [r2, r3]
  357e5e:	6ddd      	ldr	r5, [r3, #92]
  357e60:	335c      	adds	r3, #92
  357e62:	9302      	str	r3, [sp, #8]
  357e64:	9a02      	ldr	r2, [sp, #8]
  357e66:	4b6e      	ldr	r3, [pc, #440]	(358020 <_ZNK11MenuManager8_drawMapEv+0x248>)
  357e68:	9103      	str	r1, [sp, #12]
  357e6a:	9308      	str	r3, [sp, #32]
  357e6c:	42aa      	cmp	r2, r5
  357e6e:	d100      	bne.n	357e72 <_ZNK11MenuManager8_drawMapEv+0x9a>
  357e70:	e08d      	b.n	357f8e <_ZNK11MenuManager8_drawMapEv+0x1b6>
  357e72:	9903      	ldr	r1, [sp, #12]
  357e74:	68ac      	ldr	r4, [r5, #8]
  357e76:	464b      	mov	r3, r9
  357e78:	585a      	ldr	r2, [r3, r1]
  357e7a:	2124      	movs	r1, #36
  357e7c:	5c63      	ldrb	r3, [r4, r1]
  357e7e:	5cd3      	ldrb	r3, [r2, r3]
  357e80:	061b      	lsls	r3, r3, #24
  357e82:	161b      	asrs	r3, r3, #24
  357e84:	2b15      	cmp	r3, #21
  357e86:	d100      	bne.n	357e8a <_ZNK11MenuManager8_drawMapEv+0xb2>
  357e88:	e0b4      	b.n	357ff4 <_ZNK11MenuManager8_drawMapEv+0x21c>
  357e8a:	2b18      	cmp	r3, #24
  357e8c:	d100      	bne.n	357e90 <_ZNK11MenuManager8_drawMapEv+0xb8>
  357e8e:	e0a0      	b.n	357fd2 <_ZNK11MenuManager8_drawMapEv+0x1fa>
  357e90:	6923      	ldr	r3, [r4, #16]
  357e92:	2b00      	cmp	r3, #0
  357e94:	d100      	bne.n	357e98 <_ZNK11MenuManager8_drawMapEv+0xc0>
  357e96:	e0b5      	b.n	358004 <_ZNK11MenuManager8_drawMapEv+0x22c>
  357e98:	6823      	ldr	r3, [r4, #0]
  357e9a:	1c21      	adds	r1, r4, #0
  357e9c:	1c38      	adds	r0, r7, #0
  357e9e:	6ddb      	ldr	r3, [r3, #92]
  357ea0:	4798      	blx	r3
  357ea2:	687b      	ldr	r3, [r7, #4]
  357ea4:	9804      	ldr	r0, [sp, #16]
  357ea6:	9301      	str	r3, [sp, #4]
  357ea8:	f726 ef72 	blx	27ed90 <_stack+0x1fed90>
  357eac:	4659      	mov	r1, fp
  357eae:	4682      	mov	sl, r0
  357eb0:	6838      	ldr	r0, [r7, #0]
  357eb2:	f726 ecf8 	blx	27e8a4 <_stack+0x1fe8a4>
  357eb6:	4659      	mov	r1, fp
  357eb8:	4680      	mov	r8, r0
  357eba:	9805      	ldr	r0, [sp, #20]
  357ebc:	f726 ecf2 	blx	27e8a4 <_stack+0x1fe8a4>
  357ec0:	1c01      	adds	r1, r0, #0
  357ec2:	4640      	mov	r0, r8
  357ec4:	f727 e8f6 	blx	27f0b4 <_stack+0x1ff0b4>
  357ec8:	1c01      	adds	r1, r0, #0
  357eca:	4650      	mov	r0, sl
  357ecc:	f727 e95e 	blx	27f18c <_stack+0x1ff18c>
  357ed0:	f726 ed60 	blx	27e994 <_stack+0x1fe994>
  357ed4:	68f1      	ldr	r1, [r6, #12]
  357ed6:	4680      	mov	r8, r0
  357ed8:	468a      	mov	sl, r1
  357eda:	4588      	cmp	r8, r1
  357edc:	db52      	blt.n	357f84 <_ZNK11MenuManager8_drawMapEv+0x1ac>
  357ede:	9809      	ldr	r0, [sp, #36]
  357ee0:	f726 ef56 	blx	27ed90 <_stack+0x1fed90>
  357ee4:	9a01      	ldr	r2, [sp, #4]
  357ee6:	2380      	movs	r3, #128
  357ee8:	061b      	lsls	r3, r3, #24
  357eea:	9006      	str	r0, [sp, #24]
  357eec:	9907      	ldr	r1, [sp, #28]
  357eee:	18d0      	adds	r0, r2, r3
  357ef0:	f726 ecd8 	blx	27e8a4 <_stack+0x1fe8a4>
  357ef4:	9907      	ldr	r1, [sp, #28]
  357ef6:	9001      	str	r0, [sp, #4]
  357ef8:	980a      	ldr	r0, [sp, #40]
  357efa:	f726 ecd4 	blx	27e8a4 <_stack+0x1fe8a4>
  357efe:	1c01      	adds	r1, r0, #0
  357f00:	9801      	ldr	r0, [sp, #4]
  357f02:	f727 e8d8 	blx	27f0b4 <_stack+0x1ff0b4>
  357f06:	1c01      	adds	r1, r0, #0
  357f08:	9806      	ldr	r0, [sp, #24]
  357f0a:	f727 e940 	blx	27f18c <_stack+0x1ff18c>
  357f0e:	f726 ed42 	blx	27e994 <_stack+0x1fe994>
  357f12:	6931      	ldr	r1, [r6, #16]
  357f14:	9001      	str	r0, [sp, #4]
  357f16:	9106      	str	r1, [sp, #24]
  357f18:	4288      	cmp	r0, r1
  357f1a:	db33      	blt.n	357f84 <_ZNK11MenuManager8_drawMapEv+0x1ac>
  357f1c:	6973      	ldr	r3, [r6, #20]
  357f1e:	4598      	cmp	r8, r3
  357f20:	dc30      	bgt.n	357f84 <_ZNK11MenuManager8_drawMapEv+0x1ac>
  357f22:	69b3      	ldr	r3, [r6, #24]
  357f24:	4298      	cmp	r0, r3
  357f26:	dc2d      	bgt.n	357f84 <_ZNK11MenuManager8_drawMapEv+0x1ac>
  357f28:	68ea      	ldr	r2, [r5, #12]
  357f2a:	69f3      	ldr	r3, [r6, #28]
  357f2c:	4651      	mov	r1, sl
  357f2e:	920b      	str	r2, [sp, #44]
  357f30:	1a5b      	subs	r3, r3, r1
  357f32:	4642      	mov	r2, r8
  357f34:	1898      	adds	r0, r3, r2
  357f36:	f726 ef2c 	blx	27ed90 <_stack+0x1fed90>
  357f3a:	9a08      	ldr	r2, [sp, #32]
  357f3c:	4649      	mov	r1, r9
  357f3e:	4680      	mov	r8, r0
  357f40:	588b      	ldr	r3, [r1, r2]
  357f42:	6818      	ldr	r0, [r3, #0]
  357f44:	f726 ef24 	blx	27ed90 <_stack+0x1fed90>
  357f48:	9911      	ldr	r1, [sp, #68]
  357f4a:	f727 e8b4 	blx	27f0b4 <_stack+0x1ff0b4>
  357f4e:	1c01      	adds	r1, r0, #0
  357f50:	4640      	mov	r0, r8
  357f52:	f726 eca8 	blx	27e8a4 <_stack+0x1fe8a4>
  357f56:	9b01      	ldr	r3, [sp, #4]
  357f58:	9906      	ldr	r1, [sp, #24]
  357f5a:	4680      	mov	r8, r0
  357f5c:	1a58      	subs	r0, r3, r1
  357f5e:	f726 ef18 	blx	27ed90 <_stack+0x1fed90>
  357f62:	4641      	mov	r1, r8
  357f64:	1c02      	adds	r2, r0, #0
  357f66:	2300      	movs	r3, #0
  357f68:	980b      	ldr	r0, [sp, #44]
  357f6a:	f00b f8b5 	bl	3630d8 <_ZN10AnimObject11SetPositionEfff>
  357f6e:	9903      	ldr	r1, [sp, #12]
  357f70:	464a      	mov	r2, r9
  357f72:	5853      	ldr	r3, [r2, r1]
  357f74:	2124      	movs	r1, #36
  357f76:	5c62      	ldrb	r2, [r4, r1]
  357f78:	569b      	ldrsb	r3, [r3, r2]
  357f7a:	2b16      	cmp	r3, #22
  357f7c:	d002      	beq.n	357f84 <_ZNK11MenuManager8_drawMapEv+0x1ac>
  357f7e:	980b      	ldr	r0, [sp, #44]
  357f80:	f00b f93e 	bl	363200 <_ZN10AnimObject4DrawEv>
  357f84:	682d      	ldr	r5, [r5, #0]
  357f86:	9a02      	ldr	r2, [sp, #8]
  357f88:	42aa      	cmp	r2, r5
  357f8a:	d000      	beq.n	357f8e <_ZNK11MenuManager8_drawMapEv+0x1b6>
  357f8c:	e771      	b.n	357e72 <_ZNK11MenuManager8_drawMapEv+0x9a>
  357f8e:	f763 fd7f 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  357f92:	1c04      	adds	r4, r0, #0
  357f94:	6940      	ldr	r0, [r0, #20]
  357f96:	f726 eefc 	blx	27ed90 <_stack+0x1fed90>
  357f9a:	9a08      	ldr	r2, [sp, #32]
  357f9c:	4649      	mov	r1, r9
  357f9e:	1c05      	adds	r5, r0, #0
  357fa0:	588b      	ldr	r3, [r1, r2]
  357fa2:	6818      	ldr	r0, [r3, #0]
  357fa4:	f726 eef4 	blx	27ed90 <_stack+0x1fed90>
  357fa8:	9911      	ldr	r1, [sp, #68]
  357faa:	f727 e884 	blx	27f0b4 <_stack+0x1ff0b4>
  357fae:	1c01      	adds	r1, r0, #0
  357fb0:	1c28      	adds	r0, r5, #0
  357fb2:	f726 ec78 	blx	27e8a4 <_stack+0x1fe8a4>
  357fb6:	f726 ecee 	blx	27e994 <_stack+0x1fe994>
  357fba:	6160      	str	r0, [r4, #20]
  357fbc:	f763 fd68 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  357fc0:	f767 f926 	bl	2bf210 <_ZNK12TargetMarker4drawEv>
  357fc4:	b013      	add	sp, #76
  357fc6:	bc3c      	pop	{r2, r3, r4, r5}
  357fc8:	4690      	mov	r8, r2
  357fca:	4699      	mov	r9, r3
  357fcc:	46a2      	mov	sl, r4
  357fce:	46ab      	mov	fp, r5
  357fd0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  357fd2:	6d23      	ldr	r3, [r4, #80]
  357fd4:	2b05      	cmp	r3, #5
  357fd6:	d000      	beq.n	357fda <_ZNK11MenuManager8_drawMapEv+0x202>
  357fd8:	e75a      	b.n	357e90 <_ZNK11MenuManager8_drawMapEv+0xb8>
  357fda:	f730 fb1f 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  357fde:	6843      	ldr	r3, [r0, #4]
  357fe0:	2b00      	cmp	r3, #0
  357fe2:	ddcf      	ble.n	357f84 <_ZNK11MenuManager8_drawMapEv+0x1ac>
  357fe4:	1c20      	adds	r0, r4, #0
  357fe6:	f7c9 ffef 	bl	321fc8 <_ZNK4Item8unlockedEv>
  357fea:	2800      	cmp	r0, #0
  357fec:	d000      	beq.n	357ff0 <_ZNK11MenuManager8_drawMapEv+0x218>
  357fee:	e74f      	b.n	357e90 <_ZNK11MenuManager8_drawMapEv+0xb8>
  357ff0:	682d      	ldr	r5, [r5, #0]
  357ff2:	e7c8      	b.n	357f86 <_ZNK11MenuManager8_drawMapEv+0x1ae>
  357ff4:	1c20      	adds	r0, r4, #0
  357ff6:	f7d3 fc81 	bl	32b8fc <_ZNK4Shop8unlockedEv>
  357ffa:	2800      	cmp	r0, #0
  357ffc:	d000      	beq.n	358000 <_ZNK11MenuManager8_drawMapEv+0x228>
  357ffe:	e747      	b.n	357e90 <_ZNK11MenuManager8_drawMapEv+0xb8>
  358000:	682d      	ldr	r5, [r5, #0]
  358002:	e7c0      	b.n	357f86 <_ZNK11MenuManager8_drawMapEv+0x1ae>
  358004:	1c20      	adds	r0, r4, #0
  358006:	f745 fbb5 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  35800a:	2800      	cmp	r0, #0
  35800c:	d100      	bne.n	358010 <_ZNK11MenuManager8_drawMapEv+0x238>
  35800e:	e743      	b.n	357e98 <_ZNK11MenuManager8_drawMapEv+0xc0>
  358010:	682d      	ldr	r5, [r5, #0]
  358012:	e7b8      	b.n	357f86 <_ZNK11MenuManager8_drawMapEv+0x1ae>
  358014:	0031bd7e 	.word	0x0031bd7e
  358018:	000034a4 	.word	0x000034a4
  35801c:	000005a4 	.word	0x000005a4
  358020:	00001654 	.word	0x00001654
