/* _ZN3Map6setMapENS_8eMapTypeE
 * Map::setMap(Map::eMapType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52285
 * Address: 0x002bb219  Size: 0x190
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52285
 * Status: analysis listing
 */

002bb218 <_ZN3Map6setMapENS_8eMapTypeE>:
  2bb218:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bb21a:	b083      	sub	sp, #12
  2bb21c:	1c04      	adds	r4, r0, #0
  2bb21e:	1c0f      	adds	r7, r1, #0
  2bb220:	f7c7 f8f2 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bb224:	4b50      	ldr	r3, [pc, #320]	(2bb368 <_ZN3Map6setMapENS_8eMapTypeE+0x150>)
  2bb226:	4d51      	ldr	r5, [pc, #324]	(2bb36c <_ZN3Map6setMapENS_8eMapTypeE+0x154>)
  2bb228:	58c3      	ldr	r3, [r0, r3]
  2bb22a:	447d      	add	r5, pc
  2bb22c:	691e      	ldr	r6, [r3, #16]
  2bb22e:	2f01      	cmp	r7, #1
  2bb230:	d100      	bne.n	2bb234 <_ZN3Map6setMapENS_8eMapTypeE+0x1c>
  2bb232:	e06d      	b.n	2bb310 <_ZN3Map6setMapENS_8eMapTypeE+0xf8>
  2bb234:	6823      	ldr	r3, [r4, #0]
  2bb236:	2b00      	cmp	r3, #0
  2bb238:	d004      	beq.n	2bb244 <_ZN3Map6setMapENS_8eMapTypeE+0x2c>
  2bb23a:	23e0      	movs	r3, #224
  2bb23c:	58f0      	ldr	r0, [r6, r3]
  2bb23e:	1c21      	adds	r1, r4, #0
  2bb240:	f7ff fd54 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  2bb244:	4a4a      	ldr	r2, [pc, #296]	(2bb370 <_ZN3Map6setMapENS_8eMapTypeE+0x158>)
  2bb246:	23e0      	movs	r3, #224
  2bb248:	58f1      	ldr	r1, [r6, r3]
  2bb24a:	18aa      	adds	r2, r5, r2
  2bb24c:	2300      	movs	r3, #0
  2bb24e:	a801      	add	r0, sp, #4
  2bb250:	f18d fcc4 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2bb254:	9b01      	ldr	r3, [sp, #4]
  2bb256:	2b00      	cmp	r3, #0
  2bb258:	d002      	beq.n	2bb260 <_ZN3Map6setMapENS_8eMapTypeE+0x48>
  2bb25a:	685a      	ldr	r2, [r3, #4]
  2bb25c:	3201      	adds	r2, #1
  2bb25e:	605a      	str	r2, [r3, #4]
  2bb260:	6820      	ldr	r0, [r4, #0]
  2bb262:	6023      	str	r3, [r4, #0]
  2bb264:	2800      	cmp	r0, #0
  2bb266:	d001      	beq.n	2bb26c <_ZN3Map6setMapENS_8eMapTypeE+0x54>
  2bb268:	f7c6 ff40 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bb26c:	9801      	ldr	r0, [sp, #4]
  2bb26e:	2800      	cmp	r0, #0
  2bb270:	d001      	beq.n	2bb276 <_ZN3Map6setMapENS_8eMapTypeE+0x5e>
  2bb272:	f7c6 ff3b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bb276:	6823      	ldr	r3, [r4, #0]
  2bb278:	6bda      	ldr	r2, [r3, #60]
  2bb27a:	02d1      	lsls	r1, r2, #11
  2bb27c:	0f49      	lsrs	r1, r1, #29
  2bb27e:	2902      	cmp	r1, #2
  2bb280:	d00a      	beq.n	2bb298 <_ZN3Map6setMapENS_8eMapTypeE+0x80>
  2bb282:	493c      	ldr	r1, [pc, #240]	(2bb374 <_ZN3Map6setMapENS_8eMapTypeE+0x15c>)
  2bb284:	2010      	movs	r0, #16
  2bb286:	400a      	ands	r2, r1
  2bb288:	2180      	movs	r1, #128
  2bb28a:	0309      	lsls	r1, r1, #12
  2bb28c:	430a      	orrs	r2, r1
  2bb28e:	63da      	str	r2, [r3, #60]
  2bb290:	2144      	movs	r1, #68
  2bb292:	5a5d      	ldrh	r5, [r3, r1]
  2bb294:	4328      	orrs	r0, r5
  2bb296:	5258      	strh	r0, [r3, r1]
  2bb298:	0d51      	lsrs	r1, r2, #21
  2bb29a:	2507      	movs	r5, #7
  2bb29c:	4029      	ands	r1, r5
  2bb29e:	2902      	cmp	r1, #2
  2bb2a0:	d018      	beq.n	2bb2d4 <_ZN3Map6setMapENS_8eMapTypeE+0xbc>
  2bb2a2:	4935      	ldr	r1, [pc, #212]	(2bb378 <_ZN3Map6setMapENS_8eMapTypeE+0x160>)
  2bb2a4:	2080      	movs	r0, #128
  2bb2a6:	03c0      	lsls	r0, r0, #15
  2bb2a8:	400a      	ands	r2, r1
  2bb2aa:	4302      	orrs	r2, r0
  2bb2ac:	63da      	str	r2, [r3, #60]
  2bb2ae:	2044      	movs	r0, #68
  2bb2b0:	5a1e      	ldrh	r6, [r3, r0]
  2bb2b2:	2120      	movs	r1, #32
  2bb2b4:	430e      	orrs	r6, r1
  2bb2b6:	0436      	lsls	r6, r6, #16
  2bb2b8:	0c36      	lsrs	r6, r6, #16
  2bb2ba:	0d51      	lsrs	r1, r2, #21
  2bb2bc:	521e      	strh	r6, [r3, r0]
  2bb2be:	4229      	tst	r1, r5
  2bb2c0:	d108      	bne.n	2bb2d4 <_ZN3Map6setMapENS_8eMapTypeE+0xbc>
  2bb2c2:	492e      	ldr	r1, [pc, #184]	(2bb37c <_ZN3Map6setMapENS_8eMapTypeE+0x164>)
  2bb2c4:	400a      	ands	r2, r1
  2bb2c6:	2180      	movs	r1, #128
  2bb2c8:	0489      	lsls	r1, r1, #18
  2bb2ca:	4311      	orrs	r1, r2
  2bb2cc:	2240      	movs	r2, #64
  2bb2ce:	4316      	orrs	r6, r2
  2bb2d0:	63d9      	str	r1, [r3, #60]
  2bb2d2:	521e      	strh	r6, [r3, r0]
  2bb2d4:	4b2a      	ldr	r3, [pc, #168]	(2bb380 <_ZN3Map6setMapENS_8eMapTypeE+0x168>)
  2bb2d6:	4a2b      	ldr	r2, [pc, #172]	(2bb384 <_ZN3Map6setMapENS_8eMapTypeE+0x16c>)
  2bb2d8:	4e2b      	ldr	r6, [pc, #172]	(2bb388 <_ZN3Map6setMapENS_8eMapTypeE+0x170>)
  2bb2da:	6423      	str	r3, [r4, #64]
  2bb2dc:	6323      	str	r3, [r4, #48]
  2bb2de:	4b2b      	ldr	r3, [pc, #172]	(2bb38c <_ZN3Map6setMapENS_8eMapTypeE+0x174>)
  2bb2e0:	63e2      	str	r2, [r4, #60]
  2bb2e2:	62e2      	str	r2, [r4, #44]
  2bb2e4:	6363      	str	r3, [r4, #52]
  2bb2e6:	4b2a      	ldr	r3, [pc, #168]	(2bb390 <_ZN3Map6setMapENS_8eMapTypeE+0x178>)
  2bb2e8:	63a3      	str	r3, [r4, #56]
  2bb2ea:	6823      	ldr	r3, [r4, #0]
  2bb2ec:	6a58      	ldr	r0, [r3, #36]
  2bb2ee:	f7c3 ed50 	blx	27ed90 <_stack+0x1fed90>
  2bb2f2:	1c31      	adds	r1, r6, #0
  2bb2f4:	1c05      	adds	r5, r0, #0
  2bb2f6:	f7c3 eede 	blx	27f0b4 <_stack+0x1ff0b4>
  2bb2fa:	6ae1      	ldr	r1, [r4, #44]
  2bb2fc:	6460      	str	r0, [r4, #68]
  2bb2fe:	6b60      	ldr	r0, [r4, #52]
  2bb300:	f7c3 ead0 	blx	27e8a4 <_stack+0x1fe8a4>
  2bb304:	1c29      	adds	r1, r5, #0
  2bb306:	f7c3 eed6 	blx	27f0b4 <_stack+0x1ff0b4>
  2bb30a:	b003      	add	sp, #12
  2bb30c:	64a0      	str	r0, [r4, #72]
  2bb30e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bb310:	6823      	ldr	r3, [r4, #0]
  2bb312:	2b00      	cmp	r3, #0
  2bb314:	d004      	beq.n	2bb320 <_ZN3Map6setMapENS_8eMapTypeE+0x108>
  2bb316:	23e0      	movs	r3, #224
  2bb318:	58f0      	ldr	r0, [r6, r3]
  2bb31a:	1c21      	adds	r1, r4, #0
  2bb31c:	f7ff fce6 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  2bb320:	4a1c      	ldr	r2, [pc, #112]	(2bb394 <_ZN3Map6setMapENS_8eMapTypeE+0x17c>)
  2bb322:	23e0      	movs	r3, #224
  2bb324:	58f1      	ldr	r1, [r6, r3]
  2bb326:	18aa      	adds	r2, r5, r2
  2bb328:	2300      	movs	r3, #0
  2bb32a:	4668      	mov	r0, sp
  2bb32c:	f18d fc56 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2bb330:	9b00      	ldr	r3, [sp, #0]
  2bb332:	2b00      	cmp	r3, #0
  2bb334:	d002      	beq.n	2bb33c <_ZN3Map6setMapENS_8eMapTypeE+0x124>
  2bb336:	685a      	ldr	r2, [r3, #4]
  2bb338:	3201      	adds	r2, #1
  2bb33a:	605a      	str	r2, [r3, #4]
  2bb33c:	6820      	ldr	r0, [r4, #0]
  2bb33e:	6023      	str	r3, [r4, #0]
  2bb340:	2800      	cmp	r0, #0
  2bb342:	d001      	beq.n	2bb348 <_ZN3Map6setMapENS_8eMapTypeE+0x130>
  2bb344:	f7c6 fed2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bb348:	9800      	ldr	r0, [sp, #0]
  2bb34a:	2800      	cmp	r0, #0
  2bb34c:	d001      	beq.n	2bb352 <_ZN3Map6setMapENS_8eMapTypeE+0x13a>
  2bb34e:	f7c6 fecd 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bb352:	4b11      	ldr	r3, [pc, #68]	(2bb398 <_ZN3Map6setMapENS_8eMapTypeE+0x180>)
  2bb354:	4e11      	ldr	r6, [pc, #68]	(2bb39c <_ZN3Map6setMapENS_8eMapTypeE+0x184>)
  2bb356:	63e3      	str	r3, [r4, #60]
  2bb358:	62e3      	str	r3, [r4, #44]
  2bb35a:	4b11      	ldr	r3, [pc, #68]	(2bb3a0 <_ZN3Map6setMapENS_8eMapTypeE+0x188>)
  2bb35c:	6426      	str	r6, [r4, #64]
  2bb35e:	6326      	str	r6, [r4, #48]
  2bb360:	6363      	str	r3, [r4, #52]
  2bb362:	4b10      	ldr	r3, [pc, #64]	(2bb3a4 <_ZN3Map6setMapENS_8eMapTypeE+0x18c>)
  2bb364:	63a3      	str	r3, [r4, #56]
  2bb366:	e7c0      	b.n	2bb2ea <_ZN3Map6setMapENS_8eMapTypeE+0xd2>
  2bb368:	000179bc 	.word	0x000179bc
  2bb36c:	003b895a 	.word	0x003b895a
  2bb370:	fff45f00 	.word	0xfff45f00
  2bb374:	ffe3ffff 	.word	0xffe3ffff
  2bb378:	ff1fffff 	.word	0xff1fffff
  2bb37c:	f8ffffff 	.word	0xf8ffffff
  2bb380:	c7dc8200 	.word	0xc7dc8200
  2bb384:	c7ccba00 	.word	0xc7ccba00
  2bb388:	48435000 	.word	0x48435000
  2bb38c:	47b9e600 	.word	0x47b9e600
  2bb390:	47aa1e00 	.word	0x47aa1e00
  2bb394:	fff45f14 	.word	0xfff45f14
  2bb398:	48345f00 	.word	0x48345f00
  2bb39c:	45bb8000 	.word	0x45bb8000
  2bb3a0:	483a3b00 	.word	0x483a3b00
  2bb3a4:	463b8000 	.word	0x463b8000
