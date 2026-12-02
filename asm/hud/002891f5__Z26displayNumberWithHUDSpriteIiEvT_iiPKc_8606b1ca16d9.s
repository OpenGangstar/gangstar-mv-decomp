/* _Z26displayNumberWithHUDSpriteIiEvT_iiPKc
 * void displayNumberWithHUDSprite<int>(int, int, int, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64664
 * Address: 0x002891f5  Size: 0x1e0
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:displayNumberWithHUDSprite; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64664
 * Status: analysis listing
 */

002891f4 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc>:
  2891f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2891f6:	465f      	mov	r7, fp
  2891f8:	4656      	mov	r6, sl
  2891fa:	464d      	mov	r5, r9
  2891fc:	4644      	mov	r4, r8
  2891fe:	b4f0      	push	{r4, r5, r6, r7}
  289200:	4c6f      	ldr	r4, [pc, #444]	(2893c0 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1cc>)
  289202:	b08b      	sub	sp, #44
  289204:	9103      	str	r1, [sp, #12]
  289206:	46a2      	mov	sl, r4
  289208:	496e      	ldr	r1, [pc, #440]	(2893c4 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1d0>)
  28920a:	44fa      	add	sl, pc
  28920c:	4654      	mov	r4, sl
  28920e:	1c15      	adds	r5, r2, #0
  289210:	5862      	ldr	r2, [r4, r1]
  289212:	9102      	str	r1, [sp, #8]
  289214:	6812      	ldr	r2, [r2, #0]
  289216:	9209      	str	r2, [sp, #36]
  289218:	4a6b      	ldr	r2, [pc, #428]	(2893c8 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1d4>)
  28921a:	58a2      	ldr	r2, [r4, r2]
  28921c:	6812      	ldr	r2, [r2, #0]
  28921e:	6a54      	ldr	r4, [r2, #36]
  289220:	2c00      	cmp	r4, #0
  289222:	d100      	bne.n	289226 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x32>
  289224:	e090      	b.n	289348 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x154>
  289226:	43c2      	mvns	r2, r0
  289228:	17d2      	asrs	r2, r2, #31
  28922a:	4002      	ands	r2, r0
  28922c:	2b00      	cmp	r3, #0
  28922e:	d100      	bne.n	289232 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x3e>
  289230:	e0bb      	b.n	2893aa <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1b6>
  289232:	a806      	add	r0, sp, #24
  289234:	1c19      	adds	r1, r3, #0
  289236:	4683      	mov	fp, r0
  289238:	f7f5 ee52 	blx	27eee0 <_stack+0x1feee0>
  28923c:	f7f9 f8e4 	bl	282408 <_ZN11Application11GetInstanceEv>
  289240:	a905      	add	r1, sp, #20
  289242:	aa04      	add	r2, sp, #16
  289244:	f7fa fa42 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  289248:	2d00      	cmp	r5, #0
  28924a:	da00      	bge.n	28924e <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x5a>
  28924c:	e08d      	b.n	28936a <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x176>
  28924e:	2d00      	cmp	r5, #0
  289250:	d100      	bne.n	289254 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x60>
  289252:	e08d      	b.n	289370 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x17c>
  289254:	4b5d      	ldr	r3, [pc, #372]	(2893cc <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1d8>)
  289256:	4650      	mov	r0, sl
  289258:	58c3      	ldr	r3, [r0, r3]
  28925a:	1c20      	adds	r0, r4, #0
  28925c:	681d      	ldr	r5, [r3, #0]
  28925e:	1c29      	adds	r1, r5, #0
  289260:	f0da fa00 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  289264:	1c29      	adds	r1, r5, #0
  289266:	68c6      	ldr	r6, [r0, #12]
  289268:	1c20      	adds	r0, r4, #0
  28926a:	f0da f9fb 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28926e:	9b04      	ldr	r3, [sp, #16]
  289270:	6882      	ldr	r2, [r0, #8]
  289272:	3b04      	subs	r3, #4
  289274:	1ab6      	subs	r6, r6, r2
  289276:	1b9e      	subs	r6, r3, r6
  289278:	9604      	str	r6, [sp, #16]
  28927a:	465a      	mov	r2, fp
  28927c:	7813      	ldrb	r3, [r2, #0]
  28927e:	2700      	movs	r7, #0
  289280:	2b00      	cmp	r3, #0
  289282:	d026      	beq.n	2892d2 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0xde>
  289284:	4a51      	ldr	r2, [pc, #324]	(2893cc <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1d8>)
  289286:	466e      	mov	r6, sp
  289288:	3619      	adds	r6, #25
  28928a:	2700      	movs	r7, #0
  28928c:	4691      	mov	r9, r2
  28928e:	1c1a      	adds	r2, r3, #0
  289290:	3a30      	subs	r2, #48
  289292:	0612      	lsls	r2, r2, #24
  289294:	0e12      	lsrs	r2, r2, #24
  289296:	254c      	movs	r5, #76
  289298:	2a09      	cmp	r2, #9
  28929a:	d806      	bhi.n	2892aa <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0xb6>
  28929c:	4650      	mov	r0, sl
  28929e:	4448      	add	r0, r9
  2892a0:	6802      	ldr	r2, [r0, #0]
  2892a2:	061b      	lsls	r3, r3, #24
  2892a4:	159b      	asrs	r3, r3, #22
  2892a6:	3bc0      	subs	r3, #192
  2892a8:	589d      	ldr	r5, [r3, r2]
  2892aa:	1c29      	adds	r1, r5, #0
  2892ac:	1c20      	adds	r0, r4, #0
  2892ae:	f0da f9d9 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2892b2:	6840      	ldr	r0, [r0, #4]
  2892b4:	1c29      	adds	r1, r5, #0
  2892b6:	4680      	mov	r8, r0
  2892b8:	1c20      	adds	r0, r4, #0
  2892ba:	f0da f9d3 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2892be:	6803      	ldr	r3, [r0, #0]
  2892c0:	4641      	mov	r1, r8
  2892c2:	1acb      	subs	r3, r1, r3
  2892c4:	18ff      	adds	r7, r7, r3
  2892c6:	7833      	ldrb	r3, [r6, #0]
  2892c8:	3601      	adds	r6, #1
  2892ca:	2b00      	cmp	r3, #0
  2892cc:	d1df      	bne.n	28928e <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x9a>
  2892ce:	465a      	mov	r2, fp
  2892d0:	7813      	ldrb	r3, [r2, #0]
  2892d2:	9803      	ldr	r0, [sp, #12]
  2892d4:	2800      	cmp	r0, #0
  2892d6:	db45      	blt.n	289364 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x170>
  2892d8:	9903      	ldr	r1, [sp, #12]
  2892da:	2900      	cmp	r1, #0
  2892dc:	d05e      	beq.n	28939c <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1a8>
  2892de:	9a05      	ldr	r2, [sp, #20]
  2892e0:	3a04      	subs	r2, #4
  2892e2:	1bd7      	subs	r7, r2, r7
  2892e4:	9705      	str	r7, [sp, #20]
  2892e6:	2b00      	cmp	r3, #0
  2892e8:	d02e      	beq.n	289348 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x154>
  2892ea:	4838      	ldr	r0, [pc, #224]	(2893cc <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1d8>)
  2892ec:	466e      	mov	r6, sp
  2892ee:	2100      	movs	r1, #0
  2892f0:	9a05      	ldr	r2, [sp, #20]
  2892f2:	3619      	adds	r6, #25
  2892f4:	4681      	mov	r9, r0
  2892f6:	4688      	mov	r8, r1
  2892f8:	e002      	b.n	289300 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x10c>
  2892fa:	18ba      	adds	r2, r7, r2
  2892fc:	1a52      	subs	r2, r2, r1
  2892fe:	9205      	str	r2, [sp, #20]
  289300:	1c19      	adds	r1, r3, #0
  289302:	3930      	subs	r1, #48
  289304:	0609      	lsls	r1, r1, #24
  289306:	0e09      	lsrs	r1, r1, #24
  289308:	254c      	movs	r5, #76
  28930a:	2909      	cmp	r1, #9
  28930c:	d806      	bhi.n	28931c <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x128>
  28930e:	4650      	mov	r0, sl
  289310:	4448      	add	r0, r9
  289312:	6801      	ldr	r1, [r0, #0]
  289314:	061b      	lsls	r3, r3, #24
  289316:	159b      	asrs	r3, r3, #22
  289318:	3bc0      	subs	r3, #192
  28931a:	585d      	ldr	r5, [r3, r1]
  28931c:	4641      	mov	r1, r8
  28931e:	9b04      	ldr	r3, [sp, #16]
  289320:	9100      	str	r1, [sp, #0]
  289322:	1c20      	adds	r0, r4, #0
  289324:	1c29      	adds	r1, r5, #0
  289326:	f0db fa4d 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  28932a:	1c29      	adds	r1, r5, #0
  28932c:	1c20      	adds	r0, r4, #0
  28932e:	f0da f999 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  289332:	1c29      	adds	r1, r5, #0
  289334:	6847      	ldr	r7, [r0, #4]
  289336:	1c20      	adds	r0, r4, #0
  289338:	f0da f994 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28933c:	7833      	ldrb	r3, [r6, #0]
  28933e:	6801      	ldr	r1, [r0, #0]
  289340:	9a05      	ldr	r2, [sp, #20]
  289342:	3601      	adds	r6, #1
  289344:	2b00      	cmp	r3, #0
  289346:	d1d8      	bne.n	2892fa <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x106>
  289348:	9c02      	ldr	r4, [sp, #8]
  28934a:	4652      	mov	r2, sl
  28934c:	5913      	ldr	r3, [r2, r4]
  28934e:	9a09      	ldr	r2, [sp, #36]
  289350:	681b      	ldr	r3, [r3, #0]
  289352:	429a      	cmp	r2, r3
  289354:	d131      	bne.n	2893ba <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1c6>
  289356:	b00b      	add	sp, #44
  289358:	bc3c      	pop	{r2, r3, r4, r5}
  28935a:	4690      	mov	r8, r2
  28935c:	4699      	mov	r9, r3
  28935e:	46a2      	mov	sl, r4
  289360:	46ab      	mov	fp, r5
  289362:	bdf0      	pop	{r4, r5, r6, r7, pc}
  289364:	2204      	movs	r2, #4
  289366:	9205      	str	r2, [sp, #20]
  289368:	e7bd      	b.n	2892e6 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0xf2>
  28936a:	2304      	movs	r3, #4
  28936c:	9304      	str	r3, [sp, #16]
  28936e:	e784      	b.n	28927a <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x86>
  289370:	4b16      	ldr	r3, [pc, #88]	(2893cc <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1d8>)
  289372:	4651      	mov	r1, sl
  289374:	1c20      	adds	r0, r4, #0
  289376:	58cb      	ldr	r3, [r1, r3]
  289378:	9f04      	ldr	r7, [sp, #16]
  28937a:	681d      	ldr	r5, [r3, #0]
  28937c:	1c29      	adds	r1, r5, #0
  28937e:	f0da f971 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  289382:	1c29      	adds	r1, r5, #0
  289384:	68c6      	ldr	r6, [r0, #12]
  289386:	1c20      	adds	r0, r4, #0
  289388:	f0da f96c 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28938c:	6883      	ldr	r3, [r0, #8]
  28938e:	1af6      	subs	r6, r6, r3
  289390:	1bbf      	subs	r7, r7, r6
  289392:	0ffb      	lsrs	r3, r7, #31
  289394:	19df      	adds	r7, r3, r7
  289396:	107f      	asrs	r7, r7, #1
  289398:	9704      	str	r7, [sp, #16]
  28939a:	e76e      	b.n	28927a <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x86>
  28939c:	9a05      	ldr	r2, [sp, #20]
  28939e:	1bd7      	subs	r7, r2, r7
  2893a0:	0ffa      	lsrs	r2, r7, #31
  2893a2:	19d7      	adds	r7, r2, r7
  2893a4:	107f      	asrs	r7, r7, #1
  2893a6:	9705      	str	r7, [sp, #20]
  2893a8:	e79d      	b.n	2892e6 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0xf2>
  2893aa:	a906      	add	r1, sp, #24
  2893ac:	468b      	mov	fp, r1
  2893ae:	4908      	ldr	r1, [pc, #32]	(2893d0 <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x1dc>)
  2893b0:	4658      	mov	r0, fp
  2893b2:	4451      	add	r1, sl
  2893b4:	f7f5 ed94 	blx	27eee0 <_stack+0x1feee0>
  2893b8:	e740      	b.n	28923c <_Z26displayNumberWithHUDSpriteIiEvT_iiPKc+0x48>
  2893ba:	f7f5 ea4a 	blx	27e850 <_stack+0x1fe850>
  2893be:	46c0      	nop			(mov r8, r8)
  2893c0:	003ea97a 	.word	0x003ea97a
  2893c4:	00002ec8 	.word	0x00002ec8
  2893c8:	000034a4 	.word	0x000034a4
  2893cc:	0000221c 	.word	0x0000221c
  2893d0:	fff43d6c 	.word	0xfff43d6c
