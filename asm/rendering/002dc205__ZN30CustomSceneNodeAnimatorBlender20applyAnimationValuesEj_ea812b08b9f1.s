/* _ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj
 * CustomSceneNodeAnimatorBlender::applyAnimationValues(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61165
 * Address: 0x002dc205  Size: 0x188
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorBlender
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61165
 * Status: analysis listing
 */

002dc204 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj>:
  2dc204:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dc206:	465f      	mov	r7, fp
  2dc208:	4656      	mov	r6, sl
  2dc20a:	464d      	mov	r5, r9
  2dc20c:	4644      	mov	r4, r8
  2dc20e:	b4f0      	push	{r4, r5, r6, r7}
  2dc210:	6f83      	ldr	r3, [r0, #120]
  2dc212:	b083      	sub	sp, #12
  2dc214:	1c04      	adds	r4, r0, #0
  2dc216:	468a      	mov	sl, r1
  2dc218:	2b00      	cmp	r3, #0
  2dc21a:	dc00      	bgt.n	2dc21e <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x1a>
  2dc21c:	e0a3      	b.n	2dc366 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x162>
  2dc21e:	6ae2      	ldr	r2, [r4, #44]
  2dc220:	6aa7      	ldr	r7, [r4, #40]
  2dc222:	4690      	mov	r8, r2
  2dc224:	1bd3      	subs	r3, r2, r7
  2dc226:	109b      	asrs	r3, r3, #2
  2dc228:	2b00      	cmp	r3, #0
  2dc22a:	d020      	beq.n	2dc26e <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x6a>
  2dc22c:	2600      	movs	r6, #0
  2dc22e:	2500      	movs	r5, #0
  2dc230:	e006      	b.n	2dc240 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x3c>
  2dc232:	4642      	mov	r2, r8
  2dc234:	1bd3      	subs	r3, r2, r7
  2dc236:	3501      	adds	r5, #1
  2dc238:	109b      	asrs	r3, r3, #2
  2dc23a:	1c2e      	adds	r6, r5, #0
  2dc23c:	42ab      	cmp	r3, r5
  2dc23e:	d916      	bls.n	2dc26e <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x6a>
  2dc240:	6b63      	ldr	r3, [r4, #52]
  2dc242:	00b6      	lsls	r6, r6, #2
  2dc244:	2100      	movs	r1, #0
  2dc246:	5998      	ldr	r0, [r3, r6]
  2dc248:	f7a2 e99a 	blx	27e580 <_stack+0x1fe580>
  2dc24c:	2800      	cmp	r0, #0
  2dc24e:	d1f0      	bne.n	2dc232 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x2e>
  2dc250:	59b8      	ldr	r0, [r7, r6]
  2dc252:	4651      	mov	r1, sl
  2dc254:	3501      	adds	r5, #1
  2dc256:	6803      	ldr	r3, [r0, #0]
  2dc258:	1c2e      	adds	r6, r5, #0
  2dc25a:	6cdb      	ldr	r3, [r3, #76]
  2dc25c:	4798      	blx	r3
  2dc25e:	6ae3      	ldr	r3, [r4, #44]
  2dc260:	6aa7      	ldr	r7, [r4, #40]
  2dc262:	4698      	mov	r8, r3
  2dc264:	4642      	mov	r2, r8
  2dc266:	1bd3      	subs	r3, r2, r7
  2dc268:	109b      	asrs	r3, r3, #2
  2dc26a:	42ab      	cmp	r3, r5
  2dc26c:	d8e8      	bhi.n	2dc240 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x3c>
  2dc26e:	1c20      	adds	r0, r4, #0
  2dc270:	f7ff fe5e 	bl	2dbf30 <_ZN6glitch7collada25CSceneNodeAnimatorBlender16normalizeWeightsEv>
  2dc274:	6b62      	ldr	r2, [r4, #52]
  2dc276:	6de1      	ldr	r1, [r4, #92]
  2dc278:	6813      	ldr	r3, [r2, #0]
  2dc27a:	4699      	mov	r9, r3
  2dc27c:	6853      	ldr	r3, [r2, #4]
  2dc27e:	469b      	mov	fp, r3
  2dc280:	6da3      	ldr	r3, [r4, #88]
  2dc282:	1ac9      	subs	r1, r1, r3
  2dc284:	1089      	asrs	r1, r1, #2
  2dc286:	2900      	cmp	r1, #0
  2dc288:	d051      	beq.n	2dc32e <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x12a>
  2dc28a:	2270      	movs	r2, #112
  2dc28c:	1912      	adds	r2, r2, r4
  2dc28e:	4690      	mov	r8, r2
  2dc290:	2280      	movs	r2, #128
  2dc292:	2600      	movs	r6, #0
  2dc294:	2500      	movs	r5, #0
  2dc296:	4692      	mov	sl, r2
  2dc298:	6fa2      	ldr	r2, [r4, #120]
  2dc29a:	2a00      	cmp	r2, #0
  2dc29c:	dd06      	ble.n	2dc2ac <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0xa8>
  2dc29e:	4640      	mov	r0, r8
  2dc2a0:	1c29      	adds	r1, r5, #0
  2dc2a2:	f7ff fe87 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dc2a6:	2800      	cmp	r0, #0
  2dc2a8:	d138      	bne.n	2dc31c <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x118>
  2dc2aa:	6da3      	ldr	r3, [r4, #88]
  2dc2ac:	00b6      	lsls	r6, r6, #2
  2dc2ae:	599a      	ldr	r2, [r3, r6]
  2dc2b0:	2a00      	cmp	r2, #0
  2dc2b2:	d034      	beq.n	2dc31e <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x11a>
  2dc2b4:	6aa3      	ldr	r3, [r4, #40]
  2dc2b6:	1c29      	adds	r1, r5, #0
  2dc2b8:	6818      	ldr	r0, [r3, #0]
  2dc2ba:	6803      	ldr	r3, [r0, #0]
  2dc2bc:	6d9b      	ldr	r3, [r3, #88]
  2dc2be:	4798      	blx	r3
  2dc2c0:	4652      	mov	r2, sl
  2dc2c2:	58a3      	ldr	r3, [r4, r2]
  2dc2c4:	1c07      	adds	r7, r0, #0
  2dc2c6:	6818      	ldr	r0, [r3, #0]
  2dc2c8:	6882      	ldr	r2, [r0, #8]
  2dc2ca:	2a00      	cmp	r2, #0
  2dc2cc:	dd06      	ble.n	2dc2dc <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0xd8>
  2dc2ce:	1c29      	adds	r1, r5, #0
  2dc2d0:	f7ff fe70 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dc2d4:	2800      	cmp	r0, #0
  2dc2d6:	d136      	bne.n	2dc346 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x142>
  2dc2d8:	4652      	mov	r2, sl
  2dc2da:	58a3      	ldr	r3, [r4, r2]
  2dc2dc:	6858      	ldr	r0, [r3, #4]
  2dc2de:	6883      	ldr	r3, [r0, #8]
  2dc2e0:	2b00      	cmp	r3, #0
  2dc2e2:	dd04      	ble.n	2dc2ee <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0xea>
  2dc2e4:	1c29      	adds	r1, r5, #0
  2dc2e6:	f7ff fe65 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dc2ea:	2800      	cmp	r0, #0
  2dc2ec:	d133      	bne.n	2dc356 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x152>
  2dc2ee:	6b63      	ldr	r3, [r4, #52]
  2dc2f0:	464a      	mov	r2, r9
  2dc2f2:	601a      	str	r2, [r3, #0]
  2dc2f4:	6b63      	ldr	r3, [r4, #52]
  2dc2f6:	465a      	mov	r2, fp
  2dc2f8:	605a      	str	r2, [r3, #4]
  2dc2fa:	6ce3      	ldr	r3, [r4, #76]
  2dc2fc:	6b62      	ldr	r2, [r4, #52]
  2dc2fe:	6838      	ldr	r0, [r7, #0]
  2dc300:	5999      	ldr	r1, [r3, r6]
  2dc302:	6ba3      	ldr	r3, [r4, #56]
  2dc304:	1a9b      	subs	r3, r3, r2
  2dc306:	6da2      	ldr	r2, [r4, #88]
  2dc308:	109b      	asrs	r3, r3, #2
  2dc30a:	5992      	ldr	r2, [r2, r6]
  2dc30c:	9200      	str	r2, [sp, #0]
  2dc30e:	6e62      	ldr	r2, [r4, #100]
  2dc310:	5996      	ldr	r6, [r2, r6]
  2dc312:	6b62      	ldr	r2, [r4, #52]
  2dc314:	9601      	str	r6, [sp, #4]
  2dc316:	6986      	ldr	r6, [r0, #24]
  2dc318:	1c38      	adds	r0, r7, #0
  2dc31a:	47b0      	blx	r6
  2dc31c:	6da3      	ldr	r3, [r4, #88]
  2dc31e:	6de2      	ldr	r2, [r4, #92]
  2dc320:	3501      	adds	r5, #1
  2dc322:	1c2e      	adds	r6, r5, #0
  2dc324:	1ad2      	subs	r2, r2, r3
  2dc326:	1092      	asrs	r2, r2, #2
  2dc328:	4295      	cmp	r5, r2
  2dc32a:	d3b5      	bcc.n	2dc298 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x94>
  2dc32c:	6b62      	ldr	r2, [r4, #52]
  2dc32e:	464b      	mov	r3, r9
  2dc330:	6013      	str	r3, [r2, #0]
  2dc332:	6b63      	ldr	r3, [r4, #52]
  2dc334:	465a      	mov	r2, fp
  2dc336:	605a      	str	r2, [r3, #4]
  2dc338:	b003      	add	sp, #12
  2dc33a:	bc3c      	pop	{r2, r3, r4, r5}
  2dc33c:	4690      	mov	r8, r2
  2dc33e:	4699      	mov	r9, r3
  2dc340:	46a2      	mov	sl, r4
  2dc342:	46ab      	mov	fp, r5
  2dc344:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dc346:	6b63      	ldr	r3, [r4, #52]
  2dc348:	2200      	movs	r2, #0
  2dc34a:	601a      	str	r2, [r3, #0]
  2dc34c:	6b63      	ldr	r3, [r4, #52]
  2dc34e:	22fe      	movs	r2, #254
  2dc350:	0592      	lsls	r2, r2, #22
  2dc352:	605a      	str	r2, [r3, #4]
  2dc354:	e7d1      	b.n	2dc2fa <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0xf6>
  2dc356:	6b63      	ldr	r3, [r4, #52]
  2dc358:	22fe      	movs	r2, #254
  2dc35a:	0592      	lsls	r2, r2, #22
  2dc35c:	601a      	str	r2, [r3, #0]
  2dc35e:	6b63      	ldr	r3, [r4, #52]
  2dc360:	2200      	movs	r2, #0
  2dc362:	605a      	str	r2, [r3, #4]
  2dc364:	e7c9      	b.n	2dc2fa <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0xf6>
  2dc366:	2380      	movs	r3, #128
  2dc368:	2284      	movs	r2, #132
  2dc36a:	58c3      	ldr	r3, [r0, r3]
  2dc36c:	5882      	ldr	r2, [r0, r2]
  2dc36e:	1ad2      	subs	r2, r2, r3
  2dc370:	1092      	asrs	r2, r2, #2
  2dc372:	2a00      	cmp	r2, #0
  2dc374:	d104      	bne.n	2dc380 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x17c>
  2dc376:	1c20      	adds	r0, r4, #0
  2dc378:	4651      	mov	r1, sl
  2dc37a:	f1bb fedb 	bl	498134 <_ZN6glitch7collada25CSceneNodeAnimatorBlender20applyAnimationValuesEj>
  2dc37e:	e7db      	b.n	2dc338 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x134>
  2dc380:	681b      	ldr	r3, [r3, #0]
  2dc382:	689b      	ldr	r3, [r3, #8]
  2dc384:	2b00      	cmp	r3, #0
  2dc386:	dd00      	ble.n	2dc38a <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x186>
  2dc388:	e749      	b.n	2dc21e <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x1a>
  2dc38a:	e7f4      	b.n	2dc376 <_ZN30CustomSceneNodeAnimatorBlender20applyAnimationValuesEj+0x172>
