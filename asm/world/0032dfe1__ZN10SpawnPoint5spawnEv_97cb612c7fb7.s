/* _ZN10SpawnPoint5spawnEv
 * SpawnPoint::spawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66823
 * Address: 0x0032dfe1  Size: 0x1d4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66823
 * Status: analysis listing
 */

0032dfe0 <_ZN10SpawnPoint5spawnEv>:
  32dfe0:	b5f0      	push	{r4, r5, r6, r7, lr}
  32dfe2:	465f      	mov	r7, fp
  32dfe4:	4656      	mov	r6, sl
  32dfe6:	464d      	mov	r5, r9
  32dfe8:	4644      	mov	r4, r8
  32dfea:	b4f0      	push	{r4, r5, r6, r7}
  32dfec:	4d6b      	ldr	r5, [pc, #428]	(32e19c <_ZN10SpawnPoint5spawnEv+0x1bc>)
  32dfee:	1c06      	adds	r6, r0, #0
  32dff0:	486b      	ldr	r0, [pc, #428]	(32e1a0 <_ZN10SpawnPoint5spawnEv+0x1c0>)
  32dff2:	447d      	add	r5, pc
  32dff4:	b093      	sub	sp, #76
  32dff6:	582b      	ldr	r3, [r5, r0]
  32dff8:	9000      	str	r0, [sp, #0]
  32dffa:	242c      	movs	r4, #44
  32dffc:	681b      	ldr	r3, [r3, #0]
  32dffe:	469b      	mov	fp, r3
  32e000:	f174 ff9c 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  32e004:	4a67      	ldr	r2, [pc, #412]	(32e1a4 <_ZN10SpawnPoint5spawnEv+0x1c4>)
  32e006:	5d33      	ldrb	r3, [r6, r4]
  32e008:	1c07      	adds	r7, r0, #0
  32e00a:	58aa      	ldr	r2, [r5, r2]
  32e00c:	0099      	lsls	r1, r3, #2
  32e00e:	4688      	mov	r8, r1
  32e010:	4692      	mov	sl, r2
  32e012:	4a65      	ldr	r2, [pc, #404]	(32e1a8 <_ZN10SpawnPoint5spawnEv+0x1c8>)
  32e014:	58aa      	ldr	r2, [r5, r2]
  32e016:	5cd1      	ldrb	r1, [r2, r3]
  32e018:	f750 ee8a 	blx	27ed30 <_stack+0x1fed30>
  32e01c:	4642      	mov	r2, r8
  32e01e:	4452      	add	r2, sl
  32e020:	6813      	ldr	r3, [r2, #0]
  32e022:	5c5b      	ldrb	r3, [r3, r1]
  32e024:	469a      	mov	sl, r3
  32e026:	f75a faf9 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32e02a:	4b60      	ldr	r3, [pc, #384]	(32e1ac <_ZN10SpawnPoint5spawnEv+0x1cc>)
  32e02c:	5d32      	ldrb	r2, [r6, r4]
  32e02e:	6841      	ldr	r1, [r0, #4]
  32e030:	4698      	mov	r8, r3
  32e032:	58eb      	ldr	r3, [r5, r3]
  32e034:	0092      	lsls	r2, r2, #2
  32e036:	58d3      	ldr	r3, [r2, r3]
  32e038:	681b      	ldr	r3, [r3, #0]
  32e03a:	2b10      	cmp	r3, #16
  32e03c:	d100      	bne.n	32e040 <_ZN10SpawnPoint5spawnEv+0x60>
  32e03e:	e075      	b.n	32e12c <_ZN10SpawnPoint5spawnEv+0x14c>
  32e040:	4b5b      	ldr	r3, [pc, #364]	(32e1b0 <_ZN10SpawnPoint5spawnEv+0x1d0>)
  32e042:	58eb      	ldr	r3, [r5, r3]
  32e044:	781b      	ldrb	r3, [r3, #0]
  32e046:	428b      	cmp	r3, r1
  32e048:	db66      	blt.n	32e118 <_ZN10SpawnPoint5spawnEv+0x138>
  32e04a:	4650      	mov	r0, sl
  32e04c:	f7fe ffc6 	bl	32cfdc <_ZN10SpawnPoint14getSpawnObjectEi>
  32e050:	1e04      	subs	r4, r0, #0
  32e052:	d05a      	beq.n	32e10a <_ZN10SpawnPoint5spawnEv+0x12a>
  32e054:	222c      	movs	r2, #44
  32e056:	5cb3      	ldrb	r3, [r6, r2]
  32e058:	4641      	mov	r1, r8
  32e05a:	5869      	ldr	r1, [r5, r1]
  32e05c:	009b      	lsls	r3, r3, #2
  32e05e:	4692      	mov	sl, r2
  32e060:	585b      	ldr	r3, [r3, r1]
  32e062:	4658      	mov	r0, fp
  32e064:	4657      	mov	r7, sl
  32e066:	4689      	mov	r9, r1
  32e068:	6819      	ldr	r1, [r3, #0]
  32e06a:	f76f fc1d 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  32e06e:	5df2      	ldrb	r2, [r6, r7]
  32e070:	4648      	mov	r0, r9
  32e072:	6823      	ldr	r3, [r4, #0]
  32e074:	0092      	lsls	r2, r2, #2
  32e076:	5812      	ldr	r2, [r2, r0]
  32e078:	6cdb      	ldr	r3, [r3, #76]
  32e07a:	1c20      	adds	r0, r4, #0
  32e07c:	6811      	ldr	r1, [r2, #0]
  32e07e:	4798      	blx	r3
  32e080:	6823      	ldr	r3, [r4, #0]
  32e082:	1c20      	adds	r0, r4, #0
  32e084:	6c5b      	ldr	r3, [r3, #68]
  32e086:	4798      	blx	r3
  32e088:	a905      	add	r1, sp, #20
  32e08a:	1c33      	adds	r3, r6, #0
  32e08c:	1c0a      	adds	r2, r1, #0
  32e08e:	3310      	adds	r3, #16
  32e090:	4688      	mov	r8, r1
  32e092:	cb83      	ldmia	r3!, {r0, r1, r7}
  32e094:	c283      	stmia	r2!, {r0, r1, r7}
  32e096:	681b      	ldr	r3, [r3, #0]
  32e098:	1c20      	adds	r0, r4, #0
  32e09a:	4641      	mov	r1, r8
  32e09c:	6013      	str	r3, [r2, #0]
  32e09e:	6823      	ldr	r3, [r4, #0]
  32e0a0:	af0f      	add	r7, sp, #60
  32e0a2:	6f5b      	ldr	r3, [r3, #116]
  32e0a4:	4798      	blx	r3
  32e0a6:	6873      	ldr	r3, [r6, #4]
  32e0a8:	1c20      	adds	r0, r4, #0
  32e0aa:	1c39      	adds	r1, r7, #0
  32e0ac:	930f      	str	r3, [sp, #60]
  32e0ae:	68b3      	ldr	r3, [r6, #8]
  32e0b0:	607b      	str	r3, [r7, #4]
  32e0b2:	68f3      	ldr	r3, [r6, #12]
  32e0b4:	60bb      	str	r3, [r7, #8]
  32e0b6:	6823      	ldr	r3, [r4, #0]
  32e0b8:	6edb      	ldr	r3, [r3, #108]
  32e0ba:	4798      	blx	r3
  32e0bc:	69a2      	ldr	r2, [r4, #24]
  32e0be:	8c33      	ldrh	r3, [r6, #32]
  32e0c0:	8c70      	ldrh	r0, [r6, #34]
  32e0c2:	9201      	str	r2, [sp, #4]
  32e0c4:	9303      	str	r3, [sp, #12]
  32e0c6:	9002      	str	r0, [sp, #8]
  32e0c8:	6823      	ldr	r3, [r4, #0]
  32e0ca:	a90c      	add	r1, sp, #48
  32e0cc:	1c08      	adds	r0, r1, #0
  32e0ce:	468b      	mov	fp, r1
  32e0d0:	6ddb      	ldr	r3, [r3, #92]
  32e0d2:	1c21      	adds	r1, r4, #0
  32e0d4:	4798      	blx	r3
  32e0d6:	9801      	ldr	r0, [sp, #4]
  32e0d8:	9903      	ldr	r1, [sp, #12]
  32e0da:	9a02      	ldr	r2, [sp, #8]
  32e0dc:	465b      	mov	r3, fp
  32e0de:	f781 fd21 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32e0e2:	6823      	ldr	r3, [r4, #0]
  32e0e4:	1c20      	adds	r0, r4, #0
  32e0e6:	1c39      	adds	r1, r7, #0
  32e0e8:	6edb      	ldr	r3, [r3, #108]
  32e0ea:	4798      	blx	r3
  32e0ec:	1c20      	adds	r0, r4, #0
  32e0ee:	f76f fb41 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  32e0f2:	2800      	cmp	r0, #0
  32e0f4:	d121      	bne.n	32e13a <_ZN10SpawnPoint5spawnEv+0x15a>
  32e0f6:	1c20      	adds	r0, r4, #0
  32e0f8:	f773 fdd2 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32e0fc:	69e0      	ldr	r0, [r4, #28]
  32e0fe:	2800      	cmp	r0, #0
  32e100:	d001      	beq.n	32e106 <_ZN10SpawnPoint5spawnEv+0x126>
  32e102:	f753 f989 	bl	281418 <_ZdaPv>
  32e106:	2300      	movs	r3, #0
  32e108:	61e3      	str	r3, [r4, #28]
  32e10a:	b013      	add	sp, #76
  32e10c:	bc3c      	pop	{r2, r3, r4, r5}
  32e10e:	4690      	mov	r8, r2
  32e110:	4699      	mov	r9, r3
  32e112:	46a2      	mov	sl, r4
  32e114:	46ab      	mov	fp, r5
  32e116:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32e118:	07f8      	lsls	r0, r7, #31
  32e11a:	d596      	bpl.n	32e04a <_ZN10SpawnPoint5spawnEv+0x6a>
  32e11c:	1c30      	adds	r0, r6, #0
  32e11e:	f7fe fa23 	bl	32c568 <_ZNK10SpawnPoint15_getCopMetatypeEi>
  32e122:	2800      	cmp	r0, #0
  32e124:	da00      	bge.n	32e128 <_ZN10SpawnPoint5spawnEv+0x148>
  32e126:	e790      	b.n	32e04a <_ZN10SpawnPoint5spawnEv+0x6a>
  32e128:	4682      	mov	sl, r0
  32e12a:	e78e      	b.n	32e04a <_ZN10SpawnPoint5spawnEv+0x6a>
  32e12c:	2905      	cmp	r1, #5
  32e12e:	d000      	beq.n	32e132 <_ZN10SpawnPoint5spawnEv+0x152>
  32e130:	e786      	b.n	32e040 <_ZN10SpawnPoint5spawnEv+0x60>
  32e132:	1c30      	adds	r0, r6, #0
  32e134:	f7ff fe0a 	bl	32dd4c <_ZN10SpawnPoint14_initRoadBlockEv>
  32e138:	e7e7      	b.n	32e10a <_ZN10SpawnPoint5spawnEv+0x12a>
  32e13a:	279c      	movs	r7, #156
  32e13c:	00bf      	lsls	r7, r7, #2
  32e13e:	59e0      	ldr	r0, [r4, r7]
  32e140:	239c      	movs	r3, #156
  32e142:	4641      	mov	r1, r8
  32e144:	6802      	ldr	r2, [r0, #0]
  32e146:	58d3      	ldr	r3, [r2, r3]
  32e148:	4798      	blx	r3
  32e14a:	59e7      	ldr	r7, [r4, r7]
  32e14c:	23a4      	movs	r3, #164
  32e14e:	1c21      	adds	r1, r4, #0
  32e150:	683a      	ldr	r2, [r7, #0]
  32e152:	58d3      	ldr	r3, [r2, r3]
  32e154:	aa09      	add	r2, sp, #36
  32e156:	4690      	mov	r8, r2
  32e158:	469b      	mov	fp, r3
  32e15a:	6823      	ldr	r3, [r4, #0]
  32e15c:	1c10      	adds	r0, r2, #0
  32e15e:	6ddb      	ldr	r3, [r3, #92]
  32e160:	4798      	blx	r3
  32e162:	1c38      	adds	r0, r7, #0
  32e164:	4641      	mov	r1, r8
  32e166:	4657      	mov	r7, sl
  32e168:	47d8      	blx	fp
  32e16a:	5df3      	ldrb	r3, [r6, r7]
  32e16c:	4648      	mov	r0, r9
  32e16e:	009b      	lsls	r3, r3, #2
  32e170:	581b      	ldr	r3, [r3, r0]
  32e172:	681b      	ldr	r3, [r3, #0]
  32e174:	2b11      	cmp	r3, #17
  32e176:	d0be      	beq.n	32e0f6 <_ZN10SpawnPoint5spawnEv+0x116>
  32e178:	1c20      	adds	r0, r4, #0
  32e17a:	f019 fc05 	bl	347988 <_ZN7Vehicle8setSpeedEv>
  32e17e:	6920      	ldr	r0, [r4, #16]
  32e180:	23b8      	movs	r3, #184
  32e182:	2101      	movs	r1, #1
  32e184:	6802      	ldr	r2, [r0, #0]
  32e186:	58d3      	ldr	r3, [r2, r3]
  32e188:	4798      	blx	r3
  32e18a:	9900      	ldr	r1, [sp, #0]
  32e18c:	2201      	movs	r2, #1
  32e18e:	4252      	negs	r2, r2
  32e190:	586b      	ldr	r3, [r5, r1]
  32e192:	1c21      	adds	r1, r4, #0
  32e194:	6818      	ldr	r0, [r3, #0]
  32e196:	f771 f879 	bl	29f28c <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei>
  32e19a:	e7ac      	b.n	32e0f6 <_ZN10SpawnPoint5spawnEv+0x116>
  32e19c:	00345b92 	.word	0x00345b92
  32e1a0:	000021ac 	.word	0x000021ac
  32e1a4:	00001850 	.word	0x00001850
  32e1a8:	000035c0 	.word	0x000035c0
  32e1ac:	000009c0 	.word	0x000009c0
  32e1b0:	000030c4 	.word	0x000030c4
