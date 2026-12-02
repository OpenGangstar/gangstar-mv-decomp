/* _ZN9Character4initEv
 * Character::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48930
 * Address: 0x003102e9  Size: 0x2f8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48930
 * Status: analysis listing
 */

003102e8 <_ZN9Character4initEv>:
  3102e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3102ea:	4647      	mov	r7, r8
  3102ec:	b480      	push	{r7}
  3102ee:	4ea3      	ldr	r6, [pc, #652]	(31057c <_ZN9Character4initEv+0x294>)
  3102f0:	4ba3      	ldr	r3, [pc, #652]	(310580 <_ZN9Character4initEv+0x298>)
  3102f2:	22f4      	movs	r2, #244
  3102f4:	447e      	add	r6, pc
  3102f6:	58f3      	ldr	r3, [r6, r3]
  3102f8:	0092      	lsls	r2, r2, #2
  3102fa:	1885      	adds	r5, r0, r2
  3102fc:	681f      	ldr	r7, [r3, #0]
  3102fe:	1c04      	adds	r4, r0, #0
  310300:	b084      	sub	sp, #16
  310302:	1c2a      	adds	r2, r5, #0
  310304:	1c38      	adds	r0, r7, #0
  310306:	2116      	movs	r1, #22
  310308:	f060 fb32 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  31030c:	1c2a      	adds	r2, r5, #0
  31030e:	1c38      	adds	r0, r7, #0
  310310:	2115      	movs	r1, #21
  310312:	f060 fb2d 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  310316:	2100      	movs	r1, #0
  310318:	1c20      	adds	r0, r4, #0
  31031a:	f7fc fae9 	bl	30c8f0 <_ZN9Character19removeMainAnimationEi>
  31031e:	4a99      	ldr	r2, [pc, #612]	(310584 <_ZN9Character4initEv+0x29c>)
  310320:	4b99      	ldr	r3, [pc, #612]	(310588 <_ZN9Character4initEv+0x2a0>)
  310322:	2500      	movs	r5, #0
  310324:	58a2      	ldr	r2, [r4, r2]
  310326:	50e5      	str	r5, [r4, r3]
  310328:	23af      	movs	r3, #175
  31032a:	00db      	lsls	r3, r3, #3
  31032c:	50e2      	str	r2, [r4, r3]
  31032e:	88a3      	ldrh	r3, [r4, #4]
  310330:	2210      	movs	r2, #16
  310332:	2100      	movs	r1, #0
  310334:	4393      	bics	r3, r2
  310336:	80a3      	strh	r3, [r4, #4]
  310338:	4b94      	ldr	r3, [pc, #592]	(31058c <_ZN9Character4initEv+0x2a4>)
  31033a:	2201      	movs	r2, #1
  31033c:	1c20      	adds	r0, r4, #0
  31033e:	50e5      	str	r5, [r4, r3]
  310340:	3b09      	subs	r3, #9
  310342:	3bff      	subs	r3, #255
  310344:	54e5      	strb	r5, [r4, r3]
  310346:	3329      	adds	r3, #41
  310348:	33ff      	adds	r3, #255
  31034a:	54e5      	strb	r5, [r4, r3]
  31034c:	3301      	adds	r3, #1
  31034e:	54e5      	strb	r5, [r4, r3]
  310350:	3b55      	subs	r3, #85
  310352:	3bff      	subs	r3, #255
  310354:	54e5      	strb	r5, [r4, r3]
  310356:	330e      	adds	r3, #14
  310358:	54e2      	strb	r2, [r4, r3]
  31035a:	334b      	adds	r3, #75
  31035c:	33ff      	adds	r3, #255
  31035e:	54e5      	strb	r5, [r4, r3]
  310360:	3b58      	subs	r3, #88
  310362:	3bff      	subs	r3, #255
  310364:	54e5      	strb	r5, [r4, r3]
  310366:	238a      	movs	r3, #138
  310368:	00db      	lsls	r3, r3, #3
  31036a:	54e5      	strb	r5, [r4, r3]
  31036c:	23c9      	movs	r3, #201
  31036e:	00db      	lsls	r3, r3, #3
  310370:	54e5      	strb	r5, [r4, r3]
  310372:	4b87      	ldr	r3, [pc, #540]	(310590 <_ZN9Character4initEv+0x2a8>)
  310374:	2287      	movs	r2, #135
  310376:	00d2      	lsls	r2, r2, #3
  310378:	50e5      	str	r5, [r4, r3]
  31037a:	23d1      	movs	r3, #209
  31037c:	00db      	lsls	r3, r3, #3
  31037e:	50e5      	str	r5, [r4, r3]
  310380:	4b84      	ldr	r3, [pc, #528]	(310594 <_ZN9Character4initEv+0x2ac>)
  310382:	279d      	movs	r7, #157
  310384:	00ff      	lsls	r7, r7, #3
  310386:	50e5      	str	r5, [r4, r3]
  310388:	23d2      	movs	r3, #210
  31038a:	00db      	lsls	r3, r3, #3
  31038c:	50e5      	str	r5, [r4, r3]
  31038e:	4b82      	ldr	r3, [pc, #520]	(310598 <_ZN9Character4initEv+0x2b0>)
  310390:	54e5      	strb	r5, [r4, r3]
  310392:	3bd1      	subs	r3, #209
  310394:	54e5      	strb	r5, [r4, r3]
  310396:	3301      	adds	r3, #1
  310398:	54e5      	strb	r5, [r4, r3]
  31039a:	23b5      	movs	r3, #181
  31039c:	00db      	lsls	r3, r3, #3
  31039e:	54e5      	strb	r5, [r4, r3]
  3103a0:	2386      	movs	r3, #134
  3103a2:	00db      	lsls	r3, r3, #3
  3103a4:	54e5      	strb	r5, [r4, r3]
  3103a6:	4b7d      	ldr	r3, [pc, #500]	(31059c <_ZN9Character4initEv+0x2b4>)
  3103a8:	54e5      	strb	r5, [r4, r3]
  3103aa:	3b2a      	subs	r3, #42
  3103ac:	50e5      	str	r5, [r4, r3]
  3103ae:	2301      	movs	r3, #1
  3103b0:	425b      	negs	r3, r3
  3103b2:	50a3      	str	r3, [r4, r2]
  3103b4:	4a7a      	ldr	r2, [pc, #488]	(3105a0 <_ZN9Character4initEv+0x2b8>)
  3103b6:	50a3      	str	r3, [r4, r2]
  3103b8:	2288      	movs	r2, #136
  3103ba:	00d2      	lsls	r2, r2, #3
  3103bc:	50a3      	str	r3, [r4, r2]
  3103be:	4b79      	ldr	r3, [pc, #484]	(3105a4 <_ZN9Character4initEv+0x2bc>)
  3103c0:	2202      	movs	r2, #2
  3103c2:	50e5      	str	r5, [r4, r3]
  3103c4:	2393      	movs	r3, #147
  3103c6:	00db      	lsls	r3, r3, #3
  3103c8:	50e2      	str	r2, [r4, r3]
  3103ca:	6823      	ldr	r3, [r4, #0]
  3103cc:	69db      	ldr	r3, [r3, #28]
  3103ce:	4798      	blx	r3
  3103d0:	4b75      	ldr	r3, [pc, #468]	(3105a8 <_ZN9Character4initEv+0x2c0>)
  3103d2:	2200      	movs	r2, #0
  3103d4:	50e5      	str	r5, [r4, r3]
  3103d6:	2391      	movs	r3, #145
  3103d8:	00db      	lsls	r3, r3, #3
  3103da:	50e2      	str	r2, [r4, r3]
  3103dc:	2394      	movs	r3, #148
  3103de:	00db      	lsls	r3, r3, #3
  3103e0:	54e5      	strb	r5, [r4, r3]
  3103e2:	4b72      	ldr	r3, [pc, #456]	(3105ac <_ZN9Character4initEv+0x2c4>)
  3103e4:	4a72      	ldr	r2, [pc, #456]	(3105b0 <_ZN9Character4initEv+0x2c8>)
  3103e6:	54e5      	strb	r5, [r4, r3]
  3103e8:	3303      	adds	r3, #3
  3103ea:	50e2      	str	r2, [r4, r3]
  3103ec:	238c      	movs	r3, #140
  3103ee:	00db      	lsls	r3, r3, #3
  3103f0:	50e5      	str	r5, [r4, r3]
  3103f2:	59e3      	ldr	r3, [r4, r7]
  3103f4:	4698      	mov	r8, r3
  3103f6:	f7b8 fe1b 	bl	2c9030 <_ZN15BehaviorManager11getInstanceEv>
  3103fa:	4b6e      	ldr	r3, [pc, #440]	(3105b4 <_ZN9Character4initEv+0x2cc>)
  3103fc:	58e1      	ldr	r1, [r4, r3]
  3103fe:	f7b8 fe21 	bl	2c9044 <_ZNK15BehaviorManager11getBehaviorEi>
  310402:	1c01      	adds	r1, r0, #0
  310404:	4640      	mov	r0, r8
  310406:	f7b7 feb1 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  31040a:	59e0      	ldr	r0, [r4, r7]
  31040c:	f7b7 fee4 	bl	2c81d8 <_ZN12AIController5resetEv>
  310410:	4969      	ldr	r1, [pc, #420]	(3105b8 <_ZN9Character4initEv+0x2d0>)
  310412:	1c20      	adds	r0, r4, #0
  310414:	1871      	adds	r1, r6, r1
  310416:	f7ff fe49 	bl	3100ac <_ZN9Character15loadFireObjectsEPKc>
  31041a:	23ce      	movs	r3, #206
  31041c:	00db      	lsls	r3, r3, #3
  31041e:	50e5      	str	r5, [r4, r3]
  310420:	23db      	movs	r3, #219
  310422:	00db      	lsls	r3, r3, #3
  310424:	50e5      	str	r5, [r4, r3]
  310426:	4b65      	ldr	r3, [pc, #404]	(3105bc <_ZN9Character4initEv+0x2d4>)
  310428:	54e5      	strb	r5, [r4, r3]
  31042a:	23f5      	movs	r3, #245
  31042c:	009b      	lsls	r3, r3, #2
  31042e:	5ce3      	ldrb	r3, [r4, r3]
  310430:	2b00      	cmp	r3, #0
  310432:	d007      	beq.n	310444 <_ZN9Character4initEv+0x15c>
  310434:	4b62      	ldr	r3, [pc, #392]	(3105c0 <_ZN9Character4initEv+0x2d8>)
  310436:	58e3      	ldr	r3, [r4, r3]
  310438:	2b00      	cmp	r3, #0
  31043a:	d003      	beq.n	310444 <_ZN9Character4initEv+0x15c>
  31043c:	68da      	ldr	r2, [r3, #12]
  31043e:	2390      	movs	r3, #144
  310440:	58d3      	ldr	r3, [r2, r3]
  310442:	751d      	strb	r5, [r3, #20]
  310444:	22f5      	movs	r2, #245
  310446:	2300      	movs	r3, #0
  310448:	0092      	lsls	r2, r2, #2
  31044a:	54a3      	strb	r3, [r4, r2]
  31044c:	4a5d      	ldr	r2, [pc, #372]	(3105c4 <_ZN9Character4initEv+0x2dc>)
  31044e:	2001      	movs	r0, #1
  310450:	2104      	movs	r1, #4
  310452:	54a0      	strb	r0, [r4, r2]
  310454:	22f6      	movs	r2, #246
  310456:	0092      	lsls	r2, r2, #2
  310458:	54a3      	strb	r3, [r4, r2]
  31045a:	4a5b      	ldr	r2, [pc, #364]	(3105c8 <_ZN9Character4initEv+0x2e0>)
  31045c:	2500      	movs	r5, #0
  31045e:	54a3      	strb	r3, [r4, r2]
  310460:	22f7      	movs	r2, #247
  310462:	0092      	lsls	r2, r2, #2
  310464:	50a1      	str	r1, [r4, r2]
  310466:	22f8      	movs	r2, #248
  310468:	2101      	movs	r1, #1
  31046a:	0092      	lsls	r2, r2, #2
  31046c:	4249      	negs	r1, r1
  31046e:	50a1      	str	r1, [r4, r2]
  310470:	22f9      	movs	r2, #249
  310472:	0092      	lsls	r2, r2, #2
  310474:	50a5      	str	r5, [r4, r2]
  310476:	4a52      	ldr	r2, [pc, #328]	(3105c0 <_ZN9Character4initEv+0x2d8>)
  310478:	50a3      	str	r3, [r4, r2]
  31047a:	3228      	adds	r2, #40
  31047c:	54a0      	strb	r0, [r4, r2]
  31047e:	3211      	adds	r2, #17
  310480:	4852      	ldr	r0, [pc, #328]	(3105cc <_ZN9Character4initEv+0x2e4>)
  310482:	32ff      	adds	r2, #255
  310484:	50a3      	str	r3, [r4, r2]
  310486:	5822      	ldr	r2, [r4, r0]
  310488:	50d1      	str	r1, [r2, r3]
  31048a:	3304      	adds	r3, #4
  31048c:	2b9c      	cmp	r3, #156
  31048e:	d1fa      	bne.n	310486 <_ZN9Character4initEv+0x19e>
  310490:	23cb      	movs	r3, #203
  310492:	009b      	lsls	r3, r3, #2
  310494:	22c9      	movs	r2, #201
  310496:	0092      	lsls	r2, r2, #2
  310498:	50e1      	str	r1, [r4, r3]
  31049a:	2300      	movs	r3, #0
  31049c:	54a3      	strb	r3, [r4, r2]
  31049e:	25fe      	movs	r5, #254
  3104a0:	22cd      	movs	r2, #205
  3104a2:	0092      	lsls	r2, r2, #2
  3104a4:	05ad      	lsls	r5, r5, #22
  3104a6:	50a5      	str	r5, [r4, r2]
  3104a8:	4a49      	ldr	r2, [pc, #292]	(3105d0 <_ZN9Character4initEv+0x2e8>)
  3104aa:	207d      	movs	r0, #125
  3104ac:	54a3      	strb	r3, [r4, r2]
  3104ae:	3201      	adds	r2, #1
  3104b0:	54a3      	strb	r3, [r4, r2]
  3104b2:	22ca      	movs	r2, #202
  3104b4:	0092      	lsls	r2, r2, #2
  3104b6:	50a3      	str	r3, [r4, r2]
  3104b8:	22cc      	movs	r2, #204
  3104ba:	0092      	lsls	r2, r2, #2
  3104bc:	50a0      	str	r0, [r4, r2]
  3104be:	22ce      	movs	r2, #206
  3104c0:	0092      	lsls	r2, r2, #2
  3104c2:	50a1      	str	r1, [r4, r2]
  3104c4:	22cf      	movs	r2, #207
  3104c6:	0092      	lsls	r2, r2, #2
  3104c8:	50a1      	str	r1, [r4, r2]
  3104ca:	22d0      	movs	r2, #208
  3104cc:	0092      	lsls	r2, r2, #2
  3104ce:	50a3      	str	r3, [r4, r2]
  3104d0:	22d3      	movs	r2, #211
  3104d2:	0092      	lsls	r2, r2, #2
  3104d4:	50a1      	str	r1, [r4, r2]
  3104d6:	22d1      	movs	r2, #209
  3104d8:	0092      	lsls	r2, r2, #2
  3104da:	54a3      	strb	r3, [r4, r2]
  3104dc:	22d5      	movs	r2, #213
  3104de:	0092      	lsls	r2, r2, #2
  3104e0:	50a5      	str	r5, [r4, r2]
  3104e2:	4a3c      	ldr	r2, [pc, #240]	(3105d4 <_ZN9Character4initEv+0x2ec>)
  3104e4:	54a3      	strb	r3, [r4, r2]
  3104e6:	3201      	adds	r2, #1
  3104e8:	54a3      	strb	r3, [r4, r2]
  3104ea:	22d2      	movs	r2, #210
  3104ec:	0092      	lsls	r2, r2, #2
  3104ee:	50a3      	str	r3, [r4, r2]
  3104f0:	22d4      	movs	r2, #212
  3104f2:	0092      	lsls	r2, r2, #2
  3104f4:	50a0      	str	r0, [r4, r2]
  3104f6:	22d6      	movs	r2, #214
  3104f8:	0092      	lsls	r2, r2, #2
  3104fa:	50a1      	str	r1, [r4, r2]
  3104fc:	22d7      	movs	r2, #215
  3104fe:	0092      	lsls	r2, r2, #2
  310500:	50a1      	str	r1, [r4, r2]
  310502:	22d8      	movs	r2, #216
  310504:	0092      	lsls	r2, r2, #2
  310506:	50a3      	str	r3, [r4, r2]
  310508:	1c20      	adds	r0, r4, #0
  31050a:	f78e f82d 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  31050e:	2800      	cmp	r0, #0
  310510:	d104      	bne.n	31051c <_ZN9Character4initEv+0x234>
  310512:	f78e fe9b 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  310516:	1c21      	adds	r1, r4, #0
  310518:	f01f fcbe 	bl	32fe98 <_ZNK16AnimationManager19resetCombatAnimListER9Character>
  31051c:	6823      	ldr	r3, [r4, #0]
  31051e:	2600      	movs	r6, #0
  310520:	2706      	movs	r7, #6
  310522:	227d      	movs	r2, #125
  310524:	25c4      	movs	r5, #196
  310526:	9700      	str	r7, [sp, #0]
  310528:	9602      	str	r6, [sp, #8]
  31052a:	9201      	str	r2, [sp, #4]
  31052c:	006d      	lsls	r5, r5, #1
  31052e:	595b      	ldr	r3, [r3, r5]
  310530:	4690      	mov	r8, r2
  310532:	22fe      	movs	r2, #254
  310534:	469c      	mov	ip, r3
  310536:	1c20      	adds	r0, r4, #0
  310538:	2153      	movs	r1, #83
  31053a:	0592      	lsls	r2, r2, #22
  31053c:	2300      	movs	r3, #0
  31053e:	47e0      	blx	ip
  310540:	6823      	ldr	r3, [r4, #0]
  310542:	4642      	mov	r2, r8
  310544:	9700      	str	r7, [sp, #0]
  310546:	9602      	str	r6, [sp, #8]
  310548:	9201      	str	r2, [sp, #4]
  31054a:	22fe      	movs	r2, #254
  31054c:	595d      	ldr	r5, [r3, r5]
  31054e:	215b      	movs	r1, #91
  310550:	1c20      	adds	r0, r4, #0
  310552:	0592      	lsls	r2, r2, #22
  310554:	2300      	movs	r3, #0
  310556:	47a8      	blx	r5
  310558:	4a1f      	ldr	r2, [pc, #124]	(3105d8 <_ZN9Character4initEv+0x2f0>)
  31055a:	2301      	movs	r3, #1
  31055c:	1c20      	adds	r0, r4, #0
  31055e:	54a3      	strb	r3, [r4, r2]
  310560:	3a77      	subs	r2, #119
  310562:	3aff      	subs	r2, #255
  310564:	54a3      	strb	r3, [r4, r2]
  310566:	3278      	adds	r2, #120
  310568:	32ff      	adds	r2, #255
  31056a:	54a3      	strb	r3, [r4, r2]
  31056c:	4b1b      	ldr	r3, [pc, #108]	(3105dc <_ZN9Character4initEv+0x2f4>)
  31056e:	54e6      	strb	r6, [r4, r3]
  310570:	f7fc f986 	bl	30c880 <_ZN9Character17removeBloodPuddleEv>
  310574:	b004      	add	sp, #16
  310576:	bc04      	pop	{r2}
  310578:	4690      	mov	r8, r2
  31057a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31057c:	00363890 	.word	0x00363890
  310580:	00000504 	.word	0x00000504
  310584:	00000574 	.word	0x00000574
  310588:	000005ac 	.word	0x000005ac
  31058c:	00000584 	.word	0x00000584
  310590:	00000684 	.word	0x00000684
  310594:	0000068c 	.word	0x0000068c
  310598:	00000677 	.word	0x00000677
  31059c:	0000045e 	.word	0x0000045e
  3105a0:	0000043c 	.word	0x0000043c
  3105a4:	0000049c 	.word	0x0000049c
  3105a8:	0000048c 	.word	0x0000048c
  3105ac:	000004a1 	.word	0x000004a1
  3105b0:	ffffec78 	.word	0xffffec78
  3105b4:	000004ec 	.word	0x000004ec
  3105b8:	fff49864 	.word	0xfff49864
  3105bc:	00000453 	.word	0x00000453
  3105c0:	0000042c 	.word	0x0000042c
  3105c4:	000003d7 	.word	0x000003d7
  3105c8:	000003d9 	.word	0x000003d9
  3105cc:	000005dc 	.word	0x000005dc
  3105d0:	00000325 	.word	0x00000325
  3105d4:	00000345 	.word	0x00000345
  3105d8:	000005d4 	.word	0x000005d4
  3105dc:	000006ab 	.word	0x000006ab
