/* _Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_
 * IsPointInsideTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54832
 * Address: 0x0032c0d9  Size: 0x21a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:IsPointInsideTriangle
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54832
 * Status: analysis listing
 */

0032c0d8 <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_>:
  32c0d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  32c0da:	465f      	mov	r7, fp
  32c0dc:	4656      	mov	r6, sl
  32c0de:	464d      	mov	r5, r9
  32c0e0:	4644      	mov	r4, r8
  32c0e2:	b4f0      	push	{r4, r5, r6, r7}
  32c0e4:	b085      	sub	sp, #20
  32c0e6:	9002      	str	r0, [sp, #8]
  32c0e8:	1c1c      	adds	r4, r3, #0
  32c0ea:	680b      	ldr	r3, [r1, #0]
  32c0ec:	6820      	ldr	r0, [r4, #0]
  32c0ee:	1c0d      	adds	r5, r1, #0
  32c0f0:	1c19      	adds	r1, r3, #0
  32c0f2:	4690      	mov	r8, r2
  32c0f4:	469b      	mov	fp, r3
  32c0f6:	f752 ebd6 	blx	27e8a4 <_stack+0x1fe8a4>
  32c0fa:	686b      	ldr	r3, [r5, #4]
  32c0fc:	1c06      	adds	r6, r0, #0
  32c0fe:	9301      	str	r3, [sp, #4]
  32c100:	6860      	ldr	r0, [r4, #4]
  32c102:	1c19      	adds	r1, r3, #0
  32c104:	f752 ebce 	blx	27e8a4 <_stack+0x1fe8a4>
  32c108:	68ad      	ldr	r5, [r5, #8]
  32c10a:	4681      	mov	r9, r0
  32c10c:	68a0      	ldr	r0, [r4, #8]
  32c10e:	1c29      	adds	r1, r5, #0
  32c110:	f752 ebc8 	blx	27e8a4 <_stack+0x1fe8a4>
  32c114:	4643      	mov	r3, r8
  32c116:	46aa      	mov	sl, r5
  32c118:	4659      	mov	r1, fp
  32c11a:	1c05      	adds	r5, r0, #0
  32c11c:	6818      	ldr	r0, [r3, #0]
  32c11e:	f752 ebc2 	blx	27e8a4 <_stack+0x1fe8a4>
  32c122:	4643      	mov	r3, r8
  32c124:	1c04      	adds	r4, r0, #0
  32c126:	9901      	ldr	r1, [sp, #4]
  32c128:	6858      	ldr	r0, [r3, #4]
  32c12a:	f752 ebbc 	blx	27e8a4 <_stack+0x1fe8a4>
  32c12e:	4643      	mov	r3, r8
  32c130:	1c07      	adds	r7, r0, #0
  32c132:	4651      	mov	r1, sl
  32c134:	6898      	ldr	r0, [r3, #8]
  32c136:	f752 ebb6 	blx	27e8a4 <_stack+0x1fe8a4>
  32c13a:	9b02      	ldr	r3, [sp, #8]
  32c13c:	4680      	mov	r8, r0
  32c13e:	4659      	mov	r1, fp
  32c140:	6818      	ldr	r0, [r3, #0]
  32c142:	f752 ebb0 	blx	27e8a4 <_stack+0x1fe8a4>
  32c146:	9b02      	ldr	r3, [sp, #8]
  32c148:	9003      	str	r0, [sp, #12]
  32c14a:	9901      	ldr	r1, [sp, #4]
  32c14c:	6858      	ldr	r0, [r3, #4]
  32c14e:	f752 ebaa 	blx	27e8a4 <_stack+0x1fe8a4>
  32c152:	9b02      	ldr	r3, [sp, #8]
  32c154:	9001      	str	r0, [sp, #4]
  32c156:	4651      	mov	r1, sl
  32c158:	6898      	ldr	r0, [r3, #8]
  32c15a:	f752 eba4 	blx	27e8a4 <_stack+0x1fe8a4>
  32c15e:	1c31      	adds	r1, r6, #0
  32c160:	4683      	mov	fp, r0
  32c162:	1c30      	adds	r0, r6, #0
  32c164:	f753 e812 	blx	27f18c <_stack+0x1ff18c>
  32c168:	4649      	mov	r1, r9
  32c16a:	4682      	mov	sl, r0
  32c16c:	4648      	mov	r0, r9
  32c16e:	f753 e80e 	blx	27f18c <_stack+0x1ff18c>
  32c172:	1c01      	adds	r1, r0, #0
  32c174:	4650      	mov	r0, sl
  32c176:	f752 ef32 	blx	27efdc <_stack+0x1fefdc>
  32c17a:	1c29      	adds	r1, r5, #0
  32c17c:	4682      	mov	sl, r0
  32c17e:	1c28      	adds	r0, r5, #0
  32c180:	f753 e804 	blx	27f18c <_stack+0x1ff18c>
  32c184:	1c01      	adds	r1, r0, #0
  32c186:	4650      	mov	r0, sl
  32c188:	f752 ef28 	blx	27efdc <_stack+0x1fefdc>
  32c18c:	1c21      	adds	r1, r4, #0
  32c18e:	9002      	str	r0, [sp, #8]
  32c190:	1c30      	adds	r0, r6, #0
  32c192:	f752 effc 	blx	27f18c <_stack+0x1ff18c>
  32c196:	1c39      	adds	r1, r7, #0
  32c198:	4682      	mov	sl, r0
  32c19a:	4648      	mov	r0, r9
  32c19c:	f752 eff6 	blx	27f18c <_stack+0x1ff18c>
  32c1a0:	1c01      	adds	r1, r0, #0
  32c1a2:	4650      	mov	r0, sl
  32c1a4:	f752 ef1a 	blx	27efdc <_stack+0x1fefdc>
  32c1a8:	4641      	mov	r1, r8
  32c1aa:	4682      	mov	sl, r0
  32c1ac:	1c28      	adds	r0, r5, #0
  32c1ae:	f752 efee 	blx	27f18c <_stack+0x1ff18c>
  32c1b2:	1c01      	adds	r1, r0, #0
  32c1b4:	4650      	mov	r0, sl
  32c1b6:	f752 ef12 	blx	27efdc <_stack+0x1fefdc>
  32c1ba:	9903      	ldr	r1, [sp, #12]
  32c1bc:	4682      	mov	sl, r0
  32c1be:	1c30      	adds	r0, r6, #0
  32c1c0:	f752 efe4 	blx	27f18c <_stack+0x1ff18c>
  32c1c4:	9901      	ldr	r1, [sp, #4]
  32c1c6:	1c06      	adds	r6, r0, #0
  32c1c8:	4648      	mov	r0, r9
  32c1ca:	f752 efe0 	blx	27f18c <_stack+0x1ff18c>
  32c1ce:	1c01      	adds	r1, r0, #0
  32c1d0:	1c30      	adds	r0, r6, #0
  32c1d2:	f752 ef04 	blx	27efdc <_stack+0x1fefdc>
  32c1d6:	4659      	mov	r1, fp
  32c1d8:	1c06      	adds	r6, r0, #0
  32c1da:	1c28      	adds	r0, r5, #0
  32c1dc:	f752 efd6 	blx	27f18c <_stack+0x1ff18c>
  32c1e0:	1c01      	adds	r1, r0, #0
  32c1e2:	1c30      	adds	r0, r6, #0
  32c1e4:	f752 eefa 	blx	27efdc <_stack+0x1fefdc>
  32c1e8:	1c21      	adds	r1, r4, #0
  32c1ea:	4681      	mov	r9, r0
  32c1ec:	1c20      	adds	r0, r4, #0
  32c1ee:	f752 efce 	blx	27f18c <_stack+0x1ff18c>
  32c1f2:	1c39      	adds	r1, r7, #0
  32c1f4:	1c05      	adds	r5, r0, #0
  32c1f6:	1c38      	adds	r0, r7, #0
  32c1f8:	f752 efc8 	blx	27f18c <_stack+0x1ff18c>
  32c1fc:	1c01      	adds	r1, r0, #0
  32c1fe:	1c28      	adds	r0, r5, #0
  32c200:	f752 eeec 	blx	27efdc <_stack+0x1fefdc>
  32c204:	4641      	mov	r1, r8
  32c206:	1c05      	adds	r5, r0, #0
  32c208:	4640      	mov	r0, r8
  32c20a:	f752 efc0 	blx	27f18c <_stack+0x1ff18c>
  32c20e:	1c01      	adds	r1, r0, #0
  32c210:	1c28      	adds	r0, r5, #0
  32c212:	f752 eee4 	blx	27efdc <_stack+0x1fefdc>
  32c216:	9903      	ldr	r1, [sp, #12]
  32c218:	1c05      	adds	r5, r0, #0
  32c21a:	1c20      	adds	r0, r4, #0
  32c21c:	f752 efb6 	blx	27f18c <_stack+0x1ff18c>
  32c220:	9901      	ldr	r1, [sp, #4]
  32c222:	1c04      	adds	r4, r0, #0
  32c224:	1c38      	adds	r0, r7, #0
  32c226:	f752 efb2 	blx	27f18c <_stack+0x1ff18c>
  32c22a:	1c01      	adds	r1, r0, #0
  32c22c:	1c20      	adds	r0, r4, #0
  32c22e:	f752 eed6 	blx	27efdc <_stack+0x1fefdc>
  32c232:	4659      	mov	r1, fp
  32c234:	1c04      	adds	r4, r0, #0
  32c236:	4640      	mov	r0, r8
  32c238:	f752 efa8 	blx	27f18c <_stack+0x1ff18c>
  32c23c:	1c01      	adds	r1, r0, #0
  32c23e:	1c20      	adds	r0, r4, #0
  32c240:	f752 eecc 	blx	27efdc <_stack+0x1fefdc>
  32c244:	1c29      	adds	r1, r5, #0
  32c246:	1c06      	adds	r6, r0, #0
  32c248:	9802      	ldr	r0, [sp, #8]
  32c24a:	f752 efa0 	blx	27f18c <_stack+0x1ff18c>
  32c24e:	4651      	mov	r1, sl
  32c250:	1c04      	adds	r4, r0, #0
  32c252:	4650      	mov	r0, sl
  32c254:	f752 ef9a 	blx	27f18c <_stack+0x1ff18c>
  32c258:	1c01      	adds	r1, r0, #0
  32c25a:	1c20      	adds	r0, r4, #0
  32c25c:	f752 eb22 	blx	27e8a4 <_stack+0x1fe8a4>
  32c260:	1c01      	adds	r1, r0, #0
  32c262:	20fe      	movs	r0, #254
  32c264:	0580      	lsls	r0, r0, #22
  32c266:	f752 ef26 	blx	27f0b4 <_stack+0x1ff0b4>
  32c26a:	1c29      	adds	r1, r5, #0
  32c26c:	1c04      	adds	r4, r0, #0
  32c26e:	4648      	mov	r0, r9
  32c270:	f752 ef8c 	blx	27f18c <_stack+0x1ff18c>
  32c274:	1c31      	adds	r1, r6, #0
  32c276:	1c05      	adds	r5, r0, #0
  32c278:	4650      	mov	r0, sl
  32c27a:	f752 ef88 	blx	27f18c <_stack+0x1ff18c>
  32c27e:	1c01      	adds	r1, r0, #0
  32c280:	1c28      	adds	r0, r5, #0
  32c282:	f752 eb10 	blx	27e8a4 <_stack+0x1fe8a4>
  32c286:	1c21      	adds	r1, r4, #0
  32c288:	f752 ef80 	blx	27f18c <_stack+0x1ff18c>
  32c28c:	2100      	movs	r1, #0
  32c28e:	1c05      	adds	r5, r0, #0
  32c290:	f752 ead2 	blx	27e838 <_stack+0x1fe838>
  32c294:	2800      	cmp	r0, #0
  32c296:	d015      	beq.n	32c2c4 <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_+0x1ec>
  32c298:	1c31      	adds	r1, r6, #0
  32c29a:	9802      	ldr	r0, [sp, #8]
  32c29c:	f752 ef76 	blx	27f18c <_stack+0x1ff18c>
  32c2a0:	4649      	mov	r1, r9
  32c2a2:	1c06      	adds	r6, r0, #0
  32c2a4:	4650      	mov	r0, sl
  32c2a6:	f752 ef72 	blx	27f18c <_stack+0x1ff18c>
  32c2aa:	1c01      	adds	r1, r0, #0
  32c2ac:	1c30      	adds	r0, r6, #0
  32c2ae:	f752 eafa 	blx	27e8a4 <_stack+0x1fe8a4>
  32c2b2:	1c21      	adds	r1, r4, #0
  32c2b4:	f752 ef6a 	blx	27f18c <_stack+0x1ff18c>
  32c2b8:	2100      	movs	r1, #0
  32c2ba:	1c04      	adds	r4, r0, #0
  32c2bc:	f752 eabc 	blx	27e838 <_stack+0x1fe838>
  32c2c0:	2800      	cmp	r0, #0
  32c2c2:	d107      	bne.n	32c2d4 <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_+0x1fc>
  32c2c4:	2000      	movs	r0, #0
  32c2c6:	b005      	add	sp, #20
  32c2c8:	bc3c      	pop	{r2, r3, r4, r5}
  32c2ca:	4690      	mov	r8, r2
  32c2cc:	4699      	mov	r9, r3
  32c2ce:	46a2      	mov	sl, r4
  32c2d0:	46ab      	mov	fp, r5
  32c2d2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32c2d4:	1c21      	adds	r1, r4, #0
  32c2d6:	1c28      	adds	r0, r5, #0
  32c2d8:	f752 ee80 	blx	27efdc <_stack+0x1fefdc>
  32c2dc:	21fe      	movs	r1, #254
  32c2de:	0589      	lsls	r1, r1, #22
  32c2e0:	2600      	movs	r6, #0
  32c2e2:	f752 ec7e 	blx	27ebe0 <_stack+0x1febe0>
  32c2e6:	2800      	cmp	r0, #0
  32c2e8:	d000      	beq.n	32c2ec <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_+0x214>
  32c2ea:	2601      	movs	r6, #1
  32c2ec:	0636      	lsls	r6, r6, #24
  32c2ee:	0e30      	lsrs	r0, r6, #24
  32c2f0:	e7e9      	b.n	32c2c6 <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_+0x1ee>
