/* _ZN12EventManager12updateEventsERN3glf12InputManagerE
 * EventManager::updateEvents(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54805
 * Address: 0x00371265  Size: 0x308
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54805
 * Status: analysis listing
 */

00371264 <_ZN12EventManager12updateEventsERN3glf12InputManagerE>:
  371264:	b5f0      	push	{r4, r5, r6, r7, lr}
  371266:	465f      	mov	r7, fp
  371268:	4656      	mov	r6, sl
  37126a:	464d      	mov	r5, r9
  37126c:	4644      	mov	r4, r8
  37126e:	b4f0      	push	{r4, r5, r6, r7}
  371270:	4ab5      	ldr	r2, [pc, #724]	(371548 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2e4>)
  371272:	b0a3      	sub	sp, #140
  371274:	1c0c      	adds	r4, r1, #0
  371276:	447a      	add	r2, pc
  371278:	1c05      	adds	r5, r0, #0
  37127a:	1c08      	adds	r0, r1, #0
  37127c:	2100      	movs	r1, #0
  37127e:	9202      	str	r2, [sp, #8]
  371280:	f1a1 f88c 	bl	51239c <_ZN3glf12InputManager11GetKeyboardEj>
  371284:	2100      	movs	r1, #0
  371286:	1c07      	adds	r7, r0, #0
  371288:	1c20      	adds	r0, r4, #0
  37128a:	f1a1 f88d 	bl	5123a8 <_ZN3glf12InputManager8GetMouseEj>
  37128e:	1c04      	adds	r4, r0, #0
  371290:	f001 fc6c 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  371294:	236a      	movs	r3, #106
  371296:	5ce3      	ldrb	r3, [r4, r3]
  371298:	2201      	movs	r2, #1
  37129a:	4681      	mov	r9, r0
  37129c:	4213      	tst	r3, r2
  37129e:	d022      	beq.n	3712e6 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x82>
  3712a0:	0798      	lsls	r0, r3, #30
  3712a2:	d420      	bmi.n	3712e6 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x82>
  3712a4:	a91f      	add	r1, sp, #124
  3712a6:	2303      	movs	r3, #3
  3712a8:	604b      	str	r3, [r1, #4]
  3712aa:	9802      	ldr	r0, [sp, #8]
  3712ac:	4ba7      	ldr	r3, [pc, #668]	(37154c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2e8>)
  3712ae:	608a      	str	r2, [r1, #8]
  3712b0:	58c3      	ldr	r3, [r0, r3]
  3712b2:	1c28      	adds	r0, r5, #0
  3712b4:	3308      	adds	r3, #8
  3712b6:	931f      	str	r3, [sp, #124]
  3712b8:	f7ff fea0 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  3712bc:	4ba4      	ldr	r3, [pc, #656]	(371550 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2ec>)
  3712be:	9902      	ldr	r1, [sp, #8]
  3712c0:	58cb      	ldr	r3, [r1, r3]
  3712c2:	3308      	adds	r3, #8
  3712c4:	931f      	str	r3, [sp, #124]
  3712c6:	6963      	ldr	r3, [r4, #20]
  3712c8:	2b00      	cmp	r3, #0
  3712ca:	d128      	bne.n	37131e <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xba>
  3712cc:	4ba1      	ldr	r3, [pc, #644]	(371554 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2f0>)
  3712ce:	9a02      	ldr	r2, [sp, #8]
  3712d0:	58d6      	ldr	r6, [r2, r3]
  3712d2:	7833      	ldrb	r3, [r6, #0]
  3712d4:	2b00      	cmp	r3, #0
  3712d6:	d100      	bne.n	3712da <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x76>
  3712d8:	e11a      	b.n	371510 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2ac>
  3712da:	69a2      	ldr	r2, [r4, #24]
  3712dc:	4b9e      	ldr	r3, [pc, #632]	(371558 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2f4>)
  3712de:	88d1      	ldrh	r1, [r2, #6]
  3712e0:	9303      	str	r3, [sp, #12]
  3712e2:	1c13      	adds	r3, r2, #0
  3712e4:	e01f      	b.n	371326 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xc2>
  3712e6:	2366      	movs	r3, #102
  3712e8:	5ce3      	ldrb	r3, [r4, r3]
  3712ea:	07d8      	lsls	r0, r3, #31
  3712ec:	d5eb      	bpl.n	3712c6 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x62>
  3712ee:	079a      	lsls	r2, r3, #30
  3712f0:	d4e9      	bmi.n	3712c6 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x62>
  3712f2:	a91c      	add	r1, sp, #112
  3712f4:	2303      	movs	r3, #3
  3712f6:	604b      	str	r3, [r1, #4]
  3712f8:	9802      	ldr	r0, [sp, #8]
  3712fa:	4b94      	ldr	r3, [pc, #592]	(37154c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2e8>)
  3712fc:	58c3      	ldr	r3, [r0, r3]
  3712fe:	1c28      	adds	r0, r5, #0
  371300:	3308      	adds	r3, #8
  371302:	931c      	str	r3, [sp, #112]
  371304:	2301      	movs	r3, #1
  371306:	425b      	negs	r3, r3
  371308:	608b      	str	r3, [r1, #8]
  37130a:	f7ff fe77 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  37130e:	4b90      	ldr	r3, [pc, #576]	(371550 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2ec>)
  371310:	9902      	ldr	r1, [sp, #8]
  371312:	58cb      	ldr	r3, [r1, r3]
  371314:	3308      	adds	r3, #8
  371316:	931c      	str	r3, [sp, #112]
  371318:	6963      	ldr	r3, [r4, #20]
  37131a:	2b00      	cmp	r3, #0
  37131c:	d0d6      	beq.n	3712cc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x68>
  37131e:	69a3      	ldr	r3, [r4, #24]
  371320:	488d      	ldr	r0, [pc, #564]	(371558 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2f4>)
  371322:	88d9      	ldrh	r1, [r3, #6]
  371324:	9003      	str	r0, [sp, #12]
  371326:	8918      	ldrh	r0, [r3, #8]
  371328:	2362      	movs	r3, #98
  37132a:	5ce3      	ldrb	r3, [r4, r3]
  37132c:	2201      	movs	r2, #1
  37132e:	ac14      	add	r4, sp, #80
  371330:	46a3      	mov	fp, r4
  371332:	4213      	tst	r3, r2
  371334:	d003      	beq.n	37133e <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xda>
  371336:	2402      	movs	r4, #2
  371338:	4223      	tst	r3, r4
  37133a:	d100      	bne.n	37133e <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xda>
  37133c:	e0d1      	b.n	3714e2 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x27e>
  37133e:	2301      	movs	r3, #1
  371340:	2002      	movs	r0, #2
  371342:	2528      	movs	r5, #40
  371344:	ac19      	add	r4, sp, #100
  371346:	4698      	mov	r8, r3
  371348:	2600      	movs	r6, #0
  37134a:	4682      	mov	sl, r0
  37134c:	e00a      	b.n	371364 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x100>
  37134e:	4663      	mov	r3, ip
  371350:	7223      	strb	r3, [r4, #8]
  371352:	4648      	mov	r0, r9
  371354:	6821      	ldr	r1, [r4, #0]
  371356:	6862      	ldr	r2, [r4, #4]
  371358:	68a3      	ldr	r3, [r4, #8]
  37135a:	3501      	adds	r5, #1
  37135c:	f000 f934 	bl	3715c8 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE>
  371360:	2d33      	cmp	r5, #51
  371362:	d014      	beq.n	37138e <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12a>
  371364:	1c2b      	adds	r3, r5, #0
  371366:	3316      	adds	r3, #22
  371368:	009b      	lsls	r3, r3, #2
  37136a:	18fb      	adds	r3, r7, r3
  37136c:	789b      	ldrb	r3, [r3, #2]
  37136e:	1c2a      	adds	r2, r5, #0
  371370:	3248      	adds	r2, #72
  371372:	4641      	mov	r1, r8
  371374:	6026      	str	r6, [r4, #0]
  371376:	6062      	str	r2, [r4, #4]
  371378:	72a6      	strb	r6, [r4, #10]
  37137a:	7266      	strb	r6, [r4, #9]
  37137c:	4019      	ands	r1, r3
  37137e:	468c      	mov	ip, r1
  371380:	d1e5      	bne.n	37134e <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xea>
  371382:	4652      	mov	r2, sl
  371384:	4213      	tst	r3, r2
  371386:	d1e2      	bne.n	37134e <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xea>
  371388:	3501      	adds	r5, #1
  37138a:	2d33      	cmp	r5, #51
  37138c:	d1ea      	bne.n	371364 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x100>
  37138e:	2001      	movs	r0, #1
  371390:	2102      	movs	r1, #2
  371392:	2538      	movs	r5, #56
  371394:	4680      	mov	r8, r0
  371396:	2600      	movs	r6, #0
  371398:	468a      	mov	sl, r1
  37139a:	e00a      	b.n	3713b2 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x14e>
  37139c:	4661      	mov	r1, ip
  37139e:	7221      	strb	r1, [r4, #8]
  3713a0:	4648      	mov	r0, r9
  3713a2:	6821      	ldr	r1, [r4, #0]
  3713a4:	6862      	ldr	r2, [r4, #4]
  3713a6:	68a3      	ldr	r3, [r4, #8]
  3713a8:	3501      	adds	r5, #1
  3713aa:	f000 f90d 	bl	3715c8 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE>
  3713ae:	2d41      	cmp	r5, #65
  3713b0:	d015      	beq.n	3713de <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x17a>
  3713b2:	1c2b      	adds	r3, r5, #0
  3713b4:	3316      	adds	r3, #22
  3713b6:	009b      	lsls	r3, r3, #2
  3713b8:	18fb      	adds	r3, r7, r3
  3713ba:	1c2a      	adds	r2, r5, #0
  3713bc:	789b      	ldrb	r3, [r3, #2]
  3713be:	3a08      	subs	r2, #8
  3713c0:	6022      	str	r2, [r4, #0]
  3713c2:	3230      	adds	r2, #48
  3713c4:	6062      	str	r2, [r4, #4]
  3713c6:	4642      	mov	r2, r8
  3713c8:	72a6      	strb	r6, [r4, #10]
  3713ca:	7266      	strb	r6, [r4, #9]
  3713cc:	401a      	ands	r2, r3
  3713ce:	4694      	mov	ip, r2
  3713d0:	d1e4      	bne.n	37139c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x138>
  3713d2:	4650      	mov	r0, sl
  3713d4:	4203      	tst	r3, r0
  3713d6:	d1e1      	bne.n	37139c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x138>
  3713d8:	3501      	adds	r5, #1
  3713da:	2d41      	cmp	r5, #65
  3713dc:	d1e9      	bne.n	3713b2 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x14e>
  3713de:	2201      	movs	r2, #1
  3713e0:	2302      	movs	r3, #2
  3713e2:	2530      	movs	r5, #48
  3713e4:	4690      	mov	r8, r2
  3713e6:	2600      	movs	r6, #0
  3713e8:	469a      	mov	sl, r3
  3713ea:	e00a      	b.n	371402 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x19e>
  3713ec:	4662      	mov	r2, ip
  3713ee:	7222      	strb	r2, [r4, #8]
  3713f0:	4648      	mov	r0, r9
  3713f2:	6821      	ldr	r1, [r4, #0]
  3713f4:	6862      	ldr	r2, [r4, #4]
  3713f6:	68a3      	ldr	r3, [r4, #8]
  3713f8:	3501      	adds	r5, #1
  3713fa:	f000 f8e5 	bl	3715c8 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE>
  3713fe:	2d39      	cmp	r5, #57
  371400:	d012      	beq.n	371428 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1c4>
  371402:	1c2b      	adds	r3, r5, #0
  371404:	3b1a      	subs	r3, #26
  371406:	009b      	lsls	r3, r3, #2
  371408:	18fb      	adds	r3, r7, r3
  37140a:	789b      	ldrb	r3, [r3, #2]
  37140c:	4640      	mov	r0, r8
  37140e:	6025      	str	r5, [r4, #0]
  371410:	6065      	str	r5, [r4, #4]
  371412:	72a6      	strb	r6, [r4, #10]
  371414:	7266      	strb	r6, [r4, #9]
  371416:	4018      	ands	r0, r3
  371418:	4684      	mov	ip, r0
  37141a:	d1e7      	bne.n	3713ec <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x188>
  37141c:	4651      	mov	r1, sl
  37141e:	420b      	tst	r3, r1
  371420:	d1e4      	bne.n	3713ec <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x188>
  371422:	3501      	adds	r5, #1
  371424:	2d39      	cmp	r5, #57
  371426:	d1ec      	bne.n	371402 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x19e>
  371428:	2301      	movs	r3, #1
  37142a:	2002      	movs	r0, #2
  37142c:	250a      	movs	r5, #10
  37142e:	4698      	mov	r8, r3
  371430:	2600      	movs	r6, #0
  371432:	4682      	mov	sl, r0
  371434:	e00a      	b.n	37144c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1e8>
  371436:	4663      	mov	r3, ip
  371438:	7223      	strb	r3, [r4, #8]
  37143a:	4648      	mov	r0, r9
  37143c:	6821      	ldr	r1, [r4, #0]
  37143e:	6862      	ldr	r2, [r4, #4]
  371440:	68a3      	ldr	r3, [r4, #8]
  371442:	3501      	adds	r5, #1
  371444:	f000 f8c0 	bl	3715c8 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE>
  371448:	2d23      	cmp	r5, #35
  37144a:	d015      	beq.n	371478 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x214>
  37144c:	1c2b      	adds	r3, r5, #0
  37144e:	3316      	adds	r3, #22
  371450:	009b      	lsls	r3, r3, #2
  371452:	18fb      	adds	r3, r7, r3
  371454:	789b      	ldrb	r3, [r3, #2]
  371456:	1c2a      	adds	r2, r5, #0
  371458:	3257      	adds	r2, #87
  37145a:	6022      	str	r2, [r4, #0]
  37145c:	4641      	mov	r1, r8
  37145e:	3a20      	subs	r2, #32
  371460:	6062      	str	r2, [r4, #4]
  371462:	72a6      	strb	r6, [r4, #10]
  371464:	7266      	strb	r6, [r4, #9]
  371466:	4019      	ands	r1, r3
  371468:	468c      	mov	ip, r1
  37146a:	d1e4      	bne.n	371436 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1d2>
  37146c:	4652      	mov	r2, sl
  37146e:	4213      	tst	r3, r2
  371470:	d1e1      	bne.n	371436 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1d2>
  371472:	3501      	adds	r5, #1
  371474:	2d23      	cmp	r5, #35
  371476:	d1e9      	bne.n	37144c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1e8>
  371478:	9802      	ldr	r0, [sp, #8]
  37147a:	9a03      	ldr	r2, [sp, #12]
  37147c:	ad04      	add	r5, sp, #16
  37147e:	2600      	movs	r6, #0
  371480:	1881      	adds	r1, r0, r2
  371482:	310c      	adds	r1, #12
  371484:	1c28      	adds	r0, r5, #0
  371486:	2240      	movs	r2, #64
  371488:	f70d ec10 	blx	27ecac <_stack+0x1fecac>
  37148c:	2301      	movs	r3, #1
  37148e:	2002      	movs	r0, #2
  371490:	4698      	mov	r8, r3
  371492:	4682      	mov	sl, r0
  371494:	e00a      	b.n	3714ac <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x248>
  371496:	4663      	mov	r3, ip
  371498:	7223      	strb	r3, [r4, #8]
  37149a:	4648      	mov	r0, r9
  37149c:	6821      	ldr	r1, [r4, #0]
  37149e:	6862      	ldr	r2, [r4, #4]
  3714a0:	68a3      	ldr	r3, [r4, #8]
  3714a2:	3508      	adds	r5, #8
  3714a4:	f000 f890 	bl	3715c8 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE>
  3714a8:	45ab      	cmp	fp, r5
  3714aa:	d013      	beq.n	3714d4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x270>
  3714ac:	682b      	ldr	r3, [r5, #0]
  3714ae:	686a      	ldr	r2, [r5, #4]
  3714b0:	4641      	mov	r1, r8
  3714b2:	3316      	adds	r3, #22
  3714b4:	009b      	lsls	r3, r3, #2
  3714b6:	18fb      	adds	r3, r7, r3
  3714b8:	789b      	ldrb	r3, [r3, #2]
  3714ba:	6026      	str	r6, [r4, #0]
  3714bc:	6062      	str	r2, [r4, #4]
  3714be:	72a6      	strb	r6, [r4, #10]
  3714c0:	7266      	strb	r6, [r4, #9]
  3714c2:	4019      	ands	r1, r3
  3714c4:	468c      	mov	ip, r1
  3714c6:	d1e6      	bne.n	371496 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x232>
  3714c8:	4652      	mov	r2, sl
  3714ca:	4213      	tst	r3, r2
  3714cc:	d1e3      	bne.n	371496 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x232>
  3714ce:	3508      	adds	r5, #8
  3714d0:	45ab      	cmp	fp, r5
  3714d2:	d1eb      	bne.n	3714ac <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x248>
  3714d4:	b023      	add	sp, #140
  3714d6:	bc3c      	pop	{r2, r3, r4, r5}
  3714d8:	4690      	mov	r8, r2
  3714da:	4699      	mov	r9, r3
  3714dc:	46a2      	mov	sl, r4
  3714de:	46ab      	mov	fp, r5
  3714e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3714e2:	465b      	mov	r3, fp
  3714e4:	605c      	str	r4, [r3, #4]
  3714e6:	9c02      	ldr	r4, [sp, #8]
  3714e8:	4b1c      	ldr	r3, [pc, #112]	(37155c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2f8>)
  3714ea:	58e3      	ldr	r3, [r4, r3]
  3714ec:	465c      	mov	r4, fp
  3714ee:	81e1      	strh	r1, [r4, #14]
  3714f0:	3308      	adds	r3, #8
  3714f2:	9314      	str	r3, [sp, #80]
  3714f4:	4659      	mov	r1, fp
  3714f6:	465b      	mov	r3, fp
  3714f8:	609a      	str	r2, [r3, #8]
  3714fa:	731a      	strb	r2, [r3, #12]
  3714fc:	8208      	strh	r0, [r1, #16]
  3714fe:	1c28      	adds	r0, r5, #0
  371500:	f7ff fd7c 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  371504:	4b12      	ldr	r3, [pc, #72]	(371550 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2ec>)
  371506:	9a02      	ldr	r2, [sp, #8]
  371508:	58d3      	ldr	r3, [r2, r3]
  37150a:	3308      	adds	r3, #8
  37150c:	9314      	str	r3, [sp, #80]
  37150e:	e716      	b.n	37133e <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xda>
  371510:	4b11      	ldr	r3, [pc, #68]	(371558 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2f4>)
  371512:	4813      	ldr	r0, [pc, #76]	(371560 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2fc>)
  371514:	4913      	ldr	r1, [pc, #76]	(371564 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x300>)
  371516:	4694      	mov	ip, r2
  371518:	1810      	adds	r0, r2, r0
  37151a:	1851      	adds	r1, r2, r1
  37151c:	449c      	add	ip, r3
  37151e:	9303      	str	r3, [sp, #12]
  371520:	4a11      	ldr	r2, [pc, #68]	(371568 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x304>)
  371522:	9b02      	ldr	r3, [sp, #8]
  371524:	189a      	adds	r2, r3, r2
  371526:	9200      	str	r2, [sp, #0]
  371528:	2281      	movs	r2, #129
  37152a:	0052      	lsls	r2, r2, #1
  37152c:	4663      	mov	r3, ip
  37152e:	f1a0 fc11 	bl	511d54 <_ZN3glf7Console7PrintlnEPKcz>
  371532:	2301      	movs	r3, #1
  371534:	7033      	strb	r3, [r6, #0]
  371536:	69a2      	ldr	r2, [r4, #24]
  371538:	6960      	ldr	r0, [r4, #20]
  37153a:	1c13      	adds	r3, r2, #0
  37153c:	88d1      	ldrh	r1, [r2, #6]
  37153e:	2800      	cmp	r0, #0
  371540:	d000      	beq.n	371544 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2e0>
  371542:	e6f0      	b.n	371326 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xc2>
  371544:	1c13      	adds	r3, r2, #0
  371546:	e6ee      	b.n	371326 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xc2>
  371548:	0030290e 	.word	0x0030290e
  37154c:	00000fb8 	.word	0x00000fb8
  371550:	0000092c 	.word	0x0000092c
  371554:	00002fe8 	.word	0x00002fe8
  371558:	fff519c0 	.word	0xfff519c0
  37155c:	000008c8 	.word	0x000008c8
  371560:	fff43aac 	.word	0xfff43aac
  371564:	fff43abc 	.word	0xfff43abc
  371568:	fff43b00 	.word	0xfff43b00
