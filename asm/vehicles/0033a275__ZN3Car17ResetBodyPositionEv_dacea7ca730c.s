/* _ZN3Car17ResetBodyPositionEv
 * Car::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71105
 * Address: 0x0033a275  Size: 0x188
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71105
 * Status: analysis listing
 */

0033a274 <_ZN3Car17ResetBodyPositionEv>:
  33a274:	b5f0      	push	{r4, r5, r6, r7, lr}
  33a276:	465f      	mov	r7, fp
  33a278:	4656      	mov	r6, sl
  33a27a:	464d      	mov	r5, r9
  33a27c:	4644      	mov	r4, r8
  33a27e:	b4f0      	push	{r4, r5, r6, r7}
  33a280:	b08d      	sub	sp, #52
  33a282:	1c04      	adds	r4, r0, #0
  33a284:	f765 fa4c 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  33a288:	2800      	cmp	r0, #0
  33a28a:	d100      	bne.n	33a28e <_ZN3Car17ResetBodyPositionEv+0x1a>
  33a28c:	e0a8      	b.n	33a3e0 <_ZN3Car17ResetBodyPositionEv+0x16c>
  33a28e:	ad07      	add	r5, sp, #28
  33a290:	2600      	movs	r6, #0
  33a292:	606e      	str	r6, [r5, #4]
  33a294:	60ae      	str	r6, [r5, #8]
  33a296:	6823      	ldr	r3, [r4, #0]
  33a298:	9607      	str	r6, [sp, #28]
  33a29a:	1c20      	adds	r0, r4, #0
  33a29c:	6e1b      	ldr	r3, [r3, #96]
  33a29e:	4798      	blx	r3
  33a2a0:	1c29      	adds	r1, r5, #0
  33a2a2:	f76b fc25 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  33a2a6:	2394      	movs	r3, #148
  33a2a8:	009b      	lsls	r3, r3, #2
  33a2aa:	58e3      	ldr	r3, [r4, r3]
  33a2ac:	a804      	add	r0, sp, #16
  33a2ae:	1c21      	adds	r1, r4, #0
  33a2b0:	469a      	mov	sl, r3
  33a2b2:	6823      	ldr	r3, [r4, #0]
  33a2b4:	af01      	add	r7, sp, #4
  33a2b6:	6ddb      	ldr	r3, [r3, #92]
  33a2b8:	4798      	blx	r3
  33a2ba:	9804      	ldr	r0, [sp, #16]
  33a2bc:	494c      	ldr	r1, [pc, #304]	(33a3f0 <_ZN3Car17ResetBodyPositionEv+0x17c>)
  33a2be:	f744 eefa 	blx	27f0b4 <_stack+0x1ff0b4>
  33a2c2:	6823      	ldr	r3, [r4, #0]
  33a2c4:	4680      	mov	r8, r0
  33a2c6:	1c21      	adds	r1, r4, #0
  33a2c8:	6ddb      	ldr	r3, [r3, #92]
  33a2ca:	1c38      	adds	r0, r7, #0
  33a2cc:	4798      	blx	r3
  33a2ce:	6878      	ldr	r0, [r7, #4]
  33a2d0:	4947      	ldr	r1, [pc, #284]	(33a3f0 <_ZN3Car17ResetBodyPositionEv+0x17c>)
  33a2d2:	f744 eef0 	blx	27f0b4 <_stack+0x1ff0b4>
  33a2d6:	af0a      	add	r7, sp, #40
  33a2d8:	4641      	mov	r1, r8
  33a2da:	910a      	str	r1, [sp, #40]
  33a2dc:	6078      	str	r0, [r7, #4]
  33a2de:	68a8      	ldr	r0, [r5, #8]
  33a2e0:	4944      	ldr	r1, [pc, #272]	(33a3f4 <_ZN3Car17ResetBodyPositionEv+0x180>)
  33a2e2:	f744 ef54 	blx	27f18c <_stack+0x1ff18c>
  33a2e6:	1c39      	adds	r1, r7, #0
  33a2e8:	1c02      	adds	r2, r0, #0
  33a2ea:	4650      	mov	r0, sl
  33a2ec:	f22d f93a 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  33a2f0:	1c20      	adds	r0, r4, #0
  33a2f2:	f00c fa57 	bl	3467a4 <_ZN7Vehicle16resetPreviousPosEv>
  33a2f6:	2288      	movs	r2, #136
  33a2f8:	58a5      	ldr	r5, [r4, r2]
  33a2fa:	4692      	mov	sl, r2
  33a2fc:	6828      	ldr	r0, [r5, #0]
  33a2fe:	2800      	cmp	r0, #0
  33a300:	d06a      	beq.n	33a3d8 <_ZN3Car17ResetBodyPositionEv+0x164>
  33a302:	2390      	movs	r3, #144
  33a304:	195b      	adds	r3, r3, r5
  33a306:	4698      	mov	r8, r3
  33a308:	6803      	ldr	r3, [r0, #0]
  33a30a:	22a0      	movs	r2, #160
  33a30c:	21d8      	movs	r1, #216
  33a30e:	1949      	adds	r1, r1, r5
  33a310:	589b      	ldr	r3, [r3, r2]
  33a312:	4689      	mov	r9, r1
  33a314:	4693      	mov	fp, r2
  33a316:	4798      	blx	r3
  33a318:	6802      	ldr	r2, [r0, #0]
  33a31a:	6843      	ldr	r3, [r0, #4]
  33a31c:	2180      	movs	r1, #128
  33a31e:	0609      	lsls	r1, r1, #24
  33a320:	1c2f      	adds	r7, r5, #0
  33a322:	3748      	adds	r7, #72
  33a324:	61aa      	str	r2, [r5, #24]
  33a326:	1852      	adds	r2, r2, r1
  33a328:	61eb      	str	r3, [r5, #28]
  33a32a:	622e      	str	r6, [r5, #32]
  33a32c:	61fb      	str	r3, [r7, #28]
  33a32e:	623e      	str	r6, [r7, #32]
  33a330:	61ba      	str	r2, [r7, #24]
  33a332:	4653      	mov	r3, sl
  33a334:	58e2      	ldr	r2, [r4, r3]
  33a336:	2390      	movs	r3, #144
  33a338:	4659      	mov	r1, fp
  33a33a:	58d0      	ldr	r0, [r2, r3]
  33a33c:	6803      	ldr	r3, [r0, #0]
  33a33e:	585b      	ldr	r3, [r3, r1]
  33a340:	4798      	blx	r3
  33a342:	6803      	ldr	r3, [r0, #0]
  33a344:	6840      	ldr	r0, [r0, #4]
  33a346:	4642      	mov	r2, r8
  33a348:	2180      	movs	r1, #128
  33a34a:	6193      	str	r3, [r2, #24]
  33a34c:	61d0      	str	r0, [r2, #28]
  33a34e:	6216      	str	r6, [r2, #32]
  33a350:	0609      	lsls	r1, r1, #24
  33a352:	464a      	mov	r2, r9
  33a354:	18c9      	adds	r1, r1, r3
  33a356:	61d0      	str	r0, [r2, #28]
  33a358:	4682      	mov	sl, r0
  33a35a:	6191      	str	r1, [r2, #24]
  33a35c:	6216      	str	r6, [r2, #32]
  33a35e:	468b      	mov	fp, r1
  33a360:	69e8      	ldr	r0, [r5, #28]
  33a362:	69f9      	ldr	r1, [r7, #28]
  33a364:	f744 ee3a 	blx	27efdc <_stack+0x1fefdc>
  33a368:	4642      	mov	r2, r8
  33a36a:	69d1      	ldr	r1, [r2, #28]
  33a36c:	f744 ee36 	blx	27efdc <_stack+0x1fefdc>
  33a370:	1c01      	adds	r1, r0, #0
  33a372:	4650      	mov	r0, sl
  33a374:	f744 ee32 	blx	27efdc <_stack+0x1fefdc>
  33a378:	21fa      	movs	r1, #250
  33a37a:	0589      	lsls	r1, r1, #22
  33a37c:	f744 ef06 	blx	27f18c <_stack+0x1ff18c>
  33a380:	6a39      	ldr	r1, [r7, #32]
  33a382:	4681      	mov	r9, r0
  33a384:	6a28      	ldr	r0, [r5, #32]
  33a386:	f744 ee2a 	blx	27efdc <_stack+0x1fefdc>
  33a38a:	4643      	mov	r3, r8
  33a38c:	6a19      	ldr	r1, [r3, #32]
  33a38e:	f744 ee26 	blx	27efdc <_stack+0x1fefdc>
  33a392:	1c31      	adds	r1, r6, #0
  33a394:	f744 ee22 	blx	27efdc <_stack+0x1fefdc>
  33a398:	21fa      	movs	r1, #250
  33a39a:	0589      	lsls	r1, r1, #22
  33a39c:	f744 eef6 	blx	27f18c <_stack+0x1ff18c>
  33a3a0:	69b9      	ldr	r1, [r7, #24]
  33a3a2:	4682      	mov	sl, r0
  33a3a4:	69a8      	ldr	r0, [r5, #24]
  33a3a6:	f744 ee1a 	blx	27efdc <_stack+0x1fefdc>
  33a3aa:	4642      	mov	r2, r8
  33a3ac:	6991      	ldr	r1, [r2, #24]
  33a3ae:	f744 ee16 	blx	27efdc <_stack+0x1fefdc>
  33a3b2:	1c01      	adds	r1, r0, #0
  33a3b4:	4658      	mov	r0, fp
  33a3b6:	f744 ee12 	blx	27efdc <_stack+0x1fefdc>
  33a3ba:	21fa      	movs	r1, #250
  33a3bc:	0589      	lsls	r1, r1, #22
  33a3be:	f744 eee6 	blx	27f18c <_stack+0x1ff18c>
  33a3c2:	238f      	movs	r3, #143
  33a3c4:	009b      	lsls	r3, r3, #2
  33a3c6:	4649      	mov	r1, r9
  33a3c8:	268e      	movs	r6, #142
  33a3ca:	50e1      	str	r1, [r4, r3]
  33a3cc:	2390      	movs	r3, #144
  33a3ce:	00b6      	lsls	r6, r6, #2
  33a3d0:	009b      	lsls	r3, r3, #2
  33a3d2:	4652      	mov	r2, sl
  33a3d4:	51a0      	str	r0, [r4, r6]
  33a3d6:	50e2      	str	r2, [r4, r3]
  33a3d8:	4a07      	ldr	r2, [pc, #28]	(33a3f8 <_ZN3Car17ResetBodyPositionEv+0x184>)
  33a3da:	23ff      	movs	r3, #255
  33a3dc:	009b      	lsls	r3, r3, #2
  33a3de:	50e2      	str	r2, [r4, r3]
  33a3e0:	b00d      	add	sp, #52
  33a3e2:	bc3c      	pop	{r2, r3, r4, r5}
  33a3e4:	4690      	mov	r8, r2
  33a3e6:	4699      	mov	r9, r3
  33a3e8:	46a2      	mov	sl, r4
  33a3ea:	46ab      	mov	fp, r5
  33a3ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33a3ee:	46c0      	nop			(mov r8, r8)
  33a3f0:	42c80000 	.word	0x42c80000
  33a3f4:	bc8efa35 	.word	0xbc8efa35
  33a3f8:	447a0000 	.word	0x447a0000
