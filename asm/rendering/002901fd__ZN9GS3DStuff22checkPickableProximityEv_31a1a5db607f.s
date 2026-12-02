/* _ZN9GS3DStuff22checkPickableProximityEv
 * GS3DStuff::checkPickableProximity()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48239
 * Address: 0x002901fd  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48239
 * Status: analysis listing
 */

002901fc <_ZN9GS3DStuff22checkPickableProximityEv>:
  2901fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2901fe:	465f      	mov	r7, fp
  290200:	4656      	mov	r6, sl
  290202:	464d      	mov	r5, r9
  290204:	4644      	mov	r4, r8
  290206:	b4f0      	push	{r4, r5, r6, r7}
  290208:	4e44      	ldr	r6, [pc, #272]	(29031c <_ZN9GS3DStuff22checkPickableProximityEv+0x120>)
  29020a:	4b45      	ldr	r3, [pc, #276]	(290320 <_ZN9GS3DStuff22checkPickableProximityEv+0x124>)
  29020c:	b08d      	sub	sp, #52
  29020e:	447e      	add	r6, pc
  290210:	58f3      	ldr	r3, [r6, r3]
  290212:	2100      	movs	r1, #0
  290214:	6818      	ldr	r0, [r3, #0]
  290216:	f00d fc23 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  29021a:	1e04      	subs	r4, r0, #0
  29021c:	d069      	beq.n	2902f2 <_ZN9GS3DStuff22checkPickableProximityEv+0xf6>
  29021e:	4b41      	ldr	r3, [pc, #260]	(290324 <_ZN9GS3DStuff22checkPickableProximityEv+0x128>)
  290220:	2124      	movs	r1, #36
  290222:	2280      	movs	r2, #128
  290224:	58f3      	ldr	r3, [r6, r3]
  290226:	4689      	mov	r9, r1
  290228:	0092      	lsls	r2, r2, #2
  29022a:	469a      	mov	sl, r3
  29022c:	4b3e      	ldr	r3, [pc, #248]	(290328 <_ZN9GS3DStuff22checkPickableProximityEv+0x12c>)
  29022e:	a906      	add	r1, sp, #24
  290230:	46b0      	mov	r8, r6
  290232:	9203      	str	r2, [sp, #12]
  290234:	9304      	str	r3, [sp, #16]
  290236:	af09      	add	r7, sp, #36
  290238:	1c0e      	adds	r6, r1, #0
  29023a:	e001      	b.n	290240 <_ZN9GS3DStuff22checkPickableProximityEv+0x44>
  29023c:	1e2c      	subs	r4, r5, #0
  29023e:	d058      	beq.n	2902f2 <_ZN9GS3DStuff22checkPickableProximityEv+0xf6>
  290240:	464a      	mov	r2, r9
  290242:	5ca3      	ldrb	r3, [r4, r2]
  290244:	4651      	mov	r1, sl
  290246:	68e5      	ldr	r5, [r4, #12]
  290248:	56cb      	ldrsb	r3, [r1, r3]
  29024a:	2b18      	cmp	r3, #24
  29024c:	d1f6      	bne.n	29023c <_ZN9GS3DStuff22checkPickableProximityEv+0x40>
  29024e:	88a3      	ldrh	r3, [r4, #4]
  290250:	9a03      	ldr	r2, [sp, #12]
  290252:	4213      	tst	r3, r2
  290254:	d15b      	bne.n	29030e <_ZN9GS3DStuff22checkPickableProximityEv+0x112>
  290256:	2300      	movs	r3, #0
  290258:	9301      	str	r3, [sp, #4]
  29025a:	9904      	ldr	r1, [sp, #16]
  29025c:	4642      	mov	r2, r8
  29025e:	5853      	ldr	r3, [r2, r1]
  290260:	6818      	ldr	r0, [r3, #0]
  290262:	3004      	adds	r0, #4
  290264:	f7fe fa74 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  290268:	2800      	cmp	r0, #0
  29026a:	d049      	beq.n	290300 <_ZN9GS3DStuff22checkPickableProximityEv+0x104>
  29026c:	4a2f      	ldr	r2, [pc, #188]	(29032c <_ZN9GS3DStuff22checkPickableProximityEv+0x130>)
  29026e:	9205      	str	r2, [sp, #20]
  290270:	9a04      	ldr	r2, [sp, #16]
  290272:	4641      	mov	r1, r8
  290274:	1c38      	adds	r0, r7, #0
  290276:	588b      	ldr	r3, [r1, r2]
  290278:	681b      	ldr	r3, [r3, #0]
  29027a:	1d19      	adds	r1, r3, #4
  29027c:	685b      	ldr	r3, [r3, #4]
  29027e:	6ddb      	ldr	r3, [r3, #92]
  290280:	4798      	blx	r3
  290282:	6823      	ldr	r3, [r4, #0]
  290284:	1c30      	adds	r0, r6, #0
  290286:	1c21      	adds	r1, r4, #0
  290288:	6ddb      	ldr	r3, [r3, #92]
  29028a:	4798      	blx	r3
  29028c:	6831      	ldr	r1, [r6, #0]
  29028e:	6838      	ldr	r0, [r7, #0]
  290290:	f7ee eb08 	blx	27e8a4 <_stack+0x1fe8a4>
  290294:	6871      	ldr	r1, [r6, #4]
  290296:	4683      	mov	fp, r0
  290298:	6878      	ldr	r0, [r7, #4]
  29029a:	f7ee eb04 	blx	27e8a4 <_stack+0x1fe8a4>
  29029e:	9002      	str	r0, [sp, #8]
  2902a0:	9901      	ldr	r1, [sp, #4]
  2902a2:	68b0      	ldr	r0, [r6, #8]
  2902a4:	f7ee eafe 	blx	27e8a4 <_stack+0x1fe8a4>
  2902a8:	1c01      	adds	r1, r0, #0
  2902aa:	68b8      	ldr	r0, [r7, #8]
  2902ac:	f7ee eafa 	blx	27e8a4 <_stack+0x1fe8a4>
  2902b0:	4659      	mov	r1, fp
  2902b2:	9001      	str	r0, [sp, #4]
  2902b4:	4658      	mov	r0, fp
  2902b6:	f7ee ef6a 	blx	27f18c <_stack+0x1ff18c>
  2902ba:	4683      	mov	fp, r0
  2902bc:	9802      	ldr	r0, [sp, #8]
  2902be:	1c01      	adds	r1, r0, #0
  2902c0:	f7ee ef64 	blx	27f18c <_stack+0x1ff18c>
  2902c4:	1c01      	adds	r1, r0, #0
  2902c6:	4658      	mov	r0, fp
  2902c8:	f7ee ee88 	blx	27efdc <_stack+0x1fefdc>
  2902cc:	4683      	mov	fp, r0
  2902ce:	9801      	ldr	r0, [sp, #4]
  2902d0:	1c01      	adds	r1, r0, #0
  2902d2:	f7ee ef5c 	blx	27f18c <_stack+0x1ff18c>
  2902d6:	1c01      	adds	r1, r0, #0
  2902d8:	4658      	mov	r0, fp
  2902da:	f7ee ee80 	blx	27efdc <_stack+0x1fefdc>
  2902de:	9905      	ldr	r1, [sp, #20]
  2902e0:	f7ee ec7e 	blx	27ebe0 <_stack+0x1febe0>
  2902e4:	2800      	cmp	r0, #0
  2902e6:	d0a9      	beq.n	29023c <_ZN9GS3DStuff22checkPickableProximityEv+0x40>
  2902e8:	1c20      	adds	r0, r4, #0
  2902ea:	f092 f9a7 	bl	32263c <_ZN4Item6pickupEv>
  2902ee:	1e2c      	subs	r4, r5, #0
  2902f0:	d1a6      	bne.n	290240 <_ZN9GS3DStuff22checkPickableProximityEv+0x44>
  2902f2:	b00d      	add	sp, #52
  2902f4:	bc3c      	pop	{r2, r3, r4, r5}
  2902f6:	4690      	mov	r8, r2
  2902f8:	4699      	mov	r9, r3
  2902fa:	46a2      	mov	sl, r4
  2902fc:	46ab      	mov	fp, r5
  2902fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290300:	88a3      	ldrh	r3, [r4, #4]
  290302:	9903      	ldr	r1, [sp, #12]
  290304:	420b      	tst	r3, r1
  290306:	d105      	bne.n	290314 <_ZN9GS3DStuff22checkPickableProximityEv+0x118>
  290308:	4a09      	ldr	r2, [pc, #36]	(290330 <_ZN9GS3DStuff22checkPickableProximityEv+0x134>)
  29030a:	9205      	str	r2, [sp, #20]
  29030c:	e7b0      	b.n	290270 <_ZN9GS3DStuff22checkPickableProximityEv+0x74>
  29030e:	4909      	ldr	r1, [pc, #36]	(290334 <_ZN9GS3DStuff22checkPickableProximityEv+0x138>)
  290310:	9101      	str	r1, [sp, #4]
  290312:	e7a2      	b.n	29025a <_ZN9GS3DStuff22checkPickableProximityEv+0x5e>
  290314:	4b08      	ldr	r3, [pc, #32]	(290338 <_ZN9GS3DStuff22checkPickableProximityEv+0x13c>)
  290316:	9305      	str	r3, [sp, #20]
  290318:	e7aa      	b.n	290270 <_ZN9GS3DStuff22checkPickableProximityEv+0x74>
  29031a:	46c0      	nop			(mov r8, r8)
  29031c:	003e3976 	.word	0x003e3976
  290320:	000021ac 	.word	0x000021ac
  290324:	000005a4 	.word	0x000005a4
  290328:	00002844 	.word	0x00002844
  29032c:	47afc800 	.word	0x47afc800
  290330:	471c4000 	.word	0x471c4000
  290334:	42960000 	.word	0x42960000
  290338:	461c4000 	.word	0x461c4000
