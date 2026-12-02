/* _ZN8SaveGame12LoadAndApplyEPKc
 * SaveGame::LoadAndApply(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56508
 * Address: 0x002cc199  Size: 0xa5c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56508
 * Status: analysis listing
 */

002cc198 <_ZN8SaveGame12LoadAndApplyEPKc>:
  2cc198:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cc19a:	465f      	mov	r7, fp
  2cc19c:	4656      	mov	r6, sl
  2cc19e:	464d      	mov	r5, r9
  2cc1a0:	4644      	mov	r4, r8
  2cc1a2:	b4f0      	push	{r4, r5, r6, r7}
  2cc1a4:	4ccb      	ldr	r4, [pc, #812]	(2cc4d4 <_ZN8SaveGame12LoadAndApplyEPKc+0x33c>)
  2cc1a6:	1c07      	adds	r7, r0, #0
  2cc1a8:	48cb      	ldr	r0, [pc, #812]	(2cc4d8 <_ZN8SaveGame12LoadAndApplyEPKc+0x340>)
  2cc1aa:	44a5      	add	sp, r4
  2cc1ac:	4ccb      	ldr	r4, [pc, #812]	(2cc4dc <_ZN8SaveGame12LoadAndApplyEPKc+0x344>)
  2cc1ae:	4acc      	ldr	r2, [pc, #816]	(2cc4e0 <_ZN8SaveGame12LoadAndApplyEPKc+0x348>)
  2cc1b0:	9004      	str	r0, [sp, #16]
  2cc1b2:	447c      	add	r4, pc
  2cc1b4:	5823      	ldr	r3, [r4, r0]
  2cc1b6:	446a      	add	r2, sp
  2cc1b8:	2500      	movs	r5, #0
  2cc1ba:	681b      	ldr	r3, [r3, #0]
  2cc1bc:	6013      	str	r3, [r2, #0]
  2cc1be:	ab34      	add	r3, sp, #208
  2cc1c0:	4699      	mov	r9, r3
  2cc1c2:	1c18      	adds	r0, r3, #0
  2cc1c4:	2281      	movs	r2, #129
  2cc1c6:	f09d fd67 	bl	369c98 <_ZN10FileStreamC1EPKci>
  2cc1ca:	4648      	mov	r0, r9
  2cc1cc:	f09d fc48 	bl	369a60 <_ZNK10FileStream7IsValidEv>
  2cc1d0:	2800      	cmp	r0, #0
  2cc1d2:	d115      	bne.n	2cc200 <_ZN8SaveGame12LoadAndApplyEPKc+0x68>
  2cc1d4:	4648      	mov	r0, r9
  2cc1d6:	f09d fd21 	bl	369c1c <_ZN10FileStreamD1Ev>
  2cc1da:	9904      	ldr	r1, [sp, #16]
  2cc1dc:	1c28      	adds	r0, r5, #0
  2cc1de:	5863      	ldr	r3, [r4, r1]
  2cc1e0:	49bf      	ldr	r1, [pc, #764]	(2cc4e0 <_ZN8SaveGame12LoadAndApplyEPKc+0x348>)
  2cc1e2:	4469      	add	r1, sp
  2cc1e4:	680a      	ldr	r2, [r1, #0]
  2cc1e6:	681b      	ldr	r3, [r3, #0]
  2cc1e8:	429a      	cmp	r2, r3
  2cc1ea:	d001      	beq.n	2cc1f0 <_ZN8SaveGame12LoadAndApplyEPKc+0x58>
  2cc1ec:	f000 fcec 	bl	2ccbc8 <_ZN8SaveGame12LoadAndApplyEPKc+0xa30>
  2cc1f0:	4bbc      	ldr	r3, [pc, #752]	(2cc4e4 <_ZN8SaveGame12LoadAndApplyEPKc+0x34c>)
  2cc1f2:	449d      	add	sp, r3
  2cc1f4:	bc3c      	pop	{r2, r3, r4, r5}
  2cc1f6:	4690      	mov	r8, r2
  2cc1f8:	4699      	mov	r9, r3
  2cc1fa:	46a2      	mov	sl, r4
  2cc1fc:	46ab      	mov	fp, r5
  2cc1fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cc200:	ad1b      	add	r5, sp, #108
  2cc202:	2200      	movs	r2, #0
  2cc204:	4649      	mov	r1, r9
  2cc206:	1c28      	adds	r0, r5, #0
  2cc208:	f09d fba0 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2cc20c:	1c29      	adds	r1, r5, #0
  2cc20e:	1c38      	adds	r0, r7, #0
  2cc210:	f7fe fa58 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cc214:	f7ce fdce 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc218:	2100      	movs	r1, #0
  2cc21a:	9109      	str	r1, [sp, #36]
  2cc21c:	2800      	cmp	r0, #0
  2cc21e:	d000      	beq.n	2cc222 <_ZN8SaveGame12LoadAndApplyEPKc+0x8a>
  2cc220:	e0b9      	b.n	2cc396 <_ZN8SaveGame12LoadAndApplyEPKc+0x1fe>
  2cc222:	4ab1      	ldr	r2, [pc, #708]	(2cc4e8 <_ZN8SaveGame12LoadAndApplyEPKc+0x350>)
  2cc224:	4648      	mov	r0, r9
  2cc226:	2500      	movs	r5, #0
  2cc228:	58a3      	ldr	r3, [r4, r2]
  2cc22a:	4690      	mov	r8, r2
  2cc22c:	681b      	ldr	r3, [r3, #0]
  2cc22e:	930a      	str	r3, [sp, #40]
  2cc230:	f09d fbe4 	bl	3699fc <_ZN10FileStream4SizeEv>
  2cc234:	2800      	cmp	r0, #0
  2cc236:	dd57      	ble.n	2cc2e8 <_ZN8SaveGame12LoadAndApplyEPKc+0x150>
  2cc238:	f7ce fdbc 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc23c:	2800      	cmp	r0, #0
  2cc23e:	d000      	beq.n	2cc242 <_ZN8SaveGame12LoadAndApplyEPKc+0xaa>
  2cc240:	e0ae      	b.n	2cc3a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x208>
  2cc242:	4baa      	ldr	r3, [pc, #680]	(2cc4ec <_ZN8SaveGame12LoadAndApplyEPKc+0x354>)
  2cc244:	4668      	mov	r0, sp
  2cc246:	307c      	adds	r0, #124
  2cc248:	469a      	mov	sl, r3
  2cc24a:	58e3      	ldr	r3, [r4, r3]
  2cc24c:	2501      	movs	r5, #1
  2cc24e:	9006      	str	r0, [sp, #24]
  2cc250:	3308      	adds	r3, #8
  2cc252:	931f      	str	r3, [sp, #124]
  2cc254:	1c38      	adds	r0, r7, #0
  2cc256:	9906      	ldr	r1, [sp, #24]
  2cc258:	f7fe fa58 	bl	2ca70c <_ZN11Persistence9PeekBlockERNS_5BlockE>
  2cc25c:	2800      	cmp	r0, #0
  2cc25e:	d033      	beq.n	2cc2c8 <_ZN8SaveGame12LoadAndApplyEPKc+0x130>
  2cc260:	9806      	ldr	r0, [sp, #24]
  2cc262:	49a3      	ldr	r1, [pc, #652]	(2cc4f0 <_ZN8SaveGame12LoadAndApplyEPKc+0x358>)
  2cc264:	6843      	ldr	r3, [r0, #4]
  2cc266:	428b      	cmp	r3, r1
  2cc268:	d04a      	beq.n	2cc300 <_ZN8SaveGame12LoadAndApplyEPKc+0x168>
  2cc26a:	428b      	cmp	r3, r1
  2cc26c:	dc5a      	bgt.n	2cc324 <_ZN8SaveGame12LoadAndApplyEPKc+0x18c>
  2cc26e:	4aa1      	ldr	r2, [pc, #644]	(2cc4f4 <_ZN8SaveGame12LoadAndApplyEPKc+0x35c>)
  2cc270:	4293      	cmp	r3, r2
  2cc272:	d017      	beq.n	2cc2a4 <_ZN8SaveGame12LoadAndApplyEPKc+0x10c>
  2cc274:	4293      	cmp	r3, r2
  2cc276:	dd00      	ble.n	2cc27a <_ZN8SaveGame12LoadAndApplyEPKc+0xe2>
  2cc278:	e19c      	b.n	2cc5b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x41c>
  2cc27a:	4a9f      	ldr	r2, [pc, #636]	(2cc4f8 <_ZN8SaveGame12LoadAndApplyEPKc+0x360>)
  2cc27c:	4293      	cmp	r3, r2
  2cc27e:	d100      	bne.n	2cc282 <_ZN8SaveGame12LoadAndApplyEPKc+0xea>
  2cc280:	e0ae      	b.n	2cc3e0 <_ZN8SaveGame12LoadAndApplyEPKc+0x248>
  2cc282:	4293      	cmp	r3, r2
  2cc284:	dc00      	bgt.n	2cc288 <_ZN8SaveGame12LoadAndApplyEPKc+0xf0>
  2cc286:	e223      	b.n	2cc6d0 <_ZN8SaveGame12LoadAndApplyEPKc+0x538>
  2cc288:	4a9c      	ldr	r2, [pc, #624]	(2cc4fc <_ZN8SaveGame12LoadAndApplyEPKc+0x364>)
  2cc28a:	4293      	cmp	r3, r2
  2cc28c:	d100      	bne.n	2cc290 <_ZN8SaveGame12LoadAndApplyEPKc+0xf8>
  2cc28e:	e3ad      	b.n	2cc9ec <_ZN8SaveGame12LoadAndApplyEPKc+0x854>
  2cc290:	4a9b      	ldr	r2, [pc, #620]	(2cc500 <_ZN8SaveGame12LoadAndApplyEPKc+0x368>)
  2cc292:	4293      	cmp	r3, r2
  2cc294:	d100      	bne.n	2cc298 <_ZN8SaveGame12LoadAndApplyEPKc+0x100>
  2cc296:	e391      	b.n	2cc9bc <_ZN8SaveGame12LoadAndApplyEPKc+0x824>
  2cc298:	4a9a      	ldr	r2, [pc, #616]	(2cc504 <_ZN8SaveGame12LoadAndApplyEPKc+0x36c>)
  2cc29a:	4293      	cmp	r3, r2
  2cc29c:	d100      	bne.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc29e:	e282      	b.n	2cc7a6 <_ZN8SaveGame12LoadAndApplyEPKc+0x60e>
  2cc2a0:	2500      	movs	r5, #0
  2cc2a2:	e011      	b.n	2cc2c8 <_ZN8SaveGame12LoadAndApplyEPKc+0x130>
  2cc2a4:	4b98      	ldr	r3, [pc, #608]	(2cc508 <_ZN8SaveGame12LoadAndApplyEPKc+0x370>)
  2cc2a6:	ae15      	add	r6, sp, #84
  2cc2a8:	1c38      	adds	r0, r7, #0
  2cc2aa:	58e3      	ldr	r3, [r4, r3]
  2cc2ac:	1c31      	adds	r1, r6, #0
  2cc2ae:	3308      	adds	r3, #8
  2cc2b0:	9315      	str	r3, [sp, #84]
  2cc2b2:	f7fe fa53 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc2b6:	1e05      	subs	r5, r0, #0
  2cc2b8:	d000      	beq.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc2ba:	e0f0      	b.n	2cc49e <_ZN8SaveGame12LoadAndApplyEPKc+0x306>
  2cc2bc:	4651      	mov	r1, sl
  2cc2be:	5863      	ldr	r3, [r4, r1]
  2cc2c0:	3308      	adds	r3, #8
  2cc2c2:	6033      	str	r3, [r6, #0]
  2cc2c4:	2d00      	cmp	r5, #0
  2cc2c6:	d1c5      	bne.n	2cc254 <_ZN8SaveGame12LoadAndApplyEPKc+0xbc>
  2cc2c8:	4642      	mov	r2, r8
  2cc2ca:	58a3      	ldr	r3, [r4, r2]
  2cc2cc:	681e      	ldr	r6, [r3, #0]
  2cc2ce:	e002      	b.n	2cc2d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x13e>
  2cc2d0:	1c30      	adds	r0, r6, #0
  2cc2d2:	f000 fe33 	bl	2ccf3c <_ZN18AchievementManager23popCompletedAchievementEv>
  2cc2d6:	1c30      	adds	r0, r6, #0
  2cc2d8:	f000 fd4a 	bl	2ccd70 <_ZN18AchievementManager27hasNewCompletedAchievementsEv>
  2cc2dc:	2800      	cmp	r0, #0
  2cc2de:	d1f7      	bne.n	2cc2d0 <_ZN8SaveGame12LoadAndApplyEPKc+0x138>
  2cc2e0:	4652      	mov	r2, sl
  2cc2e2:	58a3      	ldr	r3, [r4, r2]
  2cc2e4:	3308      	adds	r3, #8
  2cc2e6:	931f      	str	r3, [sp, #124]
  2cc2e8:	1c38      	adds	r0, r7, #0
  2cc2ea:	2100      	movs	r1, #0
  2cc2ec:	f7fe f9ea 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cc2f0:	4648      	mov	r0, r9
  2cc2f2:	f09d fc0d 	bl	369b10 <_ZN10FileStream5CloseEv>
  2cc2f6:	4b85      	ldr	r3, [pc, #532]	(2cc50c <_ZN8SaveGame12LoadAndApplyEPKc+0x374>)
  2cc2f8:	58e3      	ldr	r3, [r4, r3]
  2cc2fa:	3308      	adds	r3, #8
  2cc2fc:	931b      	str	r3, [sp, #108]
  2cc2fe:	e769      	b.n	2cc1d4 <_ZN8SaveGame12LoadAndApplyEPKc+0x3c>
  2cc300:	4b83      	ldr	r3, [pc, #524]	(2cc510 <_ZN8SaveGame12LoadAndApplyEPKc+0x378>)
  2cc302:	a90d      	add	r1, sp, #52
  2cc304:	1c38      	adds	r0, r7, #0
  2cc306:	58e3      	ldr	r3, [r4, r3]
  2cc308:	468b      	mov	fp, r1
  2cc30a:	3308      	adds	r3, #8
  2cc30c:	930d      	str	r3, [sp, #52]
  2cc30e:	f7fe fa25 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc312:	1e05      	subs	r5, r0, #0
  2cc314:	d000      	beq.n	2cc318 <_ZN8SaveGame12LoadAndApplyEPKc+0x180>
  2cc316:	e084      	b.n	2cc422 <_ZN8SaveGame12LoadAndApplyEPKc+0x28a>
  2cc318:	4650      	mov	r0, sl
  2cc31a:	5823      	ldr	r3, [r4, r0]
  2cc31c:	4659      	mov	r1, fp
  2cc31e:	3308      	adds	r3, #8
  2cc320:	600b      	str	r3, [r1, #0]
  2cc322:	e7cf      	b.n	2cc2c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x12c>
  2cc324:	487b      	ldr	r0, [pc, #492]	(2cc514 <_ZN8SaveGame12LoadAndApplyEPKc+0x37c>)
  2cc326:	4283      	cmp	r3, r0
  2cc328:	d024      	beq.n	2cc374 <_ZN8SaveGame12LoadAndApplyEPKc+0x1dc>
  2cc32a:	4283      	cmp	r3, r0
  2cc32c:	dd00      	ble.n	2cc330 <_ZN8SaveGame12LoadAndApplyEPKc+0x198>
  2cc32e:	e10d      	b.n	2cc54c <_ZN8SaveGame12LoadAndApplyEPKc+0x3b4>
  2cc330:	4a79      	ldr	r2, [pc, #484]	(2cc518 <_ZN8SaveGame12LoadAndApplyEPKc+0x380>)
  2cc332:	4293      	cmp	r3, r2
  2cc334:	d03c      	beq.n	2cc3b0 <_ZN8SaveGame12LoadAndApplyEPKc+0x218>
  2cc336:	4293      	cmp	r3, r2
  2cc338:	dc00      	bgt.n	2cc33c <_ZN8SaveGame12LoadAndApplyEPKc+0x1a4>
  2cc33a:	e1a2      	b.n	2cc682 <_ZN8SaveGame12LoadAndApplyEPKc+0x4ea>
  2cc33c:	4a77      	ldr	r2, [pc, #476]	(2cc51c <_ZN8SaveGame12LoadAndApplyEPKc+0x384>)
  2cc33e:	4293      	cmp	r3, r2
  2cc340:	d100      	bne.n	2cc344 <_ZN8SaveGame12LoadAndApplyEPKc+0x1ac>
  2cc342:	e31a      	b.n	2cc97a <_ZN8SaveGame12LoadAndApplyEPKc+0x7e2>
  2cc344:	4a76      	ldr	r2, [pc, #472]	(2cc520 <_ZN8SaveGame12LoadAndApplyEPKc+0x388>)
  2cc346:	4293      	cmp	r3, r2
  2cc348:	d100      	bne.n	2cc34c <_ZN8SaveGame12LoadAndApplyEPKc+0x1b4>
  2cc34a:	e303      	b.n	2cc954 <_ZN8SaveGame12LoadAndApplyEPKc+0x7bc>
  2cc34c:	4a75      	ldr	r2, [pc, #468]	(2cc524 <_ZN8SaveGame12LoadAndApplyEPKc+0x38c>)
  2cc34e:	4293      	cmp	r3, r2
  2cc350:	d1a6      	bne.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc352:	4b6d      	ldr	r3, [pc, #436]	(2cc508 <_ZN8SaveGame12LoadAndApplyEPKc+0x370>)
  2cc354:	ae15      	add	r6, sp, #84
  2cc356:	1c38      	adds	r0, r7, #0
  2cc358:	58e3      	ldr	r3, [r4, r3]
  2cc35a:	1c31      	adds	r1, r6, #0
  2cc35c:	3308      	adds	r3, #8
  2cc35e:	9315      	str	r3, [sp, #84]
  2cc360:	f7fe f9fc 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc364:	1e05      	subs	r5, r0, #0
  2cc366:	d0a9      	beq.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc368:	f7ce fd24 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc36c:	2800      	cmp	r0, #0
  2cc36e:	d0a5      	beq.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc370:	4b6d      	ldr	r3, [pc, #436]	(2cc528 <_ZN8SaveGame12LoadAndApplyEPKc+0x390>)
  2cc372:	e09a      	b.n	2cc4aa <_ZN8SaveGame12LoadAndApplyEPKc+0x312>
  2cc374:	4b64      	ldr	r3, [pc, #400]	(2cc508 <_ZN8SaveGame12LoadAndApplyEPKc+0x370>)
  2cc376:	ae15      	add	r6, sp, #84
  2cc378:	1c38      	adds	r0, r7, #0
  2cc37a:	58e3      	ldr	r3, [r4, r3]
  2cc37c:	1c31      	adds	r1, r6, #0
  2cc37e:	3308      	adds	r3, #8
  2cc380:	9315      	str	r3, [sp, #84]
  2cc382:	f7fe f9eb 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc386:	1e05      	subs	r5, r0, #0
  2cc388:	d000      	beq.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc38a:	e095      	b.n	2cc4b8 <_ZN8SaveGame12LoadAndApplyEPKc+0x320>
  2cc38c:	4650      	mov	r0, sl
  2cc38e:	5823      	ldr	r3, [r4, r0]
  2cc390:	3308      	adds	r3, #8
  2cc392:	6033      	str	r3, [r6, #0]
  2cc394:	e796      	b.n	2cc2c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x12c>
  2cc396:	4b65      	ldr	r3, [pc, #404]	(2cc52c <_ZN8SaveGame12LoadAndApplyEPKc+0x394>)
  2cc398:	58e3      	ldr	r3, [r4, r3]
  2cc39a:	681b      	ldr	r3, [r3, #0]
  2cc39c:	9309      	str	r3, [sp, #36]
  2cc39e:	e740      	b.n	2cc222 <_ZN8SaveGame12LoadAndApplyEPKc+0x8a>
  2cc3a0:	f001 fcda 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2cc3a4:	2201      	movs	r2, #1
  2cc3a6:	2101      	movs	r1, #1
  2cc3a8:	4252      	negs	r2, r2
  2cc3aa:	f001 fe3d 	bl	2ce028 <_ZN12StoryManager9gameResetEbi>
  2cc3ae:	e748      	b.n	2cc242 <_ZN8SaveGame12LoadAndApplyEPKc+0xaa>
  2cc3b0:	4b5f      	ldr	r3, [pc, #380]	(2cc530 <_ZN8SaveGame12LoadAndApplyEPKc+0x398>)
  2cc3b2:	ae15      	add	r6, sp, #84
  2cc3b4:	1c38      	adds	r0, r7, #0
  2cc3b6:	58e3      	ldr	r3, [r4, r3]
  2cc3b8:	1c31      	adds	r1, r6, #0
  2cc3ba:	3308      	adds	r3, #8
  2cc3bc:	9315      	str	r3, [sp, #84]
  2cc3be:	f7fe f9cd 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc3c2:	1e05      	subs	r5, r0, #0
  2cc3c4:	d007      	beq.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc3c6:	4a5b      	ldr	r2, [pc, #364]	(2cc534 <_ZN8SaveGame12LoadAndApplyEPKc+0x39c>)
  2cc3c8:	68f3      	ldr	r3, [r6, #12]
  2cc3ca:	58a2      	ldr	r2, [r4, r2]
  2cc3cc:	6812      	ldr	r2, [r2, #0]
  2cc3ce:	4293      	cmp	r3, r2
  2cc3d0:	da01      	bge.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc3d2:	f000 fbdc 	bl	2ccb8e <_ZN8SaveGame12LoadAndApplyEPKc+0x9f6>
  2cc3d6:	4652      	mov	r2, sl
  2cc3d8:	58a3      	ldr	r3, [r4, r2]
  2cc3da:	3308      	adds	r3, #8
  2cc3dc:	6033      	str	r3, [r6, #0]
  2cc3de:	e771      	b.n	2cc2c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x12c>
  2cc3e0:	4b55      	ldr	r3, [pc, #340]	(2cc538 <_ZN8SaveGame12LoadAndApplyEPKc+0x3a0>)
  2cc3e2:	ae15      	add	r6, sp, #84
  2cc3e4:	1c38      	adds	r0, r7, #0
  2cc3e6:	58e3      	ldr	r3, [r4, r3]
  2cc3e8:	1c31      	adds	r1, r6, #0
  2cc3ea:	3308      	adds	r3, #8
  2cc3ec:	9315      	str	r3, [sp, #84]
  2cc3ee:	f7fe f9b5 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc3f2:	1e05      	subs	r5, r0, #0
  2cc3f4:	d0ca      	beq.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc3f6:	f7ce fcdd 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc3fa:	2800      	cmp	r0, #0
  2cc3fc:	d0c6      	beq.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc3fe:	6973      	ldr	r3, [r6, #20]
  2cc400:	68f2      	ldr	r2, [r6, #12]
  2cc402:	9305      	str	r3, [sp, #20]
  2cc404:	4b4d      	ldr	r3, [pc, #308]	(2cc53c <_ZN8SaveGame12LoadAndApplyEPKc+0x3a4>)
  2cc406:	4693      	mov	fp, r2
  2cc408:	58e3      	ldr	r3, [r4, r3]
  2cc40a:	6818      	ldr	r0, [r3, #0]
  2cc40c:	2390      	movs	r3, #144
  2cc40e:	6802      	ldr	r2, [r0, #0]
  2cc410:	58d3      	ldr	r3, [r2, r3]
  2cc412:	4798      	blx	r3
  2cc414:	4659      	mov	r1, fp
  2cc416:	1c03      	adds	r3, r0, #0
  2cc418:	9a05      	ldr	r2, [sp, #20]
  2cc41a:	9809      	ldr	r0, [sp, #36]
  2cc41c:	f7fb fa86 	bl	2c792c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  2cc420:	e7b4      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc422:	f7ce fcc7 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc426:	2800      	cmp	r0, #0
  2cc428:	d100      	bne.n	2cc42c <_ZN8SaveGame12LoadAndApplyEPKc+0x294>
  2cc42a:	e775      	b.n	2cc318 <_ZN8SaveGame12LoadAndApplyEPKc+0x180>
  2cc42c:	465a      	mov	r2, fp
  2cc42e:	4658      	mov	r0, fp
  2cc430:	68d2      	ldr	r2, [r2, #12]
  2cc432:	6940      	ldr	r0, [r0, #20]
  2cc434:	465b      	mov	r3, fp
  2cc436:	691b      	ldr	r3, [r3, #16]
  2cc438:	9005      	str	r0, [sp, #20]
  2cc43a:	4941      	ldr	r1, [pc, #260]	(2cc540 <_ZN8SaveGame12LoadAndApplyEPKc+0x3a8>)
  2cc43c:	1c10      	adds	r0, r2, #0
  2cc43e:	9208      	str	r2, [sp, #32]
  2cc440:	9307      	str	r3, [sp, #28]
  2cc442:	f7b2 ebce 	blx	27ebe0 <_stack+0x1febe0>
  2cc446:	2800      	cmp	r0, #0
  2cc448:	d100      	bne.n	2cc44c <_ZN8SaveGame12LoadAndApplyEPKc+0x2b4>
  2cc44a:	e38c      	b.n	2ccb66 <_ZN8SaveGame12LoadAndApplyEPKc+0x9ce>
  2cc44c:	493c      	ldr	r1, [pc, #240]	(2cc540 <_ZN8SaveGame12LoadAndApplyEPKc+0x3a8>)
  2cc44e:	9108      	str	r1, [sp, #32]
  2cc450:	9b08      	ldr	r3, [sp, #32]
  2cc452:	9807      	ldr	r0, [sp, #28]
  2cc454:	493a      	ldr	r1, [pc, #232]	(2cc540 <_ZN8SaveGame12LoadAndApplyEPKc+0x3a8>)
  2cc456:	ae15      	add	r6, sp, #84
  2cc458:	9315      	str	r3, [sp, #84]
  2cc45a:	f7b2 ebc2 	blx	27ebe0 <_stack+0x1febe0>
  2cc45e:	2800      	cmp	r0, #0
  2cc460:	d100      	bne.n	2cc464 <_ZN8SaveGame12LoadAndApplyEPKc+0x2cc>
  2cc462:	e376      	b.n	2ccb52 <_ZN8SaveGame12LoadAndApplyEPKc+0x9ba>
  2cc464:	4836      	ldr	r0, [pc, #216]	(2cc540 <_ZN8SaveGame12LoadAndApplyEPKc+0x3a8>)
  2cc466:	9007      	str	r0, [sp, #28]
  2cc468:	9a07      	ldr	r2, [sp, #28]
  2cc46a:	9805      	ldr	r0, [sp, #20]
  2cc46c:	4934      	ldr	r1, [pc, #208]	(2cc540 <_ZN8SaveGame12LoadAndApplyEPKc+0x3a8>)
  2cc46e:	6072      	str	r2, [r6, #4]
  2cc470:	f7b2 ebb6 	blx	27ebe0 <_stack+0x1febe0>
  2cc474:	2800      	cmp	r0, #0
  2cc476:	d100      	bne.n	2cc47a <_ZN8SaveGame12LoadAndApplyEPKc+0x2e2>
  2cc478:	e37f      	b.n	2ccb7a <_ZN8SaveGame12LoadAndApplyEPKc+0x9e2>
  2cc47a:	4b31      	ldr	r3, [pc, #196]	(2cc540 <_ZN8SaveGame12LoadAndApplyEPKc+0x3a8>)
  2cc47c:	9305      	str	r3, [sp, #20]
  2cc47e:	4b2f      	ldr	r3, [pc, #188]	(2cc53c <_ZN8SaveGame12LoadAndApplyEPKc+0x3a4>)
  2cc480:	9905      	ldr	r1, [sp, #20]
  2cc482:	58e3      	ldr	r3, [r4, r3]
  2cc484:	60b1      	str	r1, [r6, #8]
  2cc486:	1c31      	adds	r1, r6, #0
  2cc488:	9305      	str	r3, [sp, #20]
  2cc48a:	681b      	ldr	r3, [r3, #0]
  2cc48c:	1d18      	adds	r0, r3, #4
  2cc48e:	685b      	ldr	r3, [r3, #4]
  2cc490:	6edb      	ldr	r3, [r3, #108]
  2cc492:	4798      	blx	r3
  2cc494:	9a05      	ldr	r2, [sp, #20]
  2cc496:	6810      	ldr	r0, [r2, #0]
  2cc498:	f05d fb06 	bl	329aa8 <_ZN6Player7RespawnEv>
  2cc49c:	e73c      	b.n	2cc318 <_ZN8SaveGame12LoadAndApplyEPKc+0x180>
  2cc49e:	f7ce fc89 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc4a2:	2800      	cmp	r0, #0
  2cc4a4:	d100      	bne.n	2cc4a8 <_ZN8SaveGame12LoadAndApplyEPKc+0x310>
  2cc4a6:	e709      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc4a8:	4b26      	ldr	r3, [pc, #152]	(2cc544 <_ZN8SaveGame12LoadAndApplyEPKc+0x3ac>)
  2cc4aa:	58e2      	ldr	r2, [r4, r3]
  2cc4ac:	68f3      	ldr	r3, [r6, #12]
  2cc4ae:	17d9      	asrs	r1, r3, #31
  2cc4b0:	1acb      	subs	r3, r1, r3
  2cc4b2:	0fdb      	lsrs	r3, r3, #31
  2cc4b4:	7013      	strb	r3, [r2, #0]
  2cc4b6:	e701      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc4b8:	f7ce fc7c 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc4bc:	2800      	cmp	r0, #0
  2cc4be:	d100      	bne.n	2cc4c2 <_ZN8SaveGame12LoadAndApplyEPKc+0x32a>
  2cc4c0:	e764      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc4c2:	4b21      	ldr	r3, [pc, #132]	(2cc548 <_ZN8SaveGame12LoadAndApplyEPKc+0x3b0>)
  2cc4c4:	58e2      	ldr	r2, [r4, r3]
  2cc4c6:	68f3      	ldr	r3, [r6, #12]
  2cc4c8:	17d9      	asrs	r1, r3, #31
  2cc4ca:	1acb      	subs	r3, r1, r3
  2cc4cc:	0fdb      	lsrs	r3, r3, #31
  2cc4ce:	7013      	strb	r3, [r2, #0]
  2cc4d0:	e75c      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc4d2:	46c0      	nop			(mov r8, r8)
  2cc4d4:	fffff9b4 	.word	0xfffff9b4
  2cc4d8:	00002ec8 	.word	0x00002ec8
  2cc4dc:	003a79d2 	.word	0x003a79d2
  2cc4e0:	00000644 	.word	0x00000644
  2cc4e4:	0000064c 	.word	0x0000064c
  2cc4e8:	00000950 	.word	0x00000950
  2cc4ec:	00002d38 	.word	0x00002d38
  2cc4f0:	50504f53 	.word	0x50504f53
  2cc4f4:	43425553 	.word	0x43425553
  2cc4f8:	414d4d4f 	.word	0x414d4d4f
  2cc4fc:	42434f4c 	.word	0x42434f4c
  2cc500:	43415348 	.word	0x43415348
  2cc504:	41524d52 	.word	0x41524d52
  2cc508:	00000818 	.word	0x00000818
  2cc50c:	00002348 	.word	0x00002348
  2cc510:	0000369c 	.word	0x0000369c
  2cc514:	544d4f54 	.word	0x544d4f54
  2cc518:	53544154 	.word	0x53544154
  2cc51c:	54434f4e 	.word	0x54434f4e
  2cc520:	5448454c 	.word	0x5448454c
  2cc524:	5443414d 	.word	0x5443414d
  2cc528:	000007ac 	.word	0x000007ac
  2cc52c:	00001224 	.word	0x00001224
  2cc530:	00003654 	.word	0x00003654
  2cc534:	00003500 	.word	0x00003500
  2cc538:	00001994 	.word	0x00001994
  2cc53c:	00002844 	.word	0x00002844
  2cc540:	c8435000 	.word	0xc8435000
  2cc544:	00003650 	.word	0x00003650
  2cc548:	00001560 	.word	0x00001560
  2cc54c:	49d5      	ldr	r1, [pc, #852]	(2cc8a4 <_ZN8SaveGame12LoadAndApplyEPKc+0x70c>)
  2cc54e:	428b      	cmp	r3, r1
  2cc550:	d01a      	beq.n	2cc588 <_ZN8SaveGame12LoadAndApplyEPKc+0x3f0>
  2cc552:	428b      	cmp	r3, r1
  2cc554:	dd73      	ble.n	2cc63e <_ZN8SaveGame12LoadAndApplyEPKc+0x4a6>
  2cc556:	4ad4      	ldr	r2, [pc, #848]	(2cc8a8 <_ZN8SaveGame12LoadAndApplyEPKc+0x710>)
  2cc558:	4293      	cmp	r3, r2
  2cc55a:	d100      	bne.n	2cc55e <_ZN8SaveGame12LoadAndApplyEPKc+0x3c6>
  2cc55c:	e2a2      	b.n	2ccaa4 <_ZN8SaveGame12LoadAndApplyEPKc+0x90c>
  2cc55e:	48d3      	ldr	r0, [pc, #844]	(2cc8ac <_ZN8SaveGame12LoadAndApplyEPKc+0x714>)
  2cc560:	4283      	cmp	r3, r0
  2cc562:	d100      	bne.n	2cc566 <_ZN8SaveGame12LoadAndApplyEPKc+0x3ce>
  2cc564:	e28d      	b.n	2cca82 <_ZN8SaveGame12LoadAndApplyEPKc+0x8ea>
  2cc566:	49d2      	ldr	r1, [pc, #840]	(2cc8b0 <_ZN8SaveGame12LoadAndApplyEPKc+0x718>)
  2cc568:	428b      	cmp	r3, r1
  2cc56a:	d000      	beq.n	2cc56e <_ZN8SaveGame12LoadAndApplyEPKc+0x3d6>
  2cc56c:	e698      	b.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc56e:	ae15      	add	r6, sp, #84
  2cc570:	1c30      	adds	r0, r6, #0
  2cc572:	f7fe f891 	bl	2ca698 <_ZN11Persistence11BlockStringC1Ev>
  2cc576:	1c38      	adds	r0, r7, #0
  2cc578:	1c31      	adds	r1, r6, #0
  2cc57a:	f7fe f8ef 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc57e:	1c05      	adds	r5, r0, #0
  2cc580:	1c30      	adds	r0, r6, #0
  2cc582:	f7fe f9a7 	bl	2ca8d4 <_ZN11Persistence11BlockStringD1Ev>
  2cc586:	e69d      	b.n	2cc2c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x12c>
  2cc588:	4bca      	ldr	r3, [pc, #808]	(2cc8b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>)
  2cc58a:	ae15      	add	r6, sp, #84
  2cc58c:	1c38      	adds	r0, r7, #0
  2cc58e:	58e3      	ldr	r3, [r4, r3]
  2cc590:	1c31      	adds	r1, r6, #0
  2cc592:	3308      	adds	r3, #8
  2cc594:	9315      	str	r3, [sp, #84]
  2cc596:	f7fe f8e1 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc59a:	1e05      	subs	r5, r0, #0
  2cc59c:	d100      	bne.n	2cc5a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x408>
  2cc59e:	e71a      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc5a0:	f7ce fc08 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc5a4:	2800      	cmp	r0, #0
  2cc5a6:	d100      	bne.n	2cc5aa <_ZN8SaveGame12LoadAndApplyEPKc+0x412>
  2cc5a8:	e715      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc5aa:	4bc3      	ldr	r3, [pc, #780]	(2cc8b8 <_ZN8SaveGame12LoadAndApplyEPKc+0x720>)
  2cc5ac:	2201      	movs	r2, #1
  2cc5ae:	58e3      	ldr	r3, [r4, r3]
  2cc5b0:	701a      	strb	r2, [r3, #0]
  2cc5b2:	e710      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc5b4:	4ac1      	ldr	r2, [pc, #772]	(2cc8bc <_ZN8SaveGame12LoadAndApplyEPKc+0x724>)
  2cc5b6:	4293      	cmp	r3, r2
  2cc5b8:	d100      	bne.n	2cc5bc <_ZN8SaveGame12LoadAndApplyEPKc+0x424>
  2cc5ba:	e685      	b.n	2cc2c8 <_ZN8SaveGame12LoadAndApplyEPKc+0x130>
  2cc5bc:	4293      	cmp	r3, r2
  2cc5be:	dc00      	bgt.n	2cc5c2 <_ZN8SaveGame12LoadAndApplyEPKc+0x42a>
  2cc5c0:	e09e      	b.n	2cc700 <_ZN8SaveGame12LoadAndApplyEPKc+0x568>
  2cc5c2:	4abf      	ldr	r2, [pc, #764]	(2cc8c0 <_ZN8SaveGame12LoadAndApplyEPKc+0x728>)
  2cc5c4:	4293      	cmp	r3, r2
  2cc5c6:	d100      	bne.n	2cc5ca <_ZN8SaveGame12LoadAndApplyEPKc+0x432>
  2cc5c8:	e14e      	b.n	2cc868 <_ZN8SaveGame12LoadAndApplyEPKc+0x6d0>
  2cc5ca:	4abe      	ldr	r2, [pc, #760]	(2cc8c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x72c>)
  2cc5cc:	4293      	cmp	r3, r2
  2cc5ce:	d100      	bne.n	2cc5d2 <_ZN8SaveGame12LoadAndApplyEPKc+0x43a>
  2cc5d0:	e131      	b.n	2cc836 <_ZN8SaveGame12LoadAndApplyEPKc+0x69e>
  2cc5d2:	4abd      	ldr	r2, [pc, #756]	(2cc8c8 <_ZN8SaveGame12LoadAndApplyEPKc+0x730>)
  2cc5d4:	4293      	cmp	r3, r2
  2cc5d6:	d000      	beq.n	2cc5da <_ZN8SaveGame12LoadAndApplyEPKc+0x442>
  2cc5d8:	e662      	b.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc5da:	4bbc      	ldr	r3, [pc, #752]	(2cc8cc <_ZN8SaveGame12LoadAndApplyEPKc+0x734>)
  2cc5dc:	ae15      	add	r6, sp, #84
  2cc5de:	1c38      	adds	r0, r7, #0
  2cc5e0:	58e3      	ldr	r3, [r4, r3]
  2cc5e2:	1c31      	adds	r1, r6, #0
  2cc5e4:	3308      	adds	r3, #8
  2cc5e6:	9315      	str	r3, [sp, #84]
  2cc5e8:	f7fe f8b8 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc5ec:	1e05      	subs	r5, r0, #0
  2cc5ee:	d100      	bne.n	2cc5f2 <_ZN8SaveGame12LoadAndApplyEPKc+0x45a>
  2cc5f0:	e6f1      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc5f2:	f7ce fbdf 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc5f6:	2800      	cmp	r0, #0
  2cc5f8:	d100      	bne.n	2cc5fc <_ZN8SaveGame12LoadAndApplyEPKc+0x464>
  2cc5fa:	e6ec      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc5fc:	f03c fbc4 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cc600:	68f3      	ldr	r3, [r6, #12]
  2cc602:	33ee      	adds	r3, #238
  2cc604:	009b      	lsls	r3, r3, #2
  2cc606:	18c0      	adds	r0, r0, r3
  2cc608:	6933      	ldr	r3, [r6, #16]
  2cc60a:	6043      	str	r3, [r0, #4]
  2cc60c:	4bb0      	ldr	r3, [pc, #704]	(2cc8d0 <_ZN8SaveGame12LoadAndApplyEPKc+0x738>)
  2cc60e:	58e0      	ldr	r0, [r4, r3]
  2cc610:	6841      	ldr	r1, [r0, #4]
  2cc612:	6883      	ldr	r3, [r0, #8]
  2cc614:	4299      	cmp	r1, r3
  2cc616:	d100      	bne.n	2cc61a <_ZN8SaveGame12LoadAndApplyEPKc+0x482>
  2cc618:	e2d2      	b.n	2ccbc0 <_ZN8SaveGame12LoadAndApplyEPKc+0xa28>
  2cc61a:	68f3      	ldr	r3, [r6, #12]
  2cc61c:	600b      	str	r3, [r1, #0]
  2cc61e:	6843      	ldr	r3, [r0, #4]
  2cc620:	3304      	adds	r3, #4
  2cc622:	6043      	str	r3, [r0, #4]
  2cc624:	4bab      	ldr	r3, [pc, #684]	(2cc8d4 <_ZN8SaveGame12LoadAndApplyEPKc+0x73c>)
  2cc626:	58e0      	ldr	r0, [r4, r3]
  2cc628:	6841      	ldr	r1, [r0, #4]
  2cc62a:	6883      	ldr	r3, [r0, #8]
  2cc62c:	4299      	cmp	r1, r3
  2cc62e:	d100      	bne.n	2cc632 <_ZN8SaveGame12LoadAndApplyEPKc+0x49a>
  2cc630:	e2c1      	b.n	2ccbb6 <_ZN8SaveGame12LoadAndApplyEPKc+0xa1e>
  2cc632:	6933      	ldr	r3, [r6, #16]
  2cc634:	600b      	str	r3, [r1, #0]
  2cc636:	6843      	ldr	r3, [r0, #4]
  2cc638:	3304      	adds	r3, #4
  2cc63a:	6043      	str	r3, [r0, #4]
  2cc63c:	e6cb      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc63e:	4aa6      	ldr	r2, [pc, #664]	(2cc8d8 <_ZN8SaveGame12LoadAndApplyEPKc+0x740>)
  2cc640:	4293      	cmp	r3, r2
  2cc642:	d100      	bne.n	2cc646 <_ZN8SaveGame12LoadAndApplyEPKc+0x4ae>
  2cc644:	e0de      	b.n	2cc804 <_ZN8SaveGame12LoadAndApplyEPKc+0x66c>
  2cc646:	4aa5      	ldr	r2, [pc, #660]	(2cc8dc <_ZN8SaveGame12LoadAndApplyEPKc+0x744>)
  2cc648:	4293      	cmp	r3, r2
  2cc64a:	d100      	bne.n	2cc64e <_ZN8SaveGame12LoadAndApplyEPKc+0x4b6>
  2cc64c:	e0c7      	b.n	2cc7de <_ZN8SaveGame12LoadAndApplyEPKc+0x646>
  2cc64e:	4aa4      	ldr	r2, [pc, #656]	(2cc8e0 <_ZN8SaveGame12LoadAndApplyEPKc+0x748>)
  2cc650:	4293      	cmp	r3, r2
  2cc652:	d000      	beq.n	2cc656 <_ZN8SaveGame12LoadAndApplyEPKc+0x4be>
  2cc654:	e624      	b.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc656:	4b97      	ldr	r3, [pc, #604]	(2cc8b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>)
  2cc658:	ae15      	add	r6, sp, #84
  2cc65a:	1c38      	adds	r0, r7, #0
  2cc65c:	58e3      	ldr	r3, [r4, r3]
  2cc65e:	1c31      	adds	r1, r6, #0
  2cc660:	3308      	adds	r3, #8
  2cc662:	9315      	str	r3, [sp, #84]
  2cc664:	f7fe f87a 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc668:	1e05      	subs	r5, r0, #0
  2cc66a:	d100      	bne.n	2cc66e <_ZN8SaveGame12LoadAndApplyEPKc+0x4d6>
  2cc66c:	e68e      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc66e:	f7ce fba1 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc672:	2800      	cmp	r0, #0
  2cc674:	d100      	bne.n	2cc678 <_ZN8SaveGame12LoadAndApplyEPKc+0x4e0>
  2cc676:	e689      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc678:	4b9a      	ldr	r3, [pc, #616]	(2cc8e4 <_ZN8SaveGame12LoadAndApplyEPKc+0x74c>)
  2cc67a:	2201      	movs	r2, #1
  2cc67c:	58e3      	ldr	r3, [r4, r3]
  2cc67e:	701a      	strb	r2, [r3, #0]
  2cc680:	e684      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc682:	4a99      	ldr	r2, [pc, #612]	(2cc8e8 <_ZN8SaveGame12LoadAndApplyEPKc+0x750>)
  2cc684:	4293      	cmp	r3, r2
  2cc686:	d100      	bne.n	2cc68a <_ZN8SaveGame12LoadAndApplyEPKc+0x4f2>
  2cc688:	e155      	b.n	2cc936 <_ZN8SaveGame12LoadAndApplyEPKc+0x79e>
  2cc68a:	4a98      	ldr	r2, [pc, #608]	(2cc8ec <_ZN8SaveGame12LoadAndApplyEPKc+0x754>)
  2cc68c:	4293      	cmp	r3, r2
  2cc68e:	d000      	beq.n	2cc692 <_ZN8SaveGame12LoadAndApplyEPKc+0x4fa>
  2cc690:	e606      	b.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc692:	4b8e      	ldr	r3, [pc, #568]	(2cc8cc <_ZN8SaveGame12LoadAndApplyEPKc+0x734>)
  2cc694:	ae15      	add	r6, sp, #84
  2cc696:	1c38      	adds	r0, r7, #0
  2cc698:	58e3      	ldr	r3, [r4, r3]
  2cc69a:	1c31      	adds	r1, r6, #0
  2cc69c:	3308      	adds	r3, #8
  2cc69e:	9315      	str	r3, [sp, #84]
  2cc6a0:	f7fe f85c 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc6a4:	1e05      	subs	r5, r0, #0
  2cc6a6:	d100      	bne.n	2cc6aa <_ZN8SaveGame12LoadAndApplyEPKc+0x512>
  2cc6a8:	e608      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc6aa:	f7ce fb83 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc6ae:	2800      	cmp	r0, #0
  2cc6b0:	d100      	bne.n	2cc6b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x51c>
  2cc6b2:	e603      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc6b4:	f03c fb68 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cc6b8:	68f1      	ldr	r1, [r6, #12]
  2cc6ba:	2200      	movs	r2, #0
  2cc6bc:	f03a fb32 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2cc6c0:	2800      	cmp	r0, #0
  2cc6c2:	d100      	bne.n	2cc6c6 <_ZN8SaveGame12LoadAndApplyEPKc+0x52e>
  2cc6c4:	e5fa      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc6c6:	6932      	ldr	r2, [r6, #16]
  2cc6c8:	2102      	movs	r1, #2
  2cc6ca:	f01b fa19 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2cc6ce:	e5f5      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc6d0:	1c5a      	adds	r2, r3, #1
  2cc6d2:	d100      	bne.n	2cc6d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x53e>
  2cc6d4:	e164      	b.n	2cc9a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x808>
  2cc6d6:	4a86      	ldr	r2, [pc, #536]	(2cc8f0 <_ZN8SaveGame12LoadAndApplyEPKc+0x758>)
  2cc6d8:	4293      	cmp	r3, r2
  2cc6da:	d000      	beq.n	2cc6de <_ZN8SaveGame12LoadAndApplyEPKc+0x546>
  2cc6dc:	e5e0      	b.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc6de:	4b75      	ldr	r3, [pc, #468]	(2cc8b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>)
  2cc6e0:	ae15      	add	r6, sp, #84
  2cc6e2:	1c38      	adds	r0, r7, #0
  2cc6e4:	58e3      	ldr	r3, [r4, r3]
  2cc6e6:	1c31      	adds	r1, r6, #0
  2cc6e8:	3308      	adds	r3, #8
  2cc6ea:	9315      	str	r3, [sp, #84]
  2cc6ec:	f7fe f836 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc6f0:	1e05      	subs	r5, r0, #0
  2cc6f2:	d100      	bne.n	2cc6f6 <_ZN8SaveGame12LoadAndApplyEPKc+0x55e>
  2cc6f4:	e64a      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc6f6:	68f1      	ldr	r1, [r6, #12]
  2cc6f8:	980a      	ldr	r0, [sp, #40]
  2cc6fa:	f000 fc77 	bl	2ccfec <_ZN18AchievementManager19completeAchievementEi>
  2cc6fe:	e645      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc700:	4a7c      	ldr	r2, [pc, #496]	(2cc8f4 <_ZN8SaveGame12LoadAndApplyEPKc+0x75c>)
  2cc702:	4293      	cmp	r3, r2
  2cc704:	d100      	bne.n	2cc708 <_ZN8SaveGame12LoadAndApplyEPKc+0x570>
  2cc706:	e20f      	b.n	2ccb28 <_ZN8SaveGame12LoadAndApplyEPKc+0x990>
  2cc708:	4a7b      	ldr	r2, [pc, #492]	(2cc8f8 <_ZN8SaveGame12LoadAndApplyEPKc+0x760>)
  2cc70a:	4293      	cmp	r3, r2
  2cc70c:	d100      	bne.n	2cc710 <_ZN8SaveGame12LoadAndApplyEPKc+0x578>
  2cc70e:	e0ff      	b.n	2cc910 <_ZN8SaveGame12LoadAndApplyEPKc+0x778>
  2cc710:	4a7a      	ldr	r2, [pc, #488]	(2cc8fc <_ZN8SaveGame12LoadAndApplyEPKc+0x764>)
  2cc712:	4293      	cmp	r3, r2
  2cc714:	d000      	beq.n	2cc718 <_ZN8SaveGame12LoadAndApplyEPKc+0x580>
  2cc716:	e5c3      	b.n	2cc2a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x108>
  2cc718:	4b66      	ldr	r3, [pc, #408]	(2cc8b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>)
  2cc71a:	ae15      	add	r6, sp, #84
  2cc71c:	1c38      	adds	r0, r7, #0
  2cc71e:	58e3      	ldr	r3, [r4, r3]
  2cc720:	1c31      	adds	r1, r6, #0
  2cc722:	3308      	adds	r3, #8
  2cc724:	9315      	str	r3, [sp, #84]
  2cc726:	f7fe f819 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc72a:	1e05      	subs	r5, r0, #0
  2cc72c:	d100      	bne.n	2cc730 <_ZN8SaveGame12LoadAndApplyEPKc+0x598>
  2cc72e:	e62d      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc730:	4973      	ldr	r1, [pc, #460]	(2cc900 <_ZN8SaveGame12LoadAndApplyEPKc+0x768>)
  2cc732:	5862      	ldr	r2, [r4, r1]
  2cc734:	9105      	str	r1, [sp, #20]
  2cc736:	4693      	mov	fp, r2
  2cc738:	4658      	mov	r0, fp
  2cc73a:	6841      	ldr	r1, [r0, #4]
  2cc73c:	6883      	ldr	r3, [r0, #8]
  2cc73e:	6800      	ldr	r0, [r0, #0]
  2cc740:	68d2      	ldr	r2, [r2, #12]
  2cc742:	910b      	str	r1, [sp, #44]
  2cc744:	4684      	mov	ip, r0
  2cc746:	1a18      	subs	r0, r3, r0
  2cc748:	1a51      	subs	r1, r2, r1
  2cc74a:	00c0      	lsls	r0, r0, #3
  2cc74c:	1808      	adds	r0, r1, r0
  2cc74e:	9007      	str	r0, [sp, #28]
  2cc750:	2809      	cmp	r0, #9
  2cc752:	d920      	bls.n	2cc796 <_ZN8SaveGame12LoadAndApplyEPKc+0x5fe>
  2cc754:	4669      	mov	r1, sp
  2cc756:	4668      	mov	r0, sp
  2cc758:	31b0      	adds	r1, #176
  2cc75a:	30a8      	adds	r0, #168
  2cc75c:	9103      	str	r1, [sp, #12]
  2cc75e:	604a      	str	r2, [r1, #4]
  2cc760:	9007      	str	r0, [sp, #28]
  2cc762:	6042      	str	r2, [r0, #4]
  2cc764:	9a0b      	ldr	r2, [sp, #44]
  2cc766:	932c      	str	r3, [sp, #176]
  2cc768:	932a      	str	r3, [sp, #168]
  2cc76a:	4663      	mov	r3, ip
  2cc76c:	3910      	subs	r1, #16
  2cc76e:	9328      	str	r3, [sp, #160]
  2cc770:	ab33      	add	r3, sp, #204
  2cc772:	9108      	str	r1, [sp, #32]
  2cc774:	604a      	str	r2, [r1, #4]
  2cc776:	9300      	str	r3, [sp, #0]
  2cc778:	2300      	movs	r3, #0
  2cc77a:	3018      	adds	r0, #24
  2cc77c:	9301      	str	r3, [sp, #4]
  2cc77e:	9903      	ldr	r1, [sp, #12]
  2cc780:	9a07      	ldr	r2, [sp, #28]
  2cc782:	9b08      	ldr	r3, [sp, #32]
  2cc784:	900b      	str	r0, [sp, #44]
  2cc786:	f7fe fe3b 	bl	2cb400 <_ZN9stlp_priv6__copyINS_9_Bit_iterINS_14_Bit_referenceEPS2_EES4_iEET0_T_S6_S5_RKSt26random_access_iterator_tagPT1_>
  2cc78a:	9b30      	ldr	r3, [sp, #192]
  2cc78c:	9a0b      	ldr	r2, [sp, #44]
  2cc78e:	4659      	mov	r1, fp
  2cc790:	608b      	str	r3, [r1, #8]
  2cc792:	6853      	ldr	r3, [r2, #4]
  2cc794:	60cb      	str	r3, [r1, #12]
  2cc796:	9b05      	ldr	r3, [sp, #20]
  2cc798:	68f1      	ldr	r1, [r6, #12]
  2cc79a:	58e0      	ldr	r0, [r4, r3]
  2cc79c:	2301      	movs	r3, #1
  2cc79e:	4019      	ands	r1, r3
  2cc7a0:	f7ff fcce 	bl	2cc140 <_ZNSt6vectorIb13GameAllocatorIbEE9push_backEb>
  2cc7a4:	e5f2      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc7a6:	4b49      	ldr	r3, [pc, #292]	(2cc8cc <_ZN8SaveGame12LoadAndApplyEPKc+0x734>)
  2cc7a8:	ae15      	add	r6, sp, #84
  2cc7aa:	1c38      	adds	r0, r7, #0
  2cc7ac:	58e3      	ldr	r3, [r4, r3]
  2cc7ae:	1c31      	adds	r1, r6, #0
  2cc7b0:	3308      	adds	r3, #8
  2cc7b2:	9315      	str	r3, [sp, #84]
  2cc7b4:	f7fd ffd2 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc7b8:	1e05      	subs	r5, r0, #0
  2cc7ba:	d100      	bne.n	2cc7be <_ZN8SaveGame12LoadAndApplyEPKc+0x626>
  2cc7bc:	e5e6      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc7be:	f7ce faf9 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc7c2:	2800      	cmp	r0, #0
  2cc7c4:	d100      	bne.n	2cc7c8 <_ZN8SaveGame12LoadAndApplyEPKc+0x630>
  2cc7c6:	e5e1      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc7c8:	4b4e      	ldr	r3, [pc, #312]	(2cc904 <_ZN8SaveGame12LoadAndApplyEPKc+0x76c>)
  2cc7ca:	2200      	movs	r2, #0
  2cc7cc:	6931      	ldr	r1, [r6, #16]
  2cc7ce:	58e3      	ldr	r3, [r4, r3]
  2cc7d0:	6818      	ldr	r0, [r3, #0]
  2cc7d2:	23b0      	movs	r3, #176
  2cc7d4:	00db      	lsls	r3, r3, #3
  2cc7d6:	50c2      	str	r2, [r0, r3]
  2cc7d8:	f05b fd58 	bl	32828c <_ZN6Player8addArmorEi>
  2cc7dc:	e5d6      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc7de:	4b35      	ldr	r3, [pc, #212]	(2cc8b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>)
  2cc7e0:	ae15      	add	r6, sp, #84
  2cc7e2:	1c38      	adds	r0, r7, #0
  2cc7e4:	58e3      	ldr	r3, [r4, r3]
  2cc7e6:	1c31      	adds	r1, r6, #0
  2cc7e8:	3308      	adds	r3, #8
  2cc7ea:	9315      	str	r3, [sp, #84]
  2cc7ec:	f7fd ffb6 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc7f0:	1e05      	subs	r5, r0, #0
  2cc7f2:	d100      	bne.n	2cc7f6 <_ZN8SaveGame12LoadAndApplyEPKc+0x65e>
  2cc7f4:	e5ca      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc7f6:	f7ce fadd 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc7fa:	2800      	cmp	r0, #0
  2cc7fc:	d100      	bne.n	2cc800 <_ZN8SaveGame12LoadAndApplyEPKc+0x668>
  2cc7fe:	e5c5      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc800:	4b41      	ldr	r3, [pc, #260]	(2cc908 <_ZN8SaveGame12LoadAndApplyEPKc+0x770>)
  2cc802:	e65f      	b.n	2cc4c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x32c>
  2cc804:	4b2b      	ldr	r3, [pc, #172]	(2cc8b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>)
  2cc806:	ae15      	add	r6, sp, #84
  2cc808:	1c38      	adds	r0, r7, #0
  2cc80a:	58e3      	ldr	r3, [r4, r3]
  2cc80c:	1c31      	adds	r1, r6, #0
  2cc80e:	3308      	adds	r3, #8
  2cc810:	9315      	str	r3, [sp, #84]
  2cc812:	f7fd ffa3 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc816:	1e05      	subs	r5, r0, #0
  2cc818:	d100      	bne.n	2cc81c <_ZN8SaveGame12LoadAndApplyEPKc+0x684>
  2cc81a:	e5dc      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc81c:	f7ce faca 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc820:	2800      	cmp	r0, #0
  2cc822:	d100      	bne.n	2cc826 <_ZN8SaveGame12LoadAndApplyEPKc+0x68e>
  2cc824:	e5d7      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc826:	4b39      	ldr	r3, [pc, #228]	(2cc90c <_ZN8SaveGame12LoadAndApplyEPKc+0x774>)
  2cc828:	58e2      	ldr	r2, [r4, r3]
  2cc82a:	68f3      	ldr	r3, [r6, #12]
  2cc82c:	17d9      	asrs	r1, r3, #31
  2cc82e:	1acb      	subs	r3, r1, r3
  2cc830:	0fdb      	lsrs	r3, r3, #31
  2cc832:	7013      	strb	r3, [r2, #0]
  2cc834:	e5cf      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc836:	4b1f      	ldr	r3, [pc, #124]	(2cc8b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>)
  2cc838:	ae15      	add	r6, sp, #84
  2cc83a:	1c38      	adds	r0, r7, #0
  2cc83c:	58e3      	ldr	r3, [r4, r3]
  2cc83e:	1c31      	adds	r1, r6, #0
  2cc840:	3308      	adds	r3, #8
  2cc842:	9315      	str	r3, [sp, #84]
  2cc844:	f7fd ff8a 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc848:	1e05      	subs	r5, r0, #0
  2cc84a:	d100      	bne.n	2cc84e <_ZN8SaveGame12LoadAndApplyEPKc+0x6b6>
  2cc84c:	e59e      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc84e:	f7ce fab1 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc852:	2800      	cmp	r0, #0
  2cc854:	d100      	bne.n	2cc858 <_ZN8SaveGame12LoadAndApplyEPKc+0x6c0>
  2cc856:	e599      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc858:	4b2a      	ldr	r3, [pc, #168]	(2cc904 <_ZN8SaveGame12LoadAndApplyEPKc+0x76c>)
  2cc85a:	68f1      	ldr	r1, [r6, #12]
  2cc85c:	2200      	movs	r2, #0
  2cc85e:	58e3      	ldr	r3, [r4, r3]
  2cc860:	6818      	ldr	r0, [r3, #0]
  2cc862:	f05c f8ad 	bl	3289c0 <_ZN6Player13switchContextENS_8eContextEb>
  2cc866:	e591      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc868:	4b18      	ldr	r3, [pc, #96]	(2cc8cc <_ZN8SaveGame12LoadAndApplyEPKc+0x734>)
  2cc86a:	ae15      	add	r6, sp, #84
  2cc86c:	1c31      	adds	r1, r6, #0
  2cc86e:	58e3      	ldr	r3, [r4, r3]
  2cc870:	1c38      	adds	r0, r7, #0
  2cc872:	3308      	adds	r3, #8
  2cc874:	9315      	str	r3, [sp, #84]
  2cc876:	f7fd ff71 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc87a:	1c05      	adds	r5, r0, #0
  2cc87c:	f001 fa6c 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2cc880:	6843      	ldr	r3, [r0, #4]
  2cc882:	2b00      	cmp	r3, #0
  2cc884:	d100      	bne.n	2cc888 <_ZN8SaveGame12LoadAndApplyEPKc+0x6f0>
  2cc886:	e193      	b.n	2ccbb0 <_ZN8SaveGame12LoadAndApplyEPKc+0xa18>
  2cc888:	f001 fa66 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2cc88c:	6840      	ldr	r0, [r0, #4]
  2cc88e:	f018 fa73 	bl	2e4d78 <_ZN7Mission15getMissionMasksEv>
  2cc892:	68f3      	ldr	r3, [r6, #12]
  2cc894:	2b07      	cmp	r3, #7
  2cc896:	dd00      	ble.n	2cc89a <_ZN8SaveGame12LoadAndApplyEPKc+0x702>
  2cc898:	e59d      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc89a:	6932      	ldr	r2, [r6, #16]
  2cc89c:	009b      	lsls	r3, r3, #2
  2cc89e:	501a      	str	r2, [r3, r0]
  2cc8a0:	e599      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc8a2:	46c0      	nop			(mov r8, r8)
  2cc8a4:	54574550 	.word	0x54574550
  2cc8a8:	5745504e 	.word	0x5745504e
  2cc8ac:	574c494d 	.word	0x574c494d
  2cc8b0:	55534850 	.word	0x55534850
  2cc8b4:	00000818 	.word	0x00000818
  2cc8b8:	0000294c 	.word	0x0000294c
  2cc8bc:	454e4458 	.word	0x454e4458
  2cc8c0:	4d4d534b 	.word	0x4d4d534b
  2cc8c4:	50434f4e 	.word	0x50434f4e
  2cc8c8:	4d494e54 	.word	0x4d494e54
  2cc8cc:	00003654 	.word	0x00003654
  2cc8d0:	00002288 	.word	0x00002288
  2cc8d4:	00001800 	.word	0x00001800
  2cc8d8:	54534e49 	.word	0x54534e49
  2cc8dc:	5457414e 	.word	0x5457414e
  2cc8e0:	54534156 	.word	0x54534156
  2cc8e4:	000019b0 	.word	0x000019b0
  2cc8e8:	524e5343 	.word	0x524e5343
  2cc8ec:	52555343 	.word	0x52555343
  2cc8f0:	41434849 	.word	0x41434849
  2cc8f4:	43444945 	.word	0x43444945
  2cc8f8:	4346414c 	.word	0x4346414c
  2cc8fc:	43434f4c 	.word	0x43434f4c
  2cc900:	0000315c 	.word	0x0000315c
  2cc904:	00002844 	.word	0x00002844
  2cc908:	00001fc0 	.word	0x00001fc0
  2cc90c:	00001824 	.word	0x00001824
  2cc910:	4bae      	ldr	r3, [pc, #696]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cc912:	ae15      	add	r6, sp, #84
  2cc914:	1c38      	adds	r0, r7, #0
  2cc916:	58e3      	ldr	r3, [r4, r3]
  2cc918:	1c31      	adds	r1, r6, #0
  2cc91a:	3308      	adds	r3, #8
  2cc91c:	9315      	str	r3, [sp, #84]
  2cc91e:	f7fd ff1d 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc922:	1e05      	subs	r5, r0, #0
  2cc924:	d100      	bne.n	2cc928 <_ZN8SaveGame12LoadAndApplyEPKc+0x790>
  2cc926:	e556      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc928:	f7ce fa44 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc92c:	2800      	cmp	r0, #0
  2cc92e:	d100      	bne.n	2cc932 <_ZN8SaveGame12LoadAndApplyEPKc+0x79a>
  2cc930:	e551      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc932:	4ba7      	ldr	r3, [pc, #668]	(2ccbd0 <_ZN8SaveGame12LoadAndApplyEPKc+0xa38>)
  2cc934:	e778      	b.n	2cc828 <_ZN8SaveGame12LoadAndApplyEPKc+0x690>
  2cc936:	4ba5      	ldr	r3, [pc, #660]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cc938:	ae15      	add	r6, sp, #84
  2cc93a:	1c38      	adds	r0, r7, #0
  2cc93c:	58e3      	ldr	r3, [r4, r3]
  2cc93e:	1c31      	adds	r1, r6, #0
  2cc940:	3308      	adds	r3, #8
  2cc942:	9315      	str	r3, [sp, #84]
  2cc944:	f7fd ff0a 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc948:	1e05      	subs	r5, r0, #0
  2cc94a:	d100      	bne.n	2cc94e <_ZN8SaveGame12LoadAndApplyEPKc+0x7b6>
  2cc94c:	e543      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc94e:	f7ce fa31 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc952:	e540      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc954:	4b9d      	ldr	r3, [pc, #628]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cc956:	ae15      	add	r6, sp, #84
  2cc958:	1c38      	adds	r0, r7, #0
  2cc95a:	58e3      	ldr	r3, [r4, r3]
  2cc95c:	1c31      	adds	r1, r6, #0
  2cc95e:	3308      	adds	r3, #8
  2cc960:	9315      	str	r3, [sp, #84]
  2cc962:	f7fd fefb 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc966:	1e05      	subs	r5, r0, #0
  2cc968:	d100      	bne.n	2cc96c <_ZN8SaveGame12LoadAndApplyEPKc+0x7d4>
  2cc96a:	e4a7      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc96c:	f7ce fa22 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc970:	2800      	cmp	r0, #0
  2cc972:	d100      	bne.n	2cc976 <_ZN8SaveGame12LoadAndApplyEPKc+0x7de>
  2cc974:	e4a2      	b.n	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cc976:	4b97      	ldr	r3, [pc, #604]	(2ccbd4 <_ZN8SaveGame12LoadAndApplyEPKc+0xa3c>)
  2cc978:	e597      	b.n	2cc4aa <_ZN8SaveGame12LoadAndApplyEPKc+0x312>
  2cc97a:	4b94      	ldr	r3, [pc, #592]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cc97c:	ae15      	add	r6, sp, #84
  2cc97e:	1c38      	adds	r0, r7, #0
  2cc980:	58e3      	ldr	r3, [r4, r3]
  2cc982:	1c31      	adds	r1, r6, #0
  2cc984:	3308      	adds	r3, #8
  2cc986:	9315      	str	r3, [sp, #84]
  2cc988:	f7fd fee8 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc98c:	1e05      	subs	r5, r0, #0
  2cc98e:	d100      	bne.n	2cc992 <_ZN8SaveGame12LoadAndApplyEPKc+0x7fa>
  2cc990:	e521      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc992:	f7ce fa0f 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc996:	2800      	cmp	r0, #0
  2cc998:	d100      	bne.n	2cc99c <_ZN8SaveGame12LoadAndApplyEPKc+0x804>
  2cc99a:	e51c      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cc99c:	4b8e      	ldr	r3, [pc, #568]	(2ccbd8 <_ZN8SaveGame12LoadAndApplyEPKc+0xa40>)
  2cc99e:	e743      	b.n	2cc828 <_ZN8SaveGame12LoadAndApplyEPKc+0x690>
  2cc9a0:	4b8a      	ldr	r3, [pc, #552]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cc9a2:	a915      	add	r1, sp, #84
  2cc9a4:	1c38      	adds	r0, r7, #0
  2cc9a6:	58e3      	ldr	r3, [r4, r3]
  2cc9a8:	3308      	adds	r3, #8
  2cc9aa:	9315      	str	r3, [sp, #84]
  2cc9ac:	f7fd fed6 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc9b0:	4651      	mov	r1, sl
  2cc9b2:	5863      	ldr	r3, [r4, r1]
  2cc9b4:	1c05      	adds	r5, r0, #0
  2cc9b6:	3308      	adds	r3, #8
  2cc9b8:	9315      	str	r3, [sp, #84]
  2cc9ba:	e483      	b.n	2cc2c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x12c>
  2cc9bc:	4b83      	ldr	r3, [pc, #524]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cc9be:	ae15      	add	r6, sp, #84
  2cc9c0:	1c38      	adds	r0, r7, #0
  2cc9c2:	58e3      	ldr	r3, [r4, r3]
  2cc9c4:	1c31      	adds	r1, r6, #0
  2cc9c6:	3308      	adds	r3, #8
  2cc9c8:	9315      	str	r3, [sp, #84]
  2cc9ca:	f7fd fec7 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc9ce:	1e05      	subs	r5, r0, #0
  2cc9d0:	d100      	bne.n	2cc9d4 <_ZN8SaveGame12LoadAndApplyEPKc+0x83c>
  2cc9d2:	e4db      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc9d4:	f7ce f9ee 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cc9d8:	2800      	cmp	r0, #0
  2cc9da:	d100      	bne.n	2cc9de <_ZN8SaveGame12LoadAndApplyEPKc+0x846>
  2cc9dc:	e4d6      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc9de:	4b7f      	ldr	r3, [pc, #508]	(2ccbdc <_ZN8SaveGame12LoadAndApplyEPKc+0xa44>)
  2cc9e0:	68f1      	ldr	r1, [r6, #12]
  2cc9e2:	58e3      	ldr	r3, [r4, r3]
  2cc9e4:	6818      	ldr	r0, [r3, #0]
  2cc9e6:	f05a fe4b 	bl	327680 <_ZN6Player7setCashEi>
  2cc9ea:	e4cf      	b.n	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2cc9ec:	4b77      	ldr	r3, [pc, #476]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cc9ee:	ae15      	add	r6, sp, #84
  2cc9f0:	1c38      	adds	r0, r7, #0
  2cc9f2:	58e3      	ldr	r3, [r4, r3]
  2cc9f4:	1c31      	adds	r1, r6, #0
  2cc9f6:	3308      	adds	r3, #8
  2cc9f8:	9315      	str	r3, [sp, #84]
  2cc9fa:	f7fd feaf 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cc9fe:	1e05      	subs	r5, r0, #0
  2cca00:	d100      	bne.n	2cca04 <_ZN8SaveGame12LoadAndApplyEPKc+0x86c>
  2cca02:	e4e8      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cca04:	4976      	ldr	r1, [pc, #472]	(2ccbe0 <_ZN8SaveGame12LoadAndApplyEPKc+0xa48>)
  2cca06:	468b      	mov	fp, r1
  2cca08:	5861      	ldr	r1, [r4, r1]
  2cca0a:	6848      	ldr	r0, [r1, #4]
  2cca0c:	68ca      	ldr	r2, [r1, #12]
  2cca0e:	688b      	ldr	r3, [r1, #8]
  2cca10:	6809      	ldr	r1, [r1, #0]
  2cca12:	9008      	str	r0, [sp, #32]
  2cca14:	468c      	mov	ip, r1
  2cca16:	1a11      	subs	r1, r2, r0
  2cca18:	9105      	str	r1, [sp, #20]
  2cca1a:	4661      	mov	r1, ip
  2cca1c:	1a58      	subs	r0, r3, r1
  2cca1e:	9905      	ldr	r1, [sp, #20]
  2cca20:	00c0      	lsls	r0, r0, #3
  2cca22:	1808      	adds	r0, r1, r0
  2cca24:	9005      	str	r0, [sp, #20]
  2cca26:	2809      	cmp	r0, #9
  2cca28:	d923      	bls.n	2cca72 <_ZN8SaveGame12LoadAndApplyEPKc+0x8da>
  2cca2a:	4668      	mov	r0, sp
  2cca2c:	4669      	mov	r1, sp
  2cca2e:	3098      	adds	r0, #152
  2cca30:	3190      	adds	r1, #144
  2cca32:	900b      	str	r0, [sp, #44]
  2cca34:	6042      	str	r2, [r0, #4]
  2cca36:	9105      	str	r1, [sp, #20]
  2cca38:	604a      	str	r2, [r1, #4]
  2cca3a:	9326      	str	r3, [sp, #152]
  2cca3c:	9324      	str	r3, [sp, #144]
  2cca3e:	9b08      	ldr	r3, [sp, #32]
  2cca40:	466a      	mov	r2, sp
  2cca42:	3288      	adds	r2, #136
  2cca44:	9207      	str	r2, [sp, #28]
  2cca46:	6053      	str	r3, [r2, #4]
  2cca48:	ab32      	add	r3, sp, #200
  2cca4a:	4660      	mov	r0, ip
  2cca4c:	3128      	adds	r1, #40
  2cca4e:	9300      	str	r3, [sp, #0]
  2cca50:	2300      	movs	r3, #0
  2cca52:	9022      	str	r0, [sp, #136]
  2cca54:	9108      	str	r1, [sp, #32]
  2cca56:	1c08      	adds	r0, r1, #0
  2cca58:	9301      	str	r3, [sp, #4]
  2cca5a:	9a05      	ldr	r2, [sp, #20]
  2cca5c:	9b07      	ldr	r3, [sp, #28]
  2cca5e:	990b      	ldr	r1, [sp, #44]
  2cca60:	f7fe fcce 	bl	2cb400 <_ZN9stlp_priv6__copyINS_9_Bit_iterINS_14_Bit_referenceEPS2_EES4_iEET0_T_S6_S5_RKSt26random_access_iterator_tagPT1_>
  2cca64:	465a      	mov	r2, fp
  2cca66:	58a3      	ldr	r3, [r4, r2]
  2cca68:	9808      	ldr	r0, [sp, #32]
  2cca6a:	9a2e      	ldr	r2, [sp, #184]
  2cca6c:	609a      	str	r2, [r3, #8]
  2cca6e:	6842      	ldr	r2, [r0, #4]
  2cca70:	60da      	str	r2, [r3, #12]
  2cca72:	4659      	mov	r1, fp
  2cca74:	5860      	ldr	r0, [r4, r1]
  2cca76:	68f1      	ldr	r1, [r6, #12]
  2cca78:	2301      	movs	r3, #1
  2cca7a:	4019      	ands	r1, r3
  2cca7c:	f7ff fb60 	bl	2cc140 <_ZNSt6vectorIb13GameAllocatorIbEE9push_backEb>
  2cca80:	e4a9      	b.n	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2cca82:	4b52      	ldr	r3, [pc, #328]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2cca84:	ae15      	add	r6, sp, #84
  2cca86:	1c38      	adds	r0, r7, #0
  2cca88:	58e3      	ldr	r3, [r4, r3]
  2cca8a:	1c31      	adds	r1, r6, #0
  2cca8c:	3308      	adds	r3, #8
  2cca8e:	9315      	str	r3, [sp, #84]
  2cca90:	f7fd fe64 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cca94:	1e05      	subs	r5, r0, #0
  2cca96:	d101      	bne.n	2cca9c <_ZN8SaveGame12LoadAndApplyEPKc+0x904>
  2cca98:	f7ff fc10 	bl	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2cca9c:	f7ce f98a 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2ccaa0:	f7ff fc0c 	bl	2cc2bc <_ZN8SaveGame12LoadAndApplyEPKc+0x124>
  2ccaa4:	4b4f      	ldr	r3, [pc, #316]	(2ccbe4 <_ZN8SaveGame12LoadAndApplyEPKc+0xa4c>)
  2ccaa6:	a90d      	add	r1, sp, #52
  2ccaa8:	1c38      	adds	r0, r7, #0
  2ccaaa:	58e3      	ldr	r3, [r4, r3]
  2ccaac:	468b      	mov	fp, r1
  2ccaae:	3308      	adds	r3, #8
  2ccab0:	930d      	str	r3, [sp, #52]
  2ccab2:	f7fd fe53 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2ccab6:	1e05      	subs	r5, r0, #0
  2ccab8:	d101      	bne.n	2ccabe <_ZN8SaveGame12LoadAndApplyEPKc+0x926>
  2ccaba:	f7ff fc2d 	bl	2cc318 <_ZN8SaveGame12LoadAndApplyEPKc+0x180>
  2ccabe:	f7ce f979 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2ccac2:	2800      	cmp	r0, #0
  2ccac4:	d101      	bne.n	2ccaca <_ZN8SaveGame12LoadAndApplyEPKc+0x932>
  2ccac6:	f7ff fc27 	bl	2cc318 <_ZN8SaveGame12LoadAndApplyEPKc+0x180>
  2ccaca:	4b44      	ldr	r3, [pc, #272]	(2ccbdc <_ZN8SaveGame12LoadAndApplyEPKc+0xa44>)
  2ccacc:	465a      	mov	r2, fp
  2ccace:	68d2      	ldr	r2, [r2, #12]
  2ccad0:	58e6      	ldr	r6, [r4, r3]
  2ccad2:	2190      	movs	r1, #144
  2ccad4:	9205      	str	r2, [sp, #20]
  2ccad6:	6830      	ldr	r0, [r6, #0]
  2ccad8:	6803      	ldr	r3, [r0, #0]
  2ccada:	585b      	ldr	r3, [r3, r1]
  2ccadc:	4798      	blx	r3
  2ccade:	9905      	ldr	r1, [sp, #20]
  2ccae0:	1c02      	adds	r2, r0, #0
  2ccae2:	9809      	ldr	r0, [sp, #36]
  2ccae4:	f7fa ff3c 	bl	2c7960 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  2ccae8:	465a      	mov	r2, fp
  2ccaea:	6991      	ldr	r1, [r2, #24]
  2ccaec:	9005      	str	r0, [sp, #20]
  2ccaee:	f7f8 fd37 	bl	2c5560 <_ZN6Weapon7setClipEi>
  2ccaf2:	465b      	mov	r3, fp
  2ccaf4:	6959      	ldr	r1, [r3, #20]
  2ccaf6:	9805      	ldr	r0, [sp, #20]
  2ccaf8:	f7f8 fd30 	bl	2c555c <_ZN6Weapon11setClipSizeEi>
  2ccafc:	4658      	mov	r0, fp
  2ccafe:	231c      	movs	r3, #28
  2ccb00:	56c3      	ldrsb	r3, [r0, r3]
  2ccb02:	2b00      	cmp	r3, #0
  2ccb04:	d001      	beq.n	2ccb0a <_ZN8SaveGame12LoadAndApplyEPKc+0x972>
  2ccb06:	f7ff fc07 	bl	2cc318 <_ZN8SaveGame12LoadAndApplyEPKc+0x180>
  2ccb0a:	68c1      	ldr	r1, [r0, #12]
  2ccb0c:	6830      	ldr	r0, [r6, #0]
  2ccb0e:	2290      	movs	r2, #144
  2ccb10:	9105      	str	r1, [sp, #20]
  2ccb12:	6803      	ldr	r3, [r0, #0]
  2ccb14:	589b      	ldr	r3, [r3, r2]
  2ccb16:	4798      	blx	r3
  2ccb18:	9905      	ldr	r1, [sp, #20]
  2ccb1a:	1c02      	adds	r2, r0, #0
  2ccb1c:	2300      	movs	r3, #0
  2ccb1e:	9809      	ldr	r0, [sp, #36]
  2ccb20:	f7fb fa12 	bl	2c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>
  2ccb24:	f7ff fbf8 	bl	2cc318 <_ZN8SaveGame12LoadAndApplyEPKc+0x180>
  2ccb28:	4b28      	ldr	r3, [pc, #160]	(2ccbcc <_ZN8SaveGame12LoadAndApplyEPKc+0xa34>)
  2ccb2a:	ae15      	add	r6, sp, #84
  2ccb2c:	1c38      	adds	r0, r7, #0
  2ccb2e:	58e3      	ldr	r3, [r4, r3]
  2ccb30:	1c31      	adds	r1, r6, #0
  2ccb32:	3308      	adds	r3, #8
  2ccb34:	9315      	str	r3, [sp, #84]
  2ccb36:	f7fd fe11 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2ccb3a:	1e05      	subs	r5, r0, #0
  2ccb3c:	d101      	bne.n	2ccb42 <_ZN8SaveGame12LoadAndApplyEPKc+0x9aa>
  2ccb3e:	f7ff fc25 	bl	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2ccb42:	f7ce f937 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2ccb46:	2800      	cmp	r0, #0
  2ccb48:	d101      	bne.n	2ccb4e <_ZN8SaveGame12LoadAndApplyEPKc+0x9b6>
  2ccb4a:	f7ff fc1f 	bl	2cc38c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f4>
  2ccb4e:	4b26      	ldr	r3, [pc, #152]	(2ccbe8 <_ZN8SaveGame12LoadAndApplyEPKc+0xa50>)
  2ccb50:	e4b8      	b.n	2cc4c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x32c>
  2ccb52:	9807      	ldr	r0, [sp, #28]
  2ccb54:	4925      	ldr	r1, [pc, #148]	(2ccbec <_ZN8SaveGame12LoadAndApplyEPKc+0xa54>)
  2ccb56:	f7b2 e844 	blx	27ebe0 <_stack+0x1febe0>
  2ccb5a:	2800      	cmp	r0, #0
  2ccb5c:	d000      	beq.n	2ccb60 <_ZN8SaveGame12LoadAndApplyEPKc+0x9c8>
  2ccb5e:	e483      	b.n	2cc468 <_ZN8SaveGame12LoadAndApplyEPKc+0x2d0>
  2ccb60:	4922      	ldr	r1, [pc, #136]	(2ccbec <_ZN8SaveGame12LoadAndApplyEPKc+0xa54>)
  2ccb62:	9107      	str	r1, [sp, #28]
  2ccb64:	e480      	b.n	2cc468 <_ZN8SaveGame12LoadAndApplyEPKc+0x2d0>
  2ccb66:	9808      	ldr	r0, [sp, #32]
  2ccb68:	4920      	ldr	r1, [pc, #128]	(2ccbec <_ZN8SaveGame12LoadAndApplyEPKc+0xa54>)
  2ccb6a:	f7b2 e83a 	blx	27ebe0 <_stack+0x1febe0>
  2ccb6e:	2800      	cmp	r0, #0
  2ccb70:	d000      	beq.n	2ccb74 <_ZN8SaveGame12LoadAndApplyEPKc+0x9dc>
  2ccb72:	e46d      	b.n	2cc450 <_ZN8SaveGame12LoadAndApplyEPKc+0x2b8>
  2ccb74:	4a1d      	ldr	r2, [pc, #116]	(2ccbec <_ZN8SaveGame12LoadAndApplyEPKc+0xa54>)
  2ccb76:	9208      	str	r2, [sp, #32]
  2ccb78:	e46a      	b.n	2cc450 <_ZN8SaveGame12LoadAndApplyEPKc+0x2b8>
  2ccb7a:	9805      	ldr	r0, [sp, #20]
  2ccb7c:	491b      	ldr	r1, [pc, #108]	(2ccbec <_ZN8SaveGame12LoadAndApplyEPKc+0xa54>)
  2ccb7e:	f7b2 e830 	blx	27ebe0 <_stack+0x1febe0>
  2ccb82:	2800      	cmp	r0, #0
  2ccb84:	d000      	beq.n	2ccb88 <_ZN8SaveGame12LoadAndApplyEPKc+0x9f0>
  2ccb86:	e47a      	b.n	2cc47e <_ZN8SaveGame12LoadAndApplyEPKc+0x2e6>
  2ccb88:	4818      	ldr	r0, [pc, #96]	(2ccbec <_ZN8SaveGame12LoadAndApplyEPKc+0xa54>)
  2ccb8a:	9005      	str	r0, [sp, #20]
  2ccb8c:	e477      	b.n	2cc47e <_ZN8SaveGame12LoadAndApplyEPKc+0x2e6>
  2ccb8e:	4a18      	ldr	r2, [pc, #96]	(2ccbf0 <_ZN8SaveGame12LoadAndApplyEPKc+0xa58>)
  2ccb90:	00d9      	lsls	r1, r3, #3
  2ccb92:	1acb      	subs	r3, r1, r3
  2ccb94:	58a2      	ldr	r2, [r4, r2]
  2ccb96:	009b      	lsls	r3, r3, #2
  2ccb98:	4641      	mov	r1, r8
  2ccb9a:	6812      	ldr	r2, [r2, #0]
  2ccb9c:	18d2      	adds	r2, r2, r3
  2ccb9e:	6933      	ldr	r3, [r6, #16]
  2ccba0:	60d3      	str	r3, [r2, #12]
  2ccba2:	5863      	ldr	r3, [r4, r1]
  2ccba4:	68f1      	ldr	r1, [r6, #12]
  2ccba6:	6818      	ldr	r0, [r3, #0]
  2ccba8:	f000 fafa 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2ccbac:	f7ff fc13 	bl	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2ccbb0:	f001 fb74 	bl	2ce29c <_ZN12StoryManager5setupEv>
  2ccbb4:	e668      	b.n	2cc888 <_ZN8SaveGame12LoadAndApplyEPKc+0x6f0>
  2ccbb6:	aa19      	add	r2, sp, #100
  2ccbb8:	f7ff f9d4 	bl	2cbf64 <_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.1>
  2ccbbc:	f7ff fc0b 	bl	2cc3d6 <_ZN8SaveGame12LoadAndApplyEPKc+0x23e>
  2ccbc0:	aa18      	add	r2, sp, #96
  2ccbc2:	f7ff f9cf 	bl	2cbf64 <_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.1>
  2ccbc6:	e52d      	b.n	2cc624 <_ZN8SaveGame12LoadAndApplyEPKc+0x48c>
  2ccbc8:	f7b1 ee42 	blx	27e850 <_stack+0x1fe850>
  2ccbcc:	00000818 	.word	0x00000818
  2ccbd0:	00003064 	.word	0x00003064
  2ccbd4:	000006ec 	.word	0x000006ec
  2ccbd8:	00002d08 	.word	0x00002d08
  2ccbdc:	00002844 	.word	0x00002844
  2ccbe0:	00002b18 	.word	0x00002b18
  2ccbe4:	00000548 	.word	0x00000548
  2ccbe8:	0000358c 	.word	0x0000358c
  2ccbec:	48435000 	.word	0x48435000
  2ccbf0:	00001b1c 	.word	0x00001b1c
