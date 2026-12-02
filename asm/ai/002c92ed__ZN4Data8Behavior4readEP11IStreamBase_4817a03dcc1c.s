/* _ZN4Data8Behavior4readEP11IStreamBase
 * Data::Behavior::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62029
 * Address: 0x002c92ed  Size: 0x348
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of ai:Data::Behavior
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62029
 * Status: analysis listing
 */

002c92ec <_ZN4Data8Behavior4readEP11IStreamBase>:
  2c92ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c92ee:	4657      	mov	r7, sl
  2c92f0:	464e      	mov	r6, r9
  2c92f2:	4645      	mov	r5, r8
  2c92f4:	b4e0      	push	{r5, r6, r7}
  2c92f6:	4acc      	ldr	r2, [pc, #816]	(2c9628 <_ZN4Data8Behavior4readEP11IStreamBase+0x33c>)
  2c92f8:	1c04      	adds	r4, r0, #0
  2c92fa:	1c25      	adds	r5, r4, #0
  2c92fc:	b082      	sub	sp, #8
  2c92fe:	1c0e      	adds	r6, r1, #0
  2c9300:	3510      	adds	r5, #16
  2c9302:	4692      	mov	sl, r2
  2c9304:	f7ff ff90 	bl	2c9228 <_ZN4Data9IBehavior4readEP11IStreamBase>
  2c9308:	1c30      	adds	r0, r6, #0
  2c930a:	1c29      	adds	r1, r5, #0
  2c930c:	f7ff feb0 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2c9310:	2301      	movs	r3, #1
  2c9312:	9301      	str	r3, [sp, #4]
  2c9314:	ab01      	add	r3, sp, #4
  2c9316:	4698      	mov	r8, r3
  2c9318:	781b      	ldrb	r3, [r3, #0]
  2c931a:	44fa      	add	sl, pc
  2c931c:	2b00      	cmp	r3, #0
  2c931e:	d10f      	bne.n	2c9340 <_ZN4Data8Behavior4readEP11IStreamBase+0x54>
  2c9320:	1c23      	adds	r3, r4, #0
  2c9322:	3313      	adds	r3, #19
  2c9324:	7819      	ldrb	r1, [r3, #0]
  2c9326:	782a      	ldrb	r2, [r5, #0]
  2c9328:	404a      	eors	r2, r1
  2c932a:	702a      	strb	r2, [r5, #0]
  2c932c:	7819      	ldrb	r1, [r3, #0]
  2c932e:	404a      	eors	r2, r1
  2c9330:	701a      	strb	r2, [r3, #0]
  2c9332:	7829      	ldrb	r1, [r5, #0]
  2c9334:	3b01      	subs	r3, #1
  2c9336:	404a      	eors	r2, r1
  2c9338:	702a      	strb	r2, [r5, #0]
  2c933a:	3501      	adds	r5, #1
  2c933c:	429d      	cmp	r5, r3
  2c933e:	d3f1      	bcc.n	2c9324 <_ZN4Data8Behavior4readEP11IStreamBase+0x38>
  2c9340:	6960      	ldr	r0, [r4, #20]
  2c9342:	2800      	cmp	r0, #0
  2c9344:	d014      	beq.n	2c9370 <_ZN4Data8Behavior4readEP11IStreamBase+0x84>
  2c9346:	1f03      	subs	r3, r0, #4
  2c9348:	681b      	ldr	r3, [r3, #0]
  2c934a:	005d      	lsls	r5, r3, #1
  2c934c:	18ed      	adds	r5, r5, r3
  2c934e:	00ed      	lsls	r5, r5, #3
  2c9350:	1945      	adds	r5, r0, r5
  2c9352:	42a8      	cmp	r0, r5
  2c9354:	d009      	beq.n	2c936a <_ZN4Data8Behavior4readEP11IStreamBase+0x7e>
  2c9356:	3d18      	subs	r5, #24
  2c9358:	682b      	ldr	r3, [r5, #0]
  2c935a:	1c28      	adds	r0, r5, #0
  2c935c:	1c2f      	adds	r7, r5, #0
  2c935e:	681b      	ldr	r3, [r3, #0]
  2c9360:	4798      	blx	r3
  2c9362:	6960      	ldr	r0, [r4, #20]
  2c9364:	3d18      	subs	r5, #24
  2c9366:	42b8      	cmp	r0, r7
  2c9368:	d1f6      	bne.n	2c9358 <_ZN4Data8Behavior4readEP11IStreamBase+0x6c>
  2c936a:	3808      	subs	r0, #8
  2c936c:	f7b8 f854 	bl	281418 <_ZdaPv>
  2c9370:	6925      	ldr	r5, [r4, #16]
  2c9372:	1e6b      	subs	r3, r5, #1
  2c9374:	3303      	adds	r3, #3
  2c9376:	d800      	bhi.n	2c937a <_ZN4Data8Behavior4readEP11IStreamBase+0x8e>
  2c9378:	e0c0      	b.n	2c94fc <_ZN4Data8Behavior4readEP11IStreamBase+0x210>
  2c937a:	1c25      	adds	r5, r4, #0
  2c937c:	3518      	adds	r5, #24
  2c937e:	1c30      	adds	r0, r6, #0
  2c9380:	1c29      	adds	r1, r5, #0
  2c9382:	f7ff fe6d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c9386:	2301      	movs	r3, #1
  2c9388:	9301      	str	r3, [sp, #4]
  2c938a:	4642      	mov	r2, r8
  2c938c:	7813      	ldrb	r3, [r2, #0]
  2c938e:	2b00      	cmp	r3, #0
  2c9390:	d10f      	bne.n	2c93b2 <_ZN4Data8Behavior4readEP11IStreamBase+0xc6>
  2c9392:	1c23      	adds	r3, r4, #0
  2c9394:	331b      	adds	r3, #27
  2c9396:	7819      	ldrb	r1, [r3, #0]
  2c9398:	782a      	ldrb	r2, [r5, #0]
  2c939a:	404a      	eors	r2, r1
  2c939c:	702a      	strb	r2, [r5, #0]
  2c939e:	7819      	ldrb	r1, [r3, #0]
  2c93a0:	404a      	eors	r2, r1
  2c93a2:	701a      	strb	r2, [r3, #0]
  2c93a4:	7829      	ldrb	r1, [r5, #0]
  2c93a6:	3b01      	subs	r3, #1
  2c93a8:	404a      	eors	r2, r1
  2c93aa:	702a      	strb	r2, [r5, #0]
  2c93ac:	3501      	adds	r5, #1
  2c93ae:	429d      	cmp	r5, r3
  2c93b0:	d3f1      	bcc.n	2c9396 <_ZN4Data8Behavior4readEP11IStreamBase+0xaa>
  2c93b2:	1c25      	adds	r5, r4, #0
  2c93b4:	351c      	adds	r5, #28
  2c93b6:	1c29      	adds	r1, r5, #0
  2c93b8:	1c30      	adds	r0, r6, #0
  2c93ba:	f7ff fe59 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2c93be:	2301      	movs	r3, #1
  2c93c0:	9301      	str	r3, [sp, #4]
  2c93c2:	4641      	mov	r1, r8
  2c93c4:	780b      	ldrb	r3, [r1, #0]
  2c93c6:	2b00      	cmp	r3, #0
  2c93c8:	d10f      	bne.n	2c93ea <_ZN4Data8Behavior4readEP11IStreamBase+0xfe>
  2c93ca:	1c23      	adds	r3, r4, #0
  2c93cc:	331f      	adds	r3, #31
  2c93ce:	7819      	ldrb	r1, [r3, #0]
  2c93d0:	782a      	ldrb	r2, [r5, #0]
  2c93d2:	404a      	eors	r2, r1
  2c93d4:	702a      	strb	r2, [r5, #0]
  2c93d6:	7819      	ldrb	r1, [r3, #0]
  2c93d8:	404a      	eors	r2, r1
  2c93da:	701a      	strb	r2, [r3, #0]
  2c93dc:	7829      	ldrb	r1, [r5, #0]
  2c93de:	3b01      	subs	r3, #1
  2c93e0:	404a      	eors	r2, r1
  2c93e2:	702a      	strb	r2, [r5, #0]
  2c93e4:	3501      	adds	r5, #1
  2c93e6:	429d      	cmp	r5, r3
  2c93e8:	d3f1      	bcc.n	2c93ce <_ZN4Data8Behavior4readEP11IStreamBase+0xe2>
  2c93ea:	6a20      	ldr	r0, [r4, #32]
  2c93ec:	2800      	cmp	r0, #0
  2c93ee:	d001      	beq.n	2c93f4 <_ZN4Data8Behavior4readEP11IStreamBase+0x108>
  2c93f0:	f7b8 f812 	bl	281418 <_ZdaPv>
  2c93f4:	69e0      	ldr	r0, [r4, #28]
  2c93f6:	1e43      	subs	r3, r0, #1
  2c93f8:	3303      	adds	r3, #3
  2c93fa:	d800      	bhi.n	2c93fe <_ZN4Data8Behavior4readEP11IStreamBase+0x112>
  2c93fc:	e0e1      	b.n	2c95c2 <_ZN4Data8Behavior4readEP11IStreamBase+0x2d6>
  2c93fe:	1c25      	adds	r5, r4, #0
  2c9400:	3524      	adds	r5, #36
  2c9402:	1c30      	adds	r0, r6, #0
  2c9404:	1c29      	adds	r1, r5, #0
  2c9406:	f7ff fe33 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2c940a:	2301      	movs	r3, #1
  2c940c:	9301      	str	r3, [sp, #4]
  2c940e:	4642      	mov	r2, r8
  2c9410:	7813      	ldrb	r3, [r2, #0]
  2c9412:	2b00      	cmp	r3, #0
  2c9414:	d10f      	bne.n	2c9436 <_ZN4Data8Behavior4readEP11IStreamBase+0x14a>
  2c9416:	1c23      	adds	r3, r4, #0
  2c9418:	3327      	adds	r3, #39
  2c941a:	7819      	ldrb	r1, [r3, #0]
  2c941c:	782a      	ldrb	r2, [r5, #0]
  2c941e:	404a      	eors	r2, r1
  2c9420:	702a      	strb	r2, [r5, #0]
  2c9422:	7819      	ldrb	r1, [r3, #0]
  2c9424:	404a      	eors	r2, r1
  2c9426:	701a      	strb	r2, [r3, #0]
  2c9428:	7829      	ldrb	r1, [r5, #0]
  2c942a:	3b01      	subs	r3, #1
  2c942c:	404a      	eors	r2, r1
  2c942e:	702a      	strb	r2, [r5, #0]
  2c9430:	3501      	adds	r5, #1
  2c9432:	429d      	cmp	r5, r3
  2c9434:	d3f1      	bcc.n	2c941a <_ZN4Data8Behavior4readEP11IStreamBase+0x12e>
  2c9436:	6aa0      	ldr	r0, [r4, #40]
  2c9438:	2800      	cmp	r0, #0
  2c943a:	d001      	beq.n	2c9440 <_ZN4Data8Behavior4readEP11IStreamBase+0x154>
  2c943c:	f7b7 ffec 	bl	281418 <_ZdaPv>
  2c9440:	6a60      	ldr	r0, [r4, #36]
  2c9442:	1e43      	subs	r3, r0, #1
  2c9444:	3303      	adds	r3, #3
  2c9446:	d800      	bhi.n	2c944a <_ZN4Data8Behavior4readEP11IStreamBase+0x15e>
  2c9448:	e089      	b.n	2c955e <_ZN4Data8Behavior4readEP11IStreamBase+0x272>
  2c944a:	1c25      	adds	r5, r4, #0
  2c944c:	352c      	adds	r5, #44
  2c944e:	1c30      	adds	r0, r6, #0
  2c9450:	1c29      	adds	r1, r5, #0
  2c9452:	f7ff fe05 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c9456:	2301      	movs	r3, #1
  2c9458:	9301      	str	r3, [sp, #4]
  2c945a:	4642      	mov	r2, r8
  2c945c:	7813      	ldrb	r3, [r2, #0]
  2c945e:	2b00      	cmp	r3, #0
  2c9460:	d10f      	bne.n	2c9482 <_ZN4Data8Behavior4readEP11IStreamBase+0x196>
  2c9462:	1c23      	adds	r3, r4, #0
  2c9464:	332f      	adds	r3, #47
  2c9466:	7819      	ldrb	r1, [r3, #0]
  2c9468:	782a      	ldrb	r2, [r5, #0]
  2c946a:	404a      	eors	r2, r1
  2c946c:	702a      	strb	r2, [r5, #0]
  2c946e:	7819      	ldrb	r1, [r3, #0]
  2c9470:	404a      	eors	r2, r1
  2c9472:	701a      	strb	r2, [r3, #0]
  2c9474:	7829      	ldrb	r1, [r5, #0]
  2c9476:	3b01      	subs	r3, #1
  2c9478:	404a      	eors	r2, r1
  2c947a:	702a      	strb	r2, [r5, #0]
  2c947c:	3501      	adds	r5, #1
  2c947e:	429d      	cmp	r5, r3
  2c9480:	d3f1      	bcc.n	2c9466 <_ZN4Data8Behavior4readEP11IStreamBase+0x17a>
  2c9482:	1c25      	adds	r5, r4, #0
  2c9484:	3530      	adds	r5, #48
  2c9486:	1c29      	adds	r1, r5, #0
  2c9488:	1c30      	adds	r0, r6, #0
  2c948a:	f7ff fde9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c948e:	2301      	movs	r3, #1
  2c9490:	9301      	str	r3, [sp, #4]
  2c9492:	4641      	mov	r1, r8
  2c9494:	780b      	ldrb	r3, [r1, #0]
  2c9496:	2b00      	cmp	r3, #0
  2c9498:	d10f      	bne.n	2c94ba <_ZN4Data8Behavior4readEP11IStreamBase+0x1ce>
  2c949a:	1c23      	adds	r3, r4, #0
  2c949c:	3333      	adds	r3, #51
  2c949e:	7819      	ldrb	r1, [r3, #0]
  2c94a0:	782a      	ldrb	r2, [r5, #0]
  2c94a2:	404a      	eors	r2, r1
  2c94a4:	702a      	strb	r2, [r5, #0]
  2c94a6:	7819      	ldrb	r1, [r3, #0]
  2c94a8:	404a      	eors	r2, r1
  2c94aa:	701a      	strb	r2, [r3, #0]
  2c94ac:	7829      	ldrb	r1, [r5, #0]
  2c94ae:	3b01      	subs	r3, #1
  2c94b0:	404a      	eors	r2, r1
  2c94b2:	702a      	strb	r2, [r5, #0]
  2c94b4:	3501      	adds	r5, #1
  2c94b6:	429d      	cmp	r5, r3
  2c94b8:	d3f1      	bcc.n	2c949e <_ZN4Data8Behavior4readEP11IStreamBase+0x1b2>
  2c94ba:	1c25      	adds	r5, r4, #0
  2c94bc:	3534      	adds	r5, #52
  2c94be:	1c30      	adds	r0, r6, #0
  2c94c0:	1c29      	adds	r1, r5, #0
  2c94c2:	f7ff fdcd 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c94c6:	2301      	movs	r3, #1
  2c94c8:	9301      	str	r3, [sp, #4]
  2c94ca:	4642      	mov	r2, r8
  2c94cc:	7813      	ldrb	r3, [r2, #0]
  2c94ce:	2b00      	cmp	r3, #0
  2c94d0:	d10e      	bne.n	2c94f0 <_ZN4Data8Behavior4readEP11IStreamBase+0x204>
  2c94d2:	3437      	adds	r4, #55
  2c94d4:	7822      	ldrb	r2, [r4, #0]
  2c94d6:	782b      	ldrb	r3, [r5, #0]
  2c94d8:	4053      	eors	r3, r2
  2c94da:	702b      	strb	r3, [r5, #0]
  2c94dc:	7822      	ldrb	r2, [r4, #0]
  2c94de:	4053      	eors	r3, r2
  2c94e0:	7023      	strb	r3, [r4, #0]
  2c94e2:	782a      	ldrb	r2, [r5, #0]
  2c94e4:	3c01      	subs	r4, #1
  2c94e6:	4053      	eors	r3, r2
  2c94e8:	702b      	strb	r3, [r5, #0]
  2c94ea:	3501      	adds	r5, #1
  2c94ec:	42a5      	cmp	r5, r4
  2c94ee:	d3f1      	bcc.n	2c94d4 <_ZN4Data8Behavior4readEP11IStreamBase+0x1e8>
  2c94f0:	b002      	add	sp, #8
  2c94f2:	bc1c      	pop	{r2, r3, r4}
  2c94f4:	4690      	mov	r8, r2
  2c94f6:	4699      	mov	r9, r3
  2c94f8:	46a2      	mov	sl, r4
  2c94fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c94fc:	0068      	lsls	r0, r5, #1
  2c94fe:	494b      	ldr	r1, [pc, #300]	(2c962c <_ZN4Data8Behavior4readEP11IStreamBase+0x340>)
  2c9500:	1940      	adds	r0, r0, r5
  2c9502:	3001      	adds	r0, #1
  2c9504:	2302      	movs	r3, #2
  2c9506:	00c0      	lsls	r0, r0, #3
  2c9508:	4451      	add	r1, sl
  2c950a:	224b      	movs	r2, #75
  2c950c:	f7b8 f808 	bl	281520 <_Z11CustomAllocjPKcii>
  2c9510:	2318      	movs	r3, #24
  2c9512:	6003      	str	r3, [r0, #0]
  2c9514:	6045      	str	r5, [r0, #4]
  2c9516:	3008      	adds	r0, #8
  2c9518:	2d00      	cmp	r5, #0
  2c951a:	d00c      	beq.n	2c9536 <_ZN4Data8Behavior4readEP11IStreamBase+0x24a>
  2c951c:	4f44      	ldr	r7, [pc, #272]	(2c9630 <_ZN4Data8Behavior4readEP11IStreamBase+0x344>)
  2c951e:	4651      	mov	r1, sl
  2c9520:	1c03      	adds	r3, r0, #0
  2c9522:	59cf      	ldr	r7, [r1, r7]
  2c9524:	2200      	movs	r2, #0
  2c9526:	2100      	movs	r1, #0
  2c9528:	3708      	adds	r7, #8
  2c952a:	3201      	adds	r2, #1
  2c952c:	601f      	str	r7, [r3, #0]
  2c952e:	60d9      	str	r1, [r3, #12]
  2c9530:	3318      	adds	r3, #24
  2c9532:	42aa      	cmp	r2, r5
  2c9534:	d1f9      	bne.n	2c952a <_ZN4Data8Behavior4readEP11IStreamBase+0x23e>
  2c9536:	6923      	ldr	r3, [r4, #16]
  2c9538:	6160      	str	r0, [r4, #20]
  2c953a:	2b00      	cmp	r3, #0
  2c953c:	d100      	bne.n	2c9540 <_ZN4Data8Behavior4readEP11IStreamBase+0x254>
  2c953e:	e71c      	b.n	2c937a <_ZN4Data8Behavior4readEP11IStreamBase+0x8e>
  2c9540:	2500      	movs	r5, #0
  2c9542:	2700      	movs	r7, #0
  2c9544:	e000      	b.n	2c9548 <_ZN4Data8Behavior4readEP11IStreamBase+0x25c>
  2c9546:	6960      	ldr	r0, [r4, #20]
  2c9548:	1940      	adds	r0, r0, r5
  2c954a:	6803      	ldr	r3, [r0, #0]
  2c954c:	1c31      	adds	r1, r6, #0
  2c954e:	3701      	adds	r7, #1
  2c9550:	68db      	ldr	r3, [r3, #12]
  2c9552:	4798      	blx	r3
  2c9554:	6923      	ldr	r3, [r4, #16]
  2c9556:	3518      	adds	r5, #24
  2c9558:	42bb      	cmp	r3, r7
  2c955a:	d8f4      	bhi.n	2c9546 <_ZN4Data8Behavior4readEP11IStreamBase+0x25a>
  2c955c:	e70d      	b.n	2c937a <_ZN4Data8Behavior4readEP11IStreamBase+0x8e>
  2c955e:	4933      	ldr	r1, [pc, #204]	(2c962c <_ZN4Data8Behavior4readEP11IStreamBase+0x340>)
  2c9560:	2302      	movs	r3, #2
  2c9562:	0080      	lsls	r0, r0, #2
  2c9564:	4451      	add	r1, sl
  2c9566:	2270      	movs	r2, #112
  2c9568:	f7b7 ffda 	bl	281520 <_Z11CustomAllocjPKcii>
  2c956c:	6a63      	ldr	r3, [r4, #36]
  2c956e:	62a0      	str	r0, [r4, #40]
  2c9570:	2b00      	cmp	r3, #0
  2c9572:	d100      	bne.n	2c9576 <_ZN4Data8Behavior4readEP11IStreamBase+0x28a>
  2c9574:	e769      	b.n	2c944a <_ZN4Data8Behavior4readEP11IStreamBase+0x15e>
  2c9576:	2301      	movs	r3, #1
  2c9578:	2500      	movs	r5, #0
  2c957a:	469a      	mov	sl, r3
  2c957c:	00af      	lsls	r7, r5, #2
  2c957e:	19c1      	adds	r1, r0, r7
  2c9580:	1c30      	adds	r0, r6, #0
  2c9582:	f7ff fd6d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c9586:	4651      	mov	r1, sl
  2c9588:	6aa2      	ldr	r2, [r4, #40]
  2c958a:	9101      	str	r1, [sp, #4]
  2c958c:	4641      	mov	r1, r8
  2c958e:	780b      	ldrb	r3, [r1, #0]
  2c9590:	2b00      	cmp	r3, #0
  2c9592:	d10f      	bne.n	2c95b4 <_ZN4Data8Behavior4readEP11IStreamBase+0x2c8>
  2c9594:	19d7      	adds	r7, r2, r7
  2c9596:	1cfb      	adds	r3, r7, #3
  2c9598:	7819      	ldrb	r1, [r3, #0]
  2c959a:	783a      	ldrb	r2, [r7, #0]
  2c959c:	404a      	eors	r2, r1
  2c959e:	703a      	strb	r2, [r7, #0]
  2c95a0:	7819      	ldrb	r1, [r3, #0]
  2c95a2:	404a      	eors	r2, r1
  2c95a4:	701a      	strb	r2, [r3, #0]
  2c95a6:	7839      	ldrb	r1, [r7, #0]
  2c95a8:	3b01      	subs	r3, #1
  2c95aa:	404a      	eors	r2, r1
  2c95ac:	703a      	strb	r2, [r7, #0]
  2c95ae:	3701      	adds	r7, #1
  2c95b0:	429f      	cmp	r7, r3
  2c95b2:	d3f1      	bcc.n	2c9598 <_ZN4Data8Behavior4readEP11IStreamBase+0x2ac>
  2c95b4:	6a63      	ldr	r3, [r4, #36]
  2c95b6:	3501      	adds	r5, #1
  2c95b8:	42ab      	cmp	r3, r5
  2c95ba:	d800      	bhi.n	2c95be <_ZN4Data8Behavior4readEP11IStreamBase+0x2d2>
  2c95bc:	e745      	b.n	2c944a <_ZN4Data8Behavior4readEP11IStreamBase+0x15e>
  2c95be:	6aa0      	ldr	r0, [r4, #40]
  2c95c0:	e7dc      	b.n	2c957c <_ZN4Data8Behavior4readEP11IStreamBase+0x290>
  2c95c2:	491a      	ldr	r1, [pc, #104]	(2c962c <_ZN4Data8Behavior4readEP11IStreamBase+0x340>)
  2c95c4:	2302      	movs	r3, #2
  2c95c6:	0080      	lsls	r0, r0, #2
  2c95c8:	4451      	add	r1, sl
  2c95ca:	225f      	movs	r2, #95
  2c95cc:	f7b7 ffa8 	bl	281520 <_Z11CustomAllocjPKcii>
  2c95d0:	69e3      	ldr	r3, [r4, #28]
  2c95d2:	6220      	str	r0, [r4, #32]
  2c95d4:	2b00      	cmp	r3, #0
  2c95d6:	d100      	bne.n	2c95da <_ZN4Data8Behavior4readEP11IStreamBase+0x2ee>
  2c95d8:	e711      	b.n	2c93fe <_ZN4Data8Behavior4readEP11IStreamBase+0x112>
  2c95da:	2201      	movs	r2, #1
  2c95dc:	2500      	movs	r5, #0
  2c95de:	4691      	mov	r9, r2
  2c95e0:	00af      	lsls	r7, r5, #2
  2c95e2:	19c1      	adds	r1, r0, r7
  2c95e4:	1c30      	adds	r0, r6, #0
  2c95e6:	f7ff fd3b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c95ea:	464b      	mov	r3, r9
  2c95ec:	6a22      	ldr	r2, [r4, #32]
  2c95ee:	4641      	mov	r1, r8
  2c95f0:	9301      	str	r3, [sp, #4]
  2c95f2:	780b      	ldrb	r3, [r1, #0]
  2c95f4:	2b00      	cmp	r3, #0
  2c95f6:	d10f      	bne.n	2c9618 <_ZN4Data8Behavior4readEP11IStreamBase+0x32c>
  2c95f8:	19d7      	adds	r7, r2, r7
  2c95fa:	1cfb      	adds	r3, r7, #3
  2c95fc:	7819      	ldrb	r1, [r3, #0]
  2c95fe:	783a      	ldrb	r2, [r7, #0]
  2c9600:	404a      	eors	r2, r1
  2c9602:	703a      	strb	r2, [r7, #0]
  2c9604:	7819      	ldrb	r1, [r3, #0]
  2c9606:	404a      	eors	r2, r1
  2c9608:	701a      	strb	r2, [r3, #0]
  2c960a:	7839      	ldrb	r1, [r7, #0]
  2c960c:	3b01      	subs	r3, #1
  2c960e:	404a      	eors	r2, r1
  2c9610:	703a      	strb	r2, [r7, #0]
  2c9612:	3701      	adds	r7, #1
  2c9614:	429f      	cmp	r7, r3
  2c9616:	d3f1      	bcc.n	2c95fc <_ZN4Data8Behavior4readEP11IStreamBase+0x310>
  2c9618:	69e3      	ldr	r3, [r4, #28]
  2c961a:	3501      	adds	r5, #1
  2c961c:	42ab      	cmp	r3, r5
  2c961e:	d800      	bhi.n	2c9622 <_ZN4Data8Behavior4readEP11IStreamBase+0x336>
  2c9620:	e6ed      	b.n	2c93fe <_ZN4Data8Behavior4readEP11IStreamBase+0x112>
  2c9622:	6a20      	ldr	r0, [r4, #32]
  2c9624:	e7dc      	b.n	2c95e0 <_ZN4Data8Behavior4readEP11IStreamBase+0x2f4>
  2c9626:	46c0      	nop			(mov r8, r8)
  2c9628:	003aa86a 	.word	0x003aa86a
  2c962c:	fff46c78 	.word	0xfff46c78
  2c9630:	00001240 	.word	0x00001240
