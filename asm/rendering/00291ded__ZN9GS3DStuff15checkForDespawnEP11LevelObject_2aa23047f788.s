/* _ZN9GS3DStuff15checkForDespawnEP11LevelObject
 * GS3DStuff::checkForDespawn(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66582
 * Address: 0x00291ded  Size: 0x3bc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66582
 * Status: analysis listing
 */

00291dec <_ZN9GS3DStuff15checkForDespawnEP11LevelObject>:
  291dec:	b5f0      	push	{r4, r5, r6, r7, lr}
  291dee:	465f      	mov	r7, fp
  291df0:	4656      	mov	r6, sl
  291df2:	464d      	mov	r5, r9
  291df4:	4644      	mov	r4, r8
  291df6:	b4f0      	push	{r4, r5, r6, r7}
  291df8:	4db6      	ldr	r5, [pc, #728]	(2920d4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2e8>)
  291dfa:	888b      	ldrh	r3, [r1, #4]
  291dfc:	b0a7      	sub	sp, #156
  291dfe:	447d      	add	r5, pc
  291e00:	1c0c      	adds	r4, r1, #0
  291e02:	0619      	lsls	r1, r3, #24
  291e04:	d403      	bmi.n	291e0e <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x22>
  291e06:	2281      	movs	r2, #129
  291e08:	0112      	lsls	r2, r2, #4
  291e0a:	4213      	tst	r3, r2
  291e0c:	d025      	beq.n	291e5a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x6e>
  291e0e:	4fb2      	ldr	r7, [pc, #712]	(2920d8 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2ec>)
  291e10:	1c20      	adds	r0, r4, #0
  291e12:	4eb2      	ldr	r6, [pc, #712]	(2920dc <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2f0>)
  291e14:	59eb      	ldr	r3, [r5, r7]
  291e16:	681b      	ldr	r3, [r3, #0]
  291e18:	4698      	mov	r8, r3
  291e1a:	f00c fbb1 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  291e1e:	2324      	movs	r3, #36
  291e20:	59aa      	ldr	r2, [r5, r6]
  291e22:	5ce3      	ldrb	r3, [r4, r3]
  291e24:	4682      	mov	sl, r0
  291e26:	56d3      	ldrsb	r3, [r2, r3]
  291e28:	2b08      	cmp	r3, #8
  291e2a:	d100      	bne.n	291e2e <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x42>
  291e2c:	e16c      	b.n	292108 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x31c>
  291e2e:	1c20      	adds	r0, r4, #0
  291e30:	f00b fca0 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  291e34:	2800      	cmp	r0, #0
  291e36:	d100      	bne.n	291e3a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x4e>
  291e38:	e0e2      	b.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  291e3a:	4ba9      	ldr	r3, [pc, #676]	(2920e0 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2f4>)
  291e3c:	5ce3      	ldrb	r3, [r4, r3]
  291e3e:	2b00      	cmp	r3, #0
  291e40:	d000      	beq.n	291e44 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x58>
  291e42:	e0dd      	b.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  291e44:	23a0      	movs	r3, #160
  291e46:	009b      	lsls	r3, r3, #2
  291e48:	58e3      	ldr	r3, [r4, r3]
  291e4a:	2b00      	cmp	r3, #0
  291e4c:	d012      	beq.n	291e74 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x88>
  291e4e:	69da      	ldr	r2, [r3, #28]
  291e50:	2a00      	cmp	r2, #0
  291e52:	d00a      	beq.n	291e6a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x7e>
  291e54:	889a      	ldrh	r2, [r3, #4]
  291e56:	0511      	lsls	r1, r2, #20
  291e58:	d407      	bmi.n	291e6a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x7e>
  291e5a:	1c20      	adds	r0, r4, #0
  291e5c:	b027      	add	sp, #156
  291e5e:	bc3c      	pop	{r2, r3, r4, r5}
  291e60:	4690      	mov	r8, r2
  291e62:	4699      	mov	r9, r3
  291e64:	46a2      	mov	sl, r4
  291e66:	46ab      	mov	fp, r5
  291e68:	bdf0      	pop	{r4, r5, r6, r7, pc}
  291e6a:	4a9e      	ldr	r2, [pc, #632]	(2920e4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2f8>)
  291e6c:	589a      	ldr	r2, [r3, r2]
  291e6e:	03d1      	lsls	r1, r2, #15
  291e70:	d500      	bpl.n	291e74 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x88>
  291e72:	e18c      	b.n	29218e <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x3a2>
  291e74:	ab1d      	add	r3, sp, #116
  291e76:	4699      	mov	r9, r3
  291e78:	6823      	ldr	r3, [r4, #0]
  291e7a:	4648      	mov	r0, r9
  291e7c:	1c21      	adds	r1, r4, #0
  291e7e:	6ddb      	ldr	r3, [r3, #92]
  291e80:	4798      	blx	r3
  291e82:	59eb      	ldr	r3, [r5, r7]
  291e84:	af1a      	add	r7, sp, #104
  291e86:	1c38      	adds	r0, r7, #0
  291e88:	681b      	ldr	r3, [r3, #0]
  291e8a:	1d19      	adds	r1, r3, #4
  291e8c:	685b      	ldr	r3, [r3, #4]
  291e8e:	6ddb      	ldr	r3, [r3, #92]
  291e90:	4798      	blx	r3
  291e92:	991d      	ldr	r1, [sp, #116]
  291e94:	9a1a      	ldr	r2, [sp, #104]
  291e96:	464b      	mov	r3, r9
  291e98:	9101      	str	r1, [sp, #4]
  291e9a:	9202      	str	r2, [sp, #8]
  291e9c:	685b      	ldr	r3, [r3, #4]
  291e9e:	6879      	ldr	r1, [r7, #4]
  291ea0:	464a      	mov	r2, r9
  291ea2:	469b      	mov	fp, r3
  291ea4:	23a0      	movs	r3, #160
  291ea6:	005b      	lsls	r3, r3, #1
  291ea8:	5ce3      	ldrb	r3, [r4, r3]
  291eaa:	9103      	str	r1, [sp, #12]
  291eac:	6890      	ldr	r0, [r2, #8]
  291eae:	68b9      	ldr	r1, [r7, #8]
  291eb0:	2b00      	cmp	r3, #0
  291eb2:	d027      	beq.n	291f04 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x118>
  291eb4:	f7ec ecf6 	blx	27e8a4 <_stack+0x1fe8a4>
  291eb8:	9903      	ldr	r1, [sp, #12]
  291eba:	4681      	mov	r9, r0
  291ebc:	4658      	mov	r0, fp
  291ebe:	f7ec ecf2 	blx	27e8a4 <_stack+0x1fe8a4>
  291ec2:	9902      	ldr	r1, [sp, #8]
  291ec4:	1c07      	adds	r7, r0, #0
  291ec6:	9801      	ldr	r0, [sp, #4]
  291ec8:	f7ec ecec 	blx	27e8a4 <_stack+0x1fe8a4>
  291ecc:	1c01      	adds	r1, r0, #0
  291ece:	f7ed e95e 	blx	27f18c <_stack+0x1ff18c>
  291ed2:	1c39      	adds	r1, r7, #0
  291ed4:	4683      	mov	fp, r0
  291ed6:	1c38      	adds	r0, r7, #0
  291ed8:	f7ed e958 	blx	27f18c <_stack+0x1ff18c>
  291edc:	1c01      	adds	r1, r0, #0
  291ede:	4658      	mov	r0, fp
  291ee0:	f7ed e87c 	blx	27efdc <_stack+0x1fefdc>
  291ee4:	4649      	mov	r1, r9
  291ee6:	1c07      	adds	r7, r0, #0
  291ee8:	4648      	mov	r0, r9
  291eea:	f7ed e950 	blx	27f18c <_stack+0x1ff18c>
  291eee:	1c01      	adds	r1, r0, #0
  291ef0:	1c38      	adds	r0, r7, #0
  291ef2:	f7ed e874 	blx	27efdc <_stack+0x1fefdc>
  291ef6:	f7ec ed4e 	blx	27e994 <_stack+0x1fe994>
  291efa:	4b7b      	ldr	r3, [pc, #492]	(2920e8 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2fc>)
  291efc:	4298      	cmp	r0, r3
  291efe:	dc01      	bgt.n	291f04 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x118>
  291f00:	2800      	cmp	r0, #0
  291f02:	dcaa      	bgt.n	291e5a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x6e>
  291f04:	4642      	mov	r2, r8
  291f06:	6853      	ldr	r3, [r2, #4]
  291f08:	af14      	add	r7, sp, #80
  291f0a:	4641      	mov	r1, r8
  291f0c:	1c38      	adds	r0, r7, #0
  291f0e:	3104      	adds	r1, #4
  291f10:	6ddb      	ldr	r3, [r3, #92]
  291f12:	4798      	blx	r3
  291f14:	ab11      	add	r3, sp, #68
  291f16:	4699      	mov	r9, r3
  291f18:	6823      	ldr	r3, [r4, #0]
  291f1a:	4648      	mov	r0, r9
  291f1c:	1c21      	adds	r1, r4, #0
  291f1e:	6ddb      	ldr	r3, [r3, #92]
  291f20:	4798      	blx	r3
  291f22:	464a      	mov	r2, r9
  291f24:	6851      	ldr	r1, [r2, #4]
  291f26:	6878      	ldr	r0, [r7, #4]
  291f28:	f7ec ecbc 	blx	27e8a4 <_stack+0x1fe8a4>
  291f2c:	464b      	mov	r3, r9
  291f2e:	6899      	ldr	r1, [r3, #8]
  291f30:	4683      	mov	fp, r0
  291f32:	68b8      	ldr	r0, [r7, #8]
  291f34:	f7ec ecb6 	blx	27e8a4 <_stack+0x1fe8a4>
  291f38:	9911      	ldr	r1, [sp, #68]
  291f3a:	4681      	mov	r9, r0
  291f3c:	9814      	ldr	r0, [sp, #80]
  291f3e:	f7ec ecb2 	blx	27e8a4 <_stack+0x1fe8a4>
  291f42:	af17      	add	r7, sp, #92
  291f44:	4659      	mov	r1, fp
  291f46:	464a      	mov	r2, r9
  291f48:	4653      	mov	r3, sl
  291f4a:	9017      	str	r0, [sp, #92]
  291f4c:	6079      	str	r1, [r7, #4]
  291f4e:	60ba      	str	r2, [r7, #8]
  291f50:	2b00      	cmp	r3, #0
  291f52:	d00d      	beq.n	291f70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x184>
  291f54:	23a0      	movs	r3, #160
  291f56:	009b      	lsls	r3, r3, #2
  291f58:	58e3      	ldr	r3, [r4, r3]
  291f5a:	2b00      	cmp	r3, #0
  291f5c:	d008      	beq.n	291f70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x184>
  291f5e:	1c38      	adds	r0, r7, #0
  291f60:	f7fd ffc4 	bl	28feec <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  291f64:	4961      	ldr	r1, [pc, #388]	(2920ec <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x300>)
  291f66:	f7ec ee3c 	blx	27ebe0 <_stack+0x1febe0>
  291f6a:	2800      	cmp	r0, #0
  291f6c:	d000      	beq.n	291f70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x184>
  291f6e:	e774      	b.n	291e5a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x6e>
  291f70:	23e2      	movs	r3, #226
  291f72:	00db      	lsls	r3, r3, #3
  291f74:	4642      	mov	r2, r8
  291f76:	58d0      	ldr	r0, [r2, r3]
  291f78:	42a0      	cmp	r0, r4
  291f7a:	d100      	bne.n	291f7e <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x192>
  291f7c:	e76e      	b.n	291e5c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x70>
  291f7e:	4b5c      	ldr	r3, [pc, #368]	(2920f0 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x304>)
  291f80:	4641      	mov	r1, r8
  291f82:	58c8      	ldr	r0, [r1, r3]
  291f84:	42a0      	cmp	r0, r4
  291f86:	d100      	bne.n	291f8a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x19e>
  291f88:	e768      	b.n	291e5c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x70>
  291f8a:	23e1      	movs	r3, #225
  291f8c:	00db      	lsls	r3, r3, #3
  291f8e:	58c8      	ldr	r0, [r1, r3]
  291f90:	42a0      	cmp	r0, r4
  291f92:	d100      	bne.n	291f96 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x1aa>
  291f94:	e762      	b.n	291e5c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x70>
  291f96:	278a      	movs	r7, #138
  291f98:	007f      	lsls	r7, r7, #1
  291f9a:	59e0      	ldr	r0, [r4, r7]
  291f9c:	2800      	cmp	r0, #0
  291f9e:	d02f      	beq.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  291fa0:	f00d fbbe 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  291fa4:	2800      	cmp	r0, #0
  291fa6:	d02b      	beq.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  291fa8:	59e1      	ldr	r1, [r4, r7]
  291faa:	af0b      	add	r7, sp, #44
  291fac:	1c38      	adds	r0, r7, #0
  291fae:	680b      	ldr	r3, [r1, #0]
  291fb0:	6ddb      	ldr	r3, [r3, #92]
  291fb2:	4798      	blx	r3
  291fb4:	6823      	ldr	r3, [r4, #0]
  291fb6:	aa08      	add	r2, sp, #32
  291fb8:	4690      	mov	r8, r2
  291fba:	1c10      	adds	r0, r2, #0
  291fbc:	6ddb      	ldr	r3, [r3, #92]
  291fbe:	1c21      	adds	r1, r4, #0
  291fc0:	4798      	blx	r3
  291fc2:	4643      	mov	r3, r8
  291fc4:	6859      	ldr	r1, [r3, #4]
  291fc6:	6878      	ldr	r0, [r7, #4]
  291fc8:	f7ec ec6c 	blx	27e8a4 <_stack+0x1fe8a4>
  291fcc:	4642      	mov	r2, r8
  291fce:	6891      	ldr	r1, [r2, #8]
  291fd0:	4682      	mov	sl, r0
  291fd2:	68b8      	ldr	r0, [r7, #8]
  291fd4:	f7ec ec66 	blx	27e8a4 <_stack+0x1fe8a4>
  291fd8:	9908      	ldr	r1, [sp, #32]
  291fda:	4680      	mov	r8, r0
  291fdc:	980b      	ldr	r0, [sp, #44]
  291fde:	f7ec ec62 	blx	27e8a4 <_stack+0x1fe8a4>
  291fe2:	af0e      	add	r7, sp, #56
  291fe4:	4653      	mov	r3, sl
  291fe6:	4641      	mov	r1, r8
  291fe8:	900e      	str	r0, [sp, #56]
  291fea:	607b      	str	r3, [r7, #4]
  291fec:	60b9      	str	r1, [r7, #8]
  291fee:	1c38      	adds	r0, r7, #0
  291ff0:	f7fd ff7c 	bl	28feec <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  291ff4:	493d      	ldr	r1, [pc, #244]	(2920ec <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x300>)
  291ff6:	f7ec edf4 	blx	27ebe0 <_stack+0x1febe0>
  291ffa:	2800      	cmp	r0, #0
  291ffc:	d000      	beq.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  291ffe:	e72c      	b.n	291e5a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x6e>
  292000:	1c20      	adds	r0, r4, #0
  292002:	f00b fbb7 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  292006:	2800      	cmp	r0, #0
  292008:	d112      	bne.n	292030 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x244>
  29200a:	4b3a      	ldr	r3, [pc, #232]	(2920f4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x308>)
  29200c:	1c20      	adds	r0, r4, #0
  29200e:	58ef      	ldr	r7, [r5, r3]
  292010:	f00b fbb0 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  292014:	2800      	cmp	r0, #0
  292016:	d112      	bne.n	29203e <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x252>
  292018:	4a37      	ldr	r2, [pc, #220]	(2920f8 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x30c>)
  29201a:	88a3      	ldrh	r3, [r4, #4]
  29201c:	4690      	mov	r8, r2
  29201e:	04d9      	lsls	r1, r3, #19
  292020:	d512      	bpl.n	292048 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x25c>
  292022:	4b36      	ldr	r3, [pc, #216]	(2920fc <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x310>)
  292024:	1c21      	adds	r1, r4, #0
  292026:	58eb      	ldr	r3, [r5, r3]
  292028:	6818      	ldr	r0, [r3, #0]
  29202a:	f00b fca7 	bl	29d97c <_ZN17GameObjectManager7despawnEP11LevelObject>
  29202e:	e715      	b.n	291e5c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x70>
  292030:	4b33      	ldr	r3, [pc, #204]	(292100 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x314>)
  292032:	1c20      	adds	r0, r4, #0
  292034:	58ef      	ldr	r7, [r5, r3]
  292036:	f00b fb9d 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  29203a:	2800      	cmp	r0, #0
  29203c:	d0ec      	beq.n	292018 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x22c>
  29203e:	4b31      	ldr	r3, [pc, #196]	(292104 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x318>)
  292040:	4698      	mov	r8, r3
  292042:	88a3      	ldrh	r3, [r4, #4]
  292044:	04d9      	lsls	r1, r3, #19
  292046:	d4ec      	bmi.n	292022 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x236>
  292048:	6823      	ldr	r3, [r4, #0]
  29204a:	aa05      	add	r2, sp, #20
  29204c:	1c10      	adds	r0, r2, #0
  29204e:	6ddb      	ldr	r3, [r3, #92]
  292050:	1c21      	adds	r1, r4, #0
  292052:	4692      	mov	sl, r2
  292054:	4798      	blx	r3
  292056:	6839      	ldr	r1, [r7, #0]
  292058:	9805      	ldr	r0, [sp, #20]
  29205a:	f7ec ec24 	blx	27e8a4 <_stack+0x1fe8a4>
  29205e:	4653      	mov	r3, sl
  292060:	4681      	mov	r9, r0
  292062:	6879      	ldr	r1, [r7, #4]
  292064:	6858      	ldr	r0, [r3, #4]
  292066:	f7ec ec1e 	blx	27e8a4 <_stack+0x1fe8a4>
  29206a:	4651      	mov	r1, sl
  29206c:	4683      	mov	fp, r0
  29206e:	6888      	ldr	r0, [r1, #8]
  292070:	68b9      	ldr	r1, [r7, #8]
  292072:	f7ec ec18 	blx	27e8a4 <_stack+0x1fe8a4>
  292076:	1c07      	adds	r7, r0, #0
  292078:	4640      	mov	r0, r8
  29207a:	f7ec ee8a 	blx	27ed90 <_stack+0x1fed90>
  29207e:	4649      	mov	r1, r9
  292080:	4682      	mov	sl, r0
  292082:	4648      	mov	r0, r9
  292084:	f7ed e882 	blx	27f18c <_stack+0x1ff18c>
  292088:	4659      	mov	r1, fp
  29208a:	4680      	mov	r8, r0
  29208c:	4658      	mov	r0, fp
  29208e:	f7ed e87e 	blx	27f18c <_stack+0x1ff18c>
  292092:	1c01      	adds	r1, r0, #0
  292094:	4640      	mov	r0, r8
  292096:	f7ec efa2 	blx	27efdc <_stack+0x1fefdc>
  29209a:	1c39      	adds	r1, r7, #0
  29209c:	4680      	mov	r8, r0
  29209e:	1c38      	adds	r0, r7, #0
  2920a0:	f7ed e874 	blx	27f18c <_stack+0x1ff18c>
  2920a4:	1c01      	adds	r1, r0, #0
  2920a6:	4640      	mov	r0, r8
  2920a8:	f7ec ef98 	blx	27efdc <_stack+0x1fefdc>
  2920ac:	1c01      	adds	r1, r0, #0
  2920ae:	4650      	mov	r0, sl
  2920b0:	f7ec ee8c 	blx	27edcc <_stack+0x1fedcc>
  2920b4:	2800      	cmp	r0, #0
  2920b6:	d1b4      	bne.n	292022 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x236>
  2920b8:	2324      	movs	r3, #36
  2920ba:	59aa      	ldr	r2, [r5, r6]
  2920bc:	5ce3      	ldrb	r3, [r4, r3]
  2920be:	5cd3      	ldrb	r3, [r2, r3]
  2920c0:	061b      	lsls	r3, r3, #24
  2920c2:	161b      	asrs	r3, r3, #24
  2920c4:	2b12      	cmp	r3, #18
  2920c6:	d0ac      	beq.n	292022 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x236>
  2920c8:	2b13      	cmp	r3, #19
  2920ca:	d0aa      	beq.n	292022 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x236>
  2920cc:	2b14      	cmp	r3, #20
  2920ce:	d000      	beq.n	2920d2 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2e6>
  2920d0:	e6c3      	b.n	291e5a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x6e>
  2920d2:	e7a6      	b.n	292022 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x236>
  2920d4:	003e1d86 	.word	0x003e1d86
  2920d8:	00002844 	.word	0x00002844
  2920dc:	000005a4 	.word	0x000005a4
  2920e0:	000001c9 	.word	0x000001c9
  2920e4:	00000584 	.word	0x00000584
  2920e8:	05f5e0ff 	.word	0x05f5e0ff
  2920ec:	466a6000 	.word	0x466a6000
  2920f0:	00000704 	.word	0x00000704
  2920f4:	00000c44 	.word	0x00000c44
  2920f8:	00895440 	.word	0x00895440
  2920fc:	00001b6c 	.word	0x00001b6c
  292100:	00003008 	.word	0x00003008
  292104:	01ee56f2 	.word	0x01ee56f2
  292108:	6822      	ldr	r2, [r4, #0]
  29210a:	2388      	movs	r3, #136
  29210c:	1c20      	adds	r0, r4, #0
  29210e:	58d3      	ldr	r3, [r2, r3]
  292110:	4798      	blx	r3
  292112:	2800      	cmp	r0, #0
  292114:	d000      	beq.n	292118 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x32c>
  292116:	e68a      	b.n	291e2e <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x42>
  292118:	1c20      	adds	r0, r4, #0
  29211a:	f7fc fb19 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  29211e:	2800      	cmp	r0, #0
  292120:	d000      	beq.n	292124 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x338>
  292122:	e69a      	b.n	291e5a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x6e>
  292124:	4652      	mov	r2, sl
  292126:	2a00      	cmp	r2, #0
  292128:	d100      	bne.n	29212c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x340>
  29212a:	e769      	b.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  29212c:	f7f6 fa76 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  292130:	6843      	ldr	r3, [r0, #4]
  292132:	2b00      	cmp	r3, #0
  292134:	dc00      	bgt.n	292138 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x34c>
  292136:	e763      	b.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  292138:	4b1a      	ldr	r3, [pc, #104]	(2921a4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x3b8>)
  29213a:	5ce3      	ldrb	r3, [r4, r3]
  29213c:	2b00      	cmp	r3, #0
  29213e:	d100      	bne.n	292142 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x356>
  292140:	e75e      	b.n	292000 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x214>
  292142:	4642      	mov	r2, r8
  292144:	ab23      	add	r3, sp, #140
  292146:	469a      	mov	sl, r3
  292148:	6853      	ldr	r3, [r2, #4]
  29214a:	4641      	mov	r1, r8
  29214c:	3104      	adds	r1, #4
  29214e:	6ddb      	ldr	r3, [r3, #92]
  292150:	4650      	mov	r0, sl
  292152:	4798      	blx	r3
  292154:	6823      	ldr	r3, [r4, #0]
  292156:	af20      	add	r7, sp, #128
  292158:	1c38      	adds	r0, r7, #0
  29215a:	6ddb      	ldr	r3, [r3, #92]
  29215c:	1c21      	adds	r1, r4, #0
  29215e:	4798      	blx	r3
  292160:	4653      	mov	r3, sl
  292162:	6858      	ldr	r0, [r3, #4]
  292164:	6879      	ldr	r1, [r7, #4]
  292166:	f7ec eb9e 	blx	27e8a4 <_stack+0x1fe8a4>
  29216a:	4651      	mov	r1, sl
  29216c:	4681      	mov	r9, r0
  29216e:	6888      	ldr	r0, [r1, #8]
  292170:	68b9      	ldr	r1, [r7, #8]
  292172:	f7ec eb98 	blx	27e8a4 <_stack+0x1fe8a4>
  292176:	9920      	ldr	r1, [sp, #128]
  292178:	4680      	mov	r8, r0
  29217a:	9823      	ldr	r0, [sp, #140]
  29217c:	f7ec eb92 	blx	27e8a4 <_stack+0x1fe8a4>
  292180:	af17      	add	r7, sp, #92
  292182:	464a      	mov	r2, r9
  292184:	4643      	mov	r3, r8
  292186:	9017      	str	r0, [sp, #92]
  292188:	607a      	str	r2, [r7, #4]
  29218a:	60bb      	str	r3, [r7, #8]
  29218c:	e72f      	b.n	291fee <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x202>
  29218e:	691a      	ldr	r2, [r3, #16]
  292190:	2a00      	cmp	r2, #0
  292192:	d100      	bne.n	292196 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x3aa>
  292194:	e66e      	b.n	291e74 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x88>
  292196:	238e      	movs	r3, #142
  292198:	005b      	lsls	r3, r3, #1
  29219a:	58d3      	ldr	r3, [r2, r3]
  29219c:	07da      	lsls	r2, r3, #31
  29219e:	d500      	bpl.n	2921a2 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x3b6>
  2921a0:	e65b      	b.n	291e5a <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x6e>
  2921a2:	e667      	b.n	291e74 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x88>
  2921a4:	000004a1 	.word	0x000004a1
