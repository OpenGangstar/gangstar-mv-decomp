/* _ZN4Data15ActorWaitAndSet4readEP11IStreamBase
 * Data::ActorWaitAndSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64649
 * Address: 0x003012f9  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64649
 * Status: analysis listing
 */

003012f8 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase>:
  3012f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3012fa:	4647      	mov	r7, r8
  3012fc:	b480      	push	{r7}
  3012fe:	1d03      	adds	r3, r0, #4
  301300:	b082      	sub	sp, #8
  301302:	1c04      	adds	r4, r0, #0
  301304:	1c0d      	adds	r5, r1, #0
  301306:	1c08      	adds	r0, r1, #0
  301308:	1c19      	adds	r1, r3, #0
  30130a:	4698      	mov	r8, r3
  30130c:	f7c7 fea8 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301310:	2301      	movs	r3, #1
  301312:	9301      	str	r3, [sp, #4]
  301314:	af01      	add	r7, sp, #4
  301316:	4e50      	ldr	r6, [pc, #320]	(301458 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x160>)
  301318:	783b      	ldrb	r3, [r7, #0]
  30131a:	447e      	add	r6, pc
  30131c:	2b00      	cmp	r3, #0
  30131e:	d10f      	bne.n	301340 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x48>
  301320:	4643      	mov	r3, r8
  301322:	1de2      	adds	r2, r4, #7
  301324:	7810      	ldrb	r0, [r2, #0]
  301326:	7819      	ldrb	r1, [r3, #0]
  301328:	4041      	eors	r1, r0
  30132a:	7019      	strb	r1, [r3, #0]
  30132c:	7810      	ldrb	r0, [r2, #0]
  30132e:	4041      	eors	r1, r0
  301330:	7011      	strb	r1, [r2, #0]
  301332:	7818      	ldrb	r0, [r3, #0]
  301334:	3a01      	subs	r2, #1
  301336:	4041      	eors	r1, r0
  301338:	7019      	strb	r1, [r3, #0]
  30133a:	3301      	adds	r3, #1
  30133c:	4293      	cmp	r3, r2
  30133e:	d3f1      	bcc.n	301324 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x2c>
  301340:	2308      	movs	r3, #8
  301342:	191b      	adds	r3, r3, r4
  301344:	1c19      	adds	r1, r3, #0
  301346:	1c28      	adds	r0, r5, #0
  301348:	4698      	mov	r8, r3
  30134a:	f7c7 fe89 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30134e:	2301      	movs	r3, #1
  301350:	9301      	str	r3, [sp, #4]
  301352:	783b      	ldrb	r3, [r7, #0]
  301354:	2b00      	cmp	r3, #0
  301356:	d110      	bne.n	30137a <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x82>
  301358:	1c22      	adds	r2, r4, #0
  30135a:	4643      	mov	r3, r8
  30135c:	320b      	adds	r2, #11
  30135e:	7810      	ldrb	r0, [r2, #0]
  301360:	7819      	ldrb	r1, [r3, #0]
  301362:	4041      	eors	r1, r0
  301364:	7019      	strb	r1, [r3, #0]
  301366:	7810      	ldrb	r0, [r2, #0]
  301368:	4041      	eors	r1, r0
  30136a:	7011      	strb	r1, [r2, #0]
  30136c:	7818      	ldrb	r0, [r3, #0]
  30136e:	3a01      	subs	r2, #1
  301370:	4041      	eors	r1, r0
  301372:	7019      	strb	r1, [r3, #0]
  301374:	3301      	adds	r3, #1
  301376:	4293      	cmp	r3, r2
  301378:	d3f1      	bcc.n	30135e <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x66>
  30137a:	230c      	movs	r3, #12
  30137c:	191b      	adds	r3, r3, r4
  30137e:	1c19      	adds	r1, r3, #0
  301380:	1c28      	adds	r0, r5, #0
  301382:	4698      	mov	r8, r3
  301384:	f7c7 fe74 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301388:	2301      	movs	r3, #1
  30138a:	9301      	str	r3, [sp, #4]
  30138c:	783b      	ldrb	r3, [r7, #0]
  30138e:	2b00      	cmp	r3, #0
  301390:	d110      	bne.n	3013b4 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0xbc>
  301392:	1c22      	adds	r2, r4, #0
  301394:	4643      	mov	r3, r8
  301396:	320f      	adds	r2, #15
  301398:	7810      	ldrb	r0, [r2, #0]
  30139a:	7819      	ldrb	r1, [r3, #0]
  30139c:	4041      	eors	r1, r0
  30139e:	7019      	strb	r1, [r3, #0]
  3013a0:	7810      	ldrb	r0, [r2, #0]
  3013a2:	4041      	eors	r1, r0
  3013a4:	7011      	strb	r1, [r2, #0]
  3013a6:	7818      	ldrb	r0, [r3, #0]
  3013a8:	3a01      	subs	r2, #1
  3013aa:	4041      	eors	r1, r0
  3013ac:	7019      	strb	r1, [r3, #0]
  3013ae:	3301      	adds	r3, #1
  3013b0:	4293      	cmp	r3, r2
  3013b2:	d3f1      	bcc.n	301398 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0xa0>
  3013b4:	6920      	ldr	r0, [r4, #16]
  3013b6:	2800      	cmp	r0, #0
  3013b8:	d001      	beq.n	3013be <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0xc6>
  3013ba:	f780 f82d 	bl	281418 <_ZdaPv>
  3013be:	68e0      	ldr	r0, [r4, #12]
  3013c0:	4926      	ldr	r1, [pc, #152]	(30145c <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x164>)
  3013c2:	4a27      	ldr	r2, [pc, #156]	(301460 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x168>)
  3013c4:	2302      	movs	r3, #2
  3013c6:	1871      	adds	r1, r6, r1
  3013c8:	3001      	adds	r0, #1
  3013ca:	f780 f8a9 	bl	281520 <_Z11CustomAllocjPKcii>
  3013ce:	68e2      	ldr	r2, [r4, #12]
  3013d0:	1c01      	adds	r1, r0, #0
  3013d2:	6120      	str	r0, [r4, #16]
  3013d4:	2300      	movs	r3, #0
  3013d6:	1c28      	adds	r0, r5, #0
  3013d8:	f780 fa56 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3013dc:	68e3      	ldr	r3, [r4, #12]
  3013de:	6922      	ldr	r2, [r4, #16]
  3013e0:	1c26      	adds	r6, r4, #0
  3013e2:	2100      	movs	r1, #0
  3013e4:	3614      	adds	r6, #20
  3013e6:	54d1      	strb	r1, [r2, r3]
  3013e8:	1c28      	adds	r0, r5, #0
  3013ea:	1c31      	adds	r1, r6, #0
  3013ec:	f7c7 fe38 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3013f0:	2301      	movs	r3, #1
  3013f2:	9301      	str	r3, [sp, #4]
  3013f4:	783b      	ldrb	r3, [r7, #0]
  3013f6:	2b00      	cmp	r3, #0
  3013f8:	d10f      	bne.n	30141a <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x122>
  3013fa:	1c23      	adds	r3, r4, #0
  3013fc:	3317      	adds	r3, #23
  3013fe:	7819      	ldrb	r1, [r3, #0]
  301400:	7832      	ldrb	r2, [r6, #0]
  301402:	404a      	eors	r2, r1
  301404:	7032      	strb	r2, [r6, #0]
  301406:	7819      	ldrb	r1, [r3, #0]
  301408:	404a      	eors	r2, r1
  30140a:	701a      	strb	r2, [r3, #0]
  30140c:	7831      	ldrb	r1, [r6, #0]
  30140e:	3b01      	subs	r3, #1
  301410:	404a      	eors	r2, r1
  301412:	7032      	strb	r2, [r6, #0]
  301414:	3601      	adds	r6, #1
  301416:	429e      	cmp	r6, r3
  301418:	d3f1      	bcc.n	3013fe <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x106>
  30141a:	1c26      	adds	r6, r4, #0
  30141c:	3618      	adds	r6, #24
  30141e:	1c28      	adds	r0, r5, #0
  301420:	1c31      	adds	r1, r6, #0
  301422:	f7c7 fe1d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301426:	2301      	movs	r3, #1
  301428:	9301      	str	r3, [sp, #4]
  30142a:	783b      	ldrb	r3, [r7, #0]
  30142c:	2b00      	cmp	r3, #0
  30142e:	d10e      	bne.n	30144e <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x156>
  301430:	341b      	adds	r4, #27
  301432:	7822      	ldrb	r2, [r4, #0]
  301434:	7833      	ldrb	r3, [r6, #0]
  301436:	4053      	eors	r3, r2
  301438:	7033      	strb	r3, [r6, #0]
  30143a:	7822      	ldrb	r2, [r4, #0]
  30143c:	4053      	eors	r3, r2
  30143e:	7023      	strb	r3, [r4, #0]
  301440:	7832      	ldrb	r2, [r6, #0]
  301442:	3c01      	subs	r4, #1
  301444:	4053      	eors	r3, r2
  301446:	7033      	strb	r3, [r6, #0]
  301448:	3601      	adds	r6, #1
  30144a:	42a6      	cmp	r6, r4
  30144c:	d3f1      	bcc.n	301432 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x13a>
  30144e:	b002      	add	sp, #8
  301450:	bc04      	pop	{r2}
  301452:	4690      	mov	r8, r2
  301454:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301456:	46c0      	nop			(mov r8, r8)
  301458:	0037286a 	.word	0x0037286a
  30145c:	fff48c6c 	.word	0xfff48c6c
  301460:	00000557 	.word	0x00000557
