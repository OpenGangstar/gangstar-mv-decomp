/* _ZN9FPSCamera5enterEv
 * FPSCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66242
 * Address: 0x003531e5  Size: 0x1bc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66242
 * Status: analysis listing
 */

003531e4 <_ZN9FPSCamera5enterEv>:
  3531e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3531e6:	465f      	mov	r7, fp
  3531e8:	4656      	mov	r6, sl
  3531ea:	464d      	mov	r5, r9
  3531ec:	4644      	mov	r4, r8
  3531ee:	b4f0      	push	{r4, r5, r6, r7}
  3531f0:	6844      	ldr	r4, [r0, #4]
  3531f2:	4b66      	ldr	r3, [pc, #408]	(35338c <_ZN9FPSCamera5enterEv+0x1a8>)
  3531f4:	2700      	movs	r7, #0
  3531f6:	62c7      	str	r7, [r0, #44]
  3531f8:	58e3      	ldr	r3, [r4, r3]
  3531fa:	b09d      	sub	sp, #116
  3531fc:	1c05      	adds	r5, r0, #0
  3531fe:	2b00      	cmp	r3, #0
  353200:	d100      	bne.n	353204 <_ZN9FPSCamera5enterEv+0x20>
  353202:	e0ae      	b.n	353362 <_ZN9FPSCamera5enterEv+0x17e>
  353204:	6823      	ldr	r3, [r4, #0]
  353206:	aa19      	add	r2, sp, #100
  353208:	1c10      	adds	r0, r2, #0
  35320a:	1c21      	adds	r1, r4, #0
  35320c:	6ddb      	ldr	r3, [r3, #92]
  35320e:	4692      	mov	sl, r2
  353210:	4798      	blx	r3
  353212:	6822      	ldr	r2, [r4, #0]
  353214:	239e      	movs	r3, #158
  353216:	005b      	lsls	r3, r3, #1
  353218:	58d3      	ldr	r3, [r2, r3]
  35321a:	1c20      	adds	r0, r4, #0
  35321c:	4798      	blx	r3
  35321e:	6803      	ldr	r3, [r0, #0]
  353220:	ae16      	add	r6, sp, #88
  353222:	1c01      	adds	r1, r0, #0
  353224:	6ddb      	ldr	r3, [r3, #92]
  353226:	1c30      	adds	r0, r6, #0
  353228:	4798      	blx	r3
  35322a:	68b3      	ldr	r3, [r6, #8]
  35322c:	4652      	mov	r2, sl
  35322e:	1c21      	adds	r1, r4, #0
  353230:	6093      	str	r3, [r2, #8]
  353232:	ab13      	add	r3, sp, #76
  353234:	4698      	mov	r8, r3
  353236:	6823      	ldr	r3, [r4, #0]
  353238:	4640      	mov	r0, r8
  35323a:	466e      	mov	r6, sp
  35323c:	6e5b      	ldr	r3, [r3, #100]
  35323e:	4798      	blx	r3
  353240:	6823      	ldr	r3, [r4, #0]
  353242:	aa10      	add	r2, sp, #64
  353244:	1c10      	adds	r0, r2, #0
  353246:	6e9b      	ldr	r3, [r3, #104]
  353248:	1c21      	adds	r1, r4, #0
  35324a:	4691      	mov	r9, r2
  35324c:	4798      	blx	r3
  35324e:	23fe      	movs	r3, #254
  353250:	059b      	lsls	r3, r3, #22
  353252:	60f3      	str	r3, [r6, #12]
  353254:	6077      	str	r7, [r6, #4]
  353256:	60b7      	str	r7, [r6, #8]
  353258:	6ae8      	ldr	r0, [r5, #44]
  35325a:	494d      	ldr	r1, [pc, #308]	(353390 <_ZN9FPSCamera5enterEv+0x1ac>)
  35325c:	469b      	mov	fp, r3
  35325e:	9700      	str	r7, [sp, #0]
  353260:	f72b ef94 	blx	27f18c <_stack+0x1ff18c>
  353264:	4642      	mov	r2, r8
  353266:	1c01      	adds	r1, r0, #0
  353268:	4668      	mov	r0, sp
  35326a:	f751 ff0b 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  35326e:	af0a      	add	r7, sp, #40
  353270:	4668      	mov	r0, sp
  353272:	f73c fdb1 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  353276:	464a      	mov	r2, r9
  353278:	1c38      	adds	r0, r7, #0
  35327a:	4669      	mov	r1, sp
  35327c:	f73b f962 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  353280:	6878      	ldr	r0, [r7, #4]
  353282:	4944      	ldr	r1, [pc, #272]	(353394 <_ZN9FPSCamera5enterEv+0x1b0>)
  353284:	f72b ef82 	blx	27f18c <_stack+0x1ff18c>
  353288:	4942      	ldr	r1, [pc, #264]	(353394 <_ZN9FPSCamera5enterEv+0x1b0>)
  35328a:	4680      	mov	r8, r0
  35328c:	68b8      	ldr	r0, [r7, #8]
  35328e:	f72b ef7e 	blx	27f18c <_stack+0x1ff18c>
  353292:	4940      	ldr	r1, [pc, #256]	(353394 <_ZN9FPSCamera5enterEv+0x1b0>)
  353294:	1c06      	adds	r6, r0, #0
  353296:	980a      	ldr	r0, [sp, #40]
  353298:	f72b ef78 	blx	27f18c <_stack+0x1ff18c>
  35329c:	af0d      	add	r7, sp, #52
  35329e:	4642      	mov	r2, r8
  3532a0:	607a      	str	r2, [r7, #4]
  3532a2:	60be      	str	r6, [r7, #8]
  3532a4:	900d      	str	r0, [sp, #52]
  3532a6:	1c38      	adds	r0, r7, #0
  3532a8:	f73c fde6 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3532ac:	1c28      	adds	r0, r5, #0
  3532ae:	f7fc fe75 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  3532b2:	4653      	mov	r3, sl
  3532b4:	4680      	mov	r8, r0
  3532b6:	6859      	ldr	r1, [r3, #4]
  3532b8:	6840      	ldr	r0, [r0, #4]
  3532ba:	f72b eaf4 	blx	27e8a4 <_stack+0x1fe8a4>
  3532be:	4653      	mov	r3, sl
  3532c0:	4642      	mov	r2, r8
  3532c2:	6899      	ldr	r1, [r3, #8]
  3532c4:	4681      	mov	r9, r0
  3532c6:	6890      	ldr	r0, [r2, #8]
  3532c8:	f72b eaec 	blx	27e8a4 <_stack+0x1fe8a4>
  3532cc:	4642      	mov	r2, r8
  3532ce:	9919      	ldr	r1, [sp, #100]
  3532d0:	4682      	mov	sl, r0
  3532d2:	6810      	ldr	r0, [r2, #0]
  3532d4:	f72b eae6 	blx	27e8a4 <_stack+0x1fe8a4>
  3532d8:	ae07      	add	r6, sp, #28
  3532da:	464b      	mov	r3, r9
  3532dc:	4652      	mov	r2, sl
  3532de:	6073      	str	r3, [r6, #4]
  3532e0:	60b2      	str	r2, [r6, #8]
  3532e2:	9007      	str	r0, [sp, #28]
  3532e4:	1c30      	adds	r0, r6, #0
  3532e6:	f73c fdc7 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3532ea:	9907      	ldr	r1, [sp, #28]
  3532ec:	980d      	ldr	r0, [sp, #52]
  3532ee:	f72b ef4e 	blx	27f18c <_stack+0x1ff18c>
  3532f2:	6871      	ldr	r1, [r6, #4]
  3532f4:	4680      	mov	r8, r0
  3532f6:	6878      	ldr	r0, [r7, #4]
  3532f8:	f72b ef48 	blx	27f18c <_stack+0x1ff18c>
  3532fc:	1c01      	adds	r1, r0, #0
  3532fe:	4640      	mov	r0, r8
  353300:	f72b ee6c 	blx	27efdc <_stack+0x1fefdc>
  353304:	68b1      	ldr	r1, [r6, #8]
  353306:	4680      	mov	r8, r0
  353308:	68b8      	ldr	r0, [r7, #8]
  35330a:	f72b ef40 	blx	27f18c <_stack+0x1ff18c>
  35330e:	1c01      	adds	r1, r0, #0
  353310:	4640      	mov	r0, r8
  353312:	f72b ee64 	blx	27efdc <_stack+0x1fefdc>
  353316:	4920      	ldr	r1, [pc, #128]	(353398 <_ZN9FPSCamera5enterEv+0x1b4>)
  353318:	1c07      	adds	r7, r0, #0
  35331a:	f72b ec62 	blx	27ebe0 <_stack+0x1febe0>
  35331e:	2800      	cmp	r0, #0
  353320:	d029      	beq.n	353376 <_ZN9FPSCamera5enterEv+0x192>
  353322:	4f1d      	ldr	r7, [pc, #116]	(353398 <_ZN9FPSCamera5enterEv+0x1b4>)
  353324:	1c38      	adds	r0, r7, #0
  353326:	f72b ead6 	blx	27e8d4 <_stack+0x1fe8d4>
  35332a:	491c      	ldr	r1, [pc, #112]	(35339c <_ZN9FPSCamera5enterEv+0x1b8>)
  35332c:	f72b ef2e 	blx	27f18c <_stack+0x1ff18c>
  353330:	62e8      	str	r0, [r5, #44]
  353332:	1c07      	adds	r7, r0, #0
  353334:	2100      	movs	r1, #0
  353336:	68b0      	ldr	r0, [r6, #8]
  353338:	f72b ec52 	blx	27ebe0 <_stack+0x1febe0>
  35333c:	2800      	cmp	r0, #0
  35333e:	d122      	bne.n	353386 <_ZN9FPSCamera5enterEv+0x1a2>
  353340:	4815      	ldr	r0, [pc, #84]	(353398 <_ZN9FPSCamera5enterEv+0x1b4>)
  353342:	1c39      	adds	r1, r7, #0
  353344:	f72b ef22 	blx	27f18c <_stack+0x1ff18c>
  353348:	4b10      	ldr	r3, [pc, #64]	(35338c <_ZN9FPSCamera5enterEv+0x1a8>)
  35334a:	62e8      	str	r0, [r5, #44]
  35334c:	ae04      	add	r6, sp, #16
  35334e:	58e1      	ldr	r1, [r4, r3]
  353350:	1c30      	adds	r0, r6, #0
  353352:	680b      	ldr	r3, [r1, #0]
  353354:	6ddb      	ldr	r3, [r3, #92]
  353356:	4798      	blx	r3
  353358:	1c20      	adds	r0, r4, #0
  35335a:	1c31      	adds	r1, r6, #0
  35335c:	2200      	movs	r2, #0
  35335e:	f7ba f819 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  353362:	2201      	movs	r2, #1
  353364:	2320      	movs	r3, #32
  353366:	b01d      	add	sp, #116
  353368:	54ea      	strb	r2, [r5, r3]
  35336a:	bc3c      	pop	{r2, r3, r4, r5}
  35336c:	4690      	mov	r8, r2
  35336e:	4699      	mov	r9, r3
  353370:	46a2      	mov	sl, r4
  353372:	46ab      	mov	fp, r5
  353374:	bdf0      	pop	{r4, r5, r6, r7, pc}
  353376:	1c38      	adds	r0, r7, #0
  353378:	4659      	mov	r1, fp
  35337a:	f72b ec32 	blx	27ebe0 <_stack+0x1febe0>
  35337e:	2800      	cmp	r0, #0
  353380:	d1d0      	bne.n	353324 <_ZN9FPSCamera5enterEv+0x140>
  353382:	465f      	mov	r7, fp
  353384:	e7ce      	b.n	353324 <_ZN9FPSCamera5enterEv+0x140>
  353386:	20fe      	movs	r0, #254
  353388:	0580      	lsls	r0, r0, #22
  35338a:	e7da      	b.n	353342 <_ZN9FPSCamera5enterEv+0x15e>
  35338c:	0000064c 	.word	0x0000064c
  353390:	3c8efa35 	.word	0x3c8efa35
  353394:	43960000 	.word	0x43960000
  353398:	bf800000 	.word	0xbf800000
  35339c:	42652ee0 	.word	0x42652ee0
