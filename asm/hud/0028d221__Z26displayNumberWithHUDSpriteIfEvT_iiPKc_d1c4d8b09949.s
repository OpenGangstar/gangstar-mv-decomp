/* _Z26displayNumberWithHUDSpriteIfEvT_iiPKc
 * void displayNumberWithHUDSprite<float>(float, int, int, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51516
 * Address: 0x0028d221  Size: 0x1f8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:displayNumberWithHUDSprite; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51516
 * Status: analysis listing
 */

0028d220 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc>:
  28d220:	b5f0      	push	{r4, r5, r6, r7, lr}
  28d222:	465f      	mov	r7, fp
  28d224:	4656      	mov	r6, sl
  28d226:	464d      	mov	r5, r9
  28d228:	4644      	mov	r4, r8
  28d22a:	b4f0      	push	{r4, r5, r6, r7}
  28d22c:	4c75      	ldr	r4, [pc, #468]	(28d404 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1e4>)
  28d22e:	1c05      	adds	r5, r0, #0
  28d230:	4875      	ldr	r0, [pc, #468]	(28d408 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1e8>)
  28d232:	46a2      	mov	sl, r4
  28d234:	b08b      	sub	sp, #44
  28d236:	44fa      	add	sl, pc
  28d238:	9103      	str	r1, [sp, #12]
  28d23a:	4651      	mov	r1, sl
  28d23c:	1c1e      	adds	r6, r3, #0
  28d23e:	580b      	ldr	r3, [r1, r0]
  28d240:	9002      	str	r0, [sp, #8]
  28d242:	1c17      	adds	r7, r2, #0
  28d244:	681b      	ldr	r3, [r3, #0]
  28d246:	9309      	str	r3, [sp, #36]
  28d248:	4b70      	ldr	r3, [pc, #448]	(28d40c <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1ec>)
  28d24a:	58cb      	ldr	r3, [r1, r3]
  28d24c:	681b      	ldr	r3, [r3, #0]
  28d24e:	6a5c      	ldr	r4, [r3, #36]
  28d250:	2c00      	cmp	r4, #0
  28d252:	d100      	bne.n	28d256 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x36>
  28d254:	e09a      	b.n	28d38c <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x16c>
  28d256:	1c28      	adds	r0, r5, #0
  28d258:	2100      	movs	r1, #0
  28d25a:	f7f1 ecc2 	blx	27ebe0 <_stack+0x1febe0>
  28d25e:	2800      	cmp	r0, #0
  28d260:	d000      	beq.n	28d264 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x44>
  28d262:	e0a1      	b.n	28d3a8 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x188>
  28d264:	2e00      	cmp	r6, #0
  28d266:	d100      	bne.n	28d26a <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x4a>
  28d268:	e0a2      	b.n	28d3b0 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x190>
  28d26a:	aa06      	add	r2, sp, #24
  28d26c:	4693      	mov	fp, r2
  28d26e:	1c28      	adds	r0, r5, #0
  28d270:	f7f1 ed34 	blx	27ecdc <_stack+0x1fecdc>
  28d274:	1c02      	adds	r2, r0, #0
  28d276:	1c0b      	adds	r3, r1, #0
  28d278:	4658      	mov	r0, fp
  28d27a:	1c31      	adds	r1, r6, #0
  28d27c:	f7f1 ee30 	blx	27eee0 <_stack+0x1feee0>
  28d280:	f7f5 f8c2 	bl	282408 <_ZN11Application11GetInstanceEv>
  28d284:	a905      	add	r1, sp, #20
  28d286:	aa04      	add	r2, sp, #16
  28d288:	f7f6 fa20 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  28d28c:	2f00      	cmp	r7, #0
  28d28e:	da00      	bge.n	28d292 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x72>
  28d290:	e096      	b.n	28d3c0 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1a0>
  28d292:	2f00      	cmp	r7, #0
  28d294:	d100      	bne.n	28d298 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x78>
  28d296:	e096      	b.n	28d3c6 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1a6>
  28d298:	4b5d      	ldr	r3, [pc, #372]	(28d410 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1f0>)
  28d29a:	4651      	mov	r1, sl
  28d29c:	1c20      	adds	r0, r4, #0
  28d29e:	58cb      	ldr	r3, [r1, r3]
  28d2a0:	681d      	ldr	r5, [r3, #0]
  28d2a2:	1c29      	adds	r1, r5, #0
  28d2a4:	f0d6 f9de 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d2a8:	1c29      	adds	r1, r5, #0
  28d2aa:	68c6      	ldr	r6, [r0, #12]
  28d2ac:	1c20      	adds	r0, r4, #0
  28d2ae:	f0d6 f9d9 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d2b2:	9b04      	ldr	r3, [sp, #16]
  28d2b4:	6882      	ldr	r2, [r0, #8]
  28d2b6:	3b04      	subs	r3, #4
  28d2b8:	1ab6      	subs	r6, r6, r2
  28d2ba:	1b9e      	subs	r6, r3, r6
  28d2bc:	9604      	str	r6, [sp, #16]
  28d2be:	4658      	mov	r0, fp
  28d2c0:	7803      	ldrb	r3, [r0, #0]
  28d2c2:	2700      	movs	r7, #0
  28d2c4:	2b00      	cmp	r3, #0
  28d2c6:	d026      	beq.n	28d316 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0xf6>
  28d2c8:	4851      	ldr	r0, [pc, #324]	(28d410 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1f0>)
  28d2ca:	466e      	mov	r6, sp
  28d2cc:	3619      	adds	r6, #25
  28d2ce:	2700      	movs	r7, #0
  28d2d0:	4681      	mov	r9, r0
  28d2d2:	1c1a      	adds	r2, r3, #0
  28d2d4:	3a30      	subs	r2, #48
  28d2d6:	0612      	lsls	r2, r2, #24
  28d2d8:	0e12      	lsrs	r2, r2, #24
  28d2da:	254c      	movs	r5, #76
  28d2dc:	2a09      	cmp	r2, #9
  28d2de:	d806      	bhi.n	28d2ee <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0xce>
  28d2e0:	4651      	mov	r1, sl
  28d2e2:	4449      	add	r1, r9
  28d2e4:	680a      	ldr	r2, [r1, #0]
  28d2e6:	061b      	lsls	r3, r3, #24
  28d2e8:	159b      	asrs	r3, r3, #22
  28d2ea:	3bc0      	subs	r3, #192
  28d2ec:	589d      	ldr	r5, [r3, r2]
  28d2ee:	1c29      	adds	r1, r5, #0
  28d2f0:	1c20      	adds	r0, r4, #0
  28d2f2:	f0d6 f9b7 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d2f6:	6840      	ldr	r0, [r0, #4]
  28d2f8:	1c29      	adds	r1, r5, #0
  28d2fa:	4680      	mov	r8, r0
  28d2fc:	1c20      	adds	r0, r4, #0
  28d2fe:	f0d6 f9b1 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d302:	6803      	ldr	r3, [r0, #0]
  28d304:	4642      	mov	r2, r8
  28d306:	1ad3      	subs	r3, r2, r3
  28d308:	18ff      	adds	r7, r7, r3
  28d30a:	7833      	ldrb	r3, [r6, #0]
  28d30c:	3601      	adds	r6, #1
  28d30e:	2b00      	cmp	r3, #0
  28d310:	d1df      	bne.n	28d2d2 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0xb2>
  28d312:	4658      	mov	r0, fp
  28d314:	7803      	ldrb	r3, [r0, #0]
  28d316:	9903      	ldr	r1, [sp, #12]
  28d318:	2900      	cmp	r1, #0
  28d31a:	db4e      	blt.n	28d3ba <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x19a>
  28d31c:	9a03      	ldr	r2, [sp, #12]
  28d31e:	2a00      	cmp	r2, #0
  28d320:	d067      	beq.n	28d3f2 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1d2>
  28d322:	9a05      	ldr	r2, [sp, #20]
  28d324:	3a04      	subs	r2, #4
  28d326:	1bd7      	subs	r7, r2, r7
  28d328:	9705      	str	r7, [sp, #20]
  28d32a:	2b00      	cmp	r3, #0
  28d32c:	d02e      	beq.n	28d38c <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x16c>
  28d32e:	4838      	ldr	r0, [pc, #224]	(28d410 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1f0>)
  28d330:	466e      	mov	r6, sp
  28d332:	2100      	movs	r1, #0
  28d334:	9a05      	ldr	r2, [sp, #20]
  28d336:	3619      	adds	r6, #25
  28d338:	4681      	mov	r9, r0
  28d33a:	4688      	mov	r8, r1
  28d33c:	e002      	b.n	28d344 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x124>
  28d33e:	18ba      	adds	r2, r7, r2
  28d340:	1a52      	subs	r2, r2, r1
  28d342:	9205      	str	r2, [sp, #20]
  28d344:	1c19      	adds	r1, r3, #0
  28d346:	3930      	subs	r1, #48
  28d348:	0609      	lsls	r1, r1, #24
  28d34a:	0e09      	lsrs	r1, r1, #24
  28d34c:	254c      	movs	r5, #76
  28d34e:	2909      	cmp	r1, #9
  28d350:	d806      	bhi.n	28d360 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x140>
  28d352:	4650      	mov	r0, sl
  28d354:	4448      	add	r0, r9
  28d356:	6801      	ldr	r1, [r0, #0]
  28d358:	061b      	lsls	r3, r3, #24
  28d35a:	159b      	asrs	r3, r3, #22
  28d35c:	3bc0      	subs	r3, #192
  28d35e:	585d      	ldr	r5, [r3, r1]
  28d360:	4641      	mov	r1, r8
  28d362:	9b04      	ldr	r3, [sp, #16]
  28d364:	9100      	str	r1, [sp, #0]
  28d366:	1c20      	adds	r0, r4, #0
  28d368:	1c29      	adds	r1, r5, #0
  28d36a:	f0d7 fa2b 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  28d36e:	1c29      	adds	r1, r5, #0
  28d370:	1c20      	adds	r0, r4, #0
  28d372:	f0d6 f977 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d376:	1c29      	adds	r1, r5, #0
  28d378:	6847      	ldr	r7, [r0, #4]
  28d37a:	1c20      	adds	r0, r4, #0
  28d37c:	f0d6 f972 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d380:	7833      	ldrb	r3, [r6, #0]
  28d382:	6801      	ldr	r1, [r0, #0]
  28d384:	9a05      	ldr	r2, [sp, #20]
  28d386:	3601      	adds	r6, #1
  28d388:	2b00      	cmp	r3, #0
  28d38a:	d1d8      	bne.n	28d33e <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x11e>
  28d38c:	9c02      	ldr	r4, [sp, #8]
  28d38e:	4652      	mov	r2, sl
  28d390:	5913      	ldr	r3, [r2, r4]
  28d392:	9a09      	ldr	r2, [sp, #36]
  28d394:	681b      	ldr	r3, [r3, #0]
  28d396:	429a      	cmp	r2, r3
  28d398:	d132      	bne.n	28d400 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1e0>
  28d39a:	b00b      	add	sp, #44
  28d39c:	bc3c      	pop	{r2, r3, r4, r5}
  28d39e:	4690      	mov	r8, r2
  28d3a0:	4699      	mov	r9, r3
  28d3a2:	46a2      	mov	sl, r4
  28d3a4:	46ab      	mov	fp, r5
  28d3a6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28d3a8:	2500      	movs	r5, #0
  28d3aa:	2e00      	cmp	r6, #0
  28d3ac:	d000      	beq.n	28d3b0 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x190>
  28d3ae:	e75c      	b.n	28d26a <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x4a>
  28d3b0:	4e18      	ldr	r6, [pc, #96]	(28d414 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1f4>)
  28d3b2:	ab06      	add	r3, sp, #24
  28d3b4:	469b      	mov	fp, r3
  28d3b6:	4456      	add	r6, sl
  28d3b8:	e759      	b.n	28d26e <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x4e>
  28d3ba:	2204      	movs	r2, #4
  28d3bc:	9205      	str	r2, [sp, #20]
  28d3be:	e7b4      	b.n	28d32a <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x10a>
  28d3c0:	2304      	movs	r3, #4
  28d3c2:	9304      	str	r3, [sp, #16]
  28d3c4:	e77b      	b.n	28d2be <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x9e>
  28d3c6:	4b12      	ldr	r3, [pc, #72]	(28d410 <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x1f0>)
  28d3c8:	4652      	mov	r2, sl
  28d3ca:	1c20      	adds	r0, r4, #0
  28d3cc:	58d3      	ldr	r3, [r2, r3]
  28d3ce:	9f04      	ldr	r7, [sp, #16]
  28d3d0:	681d      	ldr	r5, [r3, #0]
  28d3d2:	1c29      	adds	r1, r5, #0
  28d3d4:	f0d6 f946 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d3d8:	1c29      	adds	r1, r5, #0
  28d3da:	68c6      	ldr	r6, [r0, #12]
  28d3dc:	1c20      	adds	r0, r4, #0
  28d3de:	f0d6 f941 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d3e2:	6883      	ldr	r3, [r0, #8]
  28d3e4:	1af6      	subs	r6, r6, r3
  28d3e6:	1bbf      	subs	r7, r7, r6
  28d3e8:	0ffb      	lsrs	r3, r7, #31
  28d3ea:	19df      	adds	r7, r3, r7
  28d3ec:	107f      	asrs	r7, r7, #1
  28d3ee:	9704      	str	r7, [sp, #16]
  28d3f0:	e765      	b.n	28d2be <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x9e>
  28d3f2:	9a05      	ldr	r2, [sp, #20]
  28d3f4:	1bd7      	subs	r7, r2, r7
  28d3f6:	0ffa      	lsrs	r2, r7, #31
  28d3f8:	19d7      	adds	r7, r2, r7
  28d3fa:	107f      	asrs	r7, r7, #1
  28d3fc:	9705      	str	r7, [sp, #20]
  28d3fe:	e794      	b.n	28d32a <_Z26displayNumberWithHUDSpriteIfEvT_iiPKc+0x10a>
  28d400:	f7f1 ea26 	blx	27e850 <_stack+0x1fe850>
  28d404:	003e694e 	.word	0x003e694e
  28d408:	00002ec8 	.word	0x00002ec8
  28d40c:	000034a4 	.word	0x000034a4
  28d410:	0000282c 	.word	0x0000282c
  28d414:	fff43d6c 	.word	0xfff43d6c
