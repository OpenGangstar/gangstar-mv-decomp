/* _ZN12AIController6updateEi
 * AIController::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52324
 * Address: 0x002c8241  Size: 0x30e
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52324
 * Status: analysis listing
 */

002c8240 <_ZN12AIController6updateEi>:
  2c8240:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c8242:	465f      	mov	r7, fp
  2c8244:	4656      	mov	r6, sl
  2c8246:	464d      	mov	r5, r9
  2c8248:	4644      	mov	r4, r8
  2c824a:	b4f0      	push	{r4, r5, r6, r7}
  2c824c:	1c04      	adds	r4, r0, #0
  2c824e:	6840      	ldr	r0, [r0, #4]
  2c8250:	b083      	sub	sp, #12
  2c8252:	468b      	mov	fp, r1
  2c8254:	2800      	cmp	r0, #0
  2c8256:	d070      	beq.n	2c833a <_ZN12AIController6updateEi+0xfa>
  2c8258:	6803      	ldr	r3, [r0, #0]
  2c825a:	6821      	ldr	r1, [r4, #0]
  2c825c:	681b      	ldr	r3, [r3, #0]
  2c825e:	4798      	blx	r3
  2c8260:	2800      	cmp	r0, #0
  2c8262:	d06a      	beq.n	2c833a <_ZN12AIController6updateEi+0xfa>
  2c8264:	6860      	ldr	r0, [r4, #4]
  2c8266:	4682      	mov	sl, r0
  2c8268:	2800      	cmp	r0, #0
  2c826a:	d066      	beq.n	2c833a <_ZN12AIController6updateEi+0xfa>
  2c826c:	25be      	movs	r5, #190
  2c826e:	006d      	lsls	r5, r5, #1
  2c8270:	5960      	ldr	r0, [r4, r5]
  2c8272:	2801      	cmp	r0, #1
  2c8274:	dc64      	bgt.n	2c8340 <_ZN12AIController6updateEi+0x100>
  2c8276:	26c2      	movs	r6, #194
  2c8278:	275c      	movs	r7, #92
  2c827a:	0076      	lsls	r6, r6, #1
  2c827c:	23c0      	movs	r3, #192
  2c827e:	58e3      	ldr	r3, [r4, r3]
  2c8280:	4283      	cmp	r3, r0
  2c8282:	dd09      	ble.n	2c8298 <_ZN12AIController6updateEi+0x58>
  2c8284:	23c0      	movs	r3, #192
  2c8286:	005b      	lsls	r3, r3, #1
  2c8288:	58e1      	ldr	r1, [r4, r3]
  2c828a:	1c3a      	adds	r2, r7, #0
  2c828c:	4342      	muls	r2, r0
  2c828e:	1889      	adds	r1, r1, r2
  2c8290:	680b      	ldr	r3, [r1, #0]
  2c8292:	459a      	cmp	sl, r3
  2c8294:	d100      	bne.n	2c8298 <_ZN12AIController6updateEi+0x58>
  2c8296:	e113      	b.n	2c84c0 <_ZN12AIController6updateEi+0x280>
  2c8298:	2100      	movs	r1, #0
  2c829a:	2301      	movs	r3, #1
  2c829c:	4688      	mov	r8, r1
  2c829e:	4689      	mov	r9, r1
  2c82a0:	4652      	mov	r2, sl
  2c82a2:	2a00      	cmp	r2, #0
  2c82a4:	d100      	bne.n	2c82a8 <_ZN12AIController6updateEi+0x68>
  2c82a6:	e0d1      	b.n	2c844c <_ZN12AIController6updateEi+0x20c>
  2c82a8:	2b00      	cmp	r3, #0
  2c82aa:	d100      	bne.n	2c82ae <_ZN12AIController6updateEi+0x6e>
  2c82ac:	e0ce      	b.n	2c844c <_ZN12AIController6updateEi+0x20c>
  2c82ae:	59a3      	ldr	r3, [r4, r6]
  2c82b0:	4378      	muls	r0, r7
  2c82b2:	4641      	mov	r1, r8
  2c82b4:	1818      	adds	r0, r3, r0
  2c82b6:	00cb      	lsls	r3, r1, #3
  2c82b8:	581b      	ldr	r3, [r3, r0]
  2c82ba:	459a      	cmp	sl, r3
  2c82bc:	d111      	bne.n	2c82e2 <_ZN12AIController6updateEi+0xa2>
  2c82be:	e026      	b.n	2c830e <_ZN12AIController6updateEi+0xce>
  2c82c0:	f7ff ff4a 	bl	2c8158 <_ZN12AIController8Decision3topEv>
  2c82c4:	6800      	ldr	r0, [r0, #0]
  2c82c6:	6821      	ldr	r1, [r4, #0]
  2c82c8:	6803      	ldr	r3, [r0, #0]
  2c82ca:	691b      	ldr	r3, [r3, #16]
  2c82cc:	4798      	blx	r3
  2c82ce:	5960      	ldr	r0, [r4, r5]
  2c82d0:	59a3      	ldr	r3, [r4, r6]
  2c82d2:	4378      	muls	r0, r7
  2c82d4:	1818      	adds	r0, r3, r0
  2c82d6:	f7ff ff6d 	bl	2c81b4 <_ZN12AIController8Decision3popEv>
  2c82da:	5960      	ldr	r0, [r4, r5]
  2c82dc:	59a3      	ldr	r3, [r4, r6]
  2c82de:	4378      	muls	r0, r7
  2c82e0:	1818      	adds	r0, r3, r0
  2c82e2:	6d83      	ldr	r3, [r0, #88]
  2c82e4:	4543      	cmp	r3, r8
  2c82e6:	dceb      	bgt.n	2c82c0 <_ZN12AIController6updateEi+0x80>
  2c82e8:	464a      	mov	r2, r9
  2c82ea:	2a00      	cmp	r2, #0
  2c82ec:	d003      	beq.n	2c82f6 <_ZN12AIController6updateEi+0xb6>
  2c82ee:	6821      	ldr	r1, [r4, #0]
  2c82f0:	4648      	mov	r0, r9
  2c82f2:	f000 fb11 	bl	2c8918 <_ZNK8Behavior5Child15applyTransitionEP11LevelObject>
  2c82f6:	4650      	mov	r0, sl
  2c82f8:	6803      	ldr	r3, [r0, #0]
  2c82fa:	6821      	ldr	r1, [r4, #0]
  2c82fc:	689b      	ldr	r3, [r3, #8]
  2c82fe:	4798      	blx	r3
  2c8300:	5960      	ldr	r0, [r4, r5]
  2c8302:	59a3      	ldr	r3, [r4, r6]
  2c8304:	4651      	mov	r1, sl
  2c8306:	4378      	muls	r0, r7
  2c8308:	1818      	adds	r0, r3, r0
  2c830a:	f7ff ff45 	bl	2c8198 <_ZN12AIController8Decision4pushEPK8Behavior>
  2c830e:	6821      	ldr	r1, [r4, #0]
  2c8310:	4650      	mov	r0, sl
  2c8312:	2200      	movs	r2, #0
  2c8314:	f000 fa28 	bl	2c8768 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  2c8318:	4681      	mov	r9, r0
  2c831a:	2800      	cmp	r0, #0
  2c831c:	d100      	bne.n	2c8320 <_ZN12AIController6updateEi+0xe0>
  2c831e:	e0c0      	b.n	2c84a2 <_ZN12AIController6updateEi+0x262>
  2c8320:	6881      	ldr	r1, [r0, #8]
  2c8322:	2201      	movs	r2, #1
  2c8324:	4490      	add	r8, r2
  2c8326:	4643      	mov	r3, r8
  2c8328:	468a      	mov	sl, r1
  2c832a:	2b0a      	cmp	r3, #10
  2c832c:	dd00      	ble.n	2c8330 <_ZN12AIController6updateEi+0xf0>
  2c832e:	e08d      	b.n	2c844c <_ZN12AIController6updateEi+0x20c>
  2c8330:	2900      	cmp	r1, #0
  2c8332:	d100      	bne.n	2c8336 <_ZN12AIController6updateEi+0xf6>
  2c8334:	e08a      	b.n	2c844c <_ZN12AIController6updateEi+0x20c>
  2c8336:	5960      	ldr	r0, [r4, r5]
  2c8338:	e7b9      	b.n	2c82ae <_ZN12AIController6updateEi+0x6e>
  2c833a:	23be      	movs	r3, #190
  2c833c:	005b      	lsls	r3, r3, #1
  2c833e:	58e0      	ldr	r0, [r4, r3]
  2c8340:	23c0      	movs	r3, #192
  2c8342:	58e3      	ldr	r3, [r4, r3]
  2c8344:	4283      	cmp	r3, r0
  2c8346:	dd23      	ble.n	2c8390 <_ZN12AIController6updateEi+0x150>
  2c8348:	21be      	movs	r1, #190
  2c834a:	25c0      	movs	r5, #192
  2c834c:	004a      	lsls	r2, r1, #1
  2c834e:	006d      	lsls	r5, r5, #1
  2c8350:	275c      	movs	r7, #92
  2c8352:	26c0      	movs	r6, #192
  2c8354:	4690      	mov	r8, r2
  2c8356:	e00e      	b.n	2c8376 <_ZN12AIController6updateEi+0x136>
  2c8358:	f7ff fefe 	bl	2c8158 <_ZN12AIController8Decision3topEv>
  2c835c:	6800      	ldr	r0, [r0, #0]
  2c835e:	6821      	ldr	r1, [r4, #0]
  2c8360:	6803      	ldr	r3, [r0, #0]
  2c8362:	691b      	ldr	r3, [r3, #16]
  2c8364:	4798      	blx	r3
  2c8366:	59a0      	ldr	r0, [r4, r6]
  2c8368:	5963      	ldr	r3, [r4, r5]
  2c836a:	3801      	subs	r0, #1
  2c836c:	4378      	muls	r0, r7
  2c836e:	1818      	adds	r0, r3, r0
  2c8370:	f7ff ff20 	bl	2c81b4 <_ZN12AIController8Decision3popEv>
  2c8374:	59a3      	ldr	r3, [r4, r6]
  2c8376:	3b01      	subs	r3, #1
  2c8378:	1c3a      	adds	r2, r7, #0
  2c837a:	435a      	muls	r2, r3
  2c837c:	5960      	ldr	r0, [r4, r5]
  2c837e:	1880      	adds	r0, r0, r2
  2c8380:	6d82      	ldr	r2, [r0, #88]
  2c8382:	2a00      	cmp	r2, #0
  2c8384:	d1e8      	bne.n	2c8358 <_ZN12AIController6updateEi+0x118>
  2c8386:	4640      	mov	r0, r8
  2c8388:	5822      	ldr	r2, [r4, r0]
  2c838a:	51a3      	str	r3, [r4, r6]
  2c838c:	429a      	cmp	r2, r3
  2c838e:	dbf2      	blt.n	2c8376 <_ZN12AIController6updateEi+0x136>
  2c8390:	23c0      	movs	r3, #192
  2c8392:	58e3      	ldr	r3, [r4, r3]
  2c8394:	2b00      	cmp	r3, #0
  2c8396:	d012      	beq.n	2c83be <_ZN12AIController6updateEi+0x17e>
  2c8398:	25c0      	movs	r5, #192
  2c839a:	006d      	lsls	r5, r5, #1
  2c839c:	265c      	movs	r6, #92
  2c839e:	27c0      	movs	r7, #192
  2c83a0:	e002      	b.n	2c83a8 <_ZN12AIController6updateEi+0x168>
  2c83a2:	f7ff ff07 	bl	2c81b4 <_ZN12AIController8Decision3popEv>
  2c83a6:	59e3      	ldr	r3, [r4, r7]
  2c83a8:	3b01      	subs	r3, #1
  2c83aa:	1c32      	adds	r2, r6, #0
  2c83ac:	435a      	muls	r2, r3
  2c83ae:	5960      	ldr	r0, [r4, r5]
  2c83b0:	1880      	adds	r0, r0, r2
  2c83b2:	6d82      	ldr	r2, [r0, #88]
  2c83b4:	2a00      	cmp	r2, #0
  2c83b6:	d1f4      	bne.n	2c83a2 <_ZN12AIController6updateEi+0x162>
  2c83b8:	51e3      	str	r3, [r4, r7]
  2c83ba:	2b00      	cmp	r3, #0
  2c83bc:	d1f4      	bne.n	2c83a8 <_ZN12AIController6updateEi+0x168>
  2c83be:	23be      	movs	r3, #190
  2c83c0:	005b      	lsls	r3, r3, #1
  2c83c2:	58e2      	ldr	r2, [r4, r3]
  2c83c4:	2a00      	cmp	r2, #0
  2c83c6:	dd1e      	ble.n	2c8406 <_ZN12AIController6updateEi+0x1c6>
  2c83c8:	27c2      	movs	r7, #194
  2c83ca:	007f      	lsls	r7, r7, #1
  2c83cc:	59e2      	ldr	r2, [r4, r7]
  2c83ce:	2600      	movs	r6, #0
  2c83d0:	46b0      	mov	r8, r6
  2c83d2:	469a      	mov	sl, r3
  2c83d4:	1993      	adds	r3, r2, r6
  2c83d6:	6d99      	ldr	r1, [r3, #88]
  2c83d8:	2500      	movs	r5, #0
  2c83da:	2900      	cmp	r1, #0
  2c83dc:	dd0c      	ble.n	2c83f8 <_ZN12AIController6updateEi+0x1b8>
  2c83de:	00ea      	lsls	r2, r5, #3
  2c83e0:	58d0      	ldr	r0, [r2, r3]
  2c83e2:	6821      	ldr	r1, [r4, #0]
  2c83e4:	465a      	mov	r2, fp
  2c83e6:	6803      	ldr	r3, [r0, #0]
  2c83e8:	3501      	adds	r5, #1
  2c83ea:	68db      	ldr	r3, [r3, #12]
  2c83ec:	4798      	blx	r3
  2c83ee:	59e2      	ldr	r2, [r4, r7]
  2c83f0:	1993      	adds	r3, r2, r6
  2c83f2:	6d99      	ldr	r1, [r3, #88]
  2c83f4:	42a9      	cmp	r1, r5
  2c83f6:	dcf2      	bgt.n	2c83de <_ZN12AIController6updateEi+0x19e>
  2c83f8:	2301      	movs	r3, #1
  2c83fa:	4650      	mov	r0, sl
  2c83fc:	4498      	add	r8, r3
  2c83fe:	5823      	ldr	r3, [r4, r0]
  2c8400:	365c      	adds	r6, #92
  2c8402:	4543      	cmp	r3, r8
  2c8404:	dce6      	bgt.n	2c83d4 <_ZN12AIController6updateEi+0x194>
  2c8406:	22c0      	movs	r2, #192
  2c8408:	0052      	lsls	r2, r2, #1
  2c840a:	58a1      	ldr	r1, [r4, r2]
  2c840c:	23c2      	movs	r3, #194
  2c840e:	005b      	lsls	r3, r3, #1
  2c8410:	58e0      	ldr	r0, [r4, r3]
  2c8412:	50e1      	str	r1, [r4, r3]
  2c8414:	23be      	movs	r3, #190
  2c8416:	005b      	lsls	r3, r3, #1
  2c8418:	58e1      	ldr	r1, [r4, r3]
  2c841a:	50a0      	str	r0, [r4, r2]
  2c841c:	22c0      	movs	r2, #192
  2c841e:	50a1      	str	r1, [r4, r2]
  2c8420:	b003      	add	sp, #12
  2c8422:	2200      	movs	r2, #0
  2c8424:	50e2      	str	r2, [r4, r3]
  2c8426:	bc3c      	pop	{r2, r3, r4, r5}
  2c8428:	4690      	mov	r8, r2
  2c842a:	4699      	mov	r9, r3
  2c842c:	46a2      	mov	sl, r4
  2c842e:	46ab      	mov	fp, r5
  2c8430:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c8432:	f7ff fe91 	bl	2c8158 <_ZN12AIController8Decision3topEv>
  2c8436:	6800      	ldr	r0, [r0, #0]
  2c8438:	6821      	ldr	r1, [r4, #0]
  2c843a:	6803      	ldr	r3, [r0, #0]
  2c843c:	691b      	ldr	r3, [r3, #16]
  2c843e:	4798      	blx	r3
  2c8440:	5960      	ldr	r0, [r4, r5]
  2c8442:	59a3      	ldr	r3, [r4, r6]
  2c8444:	4378      	muls	r0, r7
  2c8446:	1818      	adds	r0, r3, r0
  2c8448:	f7ff feb4 	bl	2c81b4 <_ZN12AIController8Decision3popEv>
  2c844c:	5963      	ldr	r3, [r4, r5]
  2c844e:	59a0      	ldr	r0, [r4, r6]
  2c8450:	1c3a      	adds	r2, r7, #0
  2c8452:	435a      	muls	r2, r3
  2c8454:	1880      	adds	r0, r0, r2
  2c8456:	6d82      	ldr	r2, [r0, #88]
  2c8458:	4542      	cmp	r2, r8
  2c845a:	dcea      	bgt.n	2c8432 <_ZN12AIController6updateEi+0x1f2>
  2c845c:	3a01      	subs	r2, #1
  2c845e:	4690      	mov	r8, r2
  2c8460:	2a00      	cmp	r2, #0
  2c8462:	dd28      	ble.n	2c84b6 <_ZN12AIController6updateEi+0x276>
  2c8464:	59a1      	ldr	r1, [r4, r6]
  2c8466:	4640      	mov	r0, r8
  2c8468:	437b      	muls	r3, r7
  2c846a:	00c2      	lsls	r2, r0, #3
  2c846c:	188a      	adds	r2, r1, r2
  2c846e:	58d0      	ldr	r0, [r2, r3]
  2c8470:	6821      	ldr	r1, [r4, #0]
  2c8472:	2201      	movs	r2, #1
  2c8474:	f000 f978 	bl	2c8768 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  2c8478:	2101      	movs	r1, #1
  2c847a:	4249      	negs	r1, r1
  2c847c:	4488      	add	r8, r1
  2c847e:	4642      	mov	r2, r8
  2c8480:	2a00      	cmp	r2, #0
  2c8482:	dd13      	ble.n	2c84ac <_ZN12AIController6updateEi+0x26c>
  2c8484:	2800      	cmp	r0, #0
  2c8486:	d00f      	beq.n	2c84a8 <_ZN12AIController6updateEi+0x268>
  2c8488:	6880      	ldr	r0, [r0, #8]
  2c848a:	4682      	mov	sl, r0
  2c848c:	5960      	ldr	r0, [r4, r5]
  2c848e:	4653      	mov	r3, sl
  2c8490:	3001      	adds	r0, #1
  2c8492:	5160      	str	r0, [r4, r5]
  2c8494:	2b00      	cmp	r3, #0
  2c8496:	d100      	bne.n	2c849a <_ZN12AIController6updateEi+0x25a>
  2c8498:	e752      	b.n	2c8340 <_ZN12AIController6updateEi+0x100>
  2c849a:	2801      	cmp	r0, #1
  2c849c:	dd00      	ble.n	2c84a0 <_ZN12AIController6updateEi+0x260>
  2c849e:	e74f      	b.n	2c8340 <_ZN12AIController6updateEi+0x100>
  2c84a0:	e6ec      	b.n	2c827c <_ZN12AIController6updateEi+0x3c>
  2c84a2:	2101      	movs	r1, #1
  2c84a4:	4488      	add	r8, r1
  2c84a6:	e7d1      	b.n	2c844c <_ZN12AIController6updateEi+0x20c>
  2c84a8:	5963      	ldr	r3, [r4, r5]
  2c84aa:	e7db      	b.n	2c8464 <_ZN12AIController6updateEi+0x224>
  2c84ac:	2800      	cmp	r0, #0
  2c84ae:	d1eb      	bne.n	2c8488 <_ZN12AIController6updateEi+0x248>
  2c84b0:	23be      	movs	r3, #190
  2c84b2:	005b      	lsls	r3, r3, #1
  2c84b4:	58e3      	ldr	r3, [r4, r3]
  2c84b6:	1c58      	adds	r0, r3, #1
  2c84b8:	23be      	movs	r3, #190
  2c84ba:	005b      	lsls	r3, r3, #1
  2c84bc:	50e0      	str	r0, [r4, r3]
  2c84be:	e73f      	b.n	2c8340 <_ZN12AIController6updateEi+0x100>
  2c84c0:	59a0      	ldr	r0, [r4, r6]
  2c84c2:	1880      	adds	r0, r0, r2
  2c84c4:	225c      	movs	r2, #92
  2c84c6:	f7b6 ebf2 	blx	27ecac <_stack+0x1fecac>
  2c84ca:	5963      	ldr	r3, [r4, r5]
  2c84cc:	59a2      	ldr	r2, [r4, r6]
  2c84ce:	2000      	movs	r0, #0
  2c84d0:	437b      	muls	r3, r7
  2c84d2:	4681      	mov	r9, r0
  2c84d4:	18d3      	adds	r3, r2, r3
  2c84d6:	6d9b      	ldr	r3, [r3, #88]
  2c84d8:	4698      	mov	r8, r3
  2c84da:	9301      	str	r3, [sp, #4]
  2c84dc:	2b00      	cmp	r3, #0
  2c84de:	dc04      	bgt.n	2c84ea <_ZN12AIController6updateEi+0x2aa>
  2c84e0:	e019      	b.n	2c8516 <_ZN12AIController6updateEi+0x2d6>
  2c84e2:	4641      	mov	r1, r8
  2c84e4:	2900      	cmp	r1, #0
  2c84e6:	dd16      	ble.n	2c8516 <_ZN12AIController6updateEi+0x2d6>
  2c84e8:	9101      	str	r1, [sp, #4]
  2c84ea:	9901      	ldr	r1, [sp, #4]
  2c84ec:	5963      	ldr	r3, [r4, r5]
  2c84ee:	4688      	mov	r8, r1
  2c84f0:	2101      	movs	r1, #1
  2c84f2:	4249      	negs	r1, r1
  2c84f4:	4488      	add	r8, r1
  2c84f6:	59a1      	ldr	r1, [r4, r6]
  2c84f8:	437b      	muls	r3, r7
  2c84fa:	4640      	mov	r0, r8
  2c84fc:	00c2      	lsls	r2, r0, #3
  2c84fe:	188a      	adds	r2, r1, r2
  2c8500:	58d2      	ldr	r2, [r2, r3]
  2c8502:	6821      	ldr	r1, [r4, #0]
  2c8504:	6813      	ldr	r3, [r2, #0]
  2c8506:	1c10      	adds	r0, r2, #0
  2c8508:	4691      	mov	r9, r2
  2c850a:	685b      	ldr	r3, [r3, #4]
  2c850c:	4798      	blx	r3
  2c850e:	2800      	cmp	r0, #0
  2c8510:	d1e7      	bne.n	2c84e2 <_ZN12AIController6updateEi+0x2a2>
  2c8512:	9801      	ldr	r0, [sp, #4]
  2c8514:	4680      	mov	r8, r0
  2c8516:	4641      	mov	r1, r8
  2c8518:	2900      	cmp	r1, #0
  2c851a:	d104      	bne.n	2c8526 <_ZN12AIController6updateEi+0x2e6>
  2c851c:	2200      	movs	r2, #0
  2c851e:	5960      	ldr	r0, [r4, r5]
  2c8520:	2301      	movs	r3, #1
  2c8522:	4691      	mov	r9, r2
  2c8524:	e6bc      	b.n	2c82a0 <_ZN12AIController6updateEi+0x60>
  2c8526:	4648      	mov	r0, r9
  2c8528:	6821      	ldr	r1, [r4, #0]
  2c852a:	2200      	movs	r2, #0
  2c852c:	f000 f91c 	bl	2c8768 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  2c8530:	4681      	mov	r9, r0
  2c8532:	2800      	cmp	r0, #0
  2c8534:	d08a      	beq.n	2c844c <_ZN12AIController6updateEi+0x20c>
  2c8536:	6883      	ldr	r3, [r0, #8]
  2c8538:	4640      	mov	r0, r8
  2c853a:	0fc1      	lsrs	r1, r0, #31
  2c853c:	469a      	mov	sl, r3
  2c853e:	220a      	movs	r2, #10
  2c8540:	2300      	movs	r3, #0
  2c8542:	4282      	cmp	r2, r0
  2c8544:	414b      	adcs	r3, r1
  2c8546:	061b      	lsls	r3, r3, #24
  2c8548:	0e1b      	lsrs	r3, r3, #24
  2c854a:	5960      	ldr	r0, [r4, r5]
  2c854c:	e6a8      	b.n	2c82a0 <_ZN12AIController6updateEi+0x60>
