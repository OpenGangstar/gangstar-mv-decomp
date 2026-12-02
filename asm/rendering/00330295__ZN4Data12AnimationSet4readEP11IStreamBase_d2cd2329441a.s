/* _ZN4Data12AnimationSet4readEP11IStreamBase
 * Data::AnimationSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56770
 * Address: 0x00330295  Size: 0x26f0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:AnimationSet:Data::AnimationSet
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56770
 * Status: analysis listing
 */

00330294 <_ZN4Data12AnimationSet4readEP11IStreamBase>:
  330294:	b5f0      	push	{r4, r5, r6, r7, lr}
  330296:	1d07      	adds	r7, r0, #4
  330298:	b083      	sub	sp, #12
  33029a:	1c04      	adds	r4, r0, #0
  33029c:	1c0e      	adds	r6, r1, #0
  33029e:	1c08      	adds	r0, r1, #0
  3302a0:	1c39      	adds	r1, r7, #0
  3302a2:	f798 fedd 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3302a6:	2301      	movs	r3, #1
  3302a8:	9301      	str	r3, [sp, #4]
  3302aa:	ad01      	add	r5, sp, #4
  3302ac:	782b      	ldrb	r3, [r5, #0]
  3302ae:	2b00      	cmp	r3, #0
  3302b0:	d10e      	bne.n	3302d0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x3c>
  3302b2:	1de3      	adds	r3, r4, #7
  3302b4:	7819      	ldrb	r1, [r3, #0]
  3302b6:	783a      	ldrb	r2, [r7, #0]
  3302b8:	404a      	eors	r2, r1
  3302ba:	703a      	strb	r2, [r7, #0]
  3302bc:	7819      	ldrb	r1, [r3, #0]
  3302be:	404a      	eors	r2, r1
  3302c0:	701a      	strb	r2, [r3, #0]
  3302c2:	7839      	ldrb	r1, [r7, #0]
  3302c4:	3b01      	subs	r3, #1
  3302c6:	404a      	eors	r2, r1
  3302c8:	703a      	strb	r2, [r7, #0]
  3302ca:	3701      	adds	r7, #1
  3302cc:	429f      	cmp	r7, r3
  3302ce:	d3f1      	bcc.n	3302b4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x20>
  3302d0:	1c27      	adds	r7, r4, #0
  3302d2:	3708      	adds	r7, #8
  3302d4:	1c30      	adds	r0, r6, #0
  3302d6:	1c39      	adds	r1, r7, #0
  3302d8:	f798 fec2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3302dc:	2301      	movs	r3, #1
  3302de:	9301      	str	r3, [sp, #4]
  3302e0:	782b      	ldrb	r3, [r5, #0]
  3302e2:	2b00      	cmp	r3, #0
  3302e4:	d10f      	bne.n	330306 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x72>
  3302e6:	1c23      	adds	r3, r4, #0
  3302e8:	330b      	adds	r3, #11
  3302ea:	7819      	ldrb	r1, [r3, #0]
  3302ec:	783a      	ldrb	r2, [r7, #0]
  3302ee:	404a      	eors	r2, r1
  3302f0:	703a      	strb	r2, [r7, #0]
  3302f2:	7819      	ldrb	r1, [r3, #0]
  3302f4:	404a      	eors	r2, r1
  3302f6:	701a      	strb	r2, [r3, #0]
  3302f8:	7839      	ldrb	r1, [r7, #0]
  3302fa:	3b01      	subs	r3, #1
  3302fc:	404a      	eors	r2, r1
  3302fe:	703a      	strb	r2, [r7, #0]
  330300:	3701      	adds	r7, #1
  330302:	429f      	cmp	r7, r3
  330304:	d3f1      	bcc.n	3302ea <_ZN4Data12AnimationSet4readEP11IStreamBase+0x56>
  330306:	1c27      	adds	r7, r4, #0
  330308:	370c      	adds	r7, #12
  33030a:	1c30      	adds	r0, r6, #0
  33030c:	1c39      	adds	r1, r7, #0
  33030e:	f798 fea7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330312:	2301      	movs	r3, #1
  330314:	9301      	str	r3, [sp, #4]
  330316:	782b      	ldrb	r3, [r5, #0]
  330318:	2b00      	cmp	r3, #0
  33031a:	d10f      	bne.n	33033c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xa8>
  33031c:	1c23      	adds	r3, r4, #0
  33031e:	330f      	adds	r3, #15
  330320:	7819      	ldrb	r1, [r3, #0]
  330322:	783a      	ldrb	r2, [r7, #0]
  330324:	404a      	eors	r2, r1
  330326:	703a      	strb	r2, [r7, #0]
  330328:	7819      	ldrb	r1, [r3, #0]
  33032a:	404a      	eors	r2, r1
  33032c:	701a      	strb	r2, [r3, #0]
  33032e:	7839      	ldrb	r1, [r7, #0]
  330330:	3b01      	subs	r3, #1
  330332:	404a      	eors	r2, r1
  330334:	703a      	strb	r2, [r7, #0]
  330336:	3701      	adds	r7, #1
  330338:	429f      	cmp	r7, r3
  33033a:	d3f1      	bcc.n	330320 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x8c>
  33033c:	1c27      	adds	r7, r4, #0
  33033e:	3710      	adds	r7, #16
  330340:	1c30      	adds	r0, r6, #0
  330342:	1c39      	adds	r1, r7, #0
  330344:	f798 fe8c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330348:	2301      	movs	r3, #1
  33034a:	9301      	str	r3, [sp, #4]
  33034c:	782b      	ldrb	r3, [r5, #0]
  33034e:	2b00      	cmp	r3, #0
  330350:	d10f      	bne.n	330372 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xde>
  330352:	1c23      	adds	r3, r4, #0
  330354:	3313      	adds	r3, #19
  330356:	7819      	ldrb	r1, [r3, #0]
  330358:	783a      	ldrb	r2, [r7, #0]
  33035a:	404a      	eors	r2, r1
  33035c:	703a      	strb	r2, [r7, #0]
  33035e:	7819      	ldrb	r1, [r3, #0]
  330360:	404a      	eors	r2, r1
  330362:	701a      	strb	r2, [r3, #0]
  330364:	7839      	ldrb	r1, [r7, #0]
  330366:	3b01      	subs	r3, #1
  330368:	404a      	eors	r2, r1
  33036a:	703a      	strb	r2, [r7, #0]
  33036c:	3701      	adds	r7, #1
  33036e:	429f      	cmp	r7, r3
  330370:	d3f1      	bcc.n	330356 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xc2>
  330372:	1c27      	adds	r7, r4, #0
  330374:	3714      	adds	r7, #20
  330376:	1c30      	adds	r0, r6, #0
  330378:	1c39      	adds	r1, r7, #0
  33037a:	f798 fe71 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33037e:	2301      	movs	r3, #1
  330380:	9301      	str	r3, [sp, #4]
  330382:	782b      	ldrb	r3, [r5, #0]
  330384:	2b00      	cmp	r3, #0
  330386:	d10f      	bne.n	3303a8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x114>
  330388:	1c23      	adds	r3, r4, #0
  33038a:	3317      	adds	r3, #23
  33038c:	7819      	ldrb	r1, [r3, #0]
  33038e:	783a      	ldrb	r2, [r7, #0]
  330390:	404a      	eors	r2, r1
  330392:	703a      	strb	r2, [r7, #0]
  330394:	7819      	ldrb	r1, [r3, #0]
  330396:	404a      	eors	r2, r1
  330398:	701a      	strb	r2, [r3, #0]
  33039a:	7839      	ldrb	r1, [r7, #0]
  33039c:	3b01      	subs	r3, #1
  33039e:	404a      	eors	r2, r1
  3303a0:	703a      	strb	r2, [r7, #0]
  3303a2:	3701      	adds	r7, #1
  3303a4:	429f      	cmp	r7, r3
  3303a6:	d3f1      	bcc.n	33038c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xf8>
  3303a8:	1c27      	adds	r7, r4, #0
  3303aa:	3718      	adds	r7, #24
  3303ac:	1c30      	adds	r0, r6, #0
  3303ae:	1c39      	adds	r1, r7, #0
  3303b0:	f798 fe56 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3303b4:	2301      	movs	r3, #1
  3303b6:	9301      	str	r3, [sp, #4]
  3303b8:	782b      	ldrb	r3, [r5, #0]
  3303ba:	2b00      	cmp	r3, #0
  3303bc:	d10f      	bne.n	3303de <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14a>
  3303be:	1c23      	adds	r3, r4, #0
  3303c0:	331b      	adds	r3, #27
  3303c2:	7819      	ldrb	r1, [r3, #0]
  3303c4:	783a      	ldrb	r2, [r7, #0]
  3303c6:	404a      	eors	r2, r1
  3303c8:	703a      	strb	r2, [r7, #0]
  3303ca:	7819      	ldrb	r1, [r3, #0]
  3303cc:	404a      	eors	r2, r1
  3303ce:	701a      	strb	r2, [r3, #0]
  3303d0:	7839      	ldrb	r1, [r7, #0]
  3303d2:	3b01      	subs	r3, #1
  3303d4:	404a      	eors	r2, r1
  3303d6:	703a      	strb	r2, [r7, #0]
  3303d8:	3701      	adds	r7, #1
  3303da:	429f      	cmp	r7, r3
  3303dc:	d3f1      	bcc.n	3303c2 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x12e>
  3303de:	1c27      	adds	r7, r4, #0
  3303e0:	371c      	adds	r7, #28
  3303e2:	1c30      	adds	r0, r6, #0
  3303e4:	1c39      	adds	r1, r7, #0
  3303e6:	f798 fe3b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3303ea:	2301      	movs	r3, #1
  3303ec:	9301      	str	r3, [sp, #4]
  3303ee:	782b      	ldrb	r3, [r5, #0]
  3303f0:	2b00      	cmp	r3, #0
  3303f2:	d10f      	bne.n	330414 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x180>
  3303f4:	1c23      	adds	r3, r4, #0
  3303f6:	331f      	adds	r3, #31
  3303f8:	7819      	ldrb	r1, [r3, #0]
  3303fa:	783a      	ldrb	r2, [r7, #0]
  3303fc:	404a      	eors	r2, r1
  3303fe:	703a      	strb	r2, [r7, #0]
  330400:	7819      	ldrb	r1, [r3, #0]
  330402:	404a      	eors	r2, r1
  330404:	701a      	strb	r2, [r3, #0]
  330406:	7839      	ldrb	r1, [r7, #0]
  330408:	3b01      	subs	r3, #1
  33040a:	404a      	eors	r2, r1
  33040c:	703a      	strb	r2, [r7, #0]
  33040e:	3701      	adds	r7, #1
  330410:	429f      	cmp	r7, r3
  330412:	d3f1      	bcc.n	3303f8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x164>
  330414:	1c27      	adds	r7, r4, #0
  330416:	3720      	adds	r7, #32
  330418:	1c30      	adds	r0, r6, #0
  33041a:	1c39      	adds	r1, r7, #0
  33041c:	f798 fe20 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330420:	2301      	movs	r3, #1
  330422:	9301      	str	r3, [sp, #4]
  330424:	782b      	ldrb	r3, [r5, #0]
  330426:	2b00      	cmp	r3, #0
  330428:	d10f      	bne.n	33044a <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1b6>
  33042a:	1c23      	adds	r3, r4, #0
  33042c:	3323      	adds	r3, #35
  33042e:	7819      	ldrb	r1, [r3, #0]
  330430:	783a      	ldrb	r2, [r7, #0]
  330432:	404a      	eors	r2, r1
  330434:	703a      	strb	r2, [r7, #0]
  330436:	7819      	ldrb	r1, [r3, #0]
  330438:	404a      	eors	r2, r1
  33043a:	701a      	strb	r2, [r3, #0]
  33043c:	7839      	ldrb	r1, [r7, #0]
  33043e:	3b01      	subs	r3, #1
  330440:	404a      	eors	r2, r1
  330442:	703a      	strb	r2, [r7, #0]
  330444:	3701      	adds	r7, #1
  330446:	429f      	cmp	r7, r3
  330448:	d3f1      	bcc.n	33042e <_ZN4Data12AnimationSet4readEP11IStreamBase+0x19a>
  33044a:	1c27      	adds	r7, r4, #0
  33044c:	3724      	adds	r7, #36
  33044e:	1c30      	adds	r0, r6, #0
  330450:	1c39      	adds	r1, r7, #0
  330452:	f798 fe05 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330456:	2301      	movs	r3, #1
  330458:	9301      	str	r3, [sp, #4]
  33045a:	782b      	ldrb	r3, [r5, #0]
  33045c:	2b00      	cmp	r3, #0
  33045e:	d10f      	bne.n	330480 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ec>
  330460:	1c23      	adds	r3, r4, #0
  330462:	3327      	adds	r3, #39
  330464:	7819      	ldrb	r1, [r3, #0]
  330466:	783a      	ldrb	r2, [r7, #0]
  330468:	404a      	eors	r2, r1
  33046a:	703a      	strb	r2, [r7, #0]
  33046c:	7819      	ldrb	r1, [r3, #0]
  33046e:	404a      	eors	r2, r1
  330470:	701a      	strb	r2, [r3, #0]
  330472:	7839      	ldrb	r1, [r7, #0]
  330474:	3b01      	subs	r3, #1
  330476:	404a      	eors	r2, r1
  330478:	703a      	strb	r2, [r7, #0]
  33047a:	3701      	adds	r7, #1
  33047c:	429f      	cmp	r7, r3
  33047e:	d3f1      	bcc.n	330464 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1d0>
  330480:	1c27      	adds	r7, r4, #0
  330482:	3728      	adds	r7, #40
  330484:	1c30      	adds	r0, r6, #0
  330486:	1c39      	adds	r1, r7, #0
  330488:	f798 fdea 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33048c:	2301      	movs	r3, #1
  33048e:	9301      	str	r3, [sp, #4]
  330490:	782b      	ldrb	r3, [r5, #0]
  330492:	2b00      	cmp	r3, #0
  330494:	d10f      	bne.n	3304b6 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x222>
  330496:	1c23      	adds	r3, r4, #0
  330498:	332b      	adds	r3, #43
  33049a:	7819      	ldrb	r1, [r3, #0]
  33049c:	783a      	ldrb	r2, [r7, #0]
  33049e:	404a      	eors	r2, r1
  3304a0:	703a      	strb	r2, [r7, #0]
  3304a2:	7819      	ldrb	r1, [r3, #0]
  3304a4:	404a      	eors	r2, r1
  3304a6:	701a      	strb	r2, [r3, #0]
  3304a8:	7839      	ldrb	r1, [r7, #0]
  3304aa:	3b01      	subs	r3, #1
  3304ac:	404a      	eors	r2, r1
  3304ae:	703a      	strb	r2, [r7, #0]
  3304b0:	3701      	adds	r7, #1
  3304b2:	429f      	cmp	r7, r3
  3304b4:	d3f1      	bcc.n	33049a <_ZN4Data12AnimationSet4readEP11IStreamBase+0x206>
  3304b6:	1c27      	adds	r7, r4, #0
  3304b8:	372c      	adds	r7, #44
  3304ba:	1c30      	adds	r0, r6, #0
  3304bc:	1c39      	adds	r1, r7, #0
  3304be:	f798 fdcf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3304c2:	2301      	movs	r3, #1
  3304c4:	9301      	str	r3, [sp, #4]
  3304c6:	782b      	ldrb	r3, [r5, #0]
  3304c8:	2b00      	cmp	r3, #0
  3304ca:	d10f      	bne.n	3304ec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x258>
  3304cc:	1c23      	adds	r3, r4, #0
  3304ce:	332f      	adds	r3, #47
  3304d0:	7819      	ldrb	r1, [r3, #0]
  3304d2:	783a      	ldrb	r2, [r7, #0]
  3304d4:	404a      	eors	r2, r1
  3304d6:	703a      	strb	r2, [r7, #0]
  3304d8:	7819      	ldrb	r1, [r3, #0]
  3304da:	404a      	eors	r2, r1
  3304dc:	701a      	strb	r2, [r3, #0]
  3304de:	7839      	ldrb	r1, [r7, #0]
  3304e0:	3b01      	subs	r3, #1
  3304e2:	404a      	eors	r2, r1
  3304e4:	703a      	strb	r2, [r7, #0]
  3304e6:	3701      	adds	r7, #1
  3304e8:	429f      	cmp	r7, r3
  3304ea:	d3f1      	bcc.n	3304d0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23c>
  3304ec:	1c27      	adds	r7, r4, #0
  3304ee:	3730      	adds	r7, #48
  3304f0:	1c30      	adds	r0, r6, #0
  3304f2:	1c39      	adds	r1, r7, #0
  3304f4:	f798 fdb4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3304f8:	2301      	movs	r3, #1
  3304fa:	9301      	str	r3, [sp, #4]
  3304fc:	782b      	ldrb	r3, [r5, #0]
  3304fe:	2b00      	cmp	r3, #0
  330500:	d10f      	bne.n	330522 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x28e>
  330502:	1c23      	adds	r3, r4, #0
  330504:	3333      	adds	r3, #51
  330506:	7819      	ldrb	r1, [r3, #0]
  330508:	783a      	ldrb	r2, [r7, #0]
  33050a:	404a      	eors	r2, r1
  33050c:	703a      	strb	r2, [r7, #0]
  33050e:	7819      	ldrb	r1, [r3, #0]
  330510:	404a      	eors	r2, r1
  330512:	701a      	strb	r2, [r3, #0]
  330514:	7839      	ldrb	r1, [r7, #0]
  330516:	3b01      	subs	r3, #1
  330518:	404a      	eors	r2, r1
  33051a:	703a      	strb	r2, [r7, #0]
  33051c:	3701      	adds	r7, #1
  33051e:	429f      	cmp	r7, r3
  330520:	d3f1      	bcc.n	330506 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x272>
  330522:	1c27      	adds	r7, r4, #0
  330524:	3734      	adds	r7, #52
  330526:	1c30      	adds	r0, r6, #0
  330528:	1c39      	adds	r1, r7, #0
  33052a:	f798 fd99 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33052e:	2301      	movs	r3, #1
  330530:	9301      	str	r3, [sp, #4]
  330532:	782b      	ldrb	r3, [r5, #0]
  330534:	2b00      	cmp	r3, #0
  330536:	d10f      	bne.n	330558 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2c4>
  330538:	1c23      	adds	r3, r4, #0
  33053a:	3337      	adds	r3, #55
  33053c:	7819      	ldrb	r1, [r3, #0]
  33053e:	783a      	ldrb	r2, [r7, #0]
  330540:	404a      	eors	r2, r1
  330542:	703a      	strb	r2, [r7, #0]
  330544:	7819      	ldrb	r1, [r3, #0]
  330546:	404a      	eors	r2, r1
  330548:	701a      	strb	r2, [r3, #0]
  33054a:	7839      	ldrb	r1, [r7, #0]
  33054c:	3b01      	subs	r3, #1
  33054e:	404a      	eors	r2, r1
  330550:	703a      	strb	r2, [r7, #0]
  330552:	3701      	adds	r7, #1
  330554:	429f      	cmp	r7, r3
  330556:	d3f1      	bcc.n	33053c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2a8>
  330558:	1c27      	adds	r7, r4, #0
  33055a:	3738      	adds	r7, #56
  33055c:	1c30      	adds	r0, r6, #0
  33055e:	1c39      	adds	r1, r7, #0
  330560:	f798 fd7e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330564:	2301      	movs	r3, #1
  330566:	9301      	str	r3, [sp, #4]
  330568:	782b      	ldrb	r3, [r5, #0]
  33056a:	2b00      	cmp	r3, #0
  33056c:	d10f      	bne.n	33058e <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2fa>
  33056e:	1c23      	adds	r3, r4, #0
  330570:	333b      	adds	r3, #59
  330572:	7819      	ldrb	r1, [r3, #0]
  330574:	783a      	ldrb	r2, [r7, #0]
  330576:	404a      	eors	r2, r1
  330578:	703a      	strb	r2, [r7, #0]
  33057a:	7819      	ldrb	r1, [r3, #0]
  33057c:	404a      	eors	r2, r1
  33057e:	701a      	strb	r2, [r3, #0]
  330580:	7839      	ldrb	r1, [r7, #0]
  330582:	3b01      	subs	r3, #1
  330584:	404a      	eors	r2, r1
  330586:	703a      	strb	r2, [r7, #0]
  330588:	3701      	adds	r7, #1
  33058a:	429f      	cmp	r7, r3
  33058c:	d3f1      	bcc.n	330572 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2de>
  33058e:	1c27      	adds	r7, r4, #0
  330590:	373c      	adds	r7, #60
  330592:	1c30      	adds	r0, r6, #0
  330594:	1c39      	adds	r1, r7, #0
  330596:	f798 fd63 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33059a:	2301      	movs	r3, #1
  33059c:	9301      	str	r3, [sp, #4]
  33059e:	782b      	ldrb	r3, [r5, #0]
  3305a0:	2b00      	cmp	r3, #0
  3305a2:	d10f      	bne.n	3305c4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x330>
  3305a4:	1c23      	adds	r3, r4, #0
  3305a6:	333f      	adds	r3, #63
  3305a8:	7819      	ldrb	r1, [r3, #0]
  3305aa:	783a      	ldrb	r2, [r7, #0]
  3305ac:	404a      	eors	r2, r1
  3305ae:	703a      	strb	r2, [r7, #0]
  3305b0:	7819      	ldrb	r1, [r3, #0]
  3305b2:	404a      	eors	r2, r1
  3305b4:	701a      	strb	r2, [r3, #0]
  3305b6:	7839      	ldrb	r1, [r7, #0]
  3305b8:	3b01      	subs	r3, #1
  3305ba:	404a      	eors	r2, r1
  3305bc:	703a      	strb	r2, [r7, #0]
  3305be:	3701      	adds	r7, #1
  3305c0:	429f      	cmp	r7, r3
  3305c2:	d3f1      	bcc.n	3305a8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x314>
  3305c4:	1c27      	adds	r7, r4, #0
  3305c6:	3740      	adds	r7, #64
  3305c8:	1c30      	adds	r0, r6, #0
  3305ca:	1c39      	adds	r1, r7, #0
  3305cc:	f798 fd48 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3305d0:	2301      	movs	r3, #1
  3305d2:	9301      	str	r3, [sp, #4]
  3305d4:	782b      	ldrb	r3, [r5, #0]
  3305d6:	2b00      	cmp	r3, #0
  3305d8:	d10f      	bne.n	3305fa <_ZN4Data12AnimationSet4readEP11IStreamBase+0x366>
  3305da:	1c23      	adds	r3, r4, #0
  3305dc:	3343      	adds	r3, #67
  3305de:	7819      	ldrb	r1, [r3, #0]
  3305e0:	783a      	ldrb	r2, [r7, #0]
  3305e2:	404a      	eors	r2, r1
  3305e4:	703a      	strb	r2, [r7, #0]
  3305e6:	7819      	ldrb	r1, [r3, #0]
  3305e8:	404a      	eors	r2, r1
  3305ea:	701a      	strb	r2, [r3, #0]
  3305ec:	7839      	ldrb	r1, [r7, #0]
  3305ee:	3b01      	subs	r3, #1
  3305f0:	404a      	eors	r2, r1
  3305f2:	703a      	strb	r2, [r7, #0]
  3305f4:	3701      	adds	r7, #1
  3305f6:	429f      	cmp	r7, r3
  3305f8:	d3f1      	bcc.n	3305de <_ZN4Data12AnimationSet4readEP11IStreamBase+0x34a>
  3305fa:	1c27      	adds	r7, r4, #0
  3305fc:	3744      	adds	r7, #68
  3305fe:	1c30      	adds	r0, r6, #0
  330600:	1c39      	adds	r1, r7, #0
  330602:	f798 fd2d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330606:	2301      	movs	r3, #1
  330608:	9301      	str	r3, [sp, #4]
  33060a:	782b      	ldrb	r3, [r5, #0]
  33060c:	2b00      	cmp	r3, #0
  33060e:	d10f      	bne.n	330630 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x39c>
  330610:	1c23      	adds	r3, r4, #0
  330612:	3347      	adds	r3, #71
  330614:	7819      	ldrb	r1, [r3, #0]
  330616:	783a      	ldrb	r2, [r7, #0]
  330618:	404a      	eors	r2, r1
  33061a:	703a      	strb	r2, [r7, #0]
  33061c:	7819      	ldrb	r1, [r3, #0]
  33061e:	404a      	eors	r2, r1
  330620:	701a      	strb	r2, [r3, #0]
  330622:	7839      	ldrb	r1, [r7, #0]
  330624:	3b01      	subs	r3, #1
  330626:	404a      	eors	r2, r1
  330628:	703a      	strb	r2, [r7, #0]
  33062a:	3701      	adds	r7, #1
  33062c:	429f      	cmp	r7, r3
  33062e:	d3f1      	bcc.n	330614 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x380>
  330630:	1c27      	adds	r7, r4, #0
  330632:	3748      	adds	r7, #72
  330634:	1c30      	adds	r0, r6, #0
  330636:	1c39      	adds	r1, r7, #0
  330638:	f798 fd12 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33063c:	2301      	movs	r3, #1
  33063e:	9301      	str	r3, [sp, #4]
  330640:	782b      	ldrb	r3, [r5, #0]
  330642:	2b00      	cmp	r3, #0
  330644:	d10f      	bne.n	330666 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x3d2>
  330646:	1c23      	adds	r3, r4, #0
  330648:	334b      	adds	r3, #75
  33064a:	7819      	ldrb	r1, [r3, #0]
  33064c:	783a      	ldrb	r2, [r7, #0]
  33064e:	404a      	eors	r2, r1
  330650:	703a      	strb	r2, [r7, #0]
  330652:	7819      	ldrb	r1, [r3, #0]
  330654:	404a      	eors	r2, r1
  330656:	701a      	strb	r2, [r3, #0]
  330658:	7839      	ldrb	r1, [r7, #0]
  33065a:	3b01      	subs	r3, #1
  33065c:	404a      	eors	r2, r1
  33065e:	703a      	strb	r2, [r7, #0]
  330660:	3701      	adds	r7, #1
  330662:	429f      	cmp	r7, r3
  330664:	d3f1      	bcc.n	33064a <_ZN4Data12AnimationSet4readEP11IStreamBase+0x3b6>
  330666:	1c27      	adds	r7, r4, #0
  330668:	374c      	adds	r7, #76
  33066a:	1c30      	adds	r0, r6, #0
  33066c:	1c39      	adds	r1, r7, #0
  33066e:	f798 fcf7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330672:	2301      	movs	r3, #1
  330674:	9301      	str	r3, [sp, #4]
  330676:	782b      	ldrb	r3, [r5, #0]
  330678:	2b00      	cmp	r3, #0
  33067a:	d10f      	bne.n	33069c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x408>
  33067c:	1c23      	adds	r3, r4, #0
  33067e:	334f      	adds	r3, #79
  330680:	7819      	ldrb	r1, [r3, #0]
  330682:	783a      	ldrb	r2, [r7, #0]
  330684:	404a      	eors	r2, r1
  330686:	703a      	strb	r2, [r7, #0]
  330688:	7819      	ldrb	r1, [r3, #0]
  33068a:	404a      	eors	r2, r1
  33068c:	701a      	strb	r2, [r3, #0]
  33068e:	7839      	ldrb	r1, [r7, #0]
  330690:	3b01      	subs	r3, #1
  330692:	404a      	eors	r2, r1
  330694:	703a      	strb	r2, [r7, #0]
  330696:	3701      	adds	r7, #1
  330698:	429f      	cmp	r7, r3
  33069a:	d3f1      	bcc.n	330680 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x3ec>
  33069c:	1c27      	adds	r7, r4, #0
  33069e:	3750      	adds	r7, #80
  3306a0:	1c30      	adds	r0, r6, #0
  3306a2:	1c39      	adds	r1, r7, #0
  3306a4:	f798 fcdc 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3306a8:	2301      	movs	r3, #1
  3306aa:	9301      	str	r3, [sp, #4]
  3306ac:	782b      	ldrb	r3, [r5, #0]
  3306ae:	2b00      	cmp	r3, #0
  3306b0:	d10f      	bne.n	3306d2 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x43e>
  3306b2:	1c23      	adds	r3, r4, #0
  3306b4:	3353      	adds	r3, #83
  3306b6:	7819      	ldrb	r1, [r3, #0]
  3306b8:	783a      	ldrb	r2, [r7, #0]
  3306ba:	404a      	eors	r2, r1
  3306bc:	703a      	strb	r2, [r7, #0]
  3306be:	7819      	ldrb	r1, [r3, #0]
  3306c0:	404a      	eors	r2, r1
  3306c2:	701a      	strb	r2, [r3, #0]
  3306c4:	7839      	ldrb	r1, [r7, #0]
  3306c6:	3b01      	subs	r3, #1
  3306c8:	404a      	eors	r2, r1
  3306ca:	703a      	strb	r2, [r7, #0]
  3306cc:	3701      	adds	r7, #1
  3306ce:	429f      	cmp	r7, r3
  3306d0:	d3f1      	bcc.n	3306b6 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x422>
  3306d2:	1c27      	adds	r7, r4, #0
  3306d4:	3754      	adds	r7, #84
  3306d6:	1c30      	adds	r0, r6, #0
  3306d8:	1c39      	adds	r1, r7, #0
  3306da:	f798 fcc1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3306de:	2301      	movs	r3, #1
  3306e0:	9301      	str	r3, [sp, #4]
  3306e2:	782b      	ldrb	r3, [r5, #0]
  3306e4:	2b00      	cmp	r3, #0
  3306e6:	d10f      	bne.n	330708 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x474>
  3306e8:	1c23      	adds	r3, r4, #0
  3306ea:	3357      	adds	r3, #87
  3306ec:	7819      	ldrb	r1, [r3, #0]
  3306ee:	783a      	ldrb	r2, [r7, #0]
  3306f0:	404a      	eors	r2, r1
  3306f2:	703a      	strb	r2, [r7, #0]
  3306f4:	7819      	ldrb	r1, [r3, #0]
  3306f6:	404a      	eors	r2, r1
  3306f8:	701a      	strb	r2, [r3, #0]
  3306fa:	7839      	ldrb	r1, [r7, #0]
  3306fc:	3b01      	subs	r3, #1
  3306fe:	404a      	eors	r2, r1
  330700:	703a      	strb	r2, [r7, #0]
  330702:	3701      	adds	r7, #1
  330704:	429f      	cmp	r7, r3
  330706:	d3f1      	bcc.n	3306ec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x458>
  330708:	1c27      	adds	r7, r4, #0
  33070a:	3758      	adds	r7, #88
  33070c:	1c30      	adds	r0, r6, #0
  33070e:	1c39      	adds	r1, r7, #0
  330710:	f798 fca6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330714:	2301      	movs	r3, #1
  330716:	9301      	str	r3, [sp, #4]
  330718:	782b      	ldrb	r3, [r5, #0]
  33071a:	2b00      	cmp	r3, #0
  33071c:	d10f      	bne.n	33073e <_ZN4Data12AnimationSet4readEP11IStreamBase+0x4aa>
  33071e:	1c23      	adds	r3, r4, #0
  330720:	335b      	adds	r3, #91
  330722:	7819      	ldrb	r1, [r3, #0]
  330724:	783a      	ldrb	r2, [r7, #0]
  330726:	404a      	eors	r2, r1
  330728:	703a      	strb	r2, [r7, #0]
  33072a:	7819      	ldrb	r1, [r3, #0]
  33072c:	404a      	eors	r2, r1
  33072e:	701a      	strb	r2, [r3, #0]
  330730:	7839      	ldrb	r1, [r7, #0]
  330732:	3b01      	subs	r3, #1
  330734:	404a      	eors	r2, r1
  330736:	703a      	strb	r2, [r7, #0]
  330738:	3701      	adds	r7, #1
  33073a:	429f      	cmp	r7, r3
  33073c:	d3f1      	bcc.n	330722 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x48e>
  33073e:	1c27      	adds	r7, r4, #0
  330740:	375c      	adds	r7, #92
  330742:	1c30      	adds	r0, r6, #0
  330744:	1c39      	adds	r1, r7, #0
  330746:	f798 fc8b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33074a:	2301      	movs	r3, #1
  33074c:	9301      	str	r3, [sp, #4]
  33074e:	782b      	ldrb	r3, [r5, #0]
  330750:	2b00      	cmp	r3, #0
  330752:	d10f      	bne.n	330774 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x4e0>
  330754:	1c23      	adds	r3, r4, #0
  330756:	335f      	adds	r3, #95
  330758:	7819      	ldrb	r1, [r3, #0]
  33075a:	783a      	ldrb	r2, [r7, #0]
  33075c:	404a      	eors	r2, r1
  33075e:	703a      	strb	r2, [r7, #0]
  330760:	7819      	ldrb	r1, [r3, #0]
  330762:	404a      	eors	r2, r1
  330764:	701a      	strb	r2, [r3, #0]
  330766:	7839      	ldrb	r1, [r7, #0]
  330768:	3b01      	subs	r3, #1
  33076a:	404a      	eors	r2, r1
  33076c:	703a      	strb	r2, [r7, #0]
  33076e:	3701      	adds	r7, #1
  330770:	429f      	cmp	r7, r3
  330772:	d3f1      	bcc.n	330758 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x4c4>
  330774:	1c27      	adds	r7, r4, #0
  330776:	3760      	adds	r7, #96
  330778:	1c30      	adds	r0, r6, #0
  33077a:	1c39      	adds	r1, r7, #0
  33077c:	f798 fc70 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330780:	2301      	movs	r3, #1
  330782:	9301      	str	r3, [sp, #4]
  330784:	782b      	ldrb	r3, [r5, #0]
  330786:	2b00      	cmp	r3, #0
  330788:	d10f      	bne.n	3307aa <_ZN4Data12AnimationSet4readEP11IStreamBase+0x516>
  33078a:	1c23      	adds	r3, r4, #0
  33078c:	3363      	adds	r3, #99
  33078e:	7819      	ldrb	r1, [r3, #0]
  330790:	783a      	ldrb	r2, [r7, #0]
  330792:	404a      	eors	r2, r1
  330794:	703a      	strb	r2, [r7, #0]
  330796:	7819      	ldrb	r1, [r3, #0]
  330798:	404a      	eors	r2, r1
  33079a:	701a      	strb	r2, [r3, #0]
  33079c:	7839      	ldrb	r1, [r7, #0]
  33079e:	3b01      	subs	r3, #1
  3307a0:	404a      	eors	r2, r1
  3307a2:	703a      	strb	r2, [r7, #0]
  3307a4:	3701      	adds	r7, #1
  3307a6:	429f      	cmp	r7, r3
  3307a8:	d3f1      	bcc.n	33078e <_ZN4Data12AnimationSet4readEP11IStreamBase+0x4fa>
  3307aa:	1c27      	adds	r7, r4, #0
  3307ac:	3764      	adds	r7, #100
  3307ae:	1c30      	adds	r0, r6, #0
  3307b0:	1c39      	adds	r1, r7, #0
  3307b2:	f798 fc55 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3307b6:	2301      	movs	r3, #1
  3307b8:	9301      	str	r3, [sp, #4]
  3307ba:	782b      	ldrb	r3, [r5, #0]
  3307bc:	2b00      	cmp	r3, #0
  3307be:	d10f      	bne.n	3307e0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x54c>
  3307c0:	1c23      	adds	r3, r4, #0
  3307c2:	3367      	adds	r3, #103
  3307c4:	7819      	ldrb	r1, [r3, #0]
  3307c6:	783a      	ldrb	r2, [r7, #0]
  3307c8:	404a      	eors	r2, r1
  3307ca:	703a      	strb	r2, [r7, #0]
  3307cc:	7819      	ldrb	r1, [r3, #0]
  3307ce:	404a      	eors	r2, r1
  3307d0:	701a      	strb	r2, [r3, #0]
  3307d2:	7839      	ldrb	r1, [r7, #0]
  3307d4:	3b01      	subs	r3, #1
  3307d6:	404a      	eors	r2, r1
  3307d8:	703a      	strb	r2, [r7, #0]
  3307da:	3701      	adds	r7, #1
  3307dc:	429f      	cmp	r7, r3
  3307de:	d3f1      	bcc.n	3307c4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x530>
  3307e0:	1c27      	adds	r7, r4, #0
  3307e2:	3768      	adds	r7, #104
  3307e4:	1c30      	adds	r0, r6, #0
  3307e6:	1c39      	adds	r1, r7, #0
  3307e8:	f798 fc3a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3307ec:	2301      	movs	r3, #1
  3307ee:	9301      	str	r3, [sp, #4]
  3307f0:	782b      	ldrb	r3, [r5, #0]
  3307f2:	2b00      	cmp	r3, #0
  3307f4:	d10f      	bne.n	330816 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x582>
  3307f6:	1c23      	adds	r3, r4, #0
  3307f8:	336b      	adds	r3, #107
  3307fa:	7819      	ldrb	r1, [r3, #0]
  3307fc:	783a      	ldrb	r2, [r7, #0]
  3307fe:	404a      	eors	r2, r1
  330800:	703a      	strb	r2, [r7, #0]
  330802:	7819      	ldrb	r1, [r3, #0]
  330804:	404a      	eors	r2, r1
  330806:	701a      	strb	r2, [r3, #0]
  330808:	7839      	ldrb	r1, [r7, #0]
  33080a:	3b01      	subs	r3, #1
  33080c:	404a      	eors	r2, r1
  33080e:	703a      	strb	r2, [r7, #0]
  330810:	3701      	adds	r7, #1
  330812:	429f      	cmp	r7, r3
  330814:	d3f1      	bcc.n	3307fa <_ZN4Data12AnimationSet4readEP11IStreamBase+0x566>
  330816:	1c27      	adds	r7, r4, #0
  330818:	376c      	adds	r7, #108
  33081a:	1c30      	adds	r0, r6, #0
  33081c:	1c39      	adds	r1, r7, #0
  33081e:	f798 fc1f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330822:	2301      	movs	r3, #1
  330824:	9301      	str	r3, [sp, #4]
  330826:	782b      	ldrb	r3, [r5, #0]
  330828:	2b00      	cmp	r3, #0
  33082a:	d10f      	bne.n	33084c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x5b8>
  33082c:	1c23      	adds	r3, r4, #0
  33082e:	336f      	adds	r3, #111
  330830:	7819      	ldrb	r1, [r3, #0]
  330832:	783a      	ldrb	r2, [r7, #0]
  330834:	404a      	eors	r2, r1
  330836:	703a      	strb	r2, [r7, #0]
  330838:	7819      	ldrb	r1, [r3, #0]
  33083a:	404a      	eors	r2, r1
  33083c:	701a      	strb	r2, [r3, #0]
  33083e:	7839      	ldrb	r1, [r7, #0]
  330840:	3b01      	subs	r3, #1
  330842:	404a      	eors	r2, r1
  330844:	703a      	strb	r2, [r7, #0]
  330846:	3701      	adds	r7, #1
  330848:	429f      	cmp	r7, r3
  33084a:	d3f1      	bcc.n	330830 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x59c>
  33084c:	1c27      	adds	r7, r4, #0
  33084e:	3770      	adds	r7, #112
  330850:	1c30      	adds	r0, r6, #0
  330852:	1c39      	adds	r1, r7, #0
  330854:	f798 fc04 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330858:	2301      	movs	r3, #1
  33085a:	9301      	str	r3, [sp, #4]
  33085c:	782b      	ldrb	r3, [r5, #0]
  33085e:	2b00      	cmp	r3, #0
  330860:	d10f      	bne.n	330882 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x5ee>
  330862:	1c23      	adds	r3, r4, #0
  330864:	3373      	adds	r3, #115
  330866:	7819      	ldrb	r1, [r3, #0]
  330868:	783a      	ldrb	r2, [r7, #0]
  33086a:	404a      	eors	r2, r1
  33086c:	703a      	strb	r2, [r7, #0]
  33086e:	7819      	ldrb	r1, [r3, #0]
  330870:	404a      	eors	r2, r1
  330872:	701a      	strb	r2, [r3, #0]
  330874:	7839      	ldrb	r1, [r7, #0]
  330876:	3b01      	subs	r3, #1
  330878:	404a      	eors	r2, r1
  33087a:	703a      	strb	r2, [r7, #0]
  33087c:	3701      	adds	r7, #1
  33087e:	429f      	cmp	r7, r3
  330880:	d3f1      	bcc.n	330866 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x5d2>
  330882:	1c27      	adds	r7, r4, #0
  330884:	3774      	adds	r7, #116
  330886:	1c30      	adds	r0, r6, #0
  330888:	1c39      	adds	r1, r7, #0
  33088a:	f798 fbe9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33088e:	2301      	movs	r3, #1
  330890:	9301      	str	r3, [sp, #4]
  330892:	782b      	ldrb	r3, [r5, #0]
  330894:	2b00      	cmp	r3, #0
  330896:	d10f      	bne.n	3308b8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x624>
  330898:	1c23      	adds	r3, r4, #0
  33089a:	3377      	adds	r3, #119
  33089c:	7819      	ldrb	r1, [r3, #0]
  33089e:	783a      	ldrb	r2, [r7, #0]
  3308a0:	404a      	eors	r2, r1
  3308a2:	703a      	strb	r2, [r7, #0]
  3308a4:	7819      	ldrb	r1, [r3, #0]
  3308a6:	404a      	eors	r2, r1
  3308a8:	701a      	strb	r2, [r3, #0]
  3308aa:	7839      	ldrb	r1, [r7, #0]
  3308ac:	3b01      	subs	r3, #1
  3308ae:	404a      	eors	r2, r1
  3308b0:	703a      	strb	r2, [r7, #0]
  3308b2:	3701      	adds	r7, #1
  3308b4:	429f      	cmp	r7, r3
  3308b6:	d3f1      	bcc.n	33089c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x608>
  3308b8:	1c27      	adds	r7, r4, #0
  3308ba:	3778      	adds	r7, #120
  3308bc:	1c30      	adds	r0, r6, #0
  3308be:	1c39      	adds	r1, r7, #0
  3308c0:	f798 fbce 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3308c4:	2301      	movs	r3, #1
  3308c6:	9301      	str	r3, [sp, #4]
  3308c8:	782b      	ldrb	r3, [r5, #0]
  3308ca:	2b00      	cmp	r3, #0
  3308cc:	d10f      	bne.n	3308ee <_ZN4Data12AnimationSet4readEP11IStreamBase+0x65a>
  3308ce:	1c23      	adds	r3, r4, #0
  3308d0:	337b      	adds	r3, #123
  3308d2:	7819      	ldrb	r1, [r3, #0]
  3308d4:	783a      	ldrb	r2, [r7, #0]
  3308d6:	404a      	eors	r2, r1
  3308d8:	703a      	strb	r2, [r7, #0]
  3308da:	7819      	ldrb	r1, [r3, #0]
  3308dc:	404a      	eors	r2, r1
  3308de:	701a      	strb	r2, [r3, #0]
  3308e0:	7839      	ldrb	r1, [r7, #0]
  3308e2:	3b01      	subs	r3, #1
  3308e4:	404a      	eors	r2, r1
  3308e6:	703a      	strb	r2, [r7, #0]
  3308e8:	3701      	adds	r7, #1
  3308ea:	429f      	cmp	r7, r3
  3308ec:	d3f1      	bcc.n	3308d2 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x63e>
  3308ee:	1c27      	adds	r7, r4, #0
  3308f0:	377c      	adds	r7, #124
  3308f2:	1c30      	adds	r0, r6, #0
  3308f4:	1c39      	adds	r1, r7, #0
  3308f6:	f798 fbb3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3308fa:	2301      	movs	r3, #1
  3308fc:	9301      	str	r3, [sp, #4]
  3308fe:	782b      	ldrb	r3, [r5, #0]
  330900:	2b00      	cmp	r3, #0
  330902:	d10f      	bne.n	330924 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x690>
  330904:	1c23      	adds	r3, r4, #0
  330906:	337f      	adds	r3, #127
  330908:	7819      	ldrb	r1, [r3, #0]
  33090a:	783a      	ldrb	r2, [r7, #0]
  33090c:	404a      	eors	r2, r1
  33090e:	703a      	strb	r2, [r7, #0]
  330910:	7819      	ldrb	r1, [r3, #0]
  330912:	404a      	eors	r2, r1
  330914:	701a      	strb	r2, [r3, #0]
  330916:	7839      	ldrb	r1, [r7, #0]
  330918:	3b01      	subs	r3, #1
  33091a:	404a      	eors	r2, r1
  33091c:	703a      	strb	r2, [r7, #0]
  33091e:	3701      	adds	r7, #1
  330920:	429f      	cmp	r7, r3
  330922:	d3f1      	bcc.n	330908 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x674>
  330924:	1c27      	adds	r7, r4, #0
  330926:	3780      	adds	r7, #128
  330928:	1c30      	adds	r0, r6, #0
  33092a:	1c39      	adds	r1, r7, #0
  33092c:	f798 fb98 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330930:	2301      	movs	r3, #1
  330932:	9301      	str	r3, [sp, #4]
  330934:	782b      	ldrb	r3, [r5, #0]
  330936:	2b00      	cmp	r3, #0
  330938:	d10f      	bne.n	33095a <_ZN4Data12AnimationSet4readEP11IStreamBase+0x6c6>
  33093a:	1c23      	adds	r3, r4, #0
  33093c:	3383      	adds	r3, #131
  33093e:	7819      	ldrb	r1, [r3, #0]
  330940:	783a      	ldrb	r2, [r7, #0]
  330942:	404a      	eors	r2, r1
  330944:	703a      	strb	r2, [r7, #0]
  330946:	7819      	ldrb	r1, [r3, #0]
  330948:	404a      	eors	r2, r1
  33094a:	701a      	strb	r2, [r3, #0]
  33094c:	7839      	ldrb	r1, [r7, #0]
  33094e:	3b01      	subs	r3, #1
  330950:	404a      	eors	r2, r1
  330952:	703a      	strb	r2, [r7, #0]
  330954:	3701      	adds	r7, #1
  330956:	429f      	cmp	r7, r3
  330958:	d3f1      	bcc.n	33093e <_ZN4Data12AnimationSet4readEP11IStreamBase+0x6aa>
  33095a:	1c27      	adds	r7, r4, #0
  33095c:	3784      	adds	r7, #132
  33095e:	1c30      	adds	r0, r6, #0
  330960:	1c39      	adds	r1, r7, #0
  330962:	f798 fb7d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330966:	2301      	movs	r3, #1
  330968:	9301      	str	r3, [sp, #4]
  33096a:	782b      	ldrb	r3, [r5, #0]
  33096c:	2b00      	cmp	r3, #0
  33096e:	d10f      	bne.n	330990 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x6fc>
  330970:	1c23      	adds	r3, r4, #0
  330972:	3387      	adds	r3, #135
  330974:	7819      	ldrb	r1, [r3, #0]
  330976:	783a      	ldrb	r2, [r7, #0]
  330978:	404a      	eors	r2, r1
  33097a:	703a      	strb	r2, [r7, #0]
  33097c:	7819      	ldrb	r1, [r3, #0]
  33097e:	404a      	eors	r2, r1
  330980:	701a      	strb	r2, [r3, #0]
  330982:	7839      	ldrb	r1, [r7, #0]
  330984:	3b01      	subs	r3, #1
  330986:	404a      	eors	r2, r1
  330988:	703a      	strb	r2, [r7, #0]
  33098a:	3701      	adds	r7, #1
  33098c:	429f      	cmp	r7, r3
  33098e:	d3f1      	bcc.n	330974 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x6e0>
  330990:	1c27      	adds	r7, r4, #0
  330992:	3788      	adds	r7, #136
  330994:	1c30      	adds	r0, r6, #0
  330996:	1c39      	adds	r1, r7, #0
  330998:	f798 fb62 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33099c:	2301      	movs	r3, #1
  33099e:	9301      	str	r3, [sp, #4]
  3309a0:	782b      	ldrb	r3, [r5, #0]
  3309a2:	2b00      	cmp	r3, #0
  3309a4:	d10f      	bne.n	3309c6 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x732>
  3309a6:	1c23      	adds	r3, r4, #0
  3309a8:	338b      	adds	r3, #139
  3309aa:	7819      	ldrb	r1, [r3, #0]
  3309ac:	783a      	ldrb	r2, [r7, #0]
  3309ae:	404a      	eors	r2, r1
  3309b0:	703a      	strb	r2, [r7, #0]
  3309b2:	7819      	ldrb	r1, [r3, #0]
  3309b4:	404a      	eors	r2, r1
  3309b6:	701a      	strb	r2, [r3, #0]
  3309b8:	7839      	ldrb	r1, [r7, #0]
  3309ba:	3b01      	subs	r3, #1
  3309bc:	404a      	eors	r2, r1
  3309be:	703a      	strb	r2, [r7, #0]
  3309c0:	3701      	adds	r7, #1
  3309c2:	429f      	cmp	r7, r3
  3309c4:	d3f1      	bcc.n	3309aa <_ZN4Data12AnimationSet4readEP11IStreamBase+0x716>
  3309c6:	1c27      	adds	r7, r4, #0
  3309c8:	378c      	adds	r7, #140
  3309ca:	1c30      	adds	r0, r6, #0
  3309cc:	1c39      	adds	r1, r7, #0
  3309ce:	f798 fb47 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3309d2:	2301      	movs	r3, #1
  3309d4:	9301      	str	r3, [sp, #4]
  3309d6:	782b      	ldrb	r3, [r5, #0]
  3309d8:	2b00      	cmp	r3, #0
  3309da:	d10f      	bne.n	3309fc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x768>
  3309dc:	1c23      	adds	r3, r4, #0
  3309de:	338f      	adds	r3, #143
  3309e0:	7819      	ldrb	r1, [r3, #0]
  3309e2:	783a      	ldrb	r2, [r7, #0]
  3309e4:	404a      	eors	r2, r1
  3309e6:	703a      	strb	r2, [r7, #0]
  3309e8:	7819      	ldrb	r1, [r3, #0]
  3309ea:	404a      	eors	r2, r1
  3309ec:	701a      	strb	r2, [r3, #0]
  3309ee:	7839      	ldrb	r1, [r7, #0]
  3309f0:	3b01      	subs	r3, #1
  3309f2:	404a      	eors	r2, r1
  3309f4:	703a      	strb	r2, [r7, #0]
  3309f6:	3701      	adds	r7, #1
  3309f8:	429f      	cmp	r7, r3
  3309fa:	d3f1      	bcc.n	3309e0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x74c>
  3309fc:	1c27      	adds	r7, r4, #0
  3309fe:	3790      	adds	r7, #144
  330a00:	1c30      	adds	r0, r6, #0
  330a02:	1c39      	adds	r1, r7, #0
  330a04:	f798 fb2c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330a08:	2301      	movs	r3, #1
  330a0a:	9301      	str	r3, [sp, #4]
  330a0c:	782b      	ldrb	r3, [r5, #0]
  330a0e:	2b00      	cmp	r3, #0
  330a10:	d10f      	bne.n	330a32 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x79e>
  330a12:	1c23      	adds	r3, r4, #0
  330a14:	3393      	adds	r3, #147
  330a16:	7819      	ldrb	r1, [r3, #0]
  330a18:	783a      	ldrb	r2, [r7, #0]
  330a1a:	404a      	eors	r2, r1
  330a1c:	703a      	strb	r2, [r7, #0]
  330a1e:	7819      	ldrb	r1, [r3, #0]
  330a20:	404a      	eors	r2, r1
  330a22:	701a      	strb	r2, [r3, #0]
  330a24:	7839      	ldrb	r1, [r7, #0]
  330a26:	3b01      	subs	r3, #1
  330a28:	404a      	eors	r2, r1
  330a2a:	703a      	strb	r2, [r7, #0]
  330a2c:	3701      	adds	r7, #1
  330a2e:	429f      	cmp	r7, r3
  330a30:	d3f1      	bcc.n	330a16 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x782>
  330a32:	1c27      	adds	r7, r4, #0
  330a34:	3794      	adds	r7, #148
  330a36:	1c30      	adds	r0, r6, #0
  330a38:	1c39      	adds	r1, r7, #0
  330a3a:	f798 fb11 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330a3e:	2301      	movs	r3, #1
  330a40:	9301      	str	r3, [sp, #4]
  330a42:	782b      	ldrb	r3, [r5, #0]
  330a44:	2b00      	cmp	r3, #0
  330a46:	d10f      	bne.n	330a68 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x7d4>
  330a48:	1c23      	adds	r3, r4, #0
  330a4a:	3397      	adds	r3, #151
  330a4c:	7819      	ldrb	r1, [r3, #0]
  330a4e:	783a      	ldrb	r2, [r7, #0]
  330a50:	404a      	eors	r2, r1
  330a52:	703a      	strb	r2, [r7, #0]
  330a54:	7819      	ldrb	r1, [r3, #0]
  330a56:	404a      	eors	r2, r1
  330a58:	701a      	strb	r2, [r3, #0]
  330a5a:	7839      	ldrb	r1, [r7, #0]
  330a5c:	3b01      	subs	r3, #1
  330a5e:	404a      	eors	r2, r1
  330a60:	703a      	strb	r2, [r7, #0]
  330a62:	3701      	adds	r7, #1
  330a64:	429f      	cmp	r7, r3
  330a66:	d3f1      	bcc.n	330a4c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x7b8>
  330a68:	1c27      	adds	r7, r4, #0
  330a6a:	3798      	adds	r7, #152
  330a6c:	1c30      	adds	r0, r6, #0
  330a6e:	1c39      	adds	r1, r7, #0
  330a70:	f798 faf6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330a74:	2301      	movs	r3, #1
  330a76:	9301      	str	r3, [sp, #4]
  330a78:	782b      	ldrb	r3, [r5, #0]
  330a7a:	2b00      	cmp	r3, #0
  330a7c:	d10f      	bne.n	330a9e <_ZN4Data12AnimationSet4readEP11IStreamBase+0x80a>
  330a7e:	1c23      	adds	r3, r4, #0
  330a80:	339b      	adds	r3, #155
  330a82:	7819      	ldrb	r1, [r3, #0]
  330a84:	783a      	ldrb	r2, [r7, #0]
  330a86:	404a      	eors	r2, r1
  330a88:	703a      	strb	r2, [r7, #0]
  330a8a:	7819      	ldrb	r1, [r3, #0]
  330a8c:	404a      	eors	r2, r1
  330a8e:	701a      	strb	r2, [r3, #0]
  330a90:	7839      	ldrb	r1, [r7, #0]
  330a92:	3b01      	subs	r3, #1
  330a94:	404a      	eors	r2, r1
  330a96:	703a      	strb	r2, [r7, #0]
  330a98:	3701      	adds	r7, #1
  330a9a:	429f      	cmp	r7, r3
  330a9c:	d3f1      	bcc.n	330a82 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x7ee>
  330a9e:	1c27      	adds	r7, r4, #0
  330aa0:	379c      	adds	r7, #156
  330aa2:	1c30      	adds	r0, r6, #0
  330aa4:	1c39      	adds	r1, r7, #0
  330aa6:	f798 fadb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330aaa:	2301      	movs	r3, #1
  330aac:	9301      	str	r3, [sp, #4]
  330aae:	782b      	ldrb	r3, [r5, #0]
  330ab0:	2b00      	cmp	r3, #0
  330ab2:	d10f      	bne.n	330ad4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x840>
  330ab4:	1c23      	adds	r3, r4, #0
  330ab6:	339f      	adds	r3, #159
  330ab8:	7819      	ldrb	r1, [r3, #0]
  330aba:	783a      	ldrb	r2, [r7, #0]
  330abc:	404a      	eors	r2, r1
  330abe:	703a      	strb	r2, [r7, #0]
  330ac0:	7819      	ldrb	r1, [r3, #0]
  330ac2:	404a      	eors	r2, r1
  330ac4:	701a      	strb	r2, [r3, #0]
  330ac6:	7839      	ldrb	r1, [r7, #0]
  330ac8:	3b01      	subs	r3, #1
  330aca:	404a      	eors	r2, r1
  330acc:	703a      	strb	r2, [r7, #0]
  330ace:	3701      	adds	r7, #1
  330ad0:	429f      	cmp	r7, r3
  330ad2:	d3f1      	bcc.n	330ab8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x824>
  330ad4:	1c27      	adds	r7, r4, #0
  330ad6:	37a0      	adds	r7, #160
  330ad8:	1c30      	adds	r0, r6, #0
  330ada:	1c39      	adds	r1, r7, #0
  330adc:	f798 fac0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330ae0:	2301      	movs	r3, #1
  330ae2:	9301      	str	r3, [sp, #4]
  330ae4:	782b      	ldrb	r3, [r5, #0]
  330ae6:	2b00      	cmp	r3, #0
  330ae8:	d10f      	bne.n	330b0a <_ZN4Data12AnimationSet4readEP11IStreamBase+0x876>
  330aea:	1c23      	adds	r3, r4, #0
  330aec:	33a3      	adds	r3, #163
  330aee:	7819      	ldrb	r1, [r3, #0]
  330af0:	783a      	ldrb	r2, [r7, #0]
  330af2:	404a      	eors	r2, r1
  330af4:	703a      	strb	r2, [r7, #0]
  330af6:	7819      	ldrb	r1, [r3, #0]
  330af8:	404a      	eors	r2, r1
  330afa:	701a      	strb	r2, [r3, #0]
  330afc:	7839      	ldrb	r1, [r7, #0]
  330afe:	3b01      	subs	r3, #1
  330b00:	404a      	eors	r2, r1
  330b02:	703a      	strb	r2, [r7, #0]
  330b04:	3701      	adds	r7, #1
  330b06:	429f      	cmp	r7, r3
  330b08:	d3f1      	bcc.n	330aee <_ZN4Data12AnimationSet4readEP11IStreamBase+0x85a>
  330b0a:	1c27      	adds	r7, r4, #0
  330b0c:	37a4      	adds	r7, #164
  330b0e:	1c30      	adds	r0, r6, #0
  330b10:	1c39      	adds	r1, r7, #0
  330b12:	f798 faa5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330b16:	2301      	movs	r3, #1
  330b18:	9301      	str	r3, [sp, #4]
  330b1a:	782b      	ldrb	r3, [r5, #0]
  330b1c:	2b00      	cmp	r3, #0
  330b1e:	d10f      	bne.n	330b40 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x8ac>
  330b20:	1c23      	adds	r3, r4, #0
  330b22:	33a7      	adds	r3, #167
  330b24:	7819      	ldrb	r1, [r3, #0]
  330b26:	783a      	ldrb	r2, [r7, #0]
  330b28:	404a      	eors	r2, r1
  330b2a:	703a      	strb	r2, [r7, #0]
  330b2c:	7819      	ldrb	r1, [r3, #0]
  330b2e:	404a      	eors	r2, r1
  330b30:	701a      	strb	r2, [r3, #0]
  330b32:	7839      	ldrb	r1, [r7, #0]
  330b34:	3b01      	subs	r3, #1
  330b36:	404a      	eors	r2, r1
  330b38:	703a      	strb	r2, [r7, #0]
  330b3a:	3701      	adds	r7, #1
  330b3c:	429f      	cmp	r7, r3
  330b3e:	d3f1      	bcc.n	330b24 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x890>
  330b40:	1c27      	adds	r7, r4, #0
  330b42:	37a8      	adds	r7, #168
  330b44:	1c30      	adds	r0, r6, #0
  330b46:	1c39      	adds	r1, r7, #0
  330b48:	f798 fa8a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330b4c:	2301      	movs	r3, #1
  330b4e:	9301      	str	r3, [sp, #4]
  330b50:	782b      	ldrb	r3, [r5, #0]
  330b52:	2b00      	cmp	r3, #0
  330b54:	d10f      	bne.n	330b76 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x8e2>
  330b56:	1c23      	adds	r3, r4, #0
  330b58:	33ab      	adds	r3, #171
  330b5a:	7819      	ldrb	r1, [r3, #0]
  330b5c:	783a      	ldrb	r2, [r7, #0]
  330b5e:	404a      	eors	r2, r1
  330b60:	703a      	strb	r2, [r7, #0]
  330b62:	7819      	ldrb	r1, [r3, #0]
  330b64:	404a      	eors	r2, r1
  330b66:	701a      	strb	r2, [r3, #0]
  330b68:	7839      	ldrb	r1, [r7, #0]
  330b6a:	3b01      	subs	r3, #1
  330b6c:	404a      	eors	r2, r1
  330b6e:	703a      	strb	r2, [r7, #0]
  330b70:	3701      	adds	r7, #1
  330b72:	429f      	cmp	r7, r3
  330b74:	d3f1      	bcc.n	330b5a <_ZN4Data12AnimationSet4readEP11IStreamBase+0x8c6>
  330b76:	1c27      	adds	r7, r4, #0
  330b78:	37ac      	adds	r7, #172
  330b7a:	1c30      	adds	r0, r6, #0
  330b7c:	1c39      	adds	r1, r7, #0
  330b7e:	f798 fa6f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330b82:	2301      	movs	r3, #1
  330b84:	9301      	str	r3, [sp, #4]
  330b86:	782b      	ldrb	r3, [r5, #0]
  330b88:	2b00      	cmp	r3, #0
  330b8a:	d10f      	bne.n	330bac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x918>
  330b8c:	1c23      	adds	r3, r4, #0
  330b8e:	33af      	adds	r3, #175
  330b90:	7819      	ldrb	r1, [r3, #0]
  330b92:	783a      	ldrb	r2, [r7, #0]
  330b94:	404a      	eors	r2, r1
  330b96:	703a      	strb	r2, [r7, #0]
  330b98:	7819      	ldrb	r1, [r3, #0]
  330b9a:	404a      	eors	r2, r1
  330b9c:	701a      	strb	r2, [r3, #0]
  330b9e:	7839      	ldrb	r1, [r7, #0]
  330ba0:	3b01      	subs	r3, #1
  330ba2:	404a      	eors	r2, r1
  330ba4:	703a      	strb	r2, [r7, #0]
  330ba6:	3701      	adds	r7, #1
  330ba8:	429f      	cmp	r7, r3
  330baa:	d3f1      	bcc.n	330b90 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x8fc>
  330bac:	1c27      	adds	r7, r4, #0
  330bae:	37b0      	adds	r7, #176
  330bb0:	1c30      	adds	r0, r6, #0
  330bb2:	1c39      	adds	r1, r7, #0
  330bb4:	f798 fa54 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330bb8:	2301      	movs	r3, #1
  330bba:	9301      	str	r3, [sp, #4]
  330bbc:	782b      	ldrb	r3, [r5, #0]
  330bbe:	2b00      	cmp	r3, #0
  330bc0:	d10f      	bne.n	330be2 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x94e>
  330bc2:	1c23      	adds	r3, r4, #0
  330bc4:	33b3      	adds	r3, #179
  330bc6:	7819      	ldrb	r1, [r3, #0]
  330bc8:	783a      	ldrb	r2, [r7, #0]
  330bca:	404a      	eors	r2, r1
  330bcc:	703a      	strb	r2, [r7, #0]
  330bce:	7819      	ldrb	r1, [r3, #0]
  330bd0:	404a      	eors	r2, r1
  330bd2:	701a      	strb	r2, [r3, #0]
  330bd4:	7839      	ldrb	r1, [r7, #0]
  330bd6:	3b01      	subs	r3, #1
  330bd8:	404a      	eors	r2, r1
  330bda:	703a      	strb	r2, [r7, #0]
  330bdc:	3701      	adds	r7, #1
  330bde:	429f      	cmp	r7, r3
  330be0:	d3f1      	bcc.n	330bc6 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x932>
  330be2:	1c27      	adds	r7, r4, #0
  330be4:	37b4      	adds	r7, #180
  330be6:	1c30      	adds	r0, r6, #0
  330be8:	1c39      	adds	r1, r7, #0
  330bea:	f798 fa39 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330bee:	2301      	movs	r3, #1
  330bf0:	9301      	str	r3, [sp, #4]
  330bf2:	782b      	ldrb	r3, [r5, #0]
  330bf4:	2b00      	cmp	r3, #0
  330bf6:	d10f      	bne.n	330c18 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x984>
  330bf8:	1c23      	adds	r3, r4, #0
  330bfa:	33b7      	adds	r3, #183
  330bfc:	7819      	ldrb	r1, [r3, #0]
  330bfe:	783a      	ldrb	r2, [r7, #0]
  330c00:	404a      	eors	r2, r1
  330c02:	703a      	strb	r2, [r7, #0]
  330c04:	7819      	ldrb	r1, [r3, #0]
  330c06:	404a      	eors	r2, r1
  330c08:	701a      	strb	r2, [r3, #0]
  330c0a:	7839      	ldrb	r1, [r7, #0]
  330c0c:	3b01      	subs	r3, #1
  330c0e:	404a      	eors	r2, r1
  330c10:	703a      	strb	r2, [r7, #0]
  330c12:	3701      	adds	r7, #1
  330c14:	429f      	cmp	r7, r3
  330c16:	d3f1      	bcc.n	330bfc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x968>
  330c18:	1c27      	adds	r7, r4, #0
  330c1a:	37b8      	adds	r7, #184
  330c1c:	1c30      	adds	r0, r6, #0
  330c1e:	1c39      	adds	r1, r7, #0
  330c20:	f798 fa1e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330c24:	2301      	movs	r3, #1
  330c26:	9301      	str	r3, [sp, #4]
  330c28:	782b      	ldrb	r3, [r5, #0]
  330c2a:	2b00      	cmp	r3, #0
  330c2c:	d10f      	bne.n	330c4e <_ZN4Data12AnimationSet4readEP11IStreamBase+0x9ba>
  330c2e:	1c23      	adds	r3, r4, #0
  330c30:	33bb      	adds	r3, #187
  330c32:	7819      	ldrb	r1, [r3, #0]
  330c34:	783a      	ldrb	r2, [r7, #0]
  330c36:	404a      	eors	r2, r1
  330c38:	703a      	strb	r2, [r7, #0]
  330c3a:	7819      	ldrb	r1, [r3, #0]
  330c3c:	404a      	eors	r2, r1
  330c3e:	701a      	strb	r2, [r3, #0]
  330c40:	7839      	ldrb	r1, [r7, #0]
  330c42:	3b01      	subs	r3, #1
  330c44:	404a      	eors	r2, r1
  330c46:	703a      	strb	r2, [r7, #0]
  330c48:	3701      	adds	r7, #1
  330c4a:	429f      	cmp	r7, r3
  330c4c:	d3f1      	bcc.n	330c32 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x99e>
  330c4e:	1c27      	adds	r7, r4, #0
  330c50:	37bc      	adds	r7, #188
  330c52:	1c30      	adds	r0, r6, #0
  330c54:	1c39      	adds	r1, r7, #0
  330c56:	f798 fa03 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330c5a:	2301      	movs	r3, #1
  330c5c:	9301      	str	r3, [sp, #4]
  330c5e:	782b      	ldrb	r3, [r5, #0]
  330c60:	2b00      	cmp	r3, #0
  330c62:	d10f      	bne.n	330c84 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x9f0>
  330c64:	1c23      	adds	r3, r4, #0
  330c66:	33bf      	adds	r3, #191
  330c68:	7819      	ldrb	r1, [r3, #0]
  330c6a:	783a      	ldrb	r2, [r7, #0]
  330c6c:	404a      	eors	r2, r1
  330c6e:	703a      	strb	r2, [r7, #0]
  330c70:	7819      	ldrb	r1, [r3, #0]
  330c72:	404a      	eors	r2, r1
  330c74:	701a      	strb	r2, [r3, #0]
  330c76:	7839      	ldrb	r1, [r7, #0]
  330c78:	3b01      	subs	r3, #1
  330c7a:	404a      	eors	r2, r1
  330c7c:	703a      	strb	r2, [r7, #0]
  330c7e:	3701      	adds	r7, #1
  330c80:	429f      	cmp	r7, r3
  330c82:	d3f1      	bcc.n	330c68 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x9d4>
  330c84:	1c27      	adds	r7, r4, #0
  330c86:	37c0      	adds	r7, #192
  330c88:	1c30      	adds	r0, r6, #0
  330c8a:	1c39      	adds	r1, r7, #0
  330c8c:	f798 f9e8 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330c90:	2301      	movs	r3, #1
  330c92:	9301      	str	r3, [sp, #4]
  330c94:	782b      	ldrb	r3, [r5, #0]
  330c96:	2b00      	cmp	r3, #0
  330c98:	d10f      	bne.n	330cba <_ZN4Data12AnimationSet4readEP11IStreamBase+0xa26>
  330c9a:	1c23      	adds	r3, r4, #0
  330c9c:	33c3      	adds	r3, #195
  330c9e:	7819      	ldrb	r1, [r3, #0]
  330ca0:	783a      	ldrb	r2, [r7, #0]
  330ca2:	404a      	eors	r2, r1
  330ca4:	703a      	strb	r2, [r7, #0]
  330ca6:	7819      	ldrb	r1, [r3, #0]
  330ca8:	404a      	eors	r2, r1
  330caa:	701a      	strb	r2, [r3, #0]
  330cac:	7839      	ldrb	r1, [r7, #0]
  330cae:	3b01      	subs	r3, #1
  330cb0:	404a      	eors	r2, r1
  330cb2:	703a      	strb	r2, [r7, #0]
  330cb4:	3701      	adds	r7, #1
  330cb6:	429f      	cmp	r7, r3
  330cb8:	d3f1      	bcc.n	330c9e <_ZN4Data12AnimationSet4readEP11IStreamBase+0xa0a>
  330cba:	1c27      	adds	r7, r4, #0
  330cbc:	37c4      	adds	r7, #196
  330cbe:	1c30      	adds	r0, r6, #0
  330cc0:	1c39      	adds	r1, r7, #0
  330cc2:	f798 f9cd 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330cc6:	2301      	movs	r3, #1
  330cc8:	9301      	str	r3, [sp, #4]
  330cca:	782b      	ldrb	r3, [r5, #0]
  330ccc:	2b00      	cmp	r3, #0
  330cce:	d10f      	bne.n	330cf0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xa5c>
  330cd0:	1c23      	adds	r3, r4, #0
  330cd2:	33c7      	adds	r3, #199
  330cd4:	7819      	ldrb	r1, [r3, #0]
  330cd6:	783a      	ldrb	r2, [r7, #0]
  330cd8:	404a      	eors	r2, r1
  330cda:	703a      	strb	r2, [r7, #0]
  330cdc:	7819      	ldrb	r1, [r3, #0]
  330cde:	404a      	eors	r2, r1
  330ce0:	701a      	strb	r2, [r3, #0]
  330ce2:	7839      	ldrb	r1, [r7, #0]
  330ce4:	3b01      	subs	r3, #1
  330ce6:	404a      	eors	r2, r1
  330ce8:	703a      	strb	r2, [r7, #0]
  330cea:	3701      	adds	r7, #1
  330cec:	429f      	cmp	r7, r3
  330cee:	d3f1      	bcc.n	330cd4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xa40>
  330cf0:	1c27      	adds	r7, r4, #0
  330cf2:	37c8      	adds	r7, #200
  330cf4:	1c30      	adds	r0, r6, #0
  330cf6:	1c39      	adds	r1, r7, #0
  330cf8:	f798 f9b2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330cfc:	2301      	movs	r3, #1
  330cfe:	9301      	str	r3, [sp, #4]
  330d00:	782b      	ldrb	r3, [r5, #0]
  330d02:	2b00      	cmp	r3, #0
  330d04:	d10f      	bne.n	330d26 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xa92>
  330d06:	1c23      	adds	r3, r4, #0
  330d08:	33cb      	adds	r3, #203
  330d0a:	7819      	ldrb	r1, [r3, #0]
  330d0c:	783a      	ldrb	r2, [r7, #0]
  330d0e:	404a      	eors	r2, r1
  330d10:	703a      	strb	r2, [r7, #0]
  330d12:	7819      	ldrb	r1, [r3, #0]
  330d14:	404a      	eors	r2, r1
  330d16:	701a      	strb	r2, [r3, #0]
  330d18:	7839      	ldrb	r1, [r7, #0]
  330d1a:	3b01      	subs	r3, #1
  330d1c:	404a      	eors	r2, r1
  330d1e:	703a      	strb	r2, [r7, #0]
  330d20:	3701      	adds	r7, #1
  330d22:	429f      	cmp	r7, r3
  330d24:	d3f1      	bcc.n	330d0a <_ZN4Data12AnimationSet4readEP11IStreamBase+0xa76>
  330d26:	1c27      	adds	r7, r4, #0
  330d28:	37cc      	adds	r7, #204
  330d2a:	1c30      	adds	r0, r6, #0
  330d2c:	1c39      	adds	r1, r7, #0
  330d2e:	f798 f997 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330d32:	2301      	movs	r3, #1
  330d34:	9301      	str	r3, [sp, #4]
  330d36:	782b      	ldrb	r3, [r5, #0]
  330d38:	2b00      	cmp	r3, #0
  330d3a:	d10f      	bne.n	330d5c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xac8>
  330d3c:	1c23      	adds	r3, r4, #0
  330d3e:	33cf      	adds	r3, #207
  330d40:	7819      	ldrb	r1, [r3, #0]
  330d42:	783a      	ldrb	r2, [r7, #0]
  330d44:	404a      	eors	r2, r1
  330d46:	703a      	strb	r2, [r7, #0]
  330d48:	7819      	ldrb	r1, [r3, #0]
  330d4a:	404a      	eors	r2, r1
  330d4c:	701a      	strb	r2, [r3, #0]
  330d4e:	7839      	ldrb	r1, [r7, #0]
  330d50:	3b01      	subs	r3, #1
  330d52:	404a      	eors	r2, r1
  330d54:	703a      	strb	r2, [r7, #0]
  330d56:	3701      	adds	r7, #1
  330d58:	429f      	cmp	r7, r3
  330d5a:	d3f1      	bcc.n	330d40 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xaac>
  330d5c:	1c27      	adds	r7, r4, #0
  330d5e:	37d0      	adds	r7, #208
  330d60:	1c30      	adds	r0, r6, #0
  330d62:	1c39      	adds	r1, r7, #0
  330d64:	f798 f97c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330d68:	2301      	movs	r3, #1
  330d6a:	9301      	str	r3, [sp, #4]
  330d6c:	782b      	ldrb	r3, [r5, #0]
  330d6e:	2b00      	cmp	r3, #0
  330d70:	d10f      	bne.n	330d92 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xafe>
  330d72:	1c23      	adds	r3, r4, #0
  330d74:	33d3      	adds	r3, #211
  330d76:	7819      	ldrb	r1, [r3, #0]
  330d78:	783a      	ldrb	r2, [r7, #0]
  330d7a:	404a      	eors	r2, r1
  330d7c:	703a      	strb	r2, [r7, #0]
  330d7e:	7819      	ldrb	r1, [r3, #0]
  330d80:	404a      	eors	r2, r1
  330d82:	701a      	strb	r2, [r3, #0]
  330d84:	7839      	ldrb	r1, [r7, #0]
  330d86:	3b01      	subs	r3, #1
  330d88:	404a      	eors	r2, r1
  330d8a:	703a      	strb	r2, [r7, #0]
  330d8c:	3701      	adds	r7, #1
  330d8e:	429f      	cmp	r7, r3
  330d90:	d3f1      	bcc.n	330d76 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xae2>
  330d92:	1c27      	adds	r7, r4, #0
  330d94:	37d4      	adds	r7, #212
  330d96:	1c30      	adds	r0, r6, #0
  330d98:	1c39      	adds	r1, r7, #0
  330d9a:	f798 f961 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330d9e:	2301      	movs	r3, #1
  330da0:	9301      	str	r3, [sp, #4]
  330da2:	782b      	ldrb	r3, [r5, #0]
  330da4:	2b00      	cmp	r3, #0
  330da6:	d10f      	bne.n	330dc8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xb34>
  330da8:	1c23      	adds	r3, r4, #0
  330daa:	33d7      	adds	r3, #215
  330dac:	7819      	ldrb	r1, [r3, #0]
  330dae:	783a      	ldrb	r2, [r7, #0]
  330db0:	404a      	eors	r2, r1
  330db2:	703a      	strb	r2, [r7, #0]
  330db4:	7819      	ldrb	r1, [r3, #0]
  330db6:	404a      	eors	r2, r1
  330db8:	701a      	strb	r2, [r3, #0]
  330dba:	7839      	ldrb	r1, [r7, #0]
  330dbc:	3b01      	subs	r3, #1
  330dbe:	404a      	eors	r2, r1
  330dc0:	703a      	strb	r2, [r7, #0]
  330dc2:	3701      	adds	r7, #1
  330dc4:	429f      	cmp	r7, r3
  330dc6:	d3f1      	bcc.n	330dac <_ZN4Data12AnimationSet4readEP11IStreamBase+0xb18>
  330dc8:	1c27      	adds	r7, r4, #0
  330dca:	37d8      	adds	r7, #216
  330dcc:	1c30      	adds	r0, r6, #0
  330dce:	1c39      	adds	r1, r7, #0
  330dd0:	f798 f946 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330dd4:	2301      	movs	r3, #1
  330dd6:	9301      	str	r3, [sp, #4]
  330dd8:	782b      	ldrb	r3, [r5, #0]
  330dda:	2b00      	cmp	r3, #0
  330ddc:	d10f      	bne.n	330dfe <_ZN4Data12AnimationSet4readEP11IStreamBase+0xb6a>
  330dde:	1c23      	adds	r3, r4, #0
  330de0:	33db      	adds	r3, #219
  330de2:	7819      	ldrb	r1, [r3, #0]
  330de4:	783a      	ldrb	r2, [r7, #0]
  330de6:	404a      	eors	r2, r1
  330de8:	703a      	strb	r2, [r7, #0]
  330dea:	7819      	ldrb	r1, [r3, #0]
  330dec:	404a      	eors	r2, r1
  330dee:	701a      	strb	r2, [r3, #0]
  330df0:	7839      	ldrb	r1, [r7, #0]
  330df2:	3b01      	subs	r3, #1
  330df4:	404a      	eors	r2, r1
  330df6:	703a      	strb	r2, [r7, #0]
  330df8:	3701      	adds	r7, #1
  330dfa:	429f      	cmp	r7, r3
  330dfc:	d3f1      	bcc.n	330de2 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xb4e>
  330dfe:	1c27      	adds	r7, r4, #0
  330e00:	37dc      	adds	r7, #220
  330e02:	1c30      	adds	r0, r6, #0
  330e04:	1c39      	adds	r1, r7, #0
  330e06:	f798 f92b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330e0a:	2301      	movs	r3, #1
  330e0c:	9301      	str	r3, [sp, #4]
  330e0e:	782b      	ldrb	r3, [r5, #0]
  330e10:	2b00      	cmp	r3, #0
  330e12:	d10f      	bne.n	330e34 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xba0>
  330e14:	1c23      	adds	r3, r4, #0
  330e16:	33df      	adds	r3, #223
  330e18:	7819      	ldrb	r1, [r3, #0]
  330e1a:	783a      	ldrb	r2, [r7, #0]
  330e1c:	404a      	eors	r2, r1
  330e1e:	703a      	strb	r2, [r7, #0]
  330e20:	7819      	ldrb	r1, [r3, #0]
  330e22:	404a      	eors	r2, r1
  330e24:	701a      	strb	r2, [r3, #0]
  330e26:	7839      	ldrb	r1, [r7, #0]
  330e28:	3b01      	subs	r3, #1
  330e2a:	404a      	eors	r2, r1
  330e2c:	703a      	strb	r2, [r7, #0]
  330e2e:	3701      	adds	r7, #1
  330e30:	429f      	cmp	r7, r3
  330e32:	d3f1      	bcc.n	330e18 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xb84>
  330e34:	1c27      	adds	r7, r4, #0
  330e36:	37e0      	adds	r7, #224
  330e38:	1c30      	adds	r0, r6, #0
  330e3a:	1c39      	adds	r1, r7, #0
  330e3c:	f798 f910 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330e40:	2301      	movs	r3, #1
  330e42:	9301      	str	r3, [sp, #4]
  330e44:	782b      	ldrb	r3, [r5, #0]
  330e46:	2b00      	cmp	r3, #0
  330e48:	d10f      	bne.n	330e6a <_ZN4Data12AnimationSet4readEP11IStreamBase+0xbd6>
  330e4a:	1c23      	adds	r3, r4, #0
  330e4c:	33e3      	adds	r3, #227
  330e4e:	7819      	ldrb	r1, [r3, #0]
  330e50:	783a      	ldrb	r2, [r7, #0]
  330e52:	404a      	eors	r2, r1
  330e54:	703a      	strb	r2, [r7, #0]
  330e56:	7819      	ldrb	r1, [r3, #0]
  330e58:	404a      	eors	r2, r1
  330e5a:	701a      	strb	r2, [r3, #0]
  330e5c:	7839      	ldrb	r1, [r7, #0]
  330e5e:	3b01      	subs	r3, #1
  330e60:	404a      	eors	r2, r1
  330e62:	703a      	strb	r2, [r7, #0]
  330e64:	3701      	adds	r7, #1
  330e66:	429f      	cmp	r7, r3
  330e68:	d3f1      	bcc.n	330e4e <_ZN4Data12AnimationSet4readEP11IStreamBase+0xbba>
  330e6a:	1c27      	adds	r7, r4, #0
  330e6c:	37e4      	adds	r7, #228
  330e6e:	1c30      	adds	r0, r6, #0
  330e70:	1c39      	adds	r1, r7, #0
  330e72:	f798 f8f5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330e76:	2301      	movs	r3, #1
  330e78:	9301      	str	r3, [sp, #4]
  330e7a:	782b      	ldrb	r3, [r5, #0]
  330e7c:	2b00      	cmp	r3, #0
  330e7e:	d10f      	bne.n	330ea0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xc0c>
  330e80:	1c23      	adds	r3, r4, #0
  330e82:	33e7      	adds	r3, #231
  330e84:	7819      	ldrb	r1, [r3, #0]
  330e86:	783a      	ldrb	r2, [r7, #0]
  330e88:	404a      	eors	r2, r1
  330e8a:	703a      	strb	r2, [r7, #0]
  330e8c:	7819      	ldrb	r1, [r3, #0]
  330e8e:	404a      	eors	r2, r1
  330e90:	701a      	strb	r2, [r3, #0]
  330e92:	7839      	ldrb	r1, [r7, #0]
  330e94:	3b01      	subs	r3, #1
  330e96:	404a      	eors	r2, r1
  330e98:	703a      	strb	r2, [r7, #0]
  330e9a:	3701      	adds	r7, #1
  330e9c:	429f      	cmp	r7, r3
  330e9e:	d3f1      	bcc.n	330e84 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xbf0>
  330ea0:	1c27      	adds	r7, r4, #0
  330ea2:	37e8      	adds	r7, #232
  330ea4:	1c30      	adds	r0, r6, #0
  330ea6:	1c39      	adds	r1, r7, #0
  330ea8:	f798 f8da 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330eac:	2301      	movs	r3, #1
  330eae:	9301      	str	r3, [sp, #4]
  330eb0:	782b      	ldrb	r3, [r5, #0]
  330eb2:	2b00      	cmp	r3, #0
  330eb4:	d10f      	bne.n	330ed6 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xc42>
  330eb6:	1c23      	adds	r3, r4, #0
  330eb8:	33eb      	adds	r3, #235
  330eba:	7819      	ldrb	r1, [r3, #0]
  330ebc:	783a      	ldrb	r2, [r7, #0]
  330ebe:	404a      	eors	r2, r1
  330ec0:	703a      	strb	r2, [r7, #0]
  330ec2:	7819      	ldrb	r1, [r3, #0]
  330ec4:	404a      	eors	r2, r1
  330ec6:	701a      	strb	r2, [r3, #0]
  330ec8:	7839      	ldrb	r1, [r7, #0]
  330eca:	3b01      	subs	r3, #1
  330ecc:	404a      	eors	r2, r1
  330ece:	703a      	strb	r2, [r7, #0]
  330ed0:	3701      	adds	r7, #1
  330ed2:	429f      	cmp	r7, r3
  330ed4:	d3f1      	bcc.n	330eba <_ZN4Data12AnimationSet4readEP11IStreamBase+0xc26>
  330ed6:	1c27      	adds	r7, r4, #0
  330ed8:	37ec      	adds	r7, #236
  330eda:	1c30      	adds	r0, r6, #0
  330edc:	1c39      	adds	r1, r7, #0
  330ede:	f798 f8bf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330ee2:	2301      	movs	r3, #1
  330ee4:	9301      	str	r3, [sp, #4]
  330ee6:	782b      	ldrb	r3, [r5, #0]
  330ee8:	2b00      	cmp	r3, #0
  330eea:	d10f      	bne.n	330f0c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xc78>
  330eec:	1c23      	adds	r3, r4, #0
  330eee:	33ef      	adds	r3, #239
  330ef0:	7819      	ldrb	r1, [r3, #0]
  330ef2:	783a      	ldrb	r2, [r7, #0]
  330ef4:	404a      	eors	r2, r1
  330ef6:	703a      	strb	r2, [r7, #0]
  330ef8:	7819      	ldrb	r1, [r3, #0]
  330efa:	404a      	eors	r2, r1
  330efc:	701a      	strb	r2, [r3, #0]
  330efe:	7839      	ldrb	r1, [r7, #0]
  330f00:	3b01      	subs	r3, #1
  330f02:	404a      	eors	r2, r1
  330f04:	703a      	strb	r2, [r7, #0]
  330f06:	3701      	adds	r7, #1
  330f08:	429f      	cmp	r7, r3
  330f0a:	d3f1      	bcc.n	330ef0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xc5c>
  330f0c:	1c27      	adds	r7, r4, #0
  330f0e:	37f0      	adds	r7, #240
  330f10:	1c30      	adds	r0, r6, #0
  330f12:	1c39      	adds	r1, r7, #0
  330f14:	f798 f8a4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330f18:	2301      	movs	r3, #1
  330f1a:	9301      	str	r3, [sp, #4]
  330f1c:	782b      	ldrb	r3, [r5, #0]
  330f1e:	2b00      	cmp	r3, #0
  330f20:	d10f      	bne.n	330f42 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xcae>
  330f22:	1c23      	adds	r3, r4, #0
  330f24:	33f3      	adds	r3, #243
  330f26:	7819      	ldrb	r1, [r3, #0]
  330f28:	783a      	ldrb	r2, [r7, #0]
  330f2a:	404a      	eors	r2, r1
  330f2c:	703a      	strb	r2, [r7, #0]
  330f2e:	7819      	ldrb	r1, [r3, #0]
  330f30:	404a      	eors	r2, r1
  330f32:	701a      	strb	r2, [r3, #0]
  330f34:	7839      	ldrb	r1, [r7, #0]
  330f36:	3b01      	subs	r3, #1
  330f38:	404a      	eors	r2, r1
  330f3a:	703a      	strb	r2, [r7, #0]
  330f3c:	3701      	adds	r7, #1
  330f3e:	429f      	cmp	r7, r3
  330f40:	d3f1      	bcc.n	330f26 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xc92>
  330f42:	1c27      	adds	r7, r4, #0
  330f44:	37f4      	adds	r7, #244
  330f46:	1c30      	adds	r0, r6, #0
  330f48:	1c39      	adds	r1, r7, #0
  330f4a:	f798 f889 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330f4e:	2301      	movs	r3, #1
  330f50:	9301      	str	r3, [sp, #4]
  330f52:	782b      	ldrb	r3, [r5, #0]
  330f54:	2b00      	cmp	r3, #0
  330f56:	d10f      	bne.n	330f78 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xce4>
  330f58:	1c23      	adds	r3, r4, #0
  330f5a:	33f7      	adds	r3, #247
  330f5c:	7819      	ldrb	r1, [r3, #0]
  330f5e:	783a      	ldrb	r2, [r7, #0]
  330f60:	404a      	eors	r2, r1
  330f62:	703a      	strb	r2, [r7, #0]
  330f64:	7819      	ldrb	r1, [r3, #0]
  330f66:	404a      	eors	r2, r1
  330f68:	701a      	strb	r2, [r3, #0]
  330f6a:	7839      	ldrb	r1, [r7, #0]
  330f6c:	3b01      	subs	r3, #1
  330f6e:	404a      	eors	r2, r1
  330f70:	703a      	strb	r2, [r7, #0]
  330f72:	3701      	adds	r7, #1
  330f74:	429f      	cmp	r7, r3
  330f76:	d3f1      	bcc.n	330f5c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xcc8>
  330f78:	1c27      	adds	r7, r4, #0
  330f7a:	37f8      	adds	r7, #248
  330f7c:	1c30      	adds	r0, r6, #0
  330f7e:	1c39      	adds	r1, r7, #0
  330f80:	f798 f86e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330f84:	2301      	movs	r3, #1
  330f86:	9301      	str	r3, [sp, #4]
  330f88:	782b      	ldrb	r3, [r5, #0]
  330f8a:	2b00      	cmp	r3, #0
  330f8c:	d10f      	bne.n	330fae <_ZN4Data12AnimationSet4readEP11IStreamBase+0xd1a>
  330f8e:	1c23      	adds	r3, r4, #0
  330f90:	33fb      	adds	r3, #251
  330f92:	7819      	ldrb	r1, [r3, #0]
  330f94:	783a      	ldrb	r2, [r7, #0]
  330f96:	404a      	eors	r2, r1
  330f98:	703a      	strb	r2, [r7, #0]
  330f9a:	7819      	ldrb	r1, [r3, #0]
  330f9c:	404a      	eors	r2, r1
  330f9e:	701a      	strb	r2, [r3, #0]
  330fa0:	7839      	ldrb	r1, [r7, #0]
  330fa2:	3b01      	subs	r3, #1
  330fa4:	404a      	eors	r2, r1
  330fa6:	703a      	strb	r2, [r7, #0]
  330fa8:	3701      	adds	r7, #1
  330faa:	429f      	cmp	r7, r3
  330fac:	d3f1      	bcc.n	330f92 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xcfe>
  330fae:	1c27      	adds	r7, r4, #0
  330fb0:	37fc      	adds	r7, #252
  330fb2:	1c30      	adds	r0, r6, #0
  330fb4:	1c39      	adds	r1, r7, #0
  330fb6:	f798 f853 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330fba:	2301      	movs	r3, #1
  330fbc:	9301      	str	r3, [sp, #4]
  330fbe:	782b      	ldrb	r3, [r5, #0]
  330fc0:	2b00      	cmp	r3, #0
  330fc2:	d10f      	bne.n	330fe4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xd50>
  330fc4:	1c23      	adds	r3, r4, #0
  330fc6:	33ff      	adds	r3, #255
  330fc8:	7819      	ldrb	r1, [r3, #0]
  330fca:	783a      	ldrb	r2, [r7, #0]
  330fcc:	404a      	eors	r2, r1
  330fce:	703a      	strb	r2, [r7, #0]
  330fd0:	7819      	ldrb	r1, [r3, #0]
  330fd2:	404a      	eors	r2, r1
  330fd4:	701a      	strb	r2, [r3, #0]
  330fd6:	7839      	ldrb	r1, [r7, #0]
  330fd8:	3b01      	subs	r3, #1
  330fda:	404a      	eors	r2, r1
  330fdc:	703a      	strb	r2, [r7, #0]
  330fde:	3701      	adds	r7, #1
  330fe0:	429f      	cmp	r7, r3
  330fe2:	d3f1      	bcc.n	330fc8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xd34>
  330fe4:	1c67      	adds	r7, r4, #1
  330fe6:	37ff      	adds	r7, #255
  330fe8:	1c30      	adds	r0, r6, #0
  330fea:	1c39      	adds	r1, r7, #0
  330fec:	f798 f838 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330ff0:	2301      	movs	r3, #1
  330ff2:	9301      	str	r3, [sp, #4]
  330ff4:	782b      	ldrb	r3, [r5, #0]
  330ff6:	2b00      	cmp	r3, #0
  330ff8:	d10f      	bne.n	33101a <_ZN4Data12AnimationSet4readEP11IStreamBase+0xd86>
  330ffa:	1d23      	adds	r3, r4, #4
  330ffc:	33ff      	adds	r3, #255
  330ffe:	7819      	ldrb	r1, [r3, #0]
  331000:	783a      	ldrb	r2, [r7, #0]
  331002:	404a      	eors	r2, r1
  331004:	703a      	strb	r2, [r7, #0]
  331006:	7819      	ldrb	r1, [r3, #0]
  331008:	404a      	eors	r2, r1
  33100a:	701a      	strb	r2, [r3, #0]
  33100c:	7839      	ldrb	r1, [r7, #0]
  33100e:	3b01      	subs	r3, #1
  331010:	404a      	eors	r2, r1
  331012:	703a      	strb	r2, [r7, #0]
  331014:	3701      	adds	r7, #1
  331016:	429f      	cmp	r7, r3
  331018:	d3f1      	bcc.n	330ffe <_ZN4Data12AnimationSet4readEP11IStreamBase+0xd6a>
  33101a:	1d67      	adds	r7, r4, #5
  33101c:	37ff      	adds	r7, #255
  33101e:	1c30      	adds	r0, r6, #0
  331020:	1c39      	adds	r1, r7, #0
  331022:	f798 f81d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331026:	2301      	movs	r3, #1
  331028:	9301      	str	r3, [sp, #4]
  33102a:	782b      	ldrb	r3, [r5, #0]
  33102c:	2b00      	cmp	r3, #0
  33102e:	d10f      	bne.n	331050 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xdbc>
  331030:	4ada      	ldr	r2, [pc, #872]	(33139c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1108>)
  331032:	18a3      	adds	r3, r4, r2
  331034:	7819      	ldrb	r1, [r3, #0]
  331036:	783a      	ldrb	r2, [r7, #0]
  331038:	404a      	eors	r2, r1
  33103a:	703a      	strb	r2, [r7, #0]
  33103c:	7819      	ldrb	r1, [r3, #0]
  33103e:	404a      	eors	r2, r1
  331040:	701a      	strb	r2, [r3, #0]
  331042:	7839      	ldrb	r1, [r7, #0]
  331044:	3b01      	subs	r3, #1
  331046:	404a      	eors	r2, r1
  331048:	703a      	strb	r2, [r7, #0]
  33104a:	3701      	adds	r7, #1
  33104c:	429f      	cmp	r7, r3
  33104e:	d3f1      	bcc.n	331034 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xda0>
  331050:	2384      	movs	r3, #132
  331052:	005b      	lsls	r3, r3, #1
  331054:	18e7      	adds	r7, r4, r3
  331056:	1c30      	adds	r0, r6, #0
  331058:	1c39      	adds	r1, r7, #0
  33105a:	f798 f801 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33105e:	2301      	movs	r3, #1
  331060:	9301      	str	r3, [sp, #4]
  331062:	782b      	ldrb	r3, [r5, #0]
  331064:	2b00      	cmp	r3, #0
  331066:	d10f      	bne.n	331088 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xdf4>
  331068:	4acd      	ldr	r2, [pc, #820]	(3313a0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x110c>)
  33106a:	18a3      	adds	r3, r4, r2
  33106c:	7819      	ldrb	r1, [r3, #0]
  33106e:	783a      	ldrb	r2, [r7, #0]
  331070:	404a      	eors	r2, r1
  331072:	703a      	strb	r2, [r7, #0]
  331074:	7819      	ldrb	r1, [r3, #0]
  331076:	404a      	eors	r2, r1
  331078:	701a      	strb	r2, [r3, #0]
  33107a:	7839      	ldrb	r1, [r7, #0]
  33107c:	3b01      	subs	r3, #1
  33107e:	404a      	eors	r2, r1
  331080:	703a      	strb	r2, [r7, #0]
  331082:	3701      	adds	r7, #1
  331084:	429f      	cmp	r7, r3
  331086:	d3f1      	bcc.n	33106c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xdd8>
  331088:	2386      	movs	r3, #134
  33108a:	005b      	lsls	r3, r3, #1
  33108c:	18e7      	adds	r7, r4, r3
  33108e:	1c30      	adds	r0, r6, #0
  331090:	1c39      	adds	r1, r7, #0
  331092:	f797 ffe5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331096:	2301      	movs	r3, #1
  331098:	9301      	str	r3, [sp, #4]
  33109a:	782b      	ldrb	r3, [r5, #0]
  33109c:	2b00      	cmp	r3, #0
  33109e:	d10f      	bne.n	3310c0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xe2c>
  3310a0:	4ac0      	ldr	r2, [pc, #768]	(3313a4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1110>)
  3310a2:	18a3      	adds	r3, r4, r2
  3310a4:	7819      	ldrb	r1, [r3, #0]
  3310a6:	783a      	ldrb	r2, [r7, #0]
  3310a8:	404a      	eors	r2, r1
  3310aa:	703a      	strb	r2, [r7, #0]
  3310ac:	7819      	ldrb	r1, [r3, #0]
  3310ae:	404a      	eors	r2, r1
  3310b0:	701a      	strb	r2, [r3, #0]
  3310b2:	7839      	ldrb	r1, [r7, #0]
  3310b4:	3b01      	subs	r3, #1
  3310b6:	404a      	eors	r2, r1
  3310b8:	703a      	strb	r2, [r7, #0]
  3310ba:	3701      	adds	r7, #1
  3310bc:	429f      	cmp	r7, r3
  3310be:	d3f1      	bcc.n	3310a4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xe10>
  3310c0:	2388      	movs	r3, #136
  3310c2:	005b      	lsls	r3, r3, #1
  3310c4:	18e7      	adds	r7, r4, r3
  3310c6:	1c30      	adds	r0, r6, #0
  3310c8:	1c39      	adds	r1, r7, #0
  3310ca:	f797 ffc9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3310ce:	2301      	movs	r3, #1
  3310d0:	9301      	str	r3, [sp, #4]
  3310d2:	782b      	ldrb	r3, [r5, #0]
  3310d4:	2b00      	cmp	r3, #0
  3310d6:	d10f      	bne.n	3310f8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xe64>
  3310d8:	4ab3      	ldr	r2, [pc, #716]	(3313a8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1114>)
  3310da:	18a3      	adds	r3, r4, r2
  3310dc:	7819      	ldrb	r1, [r3, #0]
  3310de:	783a      	ldrb	r2, [r7, #0]
  3310e0:	404a      	eors	r2, r1
  3310e2:	703a      	strb	r2, [r7, #0]
  3310e4:	7819      	ldrb	r1, [r3, #0]
  3310e6:	404a      	eors	r2, r1
  3310e8:	701a      	strb	r2, [r3, #0]
  3310ea:	7839      	ldrb	r1, [r7, #0]
  3310ec:	3b01      	subs	r3, #1
  3310ee:	404a      	eors	r2, r1
  3310f0:	703a      	strb	r2, [r7, #0]
  3310f2:	3701      	adds	r7, #1
  3310f4:	429f      	cmp	r7, r3
  3310f6:	d3f1      	bcc.n	3310dc <_ZN4Data12AnimationSet4readEP11IStreamBase+0xe48>
  3310f8:	238a      	movs	r3, #138
  3310fa:	005b      	lsls	r3, r3, #1
  3310fc:	18e7      	adds	r7, r4, r3
  3310fe:	1c30      	adds	r0, r6, #0
  331100:	1c39      	adds	r1, r7, #0
  331102:	f797 ffad 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331106:	2301      	movs	r3, #1
  331108:	9301      	str	r3, [sp, #4]
  33110a:	782b      	ldrb	r3, [r5, #0]
  33110c:	2b00      	cmp	r3, #0
  33110e:	d10f      	bne.n	331130 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xe9c>
  331110:	4aa6      	ldr	r2, [pc, #664]	(3313ac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1118>)
  331112:	18a3      	adds	r3, r4, r2
  331114:	7819      	ldrb	r1, [r3, #0]
  331116:	783a      	ldrb	r2, [r7, #0]
  331118:	404a      	eors	r2, r1
  33111a:	703a      	strb	r2, [r7, #0]
  33111c:	7819      	ldrb	r1, [r3, #0]
  33111e:	404a      	eors	r2, r1
  331120:	701a      	strb	r2, [r3, #0]
  331122:	7839      	ldrb	r1, [r7, #0]
  331124:	3b01      	subs	r3, #1
  331126:	404a      	eors	r2, r1
  331128:	703a      	strb	r2, [r7, #0]
  33112a:	3701      	adds	r7, #1
  33112c:	429f      	cmp	r7, r3
  33112e:	d3f1      	bcc.n	331114 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xe80>
  331130:	238c      	movs	r3, #140
  331132:	005b      	lsls	r3, r3, #1
  331134:	18e7      	adds	r7, r4, r3
  331136:	1c30      	adds	r0, r6, #0
  331138:	1c39      	adds	r1, r7, #0
  33113a:	f797 ff91 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33113e:	2301      	movs	r3, #1
  331140:	9301      	str	r3, [sp, #4]
  331142:	782b      	ldrb	r3, [r5, #0]
  331144:	2b00      	cmp	r3, #0
  331146:	d10f      	bne.n	331168 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xed4>
  331148:	4a99      	ldr	r2, [pc, #612]	(3313b0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x111c>)
  33114a:	18a3      	adds	r3, r4, r2
  33114c:	7819      	ldrb	r1, [r3, #0]
  33114e:	783a      	ldrb	r2, [r7, #0]
  331150:	404a      	eors	r2, r1
  331152:	703a      	strb	r2, [r7, #0]
  331154:	7819      	ldrb	r1, [r3, #0]
  331156:	404a      	eors	r2, r1
  331158:	701a      	strb	r2, [r3, #0]
  33115a:	7839      	ldrb	r1, [r7, #0]
  33115c:	3b01      	subs	r3, #1
  33115e:	404a      	eors	r2, r1
  331160:	703a      	strb	r2, [r7, #0]
  331162:	3701      	adds	r7, #1
  331164:	429f      	cmp	r7, r3
  331166:	d3f1      	bcc.n	33114c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xeb8>
  331168:	238e      	movs	r3, #142
  33116a:	005b      	lsls	r3, r3, #1
  33116c:	18e7      	adds	r7, r4, r3
  33116e:	1c30      	adds	r0, r6, #0
  331170:	1c39      	adds	r1, r7, #0
  331172:	f797 ff75 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331176:	2301      	movs	r3, #1
  331178:	9301      	str	r3, [sp, #4]
  33117a:	782b      	ldrb	r3, [r5, #0]
  33117c:	2b00      	cmp	r3, #0
  33117e:	d10f      	bne.n	3311a0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xf0c>
  331180:	4a8c      	ldr	r2, [pc, #560]	(3313b4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1120>)
  331182:	18a3      	adds	r3, r4, r2
  331184:	7819      	ldrb	r1, [r3, #0]
  331186:	783a      	ldrb	r2, [r7, #0]
  331188:	404a      	eors	r2, r1
  33118a:	703a      	strb	r2, [r7, #0]
  33118c:	7819      	ldrb	r1, [r3, #0]
  33118e:	404a      	eors	r2, r1
  331190:	701a      	strb	r2, [r3, #0]
  331192:	7839      	ldrb	r1, [r7, #0]
  331194:	3b01      	subs	r3, #1
  331196:	404a      	eors	r2, r1
  331198:	703a      	strb	r2, [r7, #0]
  33119a:	3701      	adds	r7, #1
  33119c:	429f      	cmp	r7, r3
  33119e:	d3f1      	bcc.n	331184 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xef0>
  3311a0:	2390      	movs	r3, #144
  3311a2:	005b      	lsls	r3, r3, #1
  3311a4:	18e7      	adds	r7, r4, r3
  3311a6:	1c30      	adds	r0, r6, #0
  3311a8:	1c39      	adds	r1, r7, #0
  3311aa:	f797 ff59 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3311ae:	2301      	movs	r3, #1
  3311b0:	9301      	str	r3, [sp, #4]
  3311b2:	782b      	ldrb	r3, [r5, #0]
  3311b4:	2b00      	cmp	r3, #0
  3311b6:	d10f      	bne.n	3311d8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xf44>
  3311b8:	4a7f      	ldr	r2, [pc, #508]	(3313b8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1124>)
  3311ba:	18a3      	adds	r3, r4, r2
  3311bc:	7819      	ldrb	r1, [r3, #0]
  3311be:	783a      	ldrb	r2, [r7, #0]
  3311c0:	404a      	eors	r2, r1
  3311c2:	703a      	strb	r2, [r7, #0]
  3311c4:	7819      	ldrb	r1, [r3, #0]
  3311c6:	404a      	eors	r2, r1
  3311c8:	701a      	strb	r2, [r3, #0]
  3311ca:	7839      	ldrb	r1, [r7, #0]
  3311cc:	3b01      	subs	r3, #1
  3311ce:	404a      	eors	r2, r1
  3311d0:	703a      	strb	r2, [r7, #0]
  3311d2:	3701      	adds	r7, #1
  3311d4:	429f      	cmp	r7, r3
  3311d6:	d3f1      	bcc.n	3311bc <_ZN4Data12AnimationSet4readEP11IStreamBase+0xf28>
  3311d8:	2392      	movs	r3, #146
  3311da:	005b      	lsls	r3, r3, #1
  3311dc:	18e7      	adds	r7, r4, r3
  3311de:	1c30      	adds	r0, r6, #0
  3311e0:	1c39      	adds	r1, r7, #0
  3311e2:	f797 ff3d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3311e6:	2301      	movs	r3, #1
  3311e8:	9301      	str	r3, [sp, #4]
  3311ea:	782b      	ldrb	r3, [r5, #0]
  3311ec:	2b00      	cmp	r3, #0
  3311ee:	d10f      	bne.n	331210 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xf7c>
  3311f0:	4a72      	ldr	r2, [pc, #456]	(3313bc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1128>)
  3311f2:	18a3      	adds	r3, r4, r2
  3311f4:	7819      	ldrb	r1, [r3, #0]
  3311f6:	783a      	ldrb	r2, [r7, #0]
  3311f8:	404a      	eors	r2, r1
  3311fa:	703a      	strb	r2, [r7, #0]
  3311fc:	7819      	ldrb	r1, [r3, #0]
  3311fe:	404a      	eors	r2, r1
  331200:	701a      	strb	r2, [r3, #0]
  331202:	7839      	ldrb	r1, [r7, #0]
  331204:	3b01      	subs	r3, #1
  331206:	404a      	eors	r2, r1
  331208:	703a      	strb	r2, [r7, #0]
  33120a:	3701      	adds	r7, #1
  33120c:	429f      	cmp	r7, r3
  33120e:	d3f1      	bcc.n	3311f4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xf60>
  331210:	2394      	movs	r3, #148
  331212:	005b      	lsls	r3, r3, #1
  331214:	18e7      	adds	r7, r4, r3
  331216:	1c30      	adds	r0, r6, #0
  331218:	1c39      	adds	r1, r7, #0
  33121a:	f797 ff21 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33121e:	2301      	movs	r3, #1
  331220:	9301      	str	r3, [sp, #4]
  331222:	782b      	ldrb	r3, [r5, #0]
  331224:	2b00      	cmp	r3, #0
  331226:	d10f      	bne.n	331248 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xfb4>
  331228:	4a65      	ldr	r2, [pc, #404]	(3313c0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x112c>)
  33122a:	18a3      	adds	r3, r4, r2
  33122c:	7819      	ldrb	r1, [r3, #0]
  33122e:	783a      	ldrb	r2, [r7, #0]
  331230:	404a      	eors	r2, r1
  331232:	703a      	strb	r2, [r7, #0]
  331234:	7819      	ldrb	r1, [r3, #0]
  331236:	404a      	eors	r2, r1
  331238:	701a      	strb	r2, [r3, #0]
  33123a:	7839      	ldrb	r1, [r7, #0]
  33123c:	3b01      	subs	r3, #1
  33123e:	404a      	eors	r2, r1
  331240:	703a      	strb	r2, [r7, #0]
  331242:	3701      	adds	r7, #1
  331244:	429f      	cmp	r7, r3
  331246:	d3f1      	bcc.n	33122c <_ZN4Data12AnimationSet4readEP11IStreamBase+0xf98>
  331248:	2396      	movs	r3, #150
  33124a:	005b      	lsls	r3, r3, #1
  33124c:	18e7      	adds	r7, r4, r3
  33124e:	1c30      	adds	r0, r6, #0
  331250:	1c39      	adds	r1, r7, #0
  331252:	f797 ff05 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331256:	2301      	movs	r3, #1
  331258:	9301      	str	r3, [sp, #4]
  33125a:	782b      	ldrb	r3, [r5, #0]
  33125c:	2b00      	cmp	r3, #0
  33125e:	d10f      	bne.n	331280 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xfec>
  331260:	4a58      	ldr	r2, [pc, #352]	(3313c4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1130>)
  331262:	18a3      	adds	r3, r4, r2
  331264:	7819      	ldrb	r1, [r3, #0]
  331266:	783a      	ldrb	r2, [r7, #0]
  331268:	404a      	eors	r2, r1
  33126a:	703a      	strb	r2, [r7, #0]
  33126c:	7819      	ldrb	r1, [r3, #0]
  33126e:	404a      	eors	r2, r1
  331270:	701a      	strb	r2, [r3, #0]
  331272:	7839      	ldrb	r1, [r7, #0]
  331274:	3b01      	subs	r3, #1
  331276:	404a      	eors	r2, r1
  331278:	703a      	strb	r2, [r7, #0]
  33127a:	3701      	adds	r7, #1
  33127c:	429f      	cmp	r7, r3
  33127e:	d3f1      	bcc.n	331264 <_ZN4Data12AnimationSet4readEP11IStreamBase+0xfd0>
  331280:	2398      	movs	r3, #152
  331282:	005b      	lsls	r3, r3, #1
  331284:	18e7      	adds	r7, r4, r3
  331286:	1c30      	adds	r0, r6, #0
  331288:	1c39      	adds	r1, r7, #0
  33128a:	f797 fee9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33128e:	2301      	movs	r3, #1
  331290:	9301      	str	r3, [sp, #4]
  331292:	782b      	ldrb	r3, [r5, #0]
  331294:	2b00      	cmp	r3, #0
  331296:	d10f      	bne.n	3312b8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1024>
  331298:	4a4b      	ldr	r2, [pc, #300]	(3313c8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1134>)
  33129a:	18a3      	adds	r3, r4, r2
  33129c:	7819      	ldrb	r1, [r3, #0]
  33129e:	783a      	ldrb	r2, [r7, #0]
  3312a0:	404a      	eors	r2, r1
  3312a2:	703a      	strb	r2, [r7, #0]
  3312a4:	7819      	ldrb	r1, [r3, #0]
  3312a6:	404a      	eors	r2, r1
  3312a8:	701a      	strb	r2, [r3, #0]
  3312aa:	7839      	ldrb	r1, [r7, #0]
  3312ac:	3b01      	subs	r3, #1
  3312ae:	404a      	eors	r2, r1
  3312b0:	703a      	strb	r2, [r7, #0]
  3312b2:	3701      	adds	r7, #1
  3312b4:	429f      	cmp	r7, r3
  3312b6:	d3f1      	bcc.n	33129c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1008>
  3312b8:	239a      	movs	r3, #154
  3312ba:	005b      	lsls	r3, r3, #1
  3312bc:	18e7      	adds	r7, r4, r3
  3312be:	1c30      	adds	r0, r6, #0
  3312c0:	1c39      	adds	r1, r7, #0
  3312c2:	f797 fecd 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3312c6:	2301      	movs	r3, #1
  3312c8:	9301      	str	r3, [sp, #4]
  3312ca:	782b      	ldrb	r3, [r5, #0]
  3312cc:	2b00      	cmp	r3, #0
  3312ce:	d10f      	bne.n	3312f0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x105c>
  3312d0:	4a3e      	ldr	r2, [pc, #248]	(3313cc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1138>)
  3312d2:	18a3      	adds	r3, r4, r2
  3312d4:	7819      	ldrb	r1, [r3, #0]
  3312d6:	783a      	ldrb	r2, [r7, #0]
  3312d8:	404a      	eors	r2, r1
  3312da:	703a      	strb	r2, [r7, #0]
  3312dc:	7819      	ldrb	r1, [r3, #0]
  3312de:	404a      	eors	r2, r1
  3312e0:	701a      	strb	r2, [r3, #0]
  3312e2:	7839      	ldrb	r1, [r7, #0]
  3312e4:	3b01      	subs	r3, #1
  3312e6:	404a      	eors	r2, r1
  3312e8:	703a      	strb	r2, [r7, #0]
  3312ea:	3701      	adds	r7, #1
  3312ec:	429f      	cmp	r7, r3
  3312ee:	d3f1      	bcc.n	3312d4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1040>
  3312f0:	239c      	movs	r3, #156
  3312f2:	005b      	lsls	r3, r3, #1
  3312f4:	18e7      	adds	r7, r4, r3
  3312f6:	1c30      	adds	r0, r6, #0
  3312f8:	1c39      	adds	r1, r7, #0
  3312fa:	f797 feb1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3312fe:	2301      	movs	r3, #1
  331300:	9301      	str	r3, [sp, #4]
  331302:	782b      	ldrb	r3, [r5, #0]
  331304:	2b00      	cmp	r3, #0
  331306:	d10f      	bne.n	331328 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1094>
  331308:	4a31      	ldr	r2, [pc, #196]	(3313d0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x113c>)
  33130a:	18a3      	adds	r3, r4, r2
  33130c:	7819      	ldrb	r1, [r3, #0]
  33130e:	783a      	ldrb	r2, [r7, #0]
  331310:	404a      	eors	r2, r1
  331312:	703a      	strb	r2, [r7, #0]
  331314:	7819      	ldrb	r1, [r3, #0]
  331316:	404a      	eors	r2, r1
  331318:	701a      	strb	r2, [r3, #0]
  33131a:	7839      	ldrb	r1, [r7, #0]
  33131c:	3b01      	subs	r3, #1
  33131e:	404a      	eors	r2, r1
  331320:	703a      	strb	r2, [r7, #0]
  331322:	3701      	adds	r7, #1
  331324:	429f      	cmp	r7, r3
  331326:	d3f1      	bcc.n	33130c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1078>
  331328:	239e      	movs	r3, #158
  33132a:	005b      	lsls	r3, r3, #1
  33132c:	18e7      	adds	r7, r4, r3
  33132e:	1c30      	adds	r0, r6, #0
  331330:	1c39      	adds	r1, r7, #0
  331332:	f797 fe95 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331336:	2301      	movs	r3, #1
  331338:	9301      	str	r3, [sp, #4]
  33133a:	782b      	ldrb	r3, [r5, #0]
  33133c:	2b00      	cmp	r3, #0
  33133e:	d10f      	bne.n	331360 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x10cc>
  331340:	4a24      	ldr	r2, [pc, #144]	(3313d4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1140>)
  331342:	18a3      	adds	r3, r4, r2
  331344:	7819      	ldrb	r1, [r3, #0]
  331346:	783a      	ldrb	r2, [r7, #0]
  331348:	404a      	eors	r2, r1
  33134a:	703a      	strb	r2, [r7, #0]
  33134c:	7819      	ldrb	r1, [r3, #0]
  33134e:	404a      	eors	r2, r1
  331350:	701a      	strb	r2, [r3, #0]
  331352:	7839      	ldrb	r1, [r7, #0]
  331354:	3b01      	subs	r3, #1
  331356:	404a      	eors	r2, r1
  331358:	703a      	strb	r2, [r7, #0]
  33135a:	3701      	adds	r7, #1
  33135c:	429f      	cmp	r7, r3
  33135e:	d3f1      	bcc.n	331344 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x10b0>
  331360:	23a0      	movs	r3, #160
  331362:	005b      	lsls	r3, r3, #1
  331364:	18e7      	adds	r7, r4, r3
  331366:	1c30      	adds	r0, r6, #0
  331368:	1c39      	adds	r1, r7, #0
  33136a:	f797 fe79 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33136e:	2301      	movs	r3, #1
  331370:	9301      	str	r3, [sp, #4]
  331372:	782b      	ldrb	r3, [r5, #0]
  331374:	2b00      	cmp	r3, #0
  331376:	d131      	bne.n	3313dc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1148>
  331378:	4a17      	ldr	r2, [pc, #92]	(3313d8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1144>)
  33137a:	18a3      	adds	r3, r4, r2
  33137c:	7819      	ldrb	r1, [r3, #0]
  33137e:	783a      	ldrb	r2, [r7, #0]
  331380:	404a      	eors	r2, r1
  331382:	703a      	strb	r2, [r7, #0]
  331384:	7819      	ldrb	r1, [r3, #0]
  331386:	404a      	eors	r2, r1
  331388:	701a      	strb	r2, [r3, #0]
  33138a:	7839      	ldrb	r1, [r7, #0]
  33138c:	3b01      	subs	r3, #1
  33138e:	404a      	eors	r2, r1
  331390:	703a      	strb	r2, [r7, #0]
  331392:	3701      	adds	r7, #1
  331394:	429f      	cmp	r7, r3
  331396:	d3f1      	bcc.n	33137c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x10e8>
  331398:	e020      	b.n	3313dc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1148>
  33139a:	46c0      	nop			(mov r8, r8)
  33139c:	00000107 	.word	0x00000107
  3313a0:	0000010b 	.word	0x0000010b
  3313a4:	0000010f 	.word	0x0000010f
  3313a8:	00000113 	.word	0x00000113
  3313ac:	00000117 	.word	0x00000117
  3313b0:	0000011b 	.word	0x0000011b
  3313b4:	0000011f 	.word	0x0000011f
  3313b8:	00000123 	.word	0x00000123
  3313bc:	00000127 	.word	0x00000127
  3313c0:	0000012b 	.word	0x0000012b
  3313c4:	0000012f 	.word	0x0000012f
  3313c8:	00000133 	.word	0x00000133
  3313cc:	00000137 	.word	0x00000137
  3313d0:	0000013b 	.word	0x0000013b
  3313d4:	0000013f 	.word	0x0000013f
  3313d8:	00000143 	.word	0x00000143
  3313dc:	23a2      	movs	r3, #162
  3313de:	005b      	lsls	r3, r3, #1
  3313e0:	18e7      	adds	r7, r4, r3
  3313e2:	1c30      	adds	r0, r6, #0
  3313e4:	1c39      	adds	r1, r7, #0
  3313e6:	f797 fe3b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3313ea:	2301      	movs	r3, #1
  3313ec:	9301      	str	r3, [sp, #4]
  3313ee:	782b      	ldrb	r3, [r5, #0]
  3313f0:	2b00      	cmp	r3, #0
  3313f2:	d10f      	bne.n	331414 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1180>
  3313f4:	4ada      	ldr	r2, [pc, #872]	(331760 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14cc>)
  3313f6:	18a3      	adds	r3, r4, r2
  3313f8:	7819      	ldrb	r1, [r3, #0]
  3313fa:	783a      	ldrb	r2, [r7, #0]
  3313fc:	404a      	eors	r2, r1
  3313fe:	703a      	strb	r2, [r7, #0]
  331400:	7819      	ldrb	r1, [r3, #0]
  331402:	404a      	eors	r2, r1
  331404:	701a      	strb	r2, [r3, #0]
  331406:	7839      	ldrb	r1, [r7, #0]
  331408:	3b01      	subs	r3, #1
  33140a:	404a      	eors	r2, r1
  33140c:	703a      	strb	r2, [r7, #0]
  33140e:	3701      	adds	r7, #1
  331410:	429f      	cmp	r7, r3
  331412:	d3f1      	bcc.n	3313f8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1164>
  331414:	23a4      	movs	r3, #164
  331416:	005b      	lsls	r3, r3, #1
  331418:	18e7      	adds	r7, r4, r3
  33141a:	1c30      	adds	r0, r6, #0
  33141c:	1c39      	adds	r1, r7, #0
  33141e:	f797 fe1f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331422:	2301      	movs	r3, #1
  331424:	9301      	str	r3, [sp, #4]
  331426:	782b      	ldrb	r3, [r5, #0]
  331428:	2b00      	cmp	r3, #0
  33142a:	d10f      	bne.n	33144c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x11b8>
  33142c:	4acd      	ldr	r2, [pc, #820]	(331764 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14d0>)
  33142e:	18a3      	adds	r3, r4, r2
  331430:	7819      	ldrb	r1, [r3, #0]
  331432:	783a      	ldrb	r2, [r7, #0]
  331434:	404a      	eors	r2, r1
  331436:	703a      	strb	r2, [r7, #0]
  331438:	7819      	ldrb	r1, [r3, #0]
  33143a:	404a      	eors	r2, r1
  33143c:	701a      	strb	r2, [r3, #0]
  33143e:	7839      	ldrb	r1, [r7, #0]
  331440:	3b01      	subs	r3, #1
  331442:	404a      	eors	r2, r1
  331444:	703a      	strb	r2, [r7, #0]
  331446:	3701      	adds	r7, #1
  331448:	429f      	cmp	r7, r3
  33144a:	d3f1      	bcc.n	331430 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x119c>
  33144c:	23a6      	movs	r3, #166
  33144e:	005b      	lsls	r3, r3, #1
  331450:	18e7      	adds	r7, r4, r3
  331452:	1c30      	adds	r0, r6, #0
  331454:	1c39      	adds	r1, r7, #0
  331456:	f797 fe03 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33145a:	2301      	movs	r3, #1
  33145c:	9301      	str	r3, [sp, #4]
  33145e:	782b      	ldrb	r3, [r5, #0]
  331460:	2b00      	cmp	r3, #0
  331462:	d10f      	bne.n	331484 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x11f0>
  331464:	4ac0      	ldr	r2, [pc, #768]	(331768 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14d4>)
  331466:	18a3      	adds	r3, r4, r2
  331468:	7819      	ldrb	r1, [r3, #0]
  33146a:	783a      	ldrb	r2, [r7, #0]
  33146c:	404a      	eors	r2, r1
  33146e:	703a      	strb	r2, [r7, #0]
  331470:	7819      	ldrb	r1, [r3, #0]
  331472:	404a      	eors	r2, r1
  331474:	701a      	strb	r2, [r3, #0]
  331476:	7839      	ldrb	r1, [r7, #0]
  331478:	3b01      	subs	r3, #1
  33147a:	404a      	eors	r2, r1
  33147c:	703a      	strb	r2, [r7, #0]
  33147e:	3701      	adds	r7, #1
  331480:	429f      	cmp	r7, r3
  331482:	d3f1      	bcc.n	331468 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x11d4>
  331484:	23a8      	movs	r3, #168
  331486:	005b      	lsls	r3, r3, #1
  331488:	18e7      	adds	r7, r4, r3
  33148a:	1c30      	adds	r0, r6, #0
  33148c:	1c39      	adds	r1, r7, #0
  33148e:	f797 fde7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331492:	2301      	movs	r3, #1
  331494:	9301      	str	r3, [sp, #4]
  331496:	782b      	ldrb	r3, [r5, #0]
  331498:	2b00      	cmp	r3, #0
  33149a:	d10f      	bne.n	3314bc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1228>
  33149c:	4ab3      	ldr	r2, [pc, #716]	(33176c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14d8>)
  33149e:	18a3      	adds	r3, r4, r2
  3314a0:	7819      	ldrb	r1, [r3, #0]
  3314a2:	783a      	ldrb	r2, [r7, #0]
  3314a4:	404a      	eors	r2, r1
  3314a6:	703a      	strb	r2, [r7, #0]
  3314a8:	7819      	ldrb	r1, [r3, #0]
  3314aa:	404a      	eors	r2, r1
  3314ac:	701a      	strb	r2, [r3, #0]
  3314ae:	7839      	ldrb	r1, [r7, #0]
  3314b0:	3b01      	subs	r3, #1
  3314b2:	404a      	eors	r2, r1
  3314b4:	703a      	strb	r2, [r7, #0]
  3314b6:	3701      	adds	r7, #1
  3314b8:	429f      	cmp	r7, r3
  3314ba:	d3f1      	bcc.n	3314a0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x120c>
  3314bc:	23aa      	movs	r3, #170
  3314be:	005b      	lsls	r3, r3, #1
  3314c0:	18e7      	adds	r7, r4, r3
  3314c2:	1c30      	adds	r0, r6, #0
  3314c4:	1c39      	adds	r1, r7, #0
  3314c6:	f797 fdcb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3314ca:	2301      	movs	r3, #1
  3314cc:	9301      	str	r3, [sp, #4]
  3314ce:	782b      	ldrb	r3, [r5, #0]
  3314d0:	2b00      	cmp	r3, #0
  3314d2:	d10f      	bne.n	3314f4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1260>
  3314d4:	4aa6      	ldr	r2, [pc, #664]	(331770 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14dc>)
  3314d6:	18a3      	adds	r3, r4, r2
  3314d8:	7819      	ldrb	r1, [r3, #0]
  3314da:	783a      	ldrb	r2, [r7, #0]
  3314dc:	404a      	eors	r2, r1
  3314de:	703a      	strb	r2, [r7, #0]
  3314e0:	7819      	ldrb	r1, [r3, #0]
  3314e2:	404a      	eors	r2, r1
  3314e4:	701a      	strb	r2, [r3, #0]
  3314e6:	7839      	ldrb	r1, [r7, #0]
  3314e8:	3b01      	subs	r3, #1
  3314ea:	404a      	eors	r2, r1
  3314ec:	703a      	strb	r2, [r7, #0]
  3314ee:	3701      	adds	r7, #1
  3314f0:	429f      	cmp	r7, r3
  3314f2:	d3f1      	bcc.n	3314d8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1244>
  3314f4:	23ac      	movs	r3, #172
  3314f6:	005b      	lsls	r3, r3, #1
  3314f8:	18e7      	adds	r7, r4, r3
  3314fa:	1c30      	adds	r0, r6, #0
  3314fc:	1c39      	adds	r1, r7, #0
  3314fe:	f797 fdaf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331502:	2301      	movs	r3, #1
  331504:	9301      	str	r3, [sp, #4]
  331506:	782b      	ldrb	r3, [r5, #0]
  331508:	2b00      	cmp	r3, #0
  33150a:	d10f      	bne.n	33152c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1298>
  33150c:	4a99      	ldr	r2, [pc, #612]	(331774 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14e0>)
  33150e:	18a3      	adds	r3, r4, r2
  331510:	7819      	ldrb	r1, [r3, #0]
  331512:	783a      	ldrb	r2, [r7, #0]
  331514:	404a      	eors	r2, r1
  331516:	703a      	strb	r2, [r7, #0]
  331518:	7819      	ldrb	r1, [r3, #0]
  33151a:	404a      	eors	r2, r1
  33151c:	701a      	strb	r2, [r3, #0]
  33151e:	7839      	ldrb	r1, [r7, #0]
  331520:	3b01      	subs	r3, #1
  331522:	404a      	eors	r2, r1
  331524:	703a      	strb	r2, [r7, #0]
  331526:	3701      	adds	r7, #1
  331528:	429f      	cmp	r7, r3
  33152a:	d3f1      	bcc.n	331510 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x127c>
  33152c:	23ae      	movs	r3, #174
  33152e:	005b      	lsls	r3, r3, #1
  331530:	18e7      	adds	r7, r4, r3
  331532:	1c30      	adds	r0, r6, #0
  331534:	1c39      	adds	r1, r7, #0
  331536:	f797 fd93 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33153a:	2301      	movs	r3, #1
  33153c:	9301      	str	r3, [sp, #4]
  33153e:	782b      	ldrb	r3, [r5, #0]
  331540:	2b00      	cmp	r3, #0
  331542:	d10f      	bne.n	331564 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x12d0>
  331544:	4a8c      	ldr	r2, [pc, #560]	(331778 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14e4>)
  331546:	18a3      	adds	r3, r4, r2
  331548:	7819      	ldrb	r1, [r3, #0]
  33154a:	783a      	ldrb	r2, [r7, #0]
  33154c:	404a      	eors	r2, r1
  33154e:	703a      	strb	r2, [r7, #0]
  331550:	7819      	ldrb	r1, [r3, #0]
  331552:	404a      	eors	r2, r1
  331554:	701a      	strb	r2, [r3, #0]
  331556:	7839      	ldrb	r1, [r7, #0]
  331558:	3b01      	subs	r3, #1
  33155a:	404a      	eors	r2, r1
  33155c:	703a      	strb	r2, [r7, #0]
  33155e:	3701      	adds	r7, #1
  331560:	429f      	cmp	r7, r3
  331562:	d3f1      	bcc.n	331548 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x12b4>
  331564:	23b0      	movs	r3, #176
  331566:	005b      	lsls	r3, r3, #1
  331568:	18e7      	adds	r7, r4, r3
  33156a:	1c30      	adds	r0, r6, #0
  33156c:	1c39      	adds	r1, r7, #0
  33156e:	f797 fd77 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331572:	2301      	movs	r3, #1
  331574:	9301      	str	r3, [sp, #4]
  331576:	782b      	ldrb	r3, [r5, #0]
  331578:	2b00      	cmp	r3, #0
  33157a:	d10f      	bne.n	33159c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1308>
  33157c:	4a7f      	ldr	r2, [pc, #508]	(33177c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14e8>)
  33157e:	18a3      	adds	r3, r4, r2
  331580:	7819      	ldrb	r1, [r3, #0]
  331582:	783a      	ldrb	r2, [r7, #0]
  331584:	404a      	eors	r2, r1
  331586:	703a      	strb	r2, [r7, #0]
  331588:	7819      	ldrb	r1, [r3, #0]
  33158a:	404a      	eors	r2, r1
  33158c:	701a      	strb	r2, [r3, #0]
  33158e:	7839      	ldrb	r1, [r7, #0]
  331590:	3b01      	subs	r3, #1
  331592:	404a      	eors	r2, r1
  331594:	703a      	strb	r2, [r7, #0]
  331596:	3701      	adds	r7, #1
  331598:	429f      	cmp	r7, r3
  33159a:	d3f1      	bcc.n	331580 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x12ec>
  33159c:	23b2      	movs	r3, #178
  33159e:	005b      	lsls	r3, r3, #1
  3315a0:	18e7      	adds	r7, r4, r3
  3315a2:	1c30      	adds	r0, r6, #0
  3315a4:	1c39      	adds	r1, r7, #0
  3315a6:	f797 fd5b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3315aa:	2301      	movs	r3, #1
  3315ac:	9301      	str	r3, [sp, #4]
  3315ae:	782b      	ldrb	r3, [r5, #0]
  3315b0:	2b00      	cmp	r3, #0
  3315b2:	d10f      	bne.n	3315d4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1340>
  3315b4:	4a72      	ldr	r2, [pc, #456]	(331780 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14ec>)
  3315b6:	18a3      	adds	r3, r4, r2
  3315b8:	7819      	ldrb	r1, [r3, #0]
  3315ba:	783a      	ldrb	r2, [r7, #0]
  3315bc:	404a      	eors	r2, r1
  3315be:	703a      	strb	r2, [r7, #0]
  3315c0:	7819      	ldrb	r1, [r3, #0]
  3315c2:	404a      	eors	r2, r1
  3315c4:	701a      	strb	r2, [r3, #0]
  3315c6:	7839      	ldrb	r1, [r7, #0]
  3315c8:	3b01      	subs	r3, #1
  3315ca:	404a      	eors	r2, r1
  3315cc:	703a      	strb	r2, [r7, #0]
  3315ce:	3701      	adds	r7, #1
  3315d0:	429f      	cmp	r7, r3
  3315d2:	d3f1      	bcc.n	3315b8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1324>
  3315d4:	23b4      	movs	r3, #180
  3315d6:	005b      	lsls	r3, r3, #1
  3315d8:	18e7      	adds	r7, r4, r3
  3315da:	1c30      	adds	r0, r6, #0
  3315dc:	1c39      	adds	r1, r7, #0
  3315de:	f797 fd3f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3315e2:	2301      	movs	r3, #1
  3315e4:	9301      	str	r3, [sp, #4]
  3315e6:	782b      	ldrb	r3, [r5, #0]
  3315e8:	2b00      	cmp	r3, #0
  3315ea:	d10f      	bne.n	33160c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1378>
  3315ec:	4a65      	ldr	r2, [pc, #404]	(331784 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14f0>)
  3315ee:	18a3      	adds	r3, r4, r2
  3315f0:	7819      	ldrb	r1, [r3, #0]
  3315f2:	783a      	ldrb	r2, [r7, #0]
  3315f4:	404a      	eors	r2, r1
  3315f6:	703a      	strb	r2, [r7, #0]
  3315f8:	7819      	ldrb	r1, [r3, #0]
  3315fa:	404a      	eors	r2, r1
  3315fc:	701a      	strb	r2, [r3, #0]
  3315fe:	7839      	ldrb	r1, [r7, #0]
  331600:	3b01      	subs	r3, #1
  331602:	404a      	eors	r2, r1
  331604:	703a      	strb	r2, [r7, #0]
  331606:	3701      	adds	r7, #1
  331608:	429f      	cmp	r7, r3
  33160a:	d3f1      	bcc.n	3315f0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x135c>
  33160c:	23b6      	movs	r3, #182
  33160e:	005b      	lsls	r3, r3, #1
  331610:	18e7      	adds	r7, r4, r3
  331612:	1c30      	adds	r0, r6, #0
  331614:	1c39      	adds	r1, r7, #0
  331616:	f797 fd23 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33161a:	2301      	movs	r3, #1
  33161c:	9301      	str	r3, [sp, #4]
  33161e:	782b      	ldrb	r3, [r5, #0]
  331620:	2b00      	cmp	r3, #0
  331622:	d10f      	bne.n	331644 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x13b0>
  331624:	4a58      	ldr	r2, [pc, #352]	(331788 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14f4>)
  331626:	18a3      	adds	r3, r4, r2
  331628:	7819      	ldrb	r1, [r3, #0]
  33162a:	783a      	ldrb	r2, [r7, #0]
  33162c:	404a      	eors	r2, r1
  33162e:	703a      	strb	r2, [r7, #0]
  331630:	7819      	ldrb	r1, [r3, #0]
  331632:	404a      	eors	r2, r1
  331634:	701a      	strb	r2, [r3, #0]
  331636:	7839      	ldrb	r1, [r7, #0]
  331638:	3b01      	subs	r3, #1
  33163a:	404a      	eors	r2, r1
  33163c:	703a      	strb	r2, [r7, #0]
  33163e:	3701      	adds	r7, #1
  331640:	429f      	cmp	r7, r3
  331642:	d3f1      	bcc.n	331628 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1394>
  331644:	23b8      	movs	r3, #184
  331646:	005b      	lsls	r3, r3, #1
  331648:	18e7      	adds	r7, r4, r3
  33164a:	1c30      	adds	r0, r6, #0
  33164c:	1c39      	adds	r1, r7, #0
  33164e:	f797 fd07 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331652:	2301      	movs	r3, #1
  331654:	9301      	str	r3, [sp, #4]
  331656:	782b      	ldrb	r3, [r5, #0]
  331658:	2b00      	cmp	r3, #0
  33165a:	d10f      	bne.n	33167c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x13e8>
  33165c:	4a4b      	ldr	r2, [pc, #300]	(33178c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14f8>)
  33165e:	18a3      	adds	r3, r4, r2
  331660:	7819      	ldrb	r1, [r3, #0]
  331662:	783a      	ldrb	r2, [r7, #0]
  331664:	404a      	eors	r2, r1
  331666:	703a      	strb	r2, [r7, #0]
  331668:	7819      	ldrb	r1, [r3, #0]
  33166a:	404a      	eors	r2, r1
  33166c:	701a      	strb	r2, [r3, #0]
  33166e:	7839      	ldrb	r1, [r7, #0]
  331670:	3b01      	subs	r3, #1
  331672:	404a      	eors	r2, r1
  331674:	703a      	strb	r2, [r7, #0]
  331676:	3701      	adds	r7, #1
  331678:	429f      	cmp	r7, r3
  33167a:	d3f1      	bcc.n	331660 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x13cc>
  33167c:	23ba      	movs	r3, #186
  33167e:	005b      	lsls	r3, r3, #1
  331680:	18e7      	adds	r7, r4, r3
  331682:	1c30      	adds	r0, r6, #0
  331684:	1c39      	adds	r1, r7, #0
  331686:	f797 fceb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33168a:	2301      	movs	r3, #1
  33168c:	9301      	str	r3, [sp, #4]
  33168e:	782b      	ldrb	r3, [r5, #0]
  331690:	2b00      	cmp	r3, #0
  331692:	d10f      	bne.n	3316b4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1420>
  331694:	4a3e      	ldr	r2, [pc, #248]	(331790 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14fc>)
  331696:	18a3      	adds	r3, r4, r2
  331698:	7819      	ldrb	r1, [r3, #0]
  33169a:	783a      	ldrb	r2, [r7, #0]
  33169c:	404a      	eors	r2, r1
  33169e:	703a      	strb	r2, [r7, #0]
  3316a0:	7819      	ldrb	r1, [r3, #0]
  3316a2:	404a      	eors	r2, r1
  3316a4:	701a      	strb	r2, [r3, #0]
  3316a6:	7839      	ldrb	r1, [r7, #0]
  3316a8:	3b01      	subs	r3, #1
  3316aa:	404a      	eors	r2, r1
  3316ac:	703a      	strb	r2, [r7, #0]
  3316ae:	3701      	adds	r7, #1
  3316b0:	429f      	cmp	r7, r3
  3316b2:	d3f1      	bcc.n	331698 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1404>
  3316b4:	23bc      	movs	r3, #188
  3316b6:	005b      	lsls	r3, r3, #1
  3316b8:	18e7      	adds	r7, r4, r3
  3316ba:	1c30      	adds	r0, r6, #0
  3316bc:	1c39      	adds	r1, r7, #0
  3316be:	f797 fccf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3316c2:	2301      	movs	r3, #1
  3316c4:	9301      	str	r3, [sp, #4]
  3316c6:	782b      	ldrb	r3, [r5, #0]
  3316c8:	2b00      	cmp	r3, #0
  3316ca:	d10f      	bne.n	3316ec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1458>
  3316cc:	4a31      	ldr	r2, [pc, #196]	(331794 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1500>)
  3316ce:	18a3      	adds	r3, r4, r2
  3316d0:	7819      	ldrb	r1, [r3, #0]
  3316d2:	783a      	ldrb	r2, [r7, #0]
  3316d4:	404a      	eors	r2, r1
  3316d6:	703a      	strb	r2, [r7, #0]
  3316d8:	7819      	ldrb	r1, [r3, #0]
  3316da:	404a      	eors	r2, r1
  3316dc:	701a      	strb	r2, [r3, #0]
  3316de:	7839      	ldrb	r1, [r7, #0]
  3316e0:	3b01      	subs	r3, #1
  3316e2:	404a      	eors	r2, r1
  3316e4:	703a      	strb	r2, [r7, #0]
  3316e6:	3701      	adds	r7, #1
  3316e8:	429f      	cmp	r7, r3
  3316ea:	d3f1      	bcc.n	3316d0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x143c>
  3316ec:	23be      	movs	r3, #190
  3316ee:	005b      	lsls	r3, r3, #1
  3316f0:	18e7      	adds	r7, r4, r3
  3316f2:	1c30      	adds	r0, r6, #0
  3316f4:	1c39      	adds	r1, r7, #0
  3316f6:	f797 fcb3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3316fa:	2301      	movs	r3, #1
  3316fc:	9301      	str	r3, [sp, #4]
  3316fe:	782b      	ldrb	r3, [r5, #0]
  331700:	2b00      	cmp	r3, #0
  331702:	d10f      	bne.n	331724 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1490>
  331704:	4a24      	ldr	r2, [pc, #144]	(331798 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1504>)
  331706:	18a3      	adds	r3, r4, r2
  331708:	7819      	ldrb	r1, [r3, #0]
  33170a:	783a      	ldrb	r2, [r7, #0]
  33170c:	404a      	eors	r2, r1
  33170e:	703a      	strb	r2, [r7, #0]
  331710:	7819      	ldrb	r1, [r3, #0]
  331712:	404a      	eors	r2, r1
  331714:	701a      	strb	r2, [r3, #0]
  331716:	7839      	ldrb	r1, [r7, #0]
  331718:	3b01      	subs	r3, #1
  33171a:	404a      	eors	r2, r1
  33171c:	703a      	strb	r2, [r7, #0]
  33171e:	3701      	adds	r7, #1
  331720:	429f      	cmp	r7, r3
  331722:	d3f1      	bcc.n	331708 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1474>
  331724:	23c0      	movs	r3, #192
  331726:	005b      	lsls	r3, r3, #1
  331728:	18e7      	adds	r7, r4, r3
  33172a:	1c30      	adds	r0, r6, #0
  33172c:	1c39      	adds	r1, r7, #0
  33172e:	f797 fc97 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331732:	2301      	movs	r3, #1
  331734:	9301      	str	r3, [sp, #4]
  331736:	782b      	ldrb	r3, [r5, #0]
  331738:	2b00      	cmp	r3, #0
  33173a:	d131      	bne.n	3317a0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x150c>
  33173c:	4a17      	ldr	r2, [pc, #92]	(33179c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1508>)
  33173e:	18a3      	adds	r3, r4, r2
  331740:	7819      	ldrb	r1, [r3, #0]
  331742:	783a      	ldrb	r2, [r7, #0]
  331744:	404a      	eors	r2, r1
  331746:	703a      	strb	r2, [r7, #0]
  331748:	7819      	ldrb	r1, [r3, #0]
  33174a:	404a      	eors	r2, r1
  33174c:	701a      	strb	r2, [r3, #0]
  33174e:	7839      	ldrb	r1, [r7, #0]
  331750:	3b01      	subs	r3, #1
  331752:	404a      	eors	r2, r1
  331754:	703a      	strb	r2, [r7, #0]
  331756:	3701      	adds	r7, #1
  331758:	429f      	cmp	r7, r3
  33175a:	d3f1      	bcc.n	331740 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x14ac>
  33175c:	e020      	b.n	3317a0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x150c>
  33175e:	46c0      	nop			(mov r8, r8)
  331760:	00000147 	.word	0x00000147
  331764:	0000014b 	.word	0x0000014b
  331768:	0000014f 	.word	0x0000014f
  33176c:	00000153 	.word	0x00000153
  331770:	00000157 	.word	0x00000157
  331774:	0000015b 	.word	0x0000015b
  331778:	0000015f 	.word	0x0000015f
  33177c:	00000163 	.word	0x00000163
  331780:	00000167 	.word	0x00000167
  331784:	0000016b 	.word	0x0000016b
  331788:	0000016f 	.word	0x0000016f
  33178c:	00000173 	.word	0x00000173
  331790:	00000177 	.word	0x00000177
  331794:	0000017b 	.word	0x0000017b
  331798:	0000017f 	.word	0x0000017f
  33179c:	00000183 	.word	0x00000183
  3317a0:	23c2      	movs	r3, #194
  3317a2:	005b      	lsls	r3, r3, #1
  3317a4:	18e7      	adds	r7, r4, r3
  3317a6:	1c30      	adds	r0, r6, #0
  3317a8:	1c39      	adds	r1, r7, #0
  3317aa:	f797 fc59 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3317ae:	2301      	movs	r3, #1
  3317b0:	9301      	str	r3, [sp, #4]
  3317b2:	782b      	ldrb	r3, [r5, #0]
  3317b4:	2b00      	cmp	r3, #0
  3317b6:	d10f      	bne.n	3317d8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1544>
  3317b8:	4ada      	ldr	r2, [pc, #872]	(331b24 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1890>)
  3317ba:	18a3      	adds	r3, r4, r2
  3317bc:	7819      	ldrb	r1, [r3, #0]
  3317be:	783a      	ldrb	r2, [r7, #0]
  3317c0:	404a      	eors	r2, r1
  3317c2:	703a      	strb	r2, [r7, #0]
  3317c4:	7819      	ldrb	r1, [r3, #0]
  3317c6:	404a      	eors	r2, r1
  3317c8:	701a      	strb	r2, [r3, #0]
  3317ca:	7839      	ldrb	r1, [r7, #0]
  3317cc:	3b01      	subs	r3, #1
  3317ce:	404a      	eors	r2, r1
  3317d0:	703a      	strb	r2, [r7, #0]
  3317d2:	3701      	adds	r7, #1
  3317d4:	429f      	cmp	r7, r3
  3317d6:	d3f1      	bcc.n	3317bc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1528>
  3317d8:	23c4      	movs	r3, #196
  3317da:	005b      	lsls	r3, r3, #1
  3317dc:	18e7      	adds	r7, r4, r3
  3317de:	1c30      	adds	r0, r6, #0
  3317e0:	1c39      	adds	r1, r7, #0
  3317e2:	f797 fc3d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3317e6:	2301      	movs	r3, #1
  3317e8:	9301      	str	r3, [sp, #4]
  3317ea:	782b      	ldrb	r3, [r5, #0]
  3317ec:	2b00      	cmp	r3, #0
  3317ee:	d10f      	bne.n	331810 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x157c>
  3317f0:	4acd      	ldr	r2, [pc, #820]	(331b28 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1894>)
  3317f2:	18a3      	adds	r3, r4, r2
  3317f4:	7819      	ldrb	r1, [r3, #0]
  3317f6:	783a      	ldrb	r2, [r7, #0]
  3317f8:	404a      	eors	r2, r1
  3317fa:	703a      	strb	r2, [r7, #0]
  3317fc:	7819      	ldrb	r1, [r3, #0]
  3317fe:	404a      	eors	r2, r1
  331800:	701a      	strb	r2, [r3, #0]
  331802:	7839      	ldrb	r1, [r7, #0]
  331804:	3b01      	subs	r3, #1
  331806:	404a      	eors	r2, r1
  331808:	703a      	strb	r2, [r7, #0]
  33180a:	3701      	adds	r7, #1
  33180c:	429f      	cmp	r7, r3
  33180e:	d3f1      	bcc.n	3317f4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1560>
  331810:	23c6      	movs	r3, #198
  331812:	005b      	lsls	r3, r3, #1
  331814:	18e7      	adds	r7, r4, r3
  331816:	1c30      	adds	r0, r6, #0
  331818:	1c39      	adds	r1, r7, #0
  33181a:	f797 fc21 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33181e:	2301      	movs	r3, #1
  331820:	9301      	str	r3, [sp, #4]
  331822:	782b      	ldrb	r3, [r5, #0]
  331824:	2b00      	cmp	r3, #0
  331826:	d10f      	bne.n	331848 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x15b4>
  331828:	4ac0      	ldr	r2, [pc, #768]	(331b2c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1898>)
  33182a:	18a3      	adds	r3, r4, r2
  33182c:	7819      	ldrb	r1, [r3, #0]
  33182e:	783a      	ldrb	r2, [r7, #0]
  331830:	404a      	eors	r2, r1
  331832:	703a      	strb	r2, [r7, #0]
  331834:	7819      	ldrb	r1, [r3, #0]
  331836:	404a      	eors	r2, r1
  331838:	701a      	strb	r2, [r3, #0]
  33183a:	7839      	ldrb	r1, [r7, #0]
  33183c:	3b01      	subs	r3, #1
  33183e:	404a      	eors	r2, r1
  331840:	703a      	strb	r2, [r7, #0]
  331842:	3701      	adds	r7, #1
  331844:	429f      	cmp	r7, r3
  331846:	d3f1      	bcc.n	33182c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1598>
  331848:	23c8      	movs	r3, #200
  33184a:	005b      	lsls	r3, r3, #1
  33184c:	18e7      	adds	r7, r4, r3
  33184e:	1c30      	adds	r0, r6, #0
  331850:	1c39      	adds	r1, r7, #0
  331852:	f797 fc05 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331856:	2301      	movs	r3, #1
  331858:	9301      	str	r3, [sp, #4]
  33185a:	782b      	ldrb	r3, [r5, #0]
  33185c:	2b00      	cmp	r3, #0
  33185e:	d10f      	bne.n	331880 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x15ec>
  331860:	4ab3      	ldr	r2, [pc, #716]	(331b30 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x189c>)
  331862:	18a3      	adds	r3, r4, r2
  331864:	7819      	ldrb	r1, [r3, #0]
  331866:	783a      	ldrb	r2, [r7, #0]
  331868:	404a      	eors	r2, r1
  33186a:	703a      	strb	r2, [r7, #0]
  33186c:	7819      	ldrb	r1, [r3, #0]
  33186e:	404a      	eors	r2, r1
  331870:	701a      	strb	r2, [r3, #0]
  331872:	7839      	ldrb	r1, [r7, #0]
  331874:	3b01      	subs	r3, #1
  331876:	404a      	eors	r2, r1
  331878:	703a      	strb	r2, [r7, #0]
  33187a:	3701      	adds	r7, #1
  33187c:	429f      	cmp	r7, r3
  33187e:	d3f1      	bcc.n	331864 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x15d0>
  331880:	23ca      	movs	r3, #202
  331882:	005b      	lsls	r3, r3, #1
  331884:	18e7      	adds	r7, r4, r3
  331886:	1c30      	adds	r0, r6, #0
  331888:	1c39      	adds	r1, r7, #0
  33188a:	f797 fbe9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33188e:	2301      	movs	r3, #1
  331890:	9301      	str	r3, [sp, #4]
  331892:	782b      	ldrb	r3, [r5, #0]
  331894:	2b00      	cmp	r3, #0
  331896:	d10f      	bne.n	3318b8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1624>
  331898:	4aa6      	ldr	r2, [pc, #664]	(331b34 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18a0>)
  33189a:	18a3      	adds	r3, r4, r2
  33189c:	7819      	ldrb	r1, [r3, #0]
  33189e:	783a      	ldrb	r2, [r7, #0]
  3318a0:	404a      	eors	r2, r1
  3318a2:	703a      	strb	r2, [r7, #0]
  3318a4:	7819      	ldrb	r1, [r3, #0]
  3318a6:	404a      	eors	r2, r1
  3318a8:	701a      	strb	r2, [r3, #0]
  3318aa:	7839      	ldrb	r1, [r7, #0]
  3318ac:	3b01      	subs	r3, #1
  3318ae:	404a      	eors	r2, r1
  3318b0:	703a      	strb	r2, [r7, #0]
  3318b2:	3701      	adds	r7, #1
  3318b4:	429f      	cmp	r7, r3
  3318b6:	d3f1      	bcc.n	33189c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1608>
  3318b8:	23cc      	movs	r3, #204
  3318ba:	005b      	lsls	r3, r3, #1
  3318bc:	18e7      	adds	r7, r4, r3
  3318be:	1c30      	adds	r0, r6, #0
  3318c0:	1c39      	adds	r1, r7, #0
  3318c2:	f797 fbcd 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3318c6:	2301      	movs	r3, #1
  3318c8:	9301      	str	r3, [sp, #4]
  3318ca:	782b      	ldrb	r3, [r5, #0]
  3318cc:	2b00      	cmp	r3, #0
  3318ce:	d10f      	bne.n	3318f0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x165c>
  3318d0:	4a99      	ldr	r2, [pc, #612]	(331b38 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18a4>)
  3318d2:	18a3      	adds	r3, r4, r2
  3318d4:	7819      	ldrb	r1, [r3, #0]
  3318d6:	783a      	ldrb	r2, [r7, #0]
  3318d8:	404a      	eors	r2, r1
  3318da:	703a      	strb	r2, [r7, #0]
  3318dc:	7819      	ldrb	r1, [r3, #0]
  3318de:	404a      	eors	r2, r1
  3318e0:	701a      	strb	r2, [r3, #0]
  3318e2:	7839      	ldrb	r1, [r7, #0]
  3318e4:	3b01      	subs	r3, #1
  3318e6:	404a      	eors	r2, r1
  3318e8:	703a      	strb	r2, [r7, #0]
  3318ea:	3701      	adds	r7, #1
  3318ec:	429f      	cmp	r7, r3
  3318ee:	d3f1      	bcc.n	3318d4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1640>
  3318f0:	23ce      	movs	r3, #206
  3318f2:	005b      	lsls	r3, r3, #1
  3318f4:	18e7      	adds	r7, r4, r3
  3318f6:	1c30      	adds	r0, r6, #0
  3318f8:	1c39      	adds	r1, r7, #0
  3318fa:	f797 fbb1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3318fe:	2301      	movs	r3, #1
  331900:	9301      	str	r3, [sp, #4]
  331902:	782b      	ldrb	r3, [r5, #0]
  331904:	2b00      	cmp	r3, #0
  331906:	d10f      	bne.n	331928 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1694>
  331908:	4a8c      	ldr	r2, [pc, #560]	(331b3c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18a8>)
  33190a:	18a3      	adds	r3, r4, r2
  33190c:	7819      	ldrb	r1, [r3, #0]
  33190e:	783a      	ldrb	r2, [r7, #0]
  331910:	404a      	eors	r2, r1
  331912:	703a      	strb	r2, [r7, #0]
  331914:	7819      	ldrb	r1, [r3, #0]
  331916:	404a      	eors	r2, r1
  331918:	701a      	strb	r2, [r3, #0]
  33191a:	7839      	ldrb	r1, [r7, #0]
  33191c:	3b01      	subs	r3, #1
  33191e:	404a      	eors	r2, r1
  331920:	703a      	strb	r2, [r7, #0]
  331922:	3701      	adds	r7, #1
  331924:	429f      	cmp	r7, r3
  331926:	d3f1      	bcc.n	33190c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1678>
  331928:	23d0      	movs	r3, #208
  33192a:	005b      	lsls	r3, r3, #1
  33192c:	18e7      	adds	r7, r4, r3
  33192e:	1c30      	adds	r0, r6, #0
  331930:	1c39      	adds	r1, r7, #0
  331932:	f797 fb95 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331936:	2301      	movs	r3, #1
  331938:	9301      	str	r3, [sp, #4]
  33193a:	782b      	ldrb	r3, [r5, #0]
  33193c:	2b00      	cmp	r3, #0
  33193e:	d10f      	bne.n	331960 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x16cc>
  331940:	4a7f      	ldr	r2, [pc, #508]	(331b40 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18ac>)
  331942:	18a3      	adds	r3, r4, r2
  331944:	7819      	ldrb	r1, [r3, #0]
  331946:	783a      	ldrb	r2, [r7, #0]
  331948:	404a      	eors	r2, r1
  33194a:	703a      	strb	r2, [r7, #0]
  33194c:	7819      	ldrb	r1, [r3, #0]
  33194e:	404a      	eors	r2, r1
  331950:	701a      	strb	r2, [r3, #0]
  331952:	7839      	ldrb	r1, [r7, #0]
  331954:	3b01      	subs	r3, #1
  331956:	404a      	eors	r2, r1
  331958:	703a      	strb	r2, [r7, #0]
  33195a:	3701      	adds	r7, #1
  33195c:	429f      	cmp	r7, r3
  33195e:	d3f1      	bcc.n	331944 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x16b0>
  331960:	23d2      	movs	r3, #210
  331962:	005b      	lsls	r3, r3, #1
  331964:	18e7      	adds	r7, r4, r3
  331966:	1c30      	adds	r0, r6, #0
  331968:	1c39      	adds	r1, r7, #0
  33196a:	f797 fb79 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33196e:	2301      	movs	r3, #1
  331970:	9301      	str	r3, [sp, #4]
  331972:	782b      	ldrb	r3, [r5, #0]
  331974:	2b00      	cmp	r3, #0
  331976:	d10f      	bne.n	331998 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1704>
  331978:	4a72      	ldr	r2, [pc, #456]	(331b44 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18b0>)
  33197a:	18a3      	adds	r3, r4, r2
  33197c:	7819      	ldrb	r1, [r3, #0]
  33197e:	783a      	ldrb	r2, [r7, #0]
  331980:	404a      	eors	r2, r1
  331982:	703a      	strb	r2, [r7, #0]
  331984:	7819      	ldrb	r1, [r3, #0]
  331986:	404a      	eors	r2, r1
  331988:	701a      	strb	r2, [r3, #0]
  33198a:	7839      	ldrb	r1, [r7, #0]
  33198c:	3b01      	subs	r3, #1
  33198e:	404a      	eors	r2, r1
  331990:	703a      	strb	r2, [r7, #0]
  331992:	3701      	adds	r7, #1
  331994:	429f      	cmp	r7, r3
  331996:	d3f1      	bcc.n	33197c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x16e8>
  331998:	23d4      	movs	r3, #212
  33199a:	005b      	lsls	r3, r3, #1
  33199c:	18e7      	adds	r7, r4, r3
  33199e:	1c30      	adds	r0, r6, #0
  3319a0:	1c39      	adds	r1, r7, #0
  3319a2:	f797 fb5d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3319a6:	2301      	movs	r3, #1
  3319a8:	9301      	str	r3, [sp, #4]
  3319aa:	782b      	ldrb	r3, [r5, #0]
  3319ac:	2b00      	cmp	r3, #0
  3319ae:	d10f      	bne.n	3319d0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x173c>
  3319b0:	4a65      	ldr	r2, [pc, #404]	(331b48 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18b4>)
  3319b2:	18a3      	adds	r3, r4, r2
  3319b4:	7819      	ldrb	r1, [r3, #0]
  3319b6:	783a      	ldrb	r2, [r7, #0]
  3319b8:	404a      	eors	r2, r1
  3319ba:	703a      	strb	r2, [r7, #0]
  3319bc:	7819      	ldrb	r1, [r3, #0]
  3319be:	404a      	eors	r2, r1
  3319c0:	701a      	strb	r2, [r3, #0]
  3319c2:	7839      	ldrb	r1, [r7, #0]
  3319c4:	3b01      	subs	r3, #1
  3319c6:	404a      	eors	r2, r1
  3319c8:	703a      	strb	r2, [r7, #0]
  3319ca:	3701      	adds	r7, #1
  3319cc:	429f      	cmp	r7, r3
  3319ce:	d3f1      	bcc.n	3319b4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1720>
  3319d0:	23d6      	movs	r3, #214
  3319d2:	005b      	lsls	r3, r3, #1
  3319d4:	18e7      	adds	r7, r4, r3
  3319d6:	1c30      	adds	r0, r6, #0
  3319d8:	1c39      	adds	r1, r7, #0
  3319da:	f797 fb41 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3319de:	2301      	movs	r3, #1
  3319e0:	9301      	str	r3, [sp, #4]
  3319e2:	782b      	ldrb	r3, [r5, #0]
  3319e4:	2b00      	cmp	r3, #0
  3319e6:	d10f      	bne.n	331a08 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1774>
  3319e8:	4a58      	ldr	r2, [pc, #352]	(331b4c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18b8>)
  3319ea:	18a3      	adds	r3, r4, r2
  3319ec:	7819      	ldrb	r1, [r3, #0]
  3319ee:	783a      	ldrb	r2, [r7, #0]
  3319f0:	404a      	eors	r2, r1
  3319f2:	703a      	strb	r2, [r7, #0]
  3319f4:	7819      	ldrb	r1, [r3, #0]
  3319f6:	404a      	eors	r2, r1
  3319f8:	701a      	strb	r2, [r3, #0]
  3319fa:	7839      	ldrb	r1, [r7, #0]
  3319fc:	3b01      	subs	r3, #1
  3319fe:	404a      	eors	r2, r1
  331a00:	703a      	strb	r2, [r7, #0]
  331a02:	3701      	adds	r7, #1
  331a04:	429f      	cmp	r7, r3
  331a06:	d3f1      	bcc.n	3319ec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1758>
  331a08:	23d8      	movs	r3, #216
  331a0a:	005b      	lsls	r3, r3, #1
  331a0c:	18e7      	adds	r7, r4, r3
  331a0e:	1c30      	adds	r0, r6, #0
  331a10:	1c39      	adds	r1, r7, #0
  331a12:	f797 fb25 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331a16:	2301      	movs	r3, #1
  331a18:	9301      	str	r3, [sp, #4]
  331a1a:	782b      	ldrb	r3, [r5, #0]
  331a1c:	2b00      	cmp	r3, #0
  331a1e:	d10f      	bne.n	331a40 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x17ac>
  331a20:	4a4b      	ldr	r2, [pc, #300]	(331b50 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18bc>)
  331a22:	18a3      	adds	r3, r4, r2
  331a24:	7819      	ldrb	r1, [r3, #0]
  331a26:	783a      	ldrb	r2, [r7, #0]
  331a28:	404a      	eors	r2, r1
  331a2a:	703a      	strb	r2, [r7, #0]
  331a2c:	7819      	ldrb	r1, [r3, #0]
  331a2e:	404a      	eors	r2, r1
  331a30:	701a      	strb	r2, [r3, #0]
  331a32:	7839      	ldrb	r1, [r7, #0]
  331a34:	3b01      	subs	r3, #1
  331a36:	404a      	eors	r2, r1
  331a38:	703a      	strb	r2, [r7, #0]
  331a3a:	3701      	adds	r7, #1
  331a3c:	429f      	cmp	r7, r3
  331a3e:	d3f1      	bcc.n	331a24 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1790>
  331a40:	23da      	movs	r3, #218
  331a42:	005b      	lsls	r3, r3, #1
  331a44:	18e7      	adds	r7, r4, r3
  331a46:	1c30      	adds	r0, r6, #0
  331a48:	1c39      	adds	r1, r7, #0
  331a4a:	f797 fb09 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331a4e:	2301      	movs	r3, #1
  331a50:	9301      	str	r3, [sp, #4]
  331a52:	782b      	ldrb	r3, [r5, #0]
  331a54:	2b00      	cmp	r3, #0
  331a56:	d10f      	bne.n	331a78 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x17e4>
  331a58:	4a3e      	ldr	r2, [pc, #248]	(331b54 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18c0>)
  331a5a:	18a3      	adds	r3, r4, r2
  331a5c:	7819      	ldrb	r1, [r3, #0]
  331a5e:	783a      	ldrb	r2, [r7, #0]
  331a60:	404a      	eors	r2, r1
  331a62:	703a      	strb	r2, [r7, #0]
  331a64:	7819      	ldrb	r1, [r3, #0]
  331a66:	404a      	eors	r2, r1
  331a68:	701a      	strb	r2, [r3, #0]
  331a6a:	7839      	ldrb	r1, [r7, #0]
  331a6c:	3b01      	subs	r3, #1
  331a6e:	404a      	eors	r2, r1
  331a70:	703a      	strb	r2, [r7, #0]
  331a72:	3701      	adds	r7, #1
  331a74:	429f      	cmp	r7, r3
  331a76:	d3f1      	bcc.n	331a5c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x17c8>
  331a78:	23dc      	movs	r3, #220
  331a7a:	005b      	lsls	r3, r3, #1
  331a7c:	18e7      	adds	r7, r4, r3
  331a7e:	1c30      	adds	r0, r6, #0
  331a80:	1c39      	adds	r1, r7, #0
  331a82:	f797 faed 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331a86:	2301      	movs	r3, #1
  331a88:	9301      	str	r3, [sp, #4]
  331a8a:	782b      	ldrb	r3, [r5, #0]
  331a8c:	2b00      	cmp	r3, #0
  331a8e:	d10f      	bne.n	331ab0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x181c>
  331a90:	4a31      	ldr	r2, [pc, #196]	(331b58 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18c4>)
  331a92:	18a3      	adds	r3, r4, r2
  331a94:	7819      	ldrb	r1, [r3, #0]
  331a96:	783a      	ldrb	r2, [r7, #0]
  331a98:	404a      	eors	r2, r1
  331a9a:	703a      	strb	r2, [r7, #0]
  331a9c:	7819      	ldrb	r1, [r3, #0]
  331a9e:	404a      	eors	r2, r1
  331aa0:	701a      	strb	r2, [r3, #0]
  331aa2:	7839      	ldrb	r1, [r7, #0]
  331aa4:	3b01      	subs	r3, #1
  331aa6:	404a      	eors	r2, r1
  331aa8:	703a      	strb	r2, [r7, #0]
  331aaa:	3701      	adds	r7, #1
  331aac:	429f      	cmp	r7, r3
  331aae:	d3f1      	bcc.n	331a94 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1800>
  331ab0:	23de      	movs	r3, #222
  331ab2:	005b      	lsls	r3, r3, #1
  331ab4:	18e7      	adds	r7, r4, r3
  331ab6:	1c30      	adds	r0, r6, #0
  331ab8:	1c39      	adds	r1, r7, #0
  331aba:	f797 fad1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331abe:	2301      	movs	r3, #1
  331ac0:	9301      	str	r3, [sp, #4]
  331ac2:	782b      	ldrb	r3, [r5, #0]
  331ac4:	2b00      	cmp	r3, #0
  331ac6:	d10f      	bne.n	331ae8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1854>
  331ac8:	4a24      	ldr	r2, [pc, #144]	(331b5c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18c8>)
  331aca:	18a3      	adds	r3, r4, r2
  331acc:	7819      	ldrb	r1, [r3, #0]
  331ace:	783a      	ldrb	r2, [r7, #0]
  331ad0:	404a      	eors	r2, r1
  331ad2:	703a      	strb	r2, [r7, #0]
  331ad4:	7819      	ldrb	r1, [r3, #0]
  331ad6:	404a      	eors	r2, r1
  331ad8:	701a      	strb	r2, [r3, #0]
  331ada:	7839      	ldrb	r1, [r7, #0]
  331adc:	3b01      	subs	r3, #1
  331ade:	404a      	eors	r2, r1
  331ae0:	703a      	strb	r2, [r7, #0]
  331ae2:	3701      	adds	r7, #1
  331ae4:	429f      	cmp	r7, r3
  331ae6:	d3f1      	bcc.n	331acc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1838>
  331ae8:	23e0      	movs	r3, #224
  331aea:	005b      	lsls	r3, r3, #1
  331aec:	18e7      	adds	r7, r4, r3
  331aee:	1c30      	adds	r0, r6, #0
  331af0:	1c39      	adds	r1, r7, #0
  331af2:	f797 fab5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331af6:	2301      	movs	r3, #1
  331af8:	9301      	str	r3, [sp, #4]
  331afa:	782b      	ldrb	r3, [r5, #0]
  331afc:	2b00      	cmp	r3, #0
  331afe:	d131      	bne.n	331b64 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18d0>
  331b00:	4a17      	ldr	r2, [pc, #92]	(331b60 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18cc>)
  331b02:	18a3      	adds	r3, r4, r2
  331b04:	7819      	ldrb	r1, [r3, #0]
  331b06:	783a      	ldrb	r2, [r7, #0]
  331b08:	404a      	eors	r2, r1
  331b0a:	703a      	strb	r2, [r7, #0]
  331b0c:	7819      	ldrb	r1, [r3, #0]
  331b0e:	404a      	eors	r2, r1
  331b10:	701a      	strb	r2, [r3, #0]
  331b12:	7839      	ldrb	r1, [r7, #0]
  331b14:	3b01      	subs	r3, #1
  331b16:	404a      	eors	r2, r1
  331b18:	703a      	strb	r2, [r7, #0]
  331b1a:	3701      	adds	r7, #1
  331b1c:	429f      	cmp	r7, r3
  331b1e:	d3f1      	bcc.n	331b04 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1870>
  331b20:	e020      	b.n	331b64 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18d0>
  331b22:	46c0      	nop			(mov r8, r8)
  331b24:	00000187 	.word	0x00000187
  331b28:	0000018b 	.word	0x0000018b
  331b2c:	0000018f 	.word	0x0000018f
  331b30:	00000193 	.word	0x00000193
  331b34:	00000197 	.word	0x00000197
  331b38:	0000019b 	.word	0x0000019b
  331b3c:	0000019f 	.word	0x0000019f
  331b40:	000001a3 	.word	0x000001a3
  331b44:	000001a7 	.word	0x000001a7
  331b48:	000001ab 	.word	0x000001ab
  331b4c:	000001af 	.word	0x000001af
  331b50:	000001b3 	.word	0x000001b3
  331b54:	000001b7 	.word	0x000001b7
  331b58:	000001bb 	.word	0x000001bb
  331b5c:	000001bf 	.word	0x000001bf
  331b60:	000001c3 	.word	0x000001c3
  331b64:	23e2      	movs	r3, #226
  331b66:	005b      	lsls	r3, r3, #1
  331b68:	18e7      	adds	r7, r4, r3
  331b6a:	1c30      	adds	r0, r6, #0
  331b6c:	1c39      	adds	r1, r7, #0
  331b6e:	f797 fa77 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331b72:	2301      	movs	r3, #1
  331b74:	9301      	str	r3, [sp, #4]
  331b76:	782b      	ldrb	r3, [r5, #0]
  331b78:	2b00      	cmp	r3, #0
  331b7a:	d10f      	bne.n	331b9c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1908>
  331b7c:	4ada      	ldr	r2, [pc, #872]	(331ee8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c54>)
  331b7e:	18a3      	adds	r3, r4, r2
  331b80:	7819      	ldrb	r1, [r3, #0]
  331b82:	783a      	ldrb	r2, [r7, #0]
  331b84:	404a      	eors	r2, r1
  331b86:	703a      	strb	r2, [r7, #0]
  331b88:	7819      	ldrb	r1, [r3, #0]
  331b8a:	404a      	eors	r2, r1
  331b8c:	701a      	strb	r2, [r3, #0]
  331b8e:	7839      	ldrb	r1, [r7, #0]
  331b90:	3b01      	subs	r3, #1
  331b92:	404a      	eors	r2, r1
  331b94:	703a      	strb	r2, [r7, #0]
  331b96:	3701      	adds	r7, #1
  331b98:	429f      	cmp	r7, r3
  331b9a:	d3f1      	bcc.n	331b80 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x18ec>
  331b9c:	23e4      	movs	r3, #228
  331b9e:	005b      	lsls	r3, r3, #1
  331ba0:	18e7      	adds	r7, r4, r3
  331ba2:	1c30      	adds	r0, r6, #0
  331ba4:	1c39      	adds	r1, r7, #0
  331ba6:	f797 fa5b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331baa:	2301      	movs	r3, #1
  331bac:	9301      	str	r3, [sp, #4]
  331bae:	782b      	ldrb	r3, [r5, #0]
  331bb0:	2b00      	cmp	r3, #0
  331bb2:	d10f      	bne.n	331bd4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1940>
  331bb4:	4acd      	ldr	r2, [pc, #820]	(331eec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c58>)
  331bb6:	18a3      	adds	r3, r4, r2
  331bb8:	7819      	ldrb	r1, [r3, #0]
  331bba:	783a      	ldrb	r2, [r7, #0]
  331bbc:	404a      	eors	r2, r1
  331bbe:	703a      	strb	r2, [r7, #0]
  331bc0:	7819      	ldrb	r1, [r3, #0]
  331bc2:	404a      	eors	r2, r1
  331bc4:	701a      	strb	r2, [r3, #0]
  331bc6:	7839      	ldrb	r1, [r7, #0]
  331bc8:	3b01      	subs	r3, #1
  331bca:	404a      	eors	r2, r1
  331bcc:	703a      	strb	r2, [r7, #0]
  331bce:	3701      	adds	r7, #1
  331bd0:	429f      	cmp	r7, r3
  331bd2:	d3f1      	bcc.n	331bb8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1924>
  331bd4:	23e6      	movs	r3, #230
  331bd6:	005b      	lsls	r3, r3, #1
  331bd8:	18e7      	adds	r7, r4, r3
  331bda:	1c30      	adds	r0, r6, #0
  331bdc:	1c39      	adds	r1, r7, #0
  331bde:	f797 fa3f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331be2:	2301      	movs	r3, #1
  331be4:	9301      	str	r3, [sp, #4]
  331be6:	782b      	ldrb	r3, [r5, #0]
  331be8:	2b00      	cmp	r3, #0
  331bea:	d10f      	bne.n	331c0c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1978>
  331bec:	4ac0      	ldr	r2, [pc, #768]	(331ef0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c5c>)
  331bee:	18a3      	adds	r3, r4, r2
  331bf0:	7819      	ldrb	r1, [r3, #0]
  331bf2:	783a      	ldrb	r2, [r7, #0]
  331bf4:	404a      	eors	r2, r1
  331bf6:	703a      	strb	r2, [r7, #0]
  331bf8:	7819      	ldrb	r1, [r3, #0]
  331bfa:	404a      	eors	r2, r1
  331bfc:	701a      	strb	r2, [r3, #0]
  331bfe:	7839      	ldrb	r1, [r7, #0]
  331c00:	3b01      	subs	r3, #1
  331c02:	404a      	eors	r2, r1
  331c04:	703a      	strb	r2, [r7, #0]
  331c06:	3701      	adds	r7, #1
  331c08:	429f      	cmp	r7, r3
  331c0a:	d3f1      	bcc.n	331bf0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x195c>
  331c0c:	23e8      	movs	r3, #232
  331c0e:	005b      	lsls	r3, r3, #1
  331c10:	18e7      	adds	r7, r4, r3
  331c12:	1c30      	adds	r0, r6, #0
  331c14:	1c39      	adds	r1, r7, #0
  331c16:	f797 fa23 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331c1a:	2301      	movs	r3, #1
  331c1c:	9301      	str	r3, [sp, #4]
  331c1e:	782b      	ldrb	r3, [r5, #0]
  331c20:	2b00      	cmp	r3, #0
  331c22:	d10f      	bne.n	331c44 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x19b0>
  331c24:	4ab3      	ldr	r2, [pc, #716]	(331ef4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c60>)
  331c26:	18a3      	adds	r3, r4, r2
  331c28:	7819      	ldrb	r1, [r3, #0]
  331c2a:	783a      	ldrb	r2, [r7, #0]
  331c2c:	404a      	eors	r2, r1
  331c2e:	703a      	strb	r2, [r7, #0]
  331c30:	7819      	ldrb	r1, [r3, #0]
  331c32:	404a      	eors	r2, r1
  331c34:	701a      	strb	r2, [r3, #0]
  331c36:	7839      	ldrb	r1, [r7, #0]
  331c38:	3b01      	subs	r3, #1
  331c3a:	404a      	eors	r2, r1
  331c3c:	703a      	strb	r2, [r7, #0]
  331c3e:	3701      	adds	r7, #1
  331c40:	429f      	cmp	r7, r3
  331c42:	d3f1      	bcc.n	331c28 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1994>
  331c44:	23ea      	movs	r3, #234
  331c46:	005b      	lsls	r3, r3, #1
  331c48:	18e7      	adds	r7, r4, r3
  331c4a:	1c30      	adds	r0, r6, #0
  331c4c:	1c39      	adds	r1, r7, #0
  331c4e:	f797 fa07 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331c52:	2301      	movs	r3, #1
  331c54:	9301      	str	r3, [sp, #4]
  331c56:	782b      	ldrb	r3, [r5, #0]
  331c58:	2b00      	cmp	r3, #0
  331c5a:	d10f      	bne.n	331c7c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x19e8>
  331c5c:	4aa6      	ldr	r2, [pc, #664]	(331ef8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c64>)
  331c5e:	18a3      	adds	r3, r4, r2
  331c60:	7819      	ldrb	r1, [r3, #0]
  331c62:	783a      	ldrb	r2, [r7, #0]
  331c64:	404a      	eors	r2, r1
  331c66:	703a      	strb	r2, [r7, #0]
  331c68:	7819      	ldrb	r1, [r3, #0]
  331c6a:	404a      	eors	r2, r1
  331c6c:	701a      	strb	r2, [r3, #0]
  331c6e:	7839      	ldrb	r1, [r7, #0]
  331c70:	3b01      	subs	r3, #1
  331c72:	404a      	eors	r2, r1
  331c74:	703a      	strb	r2, [r7, #0]
  331c76:	3701      	adds	r7, #1
  331c78:	429f      	cmp	r7, r3
  331c7a:	d3f1      	bcc.n	331c60 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x19cc>
  331c7c:	23ec      	movs	r3, #236
  331c7e:	005b      	lsls	r3, r3, #1
  331c80:	18e7      	adds	r7, r4, r3
  331c82:	1c30      	adds	r0, r6, #0
  331c84:	1c39      	adds	r1, r7, #0
  331c86:	f797 f9eb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331c8a:	2301      	movs	r3, #1
  331c8c:	9301      	str	r3, [sp, #4]
  331c8e:	782b      	ldrb	r3, [r5, #0]
  331c90:	2b00      	cmp	r3, #0
  331c92:	d10f      	bne.n	331cb4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1a20>
  331c94:	4a99      	ldr	r2, [pc, #612]	(331efc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c68>)
  331c96:	18a3      	adds	r3, r4, r2
  331c98:	7819      	ldrb	r1, [r3, #0]
  331c9a:	783a      	ldrb	r2, [r7, #0]
  331c9c:	404a      	eors	r2, r1
  331c9e:	703a      	strb	r2, [r7, #0]
  331ca0:	7819      	ldrb	r1, [r3, #0]
  331ca2:	404a      	eors	r2, r1
  331ca4:	701a      	strb	r2, [r3, #0]
  331ca6:	7839      	ldrb	r1, [r7, #0]
  331ca8:	3b01      	subs	r3, #1
  331caa:	404a      	eors	r2, r1
  331cac:	703a      	strb	r2, [r7, #0]
  331cae:	3701      	adds	r7, #1
  331cb0:	429f      	cmp	r7, r3
  331cb2:	d3f1      	bcc.n	331c98 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1a04>
  331cb4:	23ee      	movs	r3, #238
  331cb6:	005b      	lsls	r3, r3, #1
  331cb8:	18e7      	adds	r7, r4, r3
  331cba:	1c30      	adds	r0, r6, #0
  331cbc:	1c39      	adds	r1, r7, #0
  331cbe:	f797 f9cf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331cc2:	2301      	movs	r3, #1
  331cc4:	9301      	str	r3, [sp, #4]
  331cc6:	782b      	ldrb	r3, [r5, #0]
  331cc8:	2b00      	cmp	r3, #0
  331cca:	d10f      	bne.n	331cec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1a58>
  331ccc:	4a8c      	ldr	r2, [pc, #560]	(331f00 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c6c>)
  331cce:	18a3      	adds	r3, r4, r2
  331cd0:	7819      	ldrb	r1, [r3, #0]
  331cd2:	783a      	ldrb	r2, [r7, #0]
  331cd4:	404a      	eors	r2, r1
  331cd6:	703a      	strb	r2, [r7, #0]
  331cd8:	7819      	ldrb	r1, [r3, #0]
  331cda:	404a      	eors	r2, r1
  331cdc:	701a      	strb	r2, [r3, #0]
  331cde:	7839      	ldrb	r1, [r7, #0]
  331ce0:	3b01      	subs	r3, #1
  331ce2:	404a      	eors	r2, r1
  331ce4:	703a      	strb	r2, [r7, #0]
  331ce6:	3701      	adds	r7, #1
  331ce8:	429f      	cmp	r7, r3
  331cea:	d3f1      	bcc.n	331cd0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1a3c>
  331cec:	23f0      	movs	r3, #240
  331cee:	005b      	lsls	r3, r3, #1
  331cf0:	18e7      	adds	r7, r4, r3
  331cf2:	1c30      	adds	r0, r6, #0
  331cf4:	1c39      	adds	r1, r7, #0
  331cf6:	f797 f9b3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331cfa:	2301      	movs	r3, #1
  331cfc:	9301      	str	r3, [sp, #4]
  331cfe:	782b      	ldrb	r3, [r5, #0]
  331d00:	2b00      	cmp	r3, #0
  331d02:	d10f      	bne.n	331d24 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1a90>
  331d04:	4a7f      	ldr	r2, [pc, #508]	(331f04 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c70>)
  331d06:	18a3      	adds	r3, r4, r2
  331d08:	7819      	ldrb	r1, [r3, #0]
  331d0a:	783a      	ldrb	r2, [r7, #0]
  331d0c:	404a      	eors	r2, r1
  331d0e:	703a      	strb	r2, [r7, #0]
  331d10:	7819      	ldrb	r1, [r3, #0]
  331d12:	404a      	eors	r2, r1
  331d14:	701a      	strb	r2, [r3, #0]
  331d16:	7839      	ldrb	r1, [r7, #0]
  331d18:	3b01      	subs	r3, #1
  331d1a:	404a      	eors	r2, r1
  331d1c:	703a      	strb	r2, [r7, #0]
  331d1e:	3701      	adds	r7, #1
  331d20:	429f      	cmp	r7, r3
  331d22:	d3f1      	bcc.n	331d08 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1a74>
  331d24:	23f2      	movs	r3, #242
  331d26:	005b      	lsls	r3, r3, #1
  331d28:	18e7      	adds	r7, r4, r3
  331d2a:	1c30      	adds	r0, r6, #0
  331d2c:	1c39      	adds	r1, r7, #0
  331d2e:	f797 f997 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331d32:	2301      	movs	r3, #1
  331d34:	9301      	str	r3, [sp, #4]
  331d36:	782b      	ldrb	r3, [r5, #0]
  331d38:	2b00      	cmp	r3, #0
  331d3a:	d10f      	bne.n	331d5c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ac8>
  331d3c:	4a72      	ldr	r2, [pc, #456]	(331f08 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c74>)
  331d3e:	18a3      	adds	r3, r4, r2
  331d40:	7819      	ldrb	r1, [r3, #0]
  331d42:	783a      	ldrb	r2, [r7, #0]
  331d44:	404a      	eors	r2, r1
  331d46:	703a      	strb	r2, [r7, #0]
  331d48:	7819      	ldrb	r1, [r3, #0]
  331d4a:	404a      	eors	r2, r1
  331d4c:	701a      	strb	r2, [r3, #0]
  331d4e:	7839      	ldrb	r1, [r7, #0]
  331d50:	3b01      	subs	r3, #1
  331d52:	404a      	eors	r2, r1
  331d54:	703a      	strb	r2, [r7, #0]
  331d56:	3701      	adds	r7, #1
  331d58:	429f      	cmp	r7, r3
  331d5a:	d3f1      	bcc.n	331d40 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1aac>
  331d5c:	23f4      	movs	r3, #244
  331d5e:	005b      	lsls	r3, r3, #1
  331d60:	18e7      	adds	r7, r4, r3
  331d62:	1c30      	adds	r0, r6, #0
  331d64:	1c39      	adds	r1, r7, #0
  331d66:	f797 f97b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331d6a:	2301      	movs	r3, #1
  331d6c:	9301      	str	r3, [sp, #4]
  331d6e:	782b      	ldrb	r3, [r5, #0]
  331d70:	2b00      	cmp	r3, #0
  331d72:	d10f      	bne.n	331d94 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1b00>
  331d74:	4a65      	ldr	r2, [pc, #404]	(331f0c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c78>)
  331d76:	18a3      	adds	r3, r4, r2
  331d78:	7819      	ldrb	r1, [r3, #0]
  331d7a:	783a      	ldrb	r2, [r7, #0]
  331d7c:	404a      	eors	r2, r1
  331d7e:	703a      	strb	r2, [r7, #0]
  331d80:	7819      	ldrb	r1, [r3, #0]
  331d82:	404a      	eors	r2, r1
  331d84:	701a      	strb	r2, [r3, #0]
  331d86:	7839      	ldrb	r1, [r7, #0]
  331d88:	3b01      	subs	r3, #1
  331d8a:	404a      	eors	r2, r1
  331d8c:	703a      	strb	r2, [r7, #0]
  331d8e:	3701      	adds	r7, #1
  331d90:	429f      	cmp	r7, r3
  331d92:	d3f1      	bcc.n	331d78 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ae4>
  331d94:	23f6      	movs	r3, #246
  331d96:	005b      	lsls	r3, r3, #1
  331d98:	18e7      	adds	r7, r4, r3
  331d9a:	1c30      	adds	r0, r6, #0
  331d9c:	1c39      	adds	r1, r7, #0
  331d9e:	f797 f95f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331da2:	2301      	movs	r3, #1
  331da4:	9301      	str	r3, [sp, #4]
  331da6:	782b      	ldrb	r3, [r5, #0]
  331da8:	2b00      	cmp	r3, #0
  331daa:	d10f      	bne.n	331dcc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1b38>
  331dac:	4a58      	ldr	r2, [pc, #352]	(331f10 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c7c>)
  331dae:	18a3      	adds	r3, r4, r2
  331db0:	7819      	ldrb	r1, [r3, #0]
  331db2:	783a      	ldrb	r2, [r7, #0]
  331db4:	404a      	eors	r2, r1
  331db6:	703a      	strb	r2, [r7, #0]
  331db8:	7819      	ldrb	r1, [r3, #0]
  331dba:	404a      	eors	r2, r1
  331dbc:	701a      	strb	r2, [r3, #0]
  331dbe:	7839      	ldrb	r1, [r7, #0]
  331dc0:	3b01      	subs	r3, #1
  331dc2:	404a      	eors	r2, r1
  331dc4:	703a      	strb	r2, [r7, #0]
  331dc6:	3701      	adds	r7, #1
  331dc8:	429f      	cmp	r7, r3
  331dca:	d3f1      	bcc.n	331db0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1b1c>
  331dcc:	23f8      	movs	r3, #248
  331dce:	005b      	lsls	r3, r3, #1
  331dd0:	18e7      	adds	r7, r4, r3
  331dd2:	1c30      	adds	r0, r6, #0
  331dd4:	1c39      	adds	r1, r7, #0
  331dd6:	f797 f943 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331dda:	2301      	movs	r3, #1
  331ddc:	9301      	str	r3, [sp, #4]
  331dde:	782b      	ldrb	r3, [r5, #0]
  331de0:	2b00      	cmp	r3, #0
  331de2:	d10f      	bne.n	331e04 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1b70>
  331de4:	4a4b      	ldr	r2, [pc, #300]	(331f14 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c80>)
  331de6:	18a3      	adds	r3, r4, r2
  331de8:	7819      	ldrb	r1, [r3, #0]
  331dea:	783a      	ldrb	r2, [r7, #0]
  331dec:	404a      	eors	r2, r1
  331dee:	703a      	strb	r2, [r7, #0]
  331df0:	7819      	ldrb	r1, [r3, #0]
  331df2:	404a      	eors	r2, r1
  331df4:	701a      	strb	r2, [r3, #0]
  331df6:	7839      	ldrb	r1, [r7, #0]
  331df8:	3b01      	subs	r3, #1
  331dfa:	404a      	eors	r2, r1
  331dfc:	703a      	strb	r2, [r7, #0]
  331dfe:	3701      	adds	r7, #1
  331e00:	429f      	cmp	r7, r3
  331e02:	d3f1      	bcc.n	331de8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1b54>
  331e04:	23fa      	movs	r3, #250
  331e06:	005b      	lsls	r3, r3, #1
  331e08:	18e7      	adds	r7, r4, r3
  331e0a:	1c30      	adds	r0, r6, #0
  331e0c:	1c39      	adds	r1, r7, #0
  331e0e:	f797 f927 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331e12:	2301      	movs	r3, #1
  331e14:	9301      	str	r3, [sp, #4]
  331e16:	782b      	ldrb	r3, [r5, #0]
  331e18:	2b00      	cmp	r3, #0
  331e1a:	d10f      	bne.n	331e3c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ba8>
  331e1c:	4a3e      	ldr	r2, [pc, #248]	(331f18 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c84>)
  331e1e:	18a3      	adds	r3, r4, r2
  331e20:	7819      	ldrb	r1, [r3, #0]
  331e22:	783a      	ldrb	r2, [r7, #0]
  331e24:	404a      	eors	r2, r1
  331e26:	703a      	strb	r2, [r7, #0]
  331e28:	7819      	ldrb	r1, [r3, #0]
  331e2a:	404a      	eors	r2, r1
  331e2c:	701a      	strb	r2, [r3, #0]
  331e2e:	7839      	ldrb	r1, [r7, #0]
  331e30:	3b01      	subs	r3, #1
  331e32:	404a      	eors	r2, r1
  331e34:	703a      	strb	r2, [r7, #0]
  331e36:	3701      	adds	r7, #1
  331e38:	429f      	cmp	r7, r3
  331e3a:	d3f1      	bcc.n	331e20 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1b8c>
  331e3c:	23fc      	movs	r3, #252
  331e3e:	005b      	lsls	r3, r3, #1
  331e40:	18e7      	adds	r7, r4, r3
  331e42:	1c30      	adds	r0, r6, #0
  331e44:	1c39      	adds	r1, r7, #0
  331e46:	f797 f90b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331e4a:	2301      	movs	r3, #1
  331e4c:	9301      	str	r3, [sp, #4]
  331e4e:	782b      	ldrb	r3, [r5, #0]
  331e50:	2b00      	cmp	r3, #0
  331e52:	d10f      	bne.n	331e74 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1be0>
  331e54:	4a31      	ldr	r2, [pc, #196]	(331f1c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c88>)
  331e56:	18a3      	adds	r3, r4, r2
  331e58:	7819      	ldrb	r1, [r3, #0]
  331e5a:	783a      	ldrb	r2, [r7, #0]
  331e5c:	404a      	eors	r2, r1
  331e5e:	703a      	strb	r2, [r7, #0]
  331e60:	7819      	ldrb	r1, [r3, #0]
  331e62:	404a      	eors	r2, r1
  331e64:	701a      	strb	r2, [r3, #0]
  331e66:	7839      	ldrb	r1, [r7, #0]
  331e68:	3b01      	subs	r3, #1
  331e6a:	404a      	eors	r2, r1
  331e6c:	703a      	strb	r2, [r7, #0]
  331e6e:	3701      	adds	r7, #1
  331e70:	429f      	cmp	r7, r3
  331e72:	d3f1      	bcc.n	331e58 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1bc4>
  331e74:	23fe      	movs	r3, #254
  331e76:	005b      	lsls	r3, r3, #1
  331e78:	18e7      	adds	r7, r4, r3
  331e7a:	1c30      	adds	r0, r6, #0
  331e7c:	1c39      	adds	r1, r7, #0
  331e7e:	f797 f8ef 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331e82:	2301      	movs	r3, #1
  331e84:	9301      	str	r3, [sp, #4]
  331e86:	782b      	ldrb	r3, [r5, #0]
  331e88:	2b00      	cmp	r3, #0
  331e8a:	d10f      	bne.n	331eac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c18>
  331e8c:	4a24      	ldr	r2, [pc, #144]	(331f20 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c8c>)
  331e8e:	18a3      	adds	r3, r4, r2
  331e90:	7819      	ldrb	r1, [r3, #0]
  331e92:	783a      	ldrb	r2, [r7, #0]
  331e94:	404a      	eors	r2, r1
  331e96:	703a      	strb	r2, [r7, #0]
  331e98:	7819      	ldrb	r1, [r3, #0]
  331e9a:	404a      	eors	r2, r1
  331e9c:	701a      	strb	r2, [r3, #0]
  331e9e:	7839      	ldrb	r1, [r7, #0]
  331ea0:	3b01      	subs	r3, #1
  331ea2:	404a      	eors	r2, r1
  331ea4:	703a      	strb	r2, [r7, #0]
  331ea6:	3701      	adds	r7, #1
  331ea8:	429f      	cmp	r7, r3
  331eaa:	d3f1      	bcc.n	331e90 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1bfc>
  331eac:	2380      	movs	r3, #128
  331eae:	009b      	lsls	r3, r3, #2
  331eb0:	18e7      	adds	r7, r4, r3
  331eb2:	1c30      	adds	r0, r6, #0
  331eb4:	1c39      	adds	r1, r7, #0
  331eb6:	f797 f8d3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331eba:	2301      	movs	r3, #1
  331ebc:	9301      	str	r3, [sp, #4]
  331ebe:	782b      	ldrb	r3, [r5, #0]
  331ec0:	2b00      	cmp	r3, #0
  331ec2:	d131      	bne.n	331f28 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c94>
  331ec4:	4a17      	ldr	r2, [pc, #92]	(331f24 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c90>)
  331ec6:	18a3      	adds	r3, r4, r2
  331ec8:	7819      	ldrb	r1, [r3, #0]
  331eca:	783a      	ldrb	r2, [r7, #0]
  331ecc:	404a      	eors	r2, r1
  331ece:	703a      	strb	r2, [r7, #0]
  331ed0:	7819      	ldrb	r1, [r3, #0]
  331ed2:	404a      	eors	r2, r1
  331ed4:	701a      	strb	r2, [r3, #0]
  331ed6:	7839      	ldrb	r1, [r7, #0]
  331ed8:	3b01      	subs	r3, #1
  331eda:	404a      	eors	r2, r1
  331edc:	703a      	strb	r2, [r7, #0]
  331ede:	3701      	adds	r7, #1
  331ee0:	429f      	cmp	r7, r3
  331ee2:	d3f1      	bcc.n	331ec8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c34>
  331ee4:	e020      	b.n	331f28 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1c94>
  331ee6:	46c0      	nop			(mov r8, r8)
  331ee8:	000001c7 	.word	0x000001c7
  331eec:	000001cb 	.word	0x000001cb
  331ef0:	000001cf 	.word	0x000001cf
  331ef4:	000001d3 	.word	0x000001d3
  331ef8:	000001d7 	.word	0x000001d7
  331efc:	000001db 	.word	0x000001db
  331f00:	000001df 	.word	0x000001df
  331f04:	000001e3 	.word	0x000001e3
  331f08:	000001e7 	.word	0x000001e7
  331f0c:	000001eb 	.word	0x000001eb
  331f10:	000001ef 	.word	0x000001ef
  331f14:	000001f3 	.word	0x000001f3
  331f18:	000001f7 	.word	0x000001f7
  331f1c:	000001fb 	.word	0x000001fb
  331f20:	000001ff 	.word	0x000001ff
  331f24:	00000203 	.word	0x00000203
  331f28:	2381      	movs	r3, #129
  331f2a:	009b      	lsls	r3, r3, #2
  331f2c:	18e7      	adds	r7, r4, r3
  331f2e:	1c30      	adds	r0, r6, #0
  331f30:	1c39      	adds	r1, r7, #0
  331f32:	f797 f895 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331f36:	2301      	movs	r3, #1
  331f38:	9301      	str	r3, [sp, #4]
  331f3a:	782b      	ldrb	r3, [r5, #0]
  331f3c:	2b00      	cmp	r3, #0
  331f3e:	d10f      	bne.n	331f60 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ccc>
  331f40:	4ada      	ldr	r2, [pc, #872]	(3322ac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2018>)
  331f42:	18a3      	adds	r3, r4, r2
  331f44:	7819      	ldrb	r1, [r3, #0]
  331f46:	783a      	ldrb	r2, [r7, #0]
  331f48:	404a      	eors	r2, r1
  331f4a:	703a      	strb	r2, [r7, #0]
  331f4c:	7819      	ldrb	r1, [r3, #0]
  331f4e:	404a      	eors	r2, r1
  331f50:	701a      	strb	r2, [r3, #0]
  331f52:	7839      	ldrb	r1, [r7, #0]
  331f54:	3b01      	subs	r3, #1
  331f56:	404a      	eors	r2, r1
  331f58:	703a      	strb	r2, [r7, #0]
  331f5a:	3701      	adds	r7, #1
  331f5c:	429f      	cmp	r7, r3
  331f5e:	d3f1      	bcc.n	331f44 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1cb0>
  331f60:	2382      	movs	r3, #130
  331f62:	009b      	lsls	r3, r3, #2
  331f64:	18e7      	adds	r7, r4, r3
  331f66:	1c30      	adds	r0, r6, #0
  331f68:	1c39      	adds	r1, r7, #0
  331f6a:	f797 f879 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331f6e:	2301      	movs	r3, #1
  331f70:	9301      	str	r3, [sp, #4]
  331f72:	782b      	ldrb	r3, [r5, #0]
  331f74:	2b00      	cmp	r3, #0
  331f76:	d10f      	bne.n	331f98 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1d04>
  331f78:	4acd      	ldr	r2, [pc, #820]	(3322b0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x201c>)
  331f7a:	18a3      	adds	r3, r4, r2
  331f7c:	7819      	ldrb	r1, [r3, #0]
  331f7e:	783a      	ldrb	r2, [r7, #0]
  331f80:	404a      	eors	r2, r1
  331f82:	703a      	strb	r2, [r7, #0]
  331f84:	7819      	ldrb	r1, [r3, #0]
  331f86:	404a      	eors	r2, r1
  331f88:	701a      	strb	r2, [r3, #0]
  331f8a:	7839      	ldrb	r1, [r7, #0]
  331f8c:	3b01      	subs	r3, #1
  331f8e:	404a      	eors	r2, r1
  331f90:	703a      	strb	r2, [r7, #0]
  331f92:	3701      	adds	r7, #1
  331f94:	429f      	cmp	r7, r3
  331f96:	d3f1      	bcc.n	331f7c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ce8>
  331f98:	2383      	movs	r3, #131
  331f9a:	009b      	lsls	r3, r3, #2
  331f9c:	18e7      	adds	r7, r4, r3
  331f9e:	1c30      	adds	r0, r6, #0
  331fa0:	1c39      	adds	r1, r7, #0
  331fa2:	f797 f85d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331fa6:	2301      	movs	r3, #1
  331fa8:	9301      	str	r3, [sp, #4]
  331faa:	782b      	ldrb	r3, [r5, #0]
  331fac:	2b00      	cmp	r3, #0
  331fae:	d10f      	bne.n	331fd0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1d3c>
  331fb0:	4ac0      	ldr	r2, [pc, #768]	(3322b4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2020>)
  331fb2:	18a3      	adds	r3, r4, r2
  331fb4:	7819      	ldrb	r1, [r3, #0]
  331fb6:	783a      	ldrb	r2, [r7, #0]
  331fb8:	404a      	eors	r2, r1
  331fba:	703a      	strb	r2, [r7, #0]
  331fbc:	7819      	ldrb	r1, [r3, #0]
  331fbe:	404a      	eors	r2, r1
  331fc0:	701a      	strb	r2, [r3, #0]
  331fc2:	7839      	ldrb	r1, [r7, #0]
  331fc4:	3b01      	subs	r3, #1
  331fc6:	404a      	eors	r2, r1
  331fc8:	703a      	strb	r2, [r7, #0]
  331fca:	3701      	adds	r7, #1
  331fcc:	429f      	cmp	r7, r3
  331fce:	d3f1      	bcc.n	331fb4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1d20>
  331fd0:	2384      	movs	r3, #132
  331fd2:	009b      	lsls	r3, r3, #2
  331fd4:	18e7      	adds	r7, r4, r3
  331fd6:	1c30      	adds	r0, r6, #0
  331fd8:	1c39      	adds	r1, r7, #0
  331fda:	f797 f841 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  331fde:	2301      	movs	r3, #1
  331fe0:	9301      	str	r3, [sp, #4]
  331fe2:	782b      	ldrb	r3, [r5, #0]
  331fe4:	2b00      	cmp	r3, #0
  331fe6:	d10f      	bne.n	332008 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1d74>
  331fe8:	4ab3      	ldr	r2, [pc, #716]	(3322b8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2024>)
  331fea:	18a3      	adds	r3, r4, r2
  331fec:	7819      	ldrb	r1, [r3, #0]
  331fee:	783a      	ldrb	r2, [r7, #0]
  331ff0:	404a      	eors	r2, r1
  331ff2:	703a      	strb	r2, [r7, #0]
  331ff4:	7819      	ldrb	r1, [r3, #0]
  331ff6:	404a      	eors	r2, r1
  331ff8:	701a      	strb	r2, [r3, #0]
  331ffa:	7839      	ldrb	r1, [r7, #0]
  331ffc:	3b01      	subs	r3, #1
  331ffe:	404a      	eors	r2, r1
  332000:	703a      	strb	r2, [r7, #0]
  332002:	3701      	adds	r7, #1
  332004:	429f      	cmp	r7, r3
  332006:	d3f1      	bcc.n	331fec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1d58>
  332008:	2385      	movs	r3, #133
  33200a:	009b      	lsls	r3, r3, #2
  33200c:	18e7      	adds	r7, r4, r3
  33200e:	1c30      	adds	r0, r6, #0
  332010:	1c39      	adds	r1, r7, #0
  332012:	f797 f825 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332016:	2301      	movs	r3, #1
  332018:	9301      	str	r3, [sp, #4]
  33201a:	782b      	ldrb	r3, [r5, #0]
  33201c:	2b00      	cmp	r3, #0
  33201e:	d10f      	bne.n	332040 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1dac>
  332020:	4aa6      	ldr	r2, [pc, #664]	(3322bc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2028>)
  332022:	18a3      	adds	r3, r4, r2
  332024:	7819      	ldrb	r1, [r3, #0]
  332026:	783a      	ldrb	r2, [r7, #0]
  332028:	404a      	eors	r2, r1
  33202a:	703a      	strb	r2, [r7, #0]
  33202c:	7819      	ldrb	r1, [r3, #0]
  33202e:	404a      	eors	r2, r1
  332030:	701a      	strb	r2, [r3, #0]
  332032:	7839      	ldrb	r1, [r7, #0]
  332034:	3b01      	subs	r3, #1
  332036:	404a      	eors	r2, r1
  332038:	703a      	strb	r2, [r7, #0]
  33203a:	3701      	adds	r7, #1
  33203c:	429f      	cmp	r7, r3
  33203e:	d3f1      	bcc.n	332024 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1d90>
  332040:	2386      	movs	r3, #134
  332042:	009b      	lsls	r3, r3, #2
  332044:	18e7      	adds	r7, r4, r3
  332046:	1c30      	adds	r0, r6, #0
  332048:	1c39      	adds	r1, r7, #0
  33204a:	f797 f809 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33204e:	2301      	movs	r3, #1
  332050:	9301      	str	r3, [sp, #4]
  332052:	782b      	ldrb	r3, [r5, #0]
  332054:	2b00      	cmp	r3, #0
  332056:	d10f      	bne.n	332078 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1de4>
  332058:	4a99      	ldr	r2, [pc, #612]	(3322c0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x202c>)
  33205a:	18a3      	adds	r3, r4, r2
  33205c:	7819      	ldrb	r1, [r3, #0]
  33205e:	783a      	ldrb	r2, [r7, #0]
  332060:	404a      	eors	r2, r1
  332062:	703a      	strb	r2, [r7, #0]
  332064:	7819      	ldrb	r1, [r3, #0]
  332066:	404a      	eors	r2, r1
  332068:	701a      	strb	r2, [r3, #0]
  33206a:	7839      	ldrb	r1, [r7, #0]
  33206c:	3b01      	subs	r3, #1
  33206e:	404a      	eors	r2, r1
  332070:	703a      	strb	r2, [r7, #0]
  332072:	3701      	adds	r7, #1
  332074:	429f      	cmp	r7, r3
  332076:	d3f1      	bcc.n	33205c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1dc8>
  332078:	2387      	movs	r3, #135
  33207a:	009b      	lsls	r3, r3, #2
  33207c:	18e7      	adds	r7, r4, r3
  33207e:	1c30      	adds	r0, r6, #0
  332080:	1c39      	adds	r1, r7, #0
  332082:	f796 ffed 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332086:	2301      	movs	r3, #1
  332088:	9301      	str	r3, [sp, #4]
  33208a:	782b      	ldrb	r3, [r5, #0]
  33208c:	2b00      	cmp	r3, #0
  33208e:	d10f      	bne.n	3320b0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1e1c>
  332090:	4a8c      	ldr	r2, [pc, #560]	(3322c4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2030>)
  332092:	18a3      	adds	r3, r4, r2
  332094:	7819      	ldrb	r1, [r3, #0]
  332096:	783a      	ldrb	r2, [r7, #0]
  332098:	404a      	eors	r2, r1
  33209a:	703a      	strb	r2, [r7, #0]
  33209c:	7819      	ldrb	r1, [r3, #0]
  33209e:	404a      	eors	r2, r1
  3320a0:	701a      	strb	r2, [r3, #0]
  3320a2:	7839      	ldrb	r1, [r7, #0]
  3320a4:	3b01      	subs	r3, #1
  3320a6:	404a      	eors	r2, r1
  3320a8:	703a      	strb	r2, [r7, #0]
  3320aa:	3701      	adds	r7, #1
  3320ac:	429f      	cmp	r7, r3
  3320ae:	d3f1      	bcc.n	332094 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1e00>
  3320b0:	2388      	movs	r3, #136
  3320b2:	009b      	lsls	r3, r3, #2
  3320b4:	18e7      	adds	r7, r4, r3
  3320b6:	1c30      	adds	r0, r6, #0
  3320b8:	1c39      	adds	r1, r7, #0
  3320ba:	f796 ffd1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3320be:	2301      	movs	r3, #1
  3320c0:	9301      	str	r3, [sp, #4]
  3320c2:	782b      	ldrb	r3, [r5, #0]
  3320c4:	2b00      	cmp	r3, #0
  3320c6:	d10f      	bne.n	3320e8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1e54>
  3320c8:	4a7f      	ldr	r2, [pc, #508]	(3322c8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2034>)
  3320ca:	18a3      	adds	r3, r4, r2
  3320cc:	7819      	ldrb	r1, [r3, #0]
  3320ce:	783a      	ldrb	r2, [r7, #0]
  3320d0:	404a      	eors	r2, r1
  3320d2:	703a      	strb	r2, [r7, #0]
  3320d4:	7819      	ldrb	r1, [r3, #0]
  3320d6:	404a      	eors	r2, r1
  3320d8:	701a      	strb	r2, [r3, #0]
  3320da:	7839      	ldrb	r1, [r7, #0]
  3320dc:	3b01      	subs	r3, #1
  3320de:	404a      	eors	r2, r1
  3320e0:	703a      	strb	r2, [r7, #0]
  3320e2:	3701      	adds	r7, #1
  3320e4:	429f      	cmp	r7, r3
  3320e6:	d3f1      	bcc.n	3320cc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1e38>
  3320e8:	2389      	movs	r3, #137
  3320ea:	009b      	lsls	r3, r3, #2
  3320ec:	18e7      	adds	r7, r4, r3
  3320ee:	1c30      	adds	r0, r6, #0
  3320f0:	1c39      	adds	r1, r7, #0
  3320f2:	f796 ffb5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3320f6:	2301      	movs	r3, #1
  3320f8:	9301      	str	r3, [sp, #4]
  3320fa:	782b      	ldrb	r3, [r5, #0]
  3320fc:	2b00      	cmp	r3, #0
  3320fe:	d10f      	bne.n	332120 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1e8c>
  332100:	4a72      	ldr	r2, [pc, #456]	(3322cc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2038>)
  332102:	18a3      	adds	r3, r4, r2
  332104:	7819      	ldrb	r1, [r3, #0]
  332106:	783a      	ldrb	r2, [r7, #0]
  332108:	404a      	eors	r2, r1
  33210a:	703a      	strb	r2, [r7, #0]
  33210c:	7819      	ldrb	r1, [r3, #0]
  33210e:	404a      	eors	r2, r1
  332110:	701a      	strb	r2, [r3, #0]
  332112:	7839      	ldrb	r1, [r7, #0]
  332114:	3b01      	subs	r3, #1
  332116:	404a      	eors	r2, r1
  332118:	703a      	strb	r2, [r7, #0]
  33211a:	3701      	adds	r7, #1
  33211c:	429f      	cmp	r7, r3
  33211e:	d3f1      	bcc.n	332104 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1e70>
  332120:	238a      	movs	r3, #138
  332122:	009b      	lsls	r3, r3, #2
  332124:	18e7      	adds	r7, r4, r3
  332126:	1c30      	adds	r0, r6, #0
  332128:	1c39      	adds	r1, r7, #0
  33212a:	f796 ff99 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33212e:	2301      	movs	r3, #1
  332130:	9301      	str	r3, [sp, #4]
  332132:	782b      	ldrb	r3, [r5, #0]
  332134:	2b00      	cmp	r3, #0
  332136:	d10f      	bne.n	332158 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ec4>
  332138:	4a65      	ldr	r2, [pc, #404]	(3322d0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x203c>)
  33213a:	18a3      	adds	r3, r4, r2
  33213c:	7819      	ldrb	r1, [r3, #0]
  33213e:	783a      	ldrb	r2, [r7, #0]
  332140:	404a      	eors	r2, r1
  332142:	703a      	strb	r2, [r7, #0]
  332144:	7819      	ldrb	r1, [r3, #0]
  332146:	404a      	eors	r2, r1
  332148:	701a      	strb	r2, [r3, #0]
  33214a:	7839      	ldrb	r1, [r7, #0]
  33214c:	3b01      	subs	r3, #1
  33214e:	404a      	eors	r2, r1
  332150:	703a      	strb	r2, [r7, #0]
  332152:	3701      	adds	r7, #1
  332154:	429f      	cmp	r7, r3
  332156:	d3f1      	bcc.n	33213c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ea8>
  332158:	238b      	movs	r3, #139
  33215a:	009b      	lsls	r3, r3, #2
  33215c:	18e7      	adds	r7, r4, r3
  33215e:	1c30      	adds	r0, r6, #0
  332160:	1c39      	adds	r1, r7, #0
  332162:	f796 ff7d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332166:	2301      	movs	r3, #1
  332168:	9301      	str	r3, [sp, #4]
  33216a:	782b      	ldrb	r3, [r5, #0]
  33216c:	2b00      	cmp	r3, #0
  33216e:	d10f      	bne.n	332190 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1efc>
  332170:	4a58      	ldr	r2, [pc, #352]	(3322d4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2040>)
  332172:	18a3      	adds	r3, r4, r2
  332174:	7819      	ldrb	r1, [r3, #0]
  332176:	783a      	ldrb	r2, [r7, #0]
  332178:	404a      	eors	r2, r1
  33217a:	703a      	strb	r2, [r7, #0]
  33217c:	7819      	ldrb	r1, [r3, #0]
  33217e:	404a      	eors	r2, r1
  332180:	701a      	strb	r2, [r3, #0]
  332182:	7839      	ldrb	r1, [r7, #0]
  332184:	3b01      	subs	r3, #1
  332186:	404a      	eors	r2, r1
  332188:	703a      	strb	r2, [r7, #0]
  33218a:	3701      	adds	r7, #1
  33218c:	429f      	cmp	r7, r3
  33218e:	d3f1      	bcc.n	332174 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ee0>
  332190:	238c      	movs	r3, #140
  332192:	009b      	lsls	r3, r3, #2
  332194:	18e7      	adds	r7, r4, r3
  332196:	1c30      	adds	r0, r6, #0
  332198:	1c39      	adds	r1, r7, #0
  33219a:	f796 ff61 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33219e:	2301      	movs	r3, #1
  3321a0:	9301      	str	r3, [sp, #4]
  3321a2:	782b      	ldrb	r3, [r5, #0]
  3321a4:	2b00      	cmp	r3, #0
  3321a6:	d10f      	bne.n	3321c8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1f34>
  3321a8:	4a4b      	ldr	r2, [pc, #300]	(3322d8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2044>)
  3321aa:	18a3      	adds	r3, r4, r2
  3321ac:	7819      	ldrb	r1, [r3, #0]
  3321ae:	783a      	ldrb	r2, [r7, #0]
  3321b0:	404a      	eors	r2, r1
  3321b2:	703a      	strb	r2, [r7, #0]
  3321b4:	7819      	ldrb	r1, [r3, #0]
  3321b6:	404a      	eors	r2, r1
  3321b8:	701a      	strb	r2, [r3, #0]
  3321ba:	7839      	ldrb	r1, [r7, #0]
  3321bc:	3b01      	subs	r3, #1
  3321be:	404a      	eors	r2, r1
  3321c0:	703a      	strb	r2, [r7, #0]
  3321c2:	3701      	adds	r7, #1
  3321c4:	429f      	cmp	r7, r3
  3321c6:	d3f1      	bcc.n	3321ac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1f18>
  3321c8:	238d      	movs	r3, #141
  3321ca:	009b      	lsls	r3, r3, #2
  3321cc:	18e7      	adds	r7, r4, r3
  3321ce:	1c30      	adds	r0, r6, #0
  3321d0:	1c39      	adds	r1, r7, #0
  3321d2:	f796 ff45 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3321d6:	2301      	movs	r3, #1
  3321d8:	9301      	str	r3, [sp, #4]
  3321da:	782b      	ldrb	r3, [r5, #0]
  3321dc:	2b00      	cmp	r3, #0
  3321de:	d10f      	bne.n	332200 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1f6c>
  3321e0:	4a3e      	ldr	r2, [pc, #248]	(3322dc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2048>)
  3321e2:	18a3      	adds	r3, r4, r2
  3321e4:	7819      	ldrb	r1, [r3, #0]
  3321e6:	783a      	ldrb	r2, [r7, #0]
  3321e8:	404a      	eors	r2, r1
  3321ea:	703a      	strb	r2, [r7, #0]
  3321ec:	7819      	ldrb	r1, [r3, #0]
  3321ee:	404a      	eors	r2, r1
  3321f0:	701a      	strb	r2, [r3, #0]
  3321f2:	7839      	ldrb	r1, [r7, #0]
  3321f4:	3b01      	subs	r3, #1
  3321f6:	404a      	eors	r2, r1
  3321f8:	703a      	strb	r2, [r7, #0]
  3321fa:	3701      	adds	r7, #1
  3321fc:	429f      	cmp	r7, r3
  3321fe:	d3f1      	bcc.n	3321e4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1f50>
  332200:	238e      	movs	r3, #142
  332202:	009b      	lsls	r3, r3, #2
  332204:	18e7      	adds	r7, r4, r3
  332206:	1c30      	adds	r0, r6, #0
  332208:	1c39      	adds	r1, r7, #0
  33220a:	f796 ff29 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33220e:	2301      	movs	r3, #1
  332210:	9301      	str	r3, [sp, #4]
  332212:	782b      	ldrb	r3, [r5, #0]
  332214:	2b00      	cmp	r3, #0
  332216:	d10f      	bne.n	332238 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1fa4>
  332218:	4a31      	ldr	r2, [pc, #196]	(3322e0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x204c>)
  33221a:	18a3      	adds	r3, r4, r2
  33221c:	7819      	ldrb	r1, [r3, #0]
  33221e:	783a      	ldrb	r2, [r7, #0]
  332220:	404a      	eors	r2, r1
  332222:	703a      	strb	r2, [r7, #0]
  332224:	7819      	ldrb	r1, [r3, #0]
  332226:	404a      	eors	r2, r1
  332228:	701a      	strb	r2, [r3, #0]
  33222a:	7839      	ldrb	r1, [r7, #0]
  33222c:	3b01      	subs	r3, #1
  33222e:	404a      	eors	r2, r1
  332230:	703a      	strb	r2, [r7, #0]
  332232:	3701      	adds	r7, #1
  332234:	429f      	cmp	r7, r3
  332236:	d3f1      	bcc.n	33221c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1f88>
  332238:	238f      	movs	r3, #143
  33223a:	009b      	lsls	r3, r3, #2
  33223c:	18e7      	adds	r7, r4, r3
  33223e:	1c30      	adds	r0, r6, #0
  332240:	1c39      	adds	r1, r7, #0
  332242:	f796 ff0d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332246:	2301      	movs	r3, #1
  332248:	9301      	str	r3, [sp, #4]
  33224a:	782b      	ldrb	r3, [r5, #0]
  33224c:	2b00      	cmp	r3, #0
  33224e:	d10f      	bne.n	332270 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1fdc>
  332250:	4a24      	ldr	r2, [pc, #144]	(3322e4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2050>)
  332252:	18a3      	adds	r3, r4, r2
  332254:	7819      	ldrb	r1, [r3, #0]
  332256:	783a      	ldrb	r2, [r7, #0]
  332258:	404a      	eors	r2, r1
  33225a:	703a      	strb	r2, [r7, #0]
  33225c:	7819      	ldrb	r1, [r3, #0]
  33225e:	404a      	eors	r2, r1
  332260:	701a      	strb	r2, [r3, #0]
  332262:	7839      	ldrb	r1, [r7, #0]
  332264:	3b01      	subs	r3, #1
  332266:	404a      	eors	r2, r1
  332268:	703a      	strb	r2, [r7, #0]
  33226a:	3701      	adds	r7, #1
  33226c:	429f      	cmp	r7, r3
  33226e:	d3f1      	bcc.n	332254 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1fc0>
  332270:	2390      	movs	r3, #144
  332272:	009b      	lsls	r3, r3, #2
  332274:	18e7      	adds	r7, r4, r3
  332276:	1c30      	adds	r0, r6, #0
  332278:	1c39      	adds	r1, r7, #0
  33227a:	f796 fef1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33227e:	2301      	movs	r3, #1
  332280:	9301      	str	r3, [sp, #4]
  332282:	782b      	ldrb	r3, [r5, #0]
  332284:	2b00      	cmp	r3, #0
  332286:	d131      	bne.n	3322ec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2058>
  332288:	4a17      	ldr	r2, [pc, #92]	(3322e8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2054>)
  33228a:	18a3      	adds	r3, r4, r2
  33228c:	7819      	ldrb	r1, [r3, #0]
  33228e:	783a      	ldrb	r2, [r7, #0]
  332290:	404a      	eors	r2, r1
  332292:	703a      	strb	r2, [r7, #0]
  332294:	7819      	ldrb	r1, [r3, #0]
  332296:	404a      	eors	r2, r1
  332298:	701a      	strb	r2, [r3, #0]
  33229a:	7839      	ldrb	r1, [r7, #0]
  33229c:	3b01      	subs	r3, #1
  33229e:	404a      	eors	r2, r1
  3322a0:	703a      	strb	r2, [r7, #0]
  3322a2:	3701      	adds	r7, #1
  3322a4:	429f      	cmp	r7, r3
  3322a6:	d3f1      	bcc.n	33228c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x1ff8>
  3322a8:	e020      	b.n	3322ec <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2058>
  3322aa:	46c0      	nop			(mov r8, r8)
  3322ac:	00000207 	.word	0x00000207
  3322b0:	0000020b 	.word	0x0000020b
  3322b4:	0000020f 	.word	0x0000020f
  3322b8:	00000213 	.word	0x00000213
  3322bc:	00000217 	.word	0x00000217
  3322c0:	0000021b 	.word	0x0000021b
  3322c4:	0000021f 	.word	0x0000021f
  3322c8:	00000223 	.word	0x00000223
  3322cc:	00000227 	.word	0x00000227
  3322d0:	0000022b 	.word	0x0000022b
  3322d4:	0000022f 	.word	0x0000022f
  3322d8:	00000233 	.word	0x00000233
  3322dc:	00000237 	.word	0x00000237
  3322e0:	0000023b 	.word	0x0000023b
  3322e4:	0000023f 	.word	0x0000023f
  3322e8:	00000243 	.word	0x00000243
  3322ec:	2391      	movs	r3, #145
  3322ee:	009b      	lsls	r3, r3, #2
  3322f0:	18e7      	adds	r7, r4, r3
  3322f2:	1c30      	adds	r0, r6, #0
  3322f4:	1c39      	adds	r1, r7, #0
  3322f6:	f796 feb3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3322fa:	2301      	movs	r3, #1
  3322fc:	9301      	str	r3, [sp, #4]
  3322fe:	782b      	ldrb	r3, [r5, #0]
  332300:	2b00      	cmp	r3, #0
  332302:	d10f      	bne.n	332324 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2090>
  332304:	4ada      	ldr	r2, [pc, #872]	(332670 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23dc>)
  332306:	18a3      	adds	r3, r4, r2
  332308:	7819      	ldrb	r1, [r3, #0]
  33230a:	783a      	ldrb	r2, [r7, #0]
  33230c:	404a      	eors	r2, r1
  33230e:	703a      	strb	r2, [r7, #0]
  332310:	7819      	ldrb	r1, [r3, #0]
  332312:	404a      	eors	r2, r1
  332314:	701a      	strb	r2, [r3, #0]
  332316:	7839      	ldrb	r1, [r7, #0]
  332318:	3b01      	subs	r3, #1
  33231a:	404a      	eors	r2, r1
  33231c:	703a      	strb	r2, [r7, #0]
  33231e:	3701      	adds	r7, #1
  332320:	429f      	cmp	r7, r3
  332322:	d3f1      	bcc.n	332308 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2074>
  332324:	2392      	movs	r3, #146
  332326:	009b      	lsls	r3, r3, #2
  332328:	18e7      	adds	r7, r4, r3
  33232a:	1c30      	adds	r0, r6, #0
  33232c:	1c39      	adds	r1, r7, #0
  33232e:	f796 fe97 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332332:	2301      	movs	r3, #1
  332334:	9301      	str	r3, [sp, #4]
  332336:	782b      	ldrb	r3, [r5, #0]
  332338:	2b00      	cmp	r3, #0
  33233a:	d10f      	bne.n	33235c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x20c8>
  33233c:	4acd      	ldr	r2, [pc, #820]	(332674 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23e0>)
  33233e:	18a3      	adds	r3, r4, r2
  332340:	7819      	ldrb	r1, [r3, #0]
  332342:	783a      	ldrb	r2, [r7, #0]
  332344:	404a      	eors	r2, r1
  332346:	703a      	strb	r2, [r7, #0]
  332348:	7819      	ldrb	r1, [r3, #0]
  33234a:	404a      	eors	r2, r1
  33234c:	701a      	strb	r2, [r3, #0]
  33234e:	7839      	ldrb	r1, [r7, #0]
  332350:	3b01      	subs	r3, #1
  332352:	404a      	eors	r2, r1
  332354:	703a      	strb	r2, [r7, #0]
  332356:	3701      	adds	r7, #1
  332358:	429f      	cmp	r7, r3
  33235a:	d3f1      	bcc.n	332340 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x20ac>
  33235c:	2393      	movs	r3, #147
  33235e:	009b      	lsls	r3, r3, #2
  332360:	18e7      	adds	r7, r4, r3
  332362:	1c30      	adds	r0, r6, #0
  332364:	1c39      	adds	r1, r7, #0
  332366:	f796 fe7b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33236a:	2301      	movs	r3, #1
  33236c:	9301      	str	r3, [sp, #4]
  33236e:	782b      	ldrb	r3, [r5, #0]
  332370:	2b00      	cmp	r3, #0
  332372:	d10f      	bne.n	332394 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2100>
  332374:	4ac0      	ldr	r2, [pc, #768]	(332678 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23e4>)
  332376:	18a3      	adds	r3, r4, r2
  332378:	7819      	ldrb	r1, [r3, #0]
  33237a:	783a      	ldrb	r2, [r7, #0]
  33237c:	404a      	eors	r2, r1
  33237e:	703a      	strb	r2, [r7, #0]
  332380:	7819      	ldrb	r1, [r3, #0]
  332382:	404a      	eors	r2, r1
  332384:	701a      	strb	r2, [r3, #0]
  332386:	7839      	ldrb	r1, [r7, #0]
  332388:	3b01      	subs	r3, #1
  33238a:	404a      	eors	r2, r1
  33238c:	703a      	strb	r2, [r7, #0]
  33238e:	3701      	adds	r7, #1
  332390:	429f      	cmp	r7, r3
  332392:	d3f1      	bcc.n	332378 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x20e4>
  332394:	2394      	movs	r3, #148
  332396:	009b      	lsls	r3, r3, #2
  332398:	18e7      	adds	r7, r4, r3
  33239a:	1c30      	adds	r0, r6, #0
  33239c:	1c39      	adds	r1, r7, #0
  33239e:	f796 fe5f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3323a2:	2301      	movs	r3, #1
  3323a4:	9301      	str	r3, [sp, #4]
  3323a6:	782b      	ldrb	r3, [r5, #0]
  3323a8:	2b00      	cmp	r3, #0
  3323aa:	d10f      	bne.n	3323cc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2138>
  3323ac:	4ab3      	ldr	r2, [pc, #716]	(33267c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23e8>)
  3323ae:	18a3      	adds	r3, r4, r2
  3323b0:	7819      	ldrb	r1, [r3, #0]
  3323b2:	783a      	ldrb	r2, [r7, #0]
  3323b4:	404a      	eors	r2, r1
  3323b6:	703a      	strb	r2, [r7, #0]
  3323b8:	7819      	ldrb	r1, [r3, #0]
  3323ba:	404a      	eors	r2, r1
  3323bc:	701a      	strb	r2, [r3, #0]
  3323be:	7839      	ldrb	r1, [r7, #0]
  3323c0:	3b01      	subs	r3, #1
  3323c2:	404a      	eors	r2, r1
  3323c4:	703a      	strb	r2, [r7, #0]
  3323c6:	3701      	adds	r7, #1
  3323c8:	429f      	cmp	r7, r3
  3323ca:	d3f1      	bcc.n	3323b0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x211c>
  3323cc:	2395      	movs	r3, #149
  3323ce:	009b      	lsls	r3, r3, #2
  3323d0:	18e7      	adds	r7, r4, r3
  3323d2:	1c30      	adds	r0, r6, #0
  3323d4:	1c39      	adds	r1, r7, #0
  3323d6:	f796 fe43 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3323da:	2301      	movs	r3, #1
  3323dc:	9301      	str	r3, [sp, #4]
  3323de:	782b      	ldrb	r3, [r5, #0]
  3323e0:	2b00      	cmp	r3, #0
  3323e2:	d10f      	bne.n	332404 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2170>
  3323e4:	4aa6      	ldr	r2, [pc, #664]	(332680 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23ec>)
  3323e6:	18a3      	adds	r3, r4, r2
  3323e8:	7819      	ldrb	r1, [r3, #0]
  3323ea:	783a      	ldrb	r2, [r7, #0]
  3323ec:	404a      	eors	r2, r1
  3323ee:	703a      	strb	r2, [r7, #0]
  3323f0:	7819      	ldrb	r1, [r3, #0]
  3323f2:	404a      	eors	r2, r1
  3323f4:	701a      	strb	r2, [r3, #0]
  3323f6:	7839      	ldrb	r1, [r7, #0]
  3323f8:	3b01      	subs	r3, #1
  3323fa:	404a      	eors	r2, r1
  3323fc:	703a      	strb	r2, [r7, #0]
  3323fe:	3701      	adds	r7, #1
  332400:	429f      	cmp	r7, r3
  332402:	d3f1      	bcc.n	3323e8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2154>
  332404:	2396      	movs	r3, #150
  332406:	009b      	lsls	r3, r3, #2
  332408:	18e7      	adds	r7, r4, r3
  33240a:	1c30      	adds	r0, r6, #0
  33240c:	1c39      	adds	r1, r7, #0
  33240e:	f796 fe27 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332412:	2301      	movs	r3, #1
  332414:	9301      	str	r3, [sp, #4]
  332416:	782b      	ldrb	r3, [r5, #0]
  332418:	2b00      	cmp	r3, #0
  33241a:	d10f      	bne.n	33243c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x21a8>
  33241c:	4a99      	ldr	r2, [pc, #612]	(332684 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23f0>)
  33241e:	18a3      	adds	r3, r4, r2
  332420:	7819      	ldrb	r1, [r3, #0]
  332422:	783a      	ldrb	r2, [r7, #0]
  332424:	404a      	eors	r2, r1
  332426:	703a      	strb	r2, [r7, #0]
  332428:	7819      	ldrb	r1, [r3, #0]
  33242a:	404a      	eors	r2, r1
  33242c:	701a      	strb	r2, [r3, #0]
  33242e:	7839      	ldrb	r1, [r7, #0]
  332430:	3b01      	subs	r3, #1
  332432:	404a      	eors	r2, r1
  332434:	703a      	strb	r2, [r7, #0]
  332436:	3701      	adds	r7, #1
  332438:	429f      	cmp	r7, r3
  33243a:	d3f1      	bcc.n	332420 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x218c>
  33243c:	2397      	movs	r3, #151
  33243e:	009b      	lsls	r3, r3, #2
  332440:	18e7      	adds	r7, r4, r3
  332442:	1c30      	adds	r0, r6, #0
  332444:	1c39      	adds	r1, r7, #0
  332446:	f796 fe0b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33244a:	2301      	movs	r3, #1
  33244c:	9301      	str	r3, [sp, #4]
  33244e:	782b      	ldrb	r3, [r5, #0]
  332450:	2b00      	cmp	r3, #0
  332452:	d10f      	bne.n	332474 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x21e0>
  332454:	4a8c      	ldr	r2, [pc, #560]	(332688 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23f4>)
  332456:	18a3      	adds	r3, r4, r2
  332458:	7819      	ldrb	r1, [r3, #0]
  33245a:	783a      	ldrb	r2, [r7, #0]
  33245c:	404a      	eors	r2, r1
  33245e:	703a      	strb	r2, [r7, #0]
  332460:	7819      	ldrb	r1, [r3, #0]
  332462:	404a      	eors	r2, r1
  332464:	701a      	strb	r2, [r3, #0]
  332466:	7839      	ldrb	r1, [r7, #0]
  332468:	3b01      	subs	r3, #1
  33246a:	404a      	eors	r2, r1
  33246c:	703a      	strb	r2, [r7, #0]
  33246e:	3701      	adds	r7, #1
  332470:	429f      	cmp	r7, r3
  332472:	d3f1      	bcc.n	332458 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x21c4>
  332474:	2398      	movs	r3, #152
  332476:	009b      	lsls	r3, r3, #2
  332478:	18e7      	adds	r7, r4, r3
  33247a:	1c30      	adds	r0, r6, #0
  33247c:	1c39      	adds	r1, r7, #0
  33247e:	f796 fdef 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332482:	2301      	movs	r3, #1
  332484:	9301      	str	r3, [sp, #4]
  332486:	782b      	ldrb	r3, [r5, #0]
  332488:	2b00      	cmp	r3, #0
  33248a:	d10f      	bne.n	3324ac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2218>
  33248c:	4a7f      	ldr	r2, [pc, #508]	(33268c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23f8>)
  33248e:	18a3      	adds	r3, r4, r2
  332490:	7819      	ldrb	r1, [r3, #0]
  332492:	783a      	ldrb	r2, [r7, #0]
  332494:	404a      	eors	r2, r1
  332496:	703a      	strb	r2, [r7, #0]
  332498:	7819      	ldrb	r1, [r3, #0]
  33249a:	404a      	eors	r2, r1
  33249c:	701a      	strb	r2, [r3, #0]
  33249e:	7839      	ldrb	r1, [r7, #0]
  3324a0:	3b01      	subs	r3, #1
  3324a2:	404a      	eors	r2, r1
  3324a4:	703a      	strb	r2, [r7, #0]
  3324a6:	3701      	adds	r7, #1
  3324a8:	429f      	cmp	r7, r3
  3324aa:	d3f1      	bcc.n	332490 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x21fc>
  3324ac:	2399      	movs	r3, #153
  3324ae:	009b      	lsls	r3, r3, #2
  3324b0:	18e7      	adds	r7, r4, r3
  3324b2:	1c30      	adds	r0, r6, #0
  3324b4:	1c39      	adds	r1, r7, #0
  3324b6:	f796 fdd3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3324ba:	2301      	movs	r3, #1
  3324bc:	9301      	str	r3, [sp, #4]
  3324be:	782b      	ldrb	r3, [r5, #0]
  3324c0:	2b00      	cmp	r3, #0
  3324c2:	d10f      	bne.n	3324e4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2250>
  3324c4:	4a72      	ldr	r2, [pc, #456]	(332690 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23fc>)
  3324c6:	18a3      	adds	r3, r4, r2
  3324c8:	7819      	ldrb	r1, [r3, #0]
  3324ca:	783a      	ldrb	r2, [r7, #0]
  3324cc:	404a      	eors	r2, r1
  3324ce:	703a      	strb	r2, [r7, #0]
  3324d0:	7819      	ldrb	r1, [r3, #0]
  3324d2:	404a      	eors	r2, r1
  3324d4:	701a      	strb	r2, [r3, #0]
  3324d6:	7839      	ldrb	r1, [r7, #0]
  3324d8:	3b01      	subs	r3, #1
  3324da:	404a      	eors	r2, r1
  3324dc:	703a      	strb	r2, [r7, #0]
  3324de:	3701      	adds	r7, #1
  3324e0:	429f      	cmp	r7, r3
  3324e2:	d3f1      	bcc.n	3324c8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2234>
  3324e4:	239a      	movs	r3, #154
  3324e6:	009b      	lsls	r3, r3, #2
  3324e8:	18e7      	adds	r7, r4, r3
  3324ea:	1c30      	adds	r0, r6, #0
  3324ec:	1c39      	adds	r1, r7, #0
  3324ee:	f796 fdb7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3324f2:	2301      	movs	r3, #1
  3324f4:	9301      	str	r3, [sp, #4]
  3324f6:	782b      	ldrb	r3, [r5, #0]
  3324f8:	2b00      	cmp	r3, #0
  3324fa:	d10f      	bne.n	33251c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2288>
  3324fc:	4a65      	ldr	r2, [pc, #404]	(332694 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2400>)
  3324fe:	18a3      	adds	r3, r4, r2
  332500:	7819      	ldrb	r1, [r3, #0]
  332502:	783a      	ldrb	r2, [r7, #0]
  332504:	404a      	eors	r2, r1
  332506:	703a      	strb	r2, [r7, #0]
  332508:	7819      	ldrb	r1, [r3, #0]
  33250a:	404a      	eors	r2, r1
  33250c:	701a      	strb	r2, [r3, #0]
  33250e:	7839      	ldrb	r1, [r7, #0]
  332510:	3b01      	subs	r3, #1
  332512:	404a      	eors	r2, r1
  332514:	703a      	strb	r2, [r7, #0]
  332516:	3701      	adds	r7, #1
  332518:	429f      	cmp	r7, r3
  33251a:	d3f1      	bcc.n	332500 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x226c>
  33251c:	239b      	movs	r3, #155
  33251e:	009b      	lsls	r3, r3, #2
  332520:	18e7      	adds	r7, r4, r3
  332522:	1c30      	adds	r0, r6, #0
  332524:	1c39      	adds	r1, r7, #0
  332526:	f796 fd9b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33252a:	2301      	movs	r3, #1
  33252c:	9301      	str	r3, [sp, #4]
  33252e:	782b      	ldrb	r3, [r5, #0]
  332530:	2b00      	cmp	r3, #0
  332532:	d10f      	bne.n	332554 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x22c0>
  332534:	4a58      	ldr	r2, [pc, #352]	(332698 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2404>)
  332536:	18a3      	adds	r3, r4, r2
  332538:	7819      	ldrb	r1, [r3, #0]
  33253a:	783a      	ldrb	r2, [r7, #0]
  33253c:	404a      	eors	r2, r1
  33253e:	703a      	strb	r2, [r7, #0]
  332540:	7819      	ldrb	r1, [r3, #0]
  332542:	404a      	eors	r2, r1
  332544:	701a      	strb	r2, [r3, #0]
  332546:	7839      	ldrb	r1, [r7, #0]
  332548:	3b01      	subs	r3, #1
  33254a:	404a      	eors	r2, r1
  33254c:	703a      	strb	r2, [r7, #0]
  33254e:	3701      	adds	r7, #1
  332550:	429f      	cmp	r7, r3
  332552:	d3f1      	bcc.n	332538 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x22a4>
  332554:	239c      	movs	r3, #156
  332556:	009b      	lsls	r3, r3, #2
  332558:	18e7      	adds	r7, r4, r3
  33255a:	1c30      	adds	r0, r6, #0
  33255c:	1c39      	adds	r1, r7, #0
  33255e:	f796 fd7f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332562:	2301      	movs	r3, #1
  332564:	9301      	str	r3, [sp, #4]
  332566:	782b      	ldrb	r3, [r5, #0]
  332568:	2b00      	cmp	r3, #0
  33256a:	d10f      	bne.n	33258c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x22f8>
  33256c:	4a4b      	ldr	r2, [pc, #300]	(33269c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2408>)
  33256e:	18a3      	adds	r3, r4, r2
  332570:	7819      	ldrb	r1, [r3, #0]
  332572:	783a      	ldrb	r2, [r7, #0]
  332574:	404a      	eors	r2, r1
  332576:	703a      	strb	r2, [r7, #0]
  332578:	7819      	ldrb	r1, [r3, #0]
  33257a:	404a      	eors	r2, r1
  33257c:	701a      	strb	r2, [r3, #0]
  33257e:	7839      	ldrb	r1, [r7, #0]
  332580:	3b01      	subs	r3, #1
  332582:	404a      	eors	r2, r1
  332584:	703a      	strb	r2, [r7, #0]
  332586:	3701      	adds	r7, #1
  332588:	429f      	cmp	r7, r3
  33258a:	d3f1      	bcc.n	332570 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x22dc>
  33258c:	239d      	movs	r3, #157
  33258e:	009b      	lsls	r3, r3, #2
  332590:	18e7      	adds	r7, r4, r3
  332592:	1c30      	adds	r0, r6, #0
  332594:	1c39      	adds	r1, r7, #0
  332596:	f796 fd63 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33259a:	2301      	movs	r3, #1
  33259c:	9301      	str	r3, [sp, #4]
  33259e:	782b      	ldrb	r3, [r5, #0]
  3325a0:	2b00      	cmp	r3, #0
  3325a2:	d10f      	bne.n	3325c4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2330>
  3325a4:	4a3e      	ldr	r2, [pc, #248]	(3326a0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x240c>)
  3325a6:	18a3      	adds	r3, r4, r2
  3325a8:	7819      	ldrb	r1, [r3, #0]
  3325aa:	783a      	ldrb	r2, [r7, #0]
  3325ac:	404a      	eors	r2, r1
  3325ae:	703a      	strb	r2, [r7, #0]
  3325b0:	7819      	ldrb	r1, [r3, #0]
  3325b2:	404a      	eors	r2, r1
  3325b4:	701a      	strb	r2, [r3, #0]
  3325b6:	7839      	ldrb	r1, [r7, #0]
  3325b8:	3b01      	subs	r3, #1
  3325ba:	404a      	eors	r2, r1
  3325bc:	703a      	strb	r2, [r7, #0]
  3325be:	3701      	adds	r7, #1
  3325c0:	429f      	cmp	r7, r3
  3325c2:	d3f1      	bcc.n	3325a8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2314>
  3325c4:	239e      	movs	r3, #158
  3325c6:	009b      	lsls	r3, r3, #2
  3325c8:	18e7      	adds	r7, r4, r3
  3325ca:	1c30      	adds	r0, r6, #0
  3325cc:	1c39      	adds	r1, r7, #0
  3325ce:	f796 fd47 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3325d2:	2301      	movs	r3, #1
  3325d4:	9301      	str	r3, [sp, #4]
  3325d6:	782b      	ldrb	r3, [r5, #0]
  3325d8:	2b00      	cmp	r3, #0
  3325da:	d10f      	bne.n	3325fc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2368>
  3325dc:	4a31      	ldr	r2, [pc, #196]	(3326a4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2410>)
  3325de:	18a3      	adds	r3, r4, r2
  3325e0:	7819      	ldrb	r1, [r3, #0]
  3325e2:	783a      	ldrb	r2, [r7, #0]
  3325e4:	404a      	eors	r2, r1
  3325e6:	703a      	strb	r2, [r7, #0]
  3325e8:	7819      	ldrb	r1, [r3, #0]
  3325ea:	404a      	eors	r2, r1
  3325ec:	701a      	strb	r2, [r3, #0]
  3325ee:	7839      	ldrb	r1, [r7, #0]
  3325f0:	3b01      	subs	r3, #1
  3325f2:	404a      	eors	r2, r1
  3325f4:	703a      	strb	r2, [r7, #0]
  3325f6:	3701      	adds	r7, #1
  3325f8:	429f      	cmp	r7, r3
  3325fa:	d3f1      	bcc.n	3325e0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x234c>
  3325fc:	239f      	movs	r3, #159
  3325fe:	009b      	lsls	r3, r3, #2
  332600:	18e7      	adds	r7, r4, r3
  332602:	1c30      	adds	r0, r6, #0
  332604:	1c39      	adds	r1, r7, #0
  332606:	f796 fd2b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33260a:	2301      	movs	r3, #1
  33260c:	9301      	str	r3, [sp, #4]
  33260e:	782b      	ldrb	r3, [r5, #0]
  332610:	2b00      	cmp	r3, #0
  332612:	d10f      	bne.n	332634 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23a0>
  332614:	4a24      	ldr	r2, [pc, #144]	(3326a8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2414>)
  332616:	18a3      	adds	r3, r4, r2
  332618:	7819      	ldrb	r1, [r3, #0]
  33261a:	783a      	ldrb	r2, [r7, #0]
  33261c:	404a      	eors	r2, r1
  33261e:	703a      	strb	r2, [r7, #0]
  332620:	7819      	ldrb	r1, [r3, #0]
  332622:	404a      	eors	r2, r1
  332624:	701a      	strb	r2, [r3, #0]
  332626:	7839      	ldrb	r1, [r7, #0]
  332628:	3b01      	subs	r3, #1
  33262a:	404a      	eors	r2, r1
  33262c:	703a      	strb	r2, [r7, #0]
  33262e:	3701      	adds	r7, #1
  332630:	429f      	cmp	r7, r3
  332632:	d3f1      	bcc.n	332618 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2384>
  332634:	23a0      	movs	r3, #160
  332636:	009b      	lsls	r3, r3, #2
  332638:	18e7      	adds	r7, r4, r3
  33263a:	1c30      	adds	r0, r6, #0
  33263c:	1c39      	adds	r1, r7, #0
  33263e:	f796 fd0f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332642:	2301      	movs	r3, #1
  332644:	9301      	str	r3, [sp, #4]
  332646:	782b      	ldrb	r3, [r5, #0]
  332648:	2b00      	cmp	r3, #0
  33264a:	d131      	bne.n	3326b0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x241c>
  33264c:	4a17      	ldr	r2, [pc, #92]	(3326ac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2418>)
  33264e:	18a3      	adds	r3, r4, r2
  332650:	7819      	ldrb	r1, [r3, #0]
  332652:	783a      	ldrb	r2, [r7, #0]
  332654:	404a      	eors	r2, r1
  332656:	703a      	strb	r2, [r7, #0]
  332658:	7819      	ldrb	r1, [r3, #0]
  33265a:	404a      	eors	r2, r1
  33265c:	701a      	strb	r2, [r3, #0]
  33265e:	7839      	ldrb	r1, [r7, #0]
  332660:	3b01      	subs	r3, #1
  332662:	404a      	eors	r2, r1
  332664:	703a      	strb	r2, [r7, #0]
  332666:	3701      	adds	r7, #1
  332668:	429f      	cmp	r7, r3
  33266a:	d3f1      	bcc.n	332650 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x23bc>
  33266c:	e020      	b.n	3326b0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x241c>
  33266e:	46c0      	nop			(mov r8, r8)
  332670:	00000247 	.word	0x00000247
  332674:	0000024b 	.word	0x0000024b
  332678:	0000024f 	.word	0x0000024f
  33267c:	00000253 	.word	0x00000253
  332680:	00000257 	.word	0x00000257
  332684:	0000025b 	.word	0x0000025b
  332688:	0000025f 	.word	0x0000025f
  33268c:	00000263 	.word	0x00000263
  332690:	00000267 	.word	0x00000267
  332694:	0000026b 	.word	0x0000026b
  332698:	0000026f 	.word	0x0000026f
  33269c:	00000273 	.word	0x00000273
  3326a0:	00000277 	.word	0x00000277
  3326a4:	0000027b 	.word	0x0000027b
  3326a8:	0000027f 	.word	0x0000027f
  3326ac:	00000283 	.word	0x00000283
  3326b0:	23a1      	movs	r3, #161
  3326b2:	009b      	lsls	r3, r3, #2
  3326b4:	18e7      	adds	r7, r4, r3
  3326b6:	1c30      	adds	r0, r6, #0
  3326b8:	1c39      	adds	r1, r7, #0
  3326ba:	f796 fcd1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3326be:	2301      	movs	r3, #1
  3326c0:	9301      	str	r3, [sp, #4]
  3326c2:	782b      	ldrb	r3, [r5, #0]
  3326c4:	2b00      	cmp	r3, #0
  3326c6:	d10f      	bne.n	3326e8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2454>
  3326c8:	4aa2      	ldr	r2, [pc, #648]	(332954 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26c0>)
  3326ca:	18a3      	adds	r3, r4, r2
  3326cc:	7819      	ldrb	r1, [r3, #0]
  3326ce:	783a      	ldrb	r2, [r7, #0]
  3326d0:	404a      	eors	r2, r1
  3326d2:	703a      	strb	r2, [r7, #0]
  3326d4:	7819      	ldrb	r1, [r3, #0]
  3326d6:	404a      	eors	r2, r1
  3326d8:	701a      	strb	r2, [r3, #0]
  3326da:	7839      	ldrb	r1, [r7, #0]
  3326dc:	3b01      	subs	r3, #1
  3326de:	404a      	eors	r2, r1
  3326e0:	703a      	strb	r2, [r7, #0]
  3326e2:	3701      	adds	r7, #1
  3326e4:	429f      	cmp	r7, r3
  3326e6:	d3f1      	bcc.n	3326cc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2438>
  3326e8:	23a2      	movs	r3, #162
  3326ea:	009b      	lsls	r3, r3, #2
  3326ec:	18e7      	adds	r7, r4, r3
  3326ee:	1c30      	adds	r0, r6, #0
  3326f0:	1c39      	adds	r1, r7, #0
  3326f2:	f796 fcb5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3326f6:	2301      	movs	r3, #1
  3326f8:	9301      	str	r3, [sp, #4]
  3326fa:	782b      	ldrb	r3, [r5, #0]
  3326fc:	2b00      	cmp	r3, #0
  3326fe:	d10f      	bne.n	332720 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x248c>
  332700:	4a95      	ldr	r2, [pc, #596]	(332958 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26c4>)
  332702:	18a3      	adds	r3, r4, r2
  332704:	7819      	ldrb	r1, [r3, #0]
  332706:	783a      	ldrb	r2, [r7, #0]
  332708:	404a      	eors	r2, r1
  33270a:	703a      	strb	r2, [r7, #0]
  33270c:	7819      	ldrb	r1, [r3, #0]
  33270e:	404a      	eors	r2, r1
  332710:	701a      	strb	r2, [r3, #0]
  332712:	7839      	ldrb	r1, [r7, #0]
  332714:	3b01      	subs	r3, #1
  332716:	404a      	eors	r2, r1
  332718:	703a      	strb	r2, [r7, #0]
  33271a:	3701      	adds	r7, #1
  33271c:	429f      	cmp	r7, r3
  33271e:	d3f1      	bcc.n	332704 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2470>
  332720:	23a3      	movs	r3, #163
  332722:	009b      	lsls	r3, r3, #2
  332724:	18e7      	adds	r7, r4, r3
  332726:	1c30      	adds	r0, r6, #0
  332728:	1c39      	adds	r1, r7, #0
  33272a:	f796 fc99 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33272e:	2301      	movs	r3, #1
  332730:	9301      	str	r3, [sp, #4]
  332732:	782b      	ldrb	r3, [r5, #0]
  332734:	2b00      	cmp	r3, #0
  332736:	d10f      	bne.n	332758 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x24c4>
  332738:	4a88      	ldr	r2, [pc, #544]	(33295c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26c8>)
  33273a:	18a3      	adds	r3, r4, r2
  33273c:	7819      	ldrb	r1, [r3, #0]
  33273e:	783a      	ldrb	r2, [r7, #0]
  332740:	404a      	eors	r2, r1
  332742:	703a      	strb	r2, [r7, #0]
  332744:	7819      	ldrb	r1, [r3, #0]
  332746:	404a      	eors	r2, r1
  332748:	701a      	strb	r2, [r3, #0]
  33274a:	7839      	ldrb	r1, [r7, #0]
  33274c:	3b01      	subs	r3, #1
  33274e:	404a      	eors	r2, r1
  332750:	703a      	strb	r2, [r7, #0]
  332752:	3701      	adds	r7, #1
  332754:	429f      	cmp	r7, r3
  332756:	d3f1      	bcc.n	33273c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x24a8>
  332758:	23a4      	movs	r3, #164
  33275a:	009b      	lsls	r3, r3, #2
  33275c:	18e7      	adds	r7, r4, r3
  33275e:	1c30      	adds	r0, r6, #0
  332760:	1c39      	adds	r1, r7, #0
  332762:	f796 fc7d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332766:	2301      	movs	r3, #1
  332768:	9301      	str	r3, [sp, #4]
  33276a:	782b      	ldrb	r3, [r5, #0]
  33276c:	2b00      	cmp	r3, #0
  33276e:	d10f      	bne.n	332790 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x24fc>
  332770:	4a7b      	ldr	r2, [pc, #492]	(332960 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26cc>)
  332772:	18a3      	adds	r3, r4, r2
  332774:	7819      	ldrb	r1, [r3, #0]
  332776:	783a      	ldrb	r2, [r7, #0]
  332778:	404a      	eors	r2, r1
  33277a:	703a      	strb	r2, [r7, #0]
  33277c:	7819      	ldrb	r1, [r3, #0]
  33277e:	404a      	eors	r2, r1
  332780:	701a      	strb	r2, [r3, #0]
  332782:	7839      	ldrb	r1, [r7, #0]
  332784:	3b01      	subs	r3, #1
  332786:	404a      	eors	r2, r1
  332788:	703a      	strb	r2, [r7, #0]
  33278a:	3701      	adds	r7, #1
  33278c:	429f      	cmp	r7, r3
  33278e:	d3f1      	bcc.n	332774 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x24e0>
  332790:	23a5      	movs	r3, #165
  332792:	009b      	lsls	r3, r3, #2
  332794:	18e7      	adds	r7, r4, r3
  332796:	1c30      	adds	r0, r6, #0
  332798:	1c39      	adds	r1, r7, #0
  33279a:	f796 fc61 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33279e:	2301      	movs	r3, #1
  3327a0:	9301      	str	r3, [sp, #4]
  3327a2:	782b      	ldrb	r3, [r5, #0]
  3327a4:	2b00      	cmp	r3, #0
  3327a6:	d10f      	bne.n	3327c8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2534>
  3327a8:	4a6e      	ldr	r2, [pc, #440]	(332964 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26d0>)
  3327aa:	18a3      	adds	r3, r4, r2
  3327ac:	7819      	ldrb	r1, [r3, #0]
  3327ae:	783a      	ldrb	r2, [r7, #0]
  3327b0:	404a      	eors	r2, r1
  3327b2:	703a      	strb	r2, [r7, #0]
  3327b4:	7819      	ldrb	r1, [r3, #0]
  3327b6:	404a      	eors	r2, r1
  3327b8:	701a      	strb	r2, [r3, #0]
  3327ba:	7839      	ldrb	r1, [r7, #0]
  3327bc:	3b01      	subs	r3, #1
  3327be:	404a      	eors	r2, r1
  3327c0:	703a      	strb	r2, [r7, #0]
  3327c2:	3701      	adds	r7, #1
  3327c4:	429f      	cmp	r7, r3
  3327c6:	d3f1      	bcc.n	3327ac <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2518>
  3327c8:	23a6      	movs	r3, #166
  3327ca:	009b      	lsls	r3, r3, #2
  3327cc:	18e7      	adds	r7, r4, r3
  3327ce:	1c30      	adds	r0, r6, #0
  3327d0:	1c39      	adds	r1, r7, #0
  3327d2:	f796 fc45 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3327d6:	2301      	movs	r3, #1
  3327d8:	9301      	str	r3, [sp, #4]
  3327da:	782b      	ldrb	r3, [r5, #0]
  3327dc:	2b00      	cmp	r3, #0
  3327de:	d10f      	bne.n	332800 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x256c>
  3327e0:	4a61      	ldr	r2, [pc, #388]	(332968 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26d4>)
  3327e2:	18a3      	adds	r3, r4, r2
  3327e4:	7819      	ldrb	r1, [r3, #0]
  3327e6:	783a      	ldrb	r2, [r7, #0]
  3327e8:	404a      	eors	r2, r1
  3327ea:	703a      	strb	r2, [r7, #0]
  3327ec:	7819      	ldrb	r1, [r3, #0]
  3327ee:	404a      	eors	r2, r1
  3327f0:	701a      	strb	r2, [r3, #0]
  3327f2:	7839      	ldrb	r1, [r7, #0]
  3327f4:	3b01      	subs	r3, #1
  3327f6:	404a      	eors	r2, r1
  3327f8:	703a      	strb	r2, [r7, #0]
  3327fa:	3701      	adds	r7, #1
  3327fc:	429f      	cmp	r7, r3
  3327fe:	d3f1      	bcc.n	3327e4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2550>
  332800:	23a7      	movs	r3, #167
  332802:	009b      	lsls	r3, r3, #2
  332804:	18e7      	adds	r7, r4, r3
  332806:	1c30      	adds	r0, r6, #0
  332808:	1c39      	adds	r1, r7, #0
  33280a:	f796 fc29 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33280e:	2301      	movs	r3, #1
  332810:	9301      	str	r3, [sp, #4]
  332812:	782b      	ldrb	r3, [r5, #0]
  332814:	2b00      	cmp	r3, #0
  332816:	d10f      	bne.n	332838 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x25a4>
  332818:	4a54      	ldr	r2, [pc, #336]	(33296c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26d8>)
  33281a:	18a3      	adds	r3, r4, r2
  33281c:	7819      	ldrb	r1, [r3, #0]
  33281e:	783a      	ldrb	r2, [r7, #0]
  332820:	404a      	eors	r2, r1
  332822:	703a      	strb	r2, [r7, #0]
  332824:	7819      	ldrb	r1, [r3, #0]
  332826:	404a      	eors	r2, r1
  332828:	701a      	strb	r2, [r3, #0]
  33282a:	7839      	ldrb	r1, [r7, #0]
  33282c:	3b01      	subs	r3, #1
  33282e:	404a      	eors	r2, r1
  332830:	703a      	strb	r2, [r7, #0]
  332832:	3701      	adds	r7, #1
  332834:	429f      	cmp	r7, r3
  332836:	d3f1      	bcc.n	33281c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2588>
  332838:	23a8      	movs	r3, #168
  33283a:	009b      	lsls	r3, r3, #2
  33283c:	18e7      	adds	r7, r4, r3
  33283e:	1c30      	adds	r0, r6, #0
  332840:	1c39      	adds	r1, r7, #0
  332842:	f796 fc0d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332846:	2301      	movs	r3, #1
  332848:	9301      	str	r3, [sp, #4]
  33284a:	782b      	ldrb	r3, [r5, #0]
  33284c:	2b00      	cmp	r3, #0
  33284e:	d10f      	bne.n	332870 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x25dc>
  332850:	4a47      	ldr	r2, [pc, #284]	(332970 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26dc>)
  332852:	18a3      	adds	r3, r4, r2
  332854:	7819      	ldrb	r1, [r3, #0]
  332856:	783a      	ldrb	r2, [r7, #0]
  332858:	404a      	eors	r2, r1
  33285a:	703a      	strb	r2, [r7, #0]
  33285c:	7819      	ldrb	r1, [r3, #0]
  33285e:	404a      	eors	r2, r1
  332860:	701a      	strb	r2, [r3, #0]
  332862:	7839      	ldrb	r1, [r7, #0]
  332864:	3b01      	subs	r3, #1
  332866:	404a      	eors	r2, r1
  332868:	703a      	strb	r2, [r7, #0]
  33286a:	3701      	adds	r7, #1
  33286c:	429f      	cmp	r7, r3
  33286e:	d3f1      	bcc.n	332854 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x25c0>
  332870:	23a9      	movs	r3, #169
  332872:	009b      	lsls	r3, r3, #2
  332874:	18e7      	adds	r7, r4, r3
  332876:	1c30      	adds	r0, r6, #0
  332878:	1c39      	adds	r1, r7, #0
  33287a:	f796 fbf1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  33287e:	2301      	movs	r3, #1
  332880:	9301      	str	r3, [sp, #4]
  332882:	782b      	ldrb	r3, [r5, #0]
  332884:	2b00      	cmp	r3, #0
  332886:	d10f      	bne.n	3328a8 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2614>
  332888:	4a3a      	ldr	r2, [pc, #232]	(332974 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26e0>)
  33288a:	18a3      	adds	r3, r4, r2
  33288c:	7819      	ldrb	r1, [r3, #0]
  33288e:	783a      	ldrb	r2, [r7, #0]
  332890:	404a      	eors	r2, r1
  332892:	703a      	strb	r2, [r7, #0]
  332894:	7819      	ldrb	r1, [r3, #0]
  332896:	404a      	eors	r2, r1
  332898:	701a      	strb	r2, [r3, #0]
  33289a:	7839      	ldrb	r1, [r7, #0]
  33289c:	3b01      	subs	r3, #1
  33289e:	404a      	eors	r2, r1
  3328a0:	703a      	strb	r2, [r7, #0]
  3328a2:	3701      	adds	r7, #1
  3328a4:	429f      	cmp	r7, r3
  3328a6:	d3f1      	bcc.n	33288c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x25f8>
  3328a8:	23aa      	movs	r3, #170
  3328aa:	009b      	lsls	r3, r3, #2
  3328ac:	18e7      	adds	r7, r4, r3
  3328ae:	1c30      	adds	r0, r6, #0
  3328b0:	1c39      	adds	r1, r7, #0
  3328b2:	f796 fbd5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3328b6:	2301      	movs	r3, #1
  3328b8:	9301      	str	r3, [sp, #4]
  3328ba:	782b      	ldrb	r3, [r5, #0]
  3328bc:	2b00      	cmp	r3, #0
  3328be:	d10f      	bne.n	3328e0 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x264c>
  3328c0:	4a2d      	ldr	r2, [pc, #180]	(332978 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26e4>)
  3328c2:	18a3      	adds	r3, r4, r2
  3328c4:	7819      	ldrb	r1, [r3, #0]
  3328c6:	783a      	ldrb	r2, [r7, #0]
  3328c8:	404a      	eors	r2, r1
  3328ca:	703a      	strb	r2, [r7, #0]
  3328cc:	7819      	ldrb	r1, [r3, #0]
  3328ce:	404a      	eors	r2, r1
  3328d0:	701a      	strb	r2, [r3, #0]
  3328d2:	7839      	ldrb	r1, [r7, #0]
  3328d4:	3b01      	subs	r3, #1
  3328d6:	404a      	eors	r2, r1
  3328d8:	703a      	strb	r2, [r7, #0]
  3328da:	3701      	adds	r7, #1
  3328dc:	429f      	cmp	r7, r3
  3328de:	d3f1      	bcc.n	3328c4 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2630>
  3328e0:	23ab      	movs	r3, #171
  3328e2:	009b      	lsls	r3, r3, #2
  3328e4:	18e7      	adds	r7, r4, r3
  3328e6:	1c30      	adds	r0, r6, #0
  3328e8:	1c39      	adds	r1, r7, #0
  3328ea:	f796 fbb9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3328ee:	2301      	movs	r3, #1
  3328f0:	9301      	str	r3, [sp, #4]
  3328f2:	782b      	ldrb	r3, [r5, #0]
  3328f4:	2b00      	cmp	r3, #0
  3328f6:	d10f      	bne.n	332918 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2684>
  3328f8:	4a20      	ldr	r2, [pc, #128]	(33297c <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26e8>)
  3328fa:	18a3      	adds	r3, r4, r2
  3328fc:	7819      	ldrb	r1, [r3, #0]
  3328fe:	783a      	ldrb	r2, [r7, #0]
  332900:	404a      	eors	r2, r1
  332902:	703a      	strb	r2, [r7, #0]
  332904:	7819      	ldrb	r1, [r3, #0]
  332906:	404a      	eors	r2, r1
  332908:	701a      	strb	r2, [r3, #0]
  33290a:	7839      	ldrb	r1, [r7, #0]
  33290c:	3b01      	subs	r3, #1
  33290e:	404a      	eors	r2, r1
  332910:	703a      	strb	r2, [r7, #0]
  332912:	3701      	adds	r7, #1
  332914:	429f      	cmp	r7, r3
  332916:	d3f1      	bcc.n	3328fc <_ZN4Data12AnimationSet4readEP11IStreamBase+0x2668>
  332918:	23ac      	movs	r3, #172
  33291a:	009b      	lsls	r3, r3, #2
  33291c:	18e7      	adds	r7, r4, r3
  33291e:	1c30      	adds	r0, r6, #0
  332920:	1c39      	adds	r1, r7, #0
  332922:	f796 fb9d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332926:	2301      	movs	r3, #1
  332928:	9301      	str	r3, [sp, #4]
  33292a:	782b      	ldrb	r3, [r5, #0]
  33292c:	2b00      	cmp	r3, #0
  33292e:	d10f      	bne.n	332950 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26bc>
  332930:	4a13      	ldr	r2, [pc, #76]	(332980 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26ec>)
  332932:	18a4      	adds	r4, r4, r2
  332934:	7822      	ldrb	r2, [r4, #0]
  332936:	783b      	ldrb	r3, [r7, #0]
  332938:	4053      	eors	r3, r2
  33293a:	703b      	strb	r3, [r7, #0]
  33293c:	7822      	ldrb	r2, [r4, #0]
  33293e:	4053      	eors	r3, r2
  332940:	7023      	strb	r3, [r4, #0]
  332942:	783a      	ldrb	r2, [r7, #0]
  332944:	3c01      	subs	r4, #1
  332946:	4053      	eors	r3, r2
  332948:	703b      	strb	r3, [r7, #0]
  33294a:	3701      	adds	r7, #1
  33294c:	42a7      	cmp	r7, r4
  33294e:	d3f1      	bcc.n	332934 <_ZN4Data12AnimationSet4readEP11IStreamBase+0x26a0>
  332950:	b003      	add	sp, #12
  332952:	bdf0      	pop	{r4, r5, r6, r7, pc}
  332954:	00000287 	.word	0x00000287
  332958:	0000028b 	.word	0x0000028b
  33295c:	0000028f 	.word	0x0000028f
  332960:	00000293 	.word	0x00000293
  332964:	00000297 	.word	0x00000297
  332968:	0000029b 	.word	0x0000029b
  33296c:	0000029f 	.word	0x0000029f
  332970:	000002a3 	.word	0x000002a3
  332974:	000002a7 	.word	0x000002a7
  332978:	000002ab 	.word	0x000002ab
  33297c:	000002af 	.word	0x000002af
  332980:	000002b3 	.word	0x000002b3
