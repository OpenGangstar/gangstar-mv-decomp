/* _ZN9SpawnZone6UpdateEi
 * SpawnZone::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66388
 * Address: 0x0032f201  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66388
 * Status: analysis listing
 */

0032f200 <_ZN9SpawnZone6UpdateEi>:
  32f200:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32f202:	4657      	mov	r7, sl
  32f204:	4646      	mov	r6, r8
  32f206:	b4c0      	push	{r6, r7}
  32f208:	4e2f      	ldr	r6, [pc, #188]	(32f2c8 <_ZN9SpawnZone6UpdateEi+0xc8>)
  32f20a:	1c04      	adds	r4, r0, #0
  32f20c:	1c0d      	adds	r5, r1, #0
  32f20e:	447e      	add	r6, pc
  32f210:	f7fc fe90 	bl	32bf34 <_Z14IsForceRespawnv>
  32f214:	2800      	cmp	r0, #0
  32f216:	d033      	beq.n	32f280 <_ZN9SpawnZone6UpdateEi+0x80>
  32f218:	2300      	movs	r3, #0
  32f21a:	84a3      	strh	r3, [r4, #36]
  32f21c:	1c20      	adds	r0, r4, #0
  32f21e:	f7fd fc83 	bl	32cb28 <_ZNK9SpawnZone11HasFreeSlotEv>
  32f222:	4680      	mov	r8, r0
  32f224:	2800      	cmp	r0, #0
  32f226:	d102      	bne.n	32f22e <_ZN9SpawnZone6UpdateEi+0x2e>
  32f228:	6aa3      	ldr	r3, [r4, #40]
  32f22a:	2b11      	cmp	r3, #17
  32f22c:	d12e      	bne.n	32f28c <_ZN9SpawnZone6UpdateEi+0x8c>
  32f22e:	1c20      	adds	r0, r4, #0
  32f230:	f7ff ff2c 	bl	32f08c <_ZN9SpawnZone16GetVisiblePointsEv>
  32f234:	6ce3      	ldr	r3, [r4, #76]
  32f236:	6d21      	ldr	r1, [r4, #80]
  32f238:	1aca      	subs	r2, r1, r3
  32f23a:	1092      	asrs	r2, r2, #2
  32f23c:	2a00      	cmp	r2, #0
  32f23e:	d025      	beq.n	32f28c <_ZN9SpawnZone6UpdateEi+0x8c>
  32f240:	202c      	movs	r0, #44
  32f242:	2500      	movs	r5, #0
  32f244:	4682      	mov	sl, r0
  32f246:	e00d      	b.n	32f264 <_ZN9SpawnZone6UpdateEi+0x64>
  32f248:	6a7a      	ldr	r2, [r7, #36]
  32f24a:	2a00      	cmp	r2, #0
  32f24c:	d022      	beq.n	32f294 <_ZN9SpawnZone6UpdateEi+0x94>
  32f24e:	4650      	mov	r0, sl
  32f250:	5c12      	ldrb	r2, [r2, r0]
  32f252:	2acc      	cmp	r2, #204
  32f254:	d00b      	beq.n	32f26e <_ZN9SpawnZone6UpdateEi+0x6e>
  32f256:	2acd      	cmp	r2, #205
  32f258:	d009      	beq.n	32f26e <_ZN9SpawnZone6UpdateEi+0x6e>
  32f25a:	1aca      	subs	r2, r1, r3
  32f25c:	3501      	adds	r5, #1
  32f25e:	1092      	asrs	r2, r2, #2
  32f260:	4295      	cmp	r5, r2
  32f262:	d213      	bcs.n	32f28c <_ZN9SpawnZone6UpdateEi+0x8c>
  32f264:	00aa      	lsls	r2, r5, #2
  32f266:	589f      	ldr	r7, [r3, r2]
  32f268:	4642      	mov	r2, r8
  32f26a:	2a00      	cmp	r2, #0
  32f26c:	d0ec      	beq.n	32f248 <_ZN9SpawnZone6UpdateEi+0x48>
  32f26e:	1c20      	adds	r0, r4, #0
  32f270:	1c39      	adds	r1, r7, #0
  32f272:	f7fd fa81 	bl	32c778 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo>
  32f276:	2800      	cmp	r0, #0
  32f278:	d10f      	bne.n	32f29a <_ZN9SpawnZone6UpdateEi+0x9a>
  32f27a:	6ce3      	ldr	r3, [r4, #76]
  32f27c:	6d21      	ldr	r1, [r4, #80]
  32f27e:	e7ec      	b.n	32f25a <_ZN9SpawnZone6UpdateEi+0x5a>
  32f280:	8ca3      	ldrh	r3, [r4, #36]
  32f282:	041a      	lsls	r2, r3, #16
  32f284:	2a00      	cmp	r2, #0
  32f286:	ddc9      	ble.n	32f21c <_ZN9SpawnZone6UpdateEi+0x1c>
  32f288:	1b5d      	subs	r5, r3, r5
  32f28a:	84a5      	strh	r5, [r4, #36]
  32f28c:	bc0c      	pop	{r2, r3}
  32f28e:	4690      	mov	r8, r2
  32f290:	469a      	mov	sl, r3
  32f292:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32f294:	4650      	mov	r0, sl
  32f296:	7802      	ldrb	r2, [r0, #0]
  32f298:	e7dd      	b.n	32f256 <_ZN9SpawnZone6UpdateEi+0x56>
  32f29a:	1c20      	adds	r0, r4, #0
  32f29c:	1c39      	adds	r1, r7, #0
  32f29e:	f7fe fb8f 	bl	32d9c0 <_ZN9SpawnZone5spawnERK14SpawnPointInfo>
  32f2a2:	4b0a      	ldr	r3, [pc, #40]	(32f2cc <_ZN9SpawnZone6UpdateEi+0xcc>)
  32f2a4:	58f3      	ldr	r3, [r6, r3]
  32f2a6:	781b      	ldrb	r3, [r3, #0]
  32f2a8:	2b00      	cmp	r3, #0
  32f2aa:	d001      	beq.n	32f2b0 <_ZN9SpawnZone6UpdateEi+0xb0>
  32f2ac:	f7fd f8e0 	bl	32c470 <_Z14PrintSpawnInfov>
  32f2b0:	4b07      	ldr	r3, [pc, #28]	(32f2d0 <_ZN9SpawnZone6UpdateEi+0xd0>)
  32f2b2:	222c      	movs	r2, #44
  32f2b4:	5ca2      	ldrb	r2, [r4, r2]
  32f2b6:	58f3      	ldr	r3, [r6, r3]
  32f2b8:	1c20      	adds	r0, r4, #0
  32f2ba:	0092      	lsls	r2, r2, #2
  32f2bc:	58d3      	ldr	r3, [r2, r3]
  32f2be:	6899      	ldr	r1, [r3, #8]
  32f2c0:	68da      	ldr	r2, [r3, #12]
  32f2c2:	f7fd f945 	bl	32c550 <_ZN10SpawnPoint14resetSpawnTimeEii>
  32f2c6:	e7e1      	b.n	32f28c <_ZN9SpawnZone6UpdateEi+0x8c>
  32f2c8:	00344976 	.word	0x00344976
  32f2cc:	00001e58 	.word	0x00001e58
  32f2d0:	000009c0 	.word	0x000009c0
