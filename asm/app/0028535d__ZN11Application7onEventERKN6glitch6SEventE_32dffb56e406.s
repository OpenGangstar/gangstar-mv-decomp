/* _ZN11Application7onEventERKN6glitch6SEventE
 * Application::onEvent(glitch::SEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54140
 * Address: 0x0028535d  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54140
 * Status: analysis listing
 */

0028535c <_ZN11Application7onEventERKN6glitch6SEventE>:
  28535c:	b5f0      	push	{r4, r5, r6, r7, lr}
  28535e:	4657      	mov	r7, sl
  285360:	4646      	mov	r6, r8
  285362:	b4c0      	push	{r6, r7}
  285364:	4b4c      	ldr	r3, [pc, #304]	(285498 <_ZN11Application7onEventERKN6glitch6SEventE+0x13c>)
  285366:	4a4d      	ldr	r2, [pc, #308]	(28549c <_ZN11Application7onEventERKN6glitch6SEventE+0x140>)
  285368:	4682      	mov	sl, r0
  28536a:	1c1f      	adds	r7, r3, #0
  28536c:	4690      	mov	r8, r2
  28536e:	44f8      	add	r8, pc
  285370:	b08f      	sub	sp, #60
  285372:	1c0e      	adds	r6, r1, #0
  285374:	58c4      	ldr	r4, [r0, r3]
  285376:	4457      	add	r7, sl
  285378:	2500      	movs	r5, #0
  28537a:	e008      	b.n	28538e <_ZN11Application7onEventERKN6glitch6SEventE+0x32>
  28537c:	68a0      	ldr	r0, [r4, #8]
  28537e:	1c31      	adds	r1, r6, #0
  285380:	6803      	ldr	r3, [r0, #0]
  285382:	689b      	ldr	r3, [r3, #8]
  285384:	4798      	blx	r3
  285386:	6824      	ldr	r4, [r4, #0]
  285388:	4305      	orrs	r5, r0
  28538a:	062d      	lsls	r5, r5, #24
  28538c:	0e2d      	lsrs	r5, r5, #24
  28538e:	42a7      	cmp	r7, r4
  285390:	d1f4      	bne.n	28537c <_ZN11Application7onEventERKN6glitch6SEventE+0x20>
  285392:	6833      	ldr	r3, [r6, #0]
  285394:	2b02      	cmp	r3, #2
  285396:	d03e      	beq.n	285416 <_ZN11Application7onEventERKN6glitch6SEventE+0xba>
  285398:	2b01      	cmp	r3, #1
  28539a:	d005      	beq.n	2853a8 <_ZN11Application7onEventERKN6glitch6SEventE+0x4c>
  28539c:	b00f      	add	sp, #60
  28539e:	1c28      	adds	r0, r5, #0
  2853a0:	bc0c      	pop	{r2, r3}
  2853a2:	4690      	mov	r8, r2
  2853a4:	469a      	mov	sl, r3
  2853a6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2853a8:	6973      	ldr	r3, [r6, #20]
  2853aa:	2b05      	cmp	r3, #5
  2853ac:	d004      	beq.n	2853b8 <_ZN11Application7onEventERKN6glitch6SEventE+0x5c>
  2853ae:	2b07      	cmp	r3, #7
  2853b0:	d01c      	beq.n	2853ec <_ZN11Application7onEventERKN6glitch6SEventE+0x90>
  2853b2:	2501      	movs	r5, #1
  2853b4:	2b02      	cmp	r3, #2
  2853b6:	d1f1      	bne.n	28539c <_ZN11Application7onEventERKN6glitch6SEventE+0x40>
  2853b8:	4a39      	ldr	r2, [pc, #228]	(2854a0 <_ZN11Application7onEventERKN6glitch6SEventE+0x144>)
  2853ba:	4641      	mov	r1, r8
  2853bc:	3b02      	subs	r3, #2
  2853be:	588a      	ldr	r2, [r1, r2]
  2853c0:	a901      	add	r1, sp, #4
  2853c2:	8935      	ldrh	r5, [r6, #8]
  2853c4:	6810      	ldr	r0, [r2, #0]
  2853c6:	425a      	negs	r2, r3
  2853c8:	4153      	adcs	r3, r2
  2853ca:	2202      	movs	r2, #2
  2853cc:	89b4      	ldrh	r4, [r6, #12]
  2853ce:	604a      	str	r2, [r1, #4]
  2853d0:	4a34      	ldr	r2, [pc, #208]	(2854a4 <_ZN11Application7onEventERKN6glitch6SEventE+0x148>)
  2853d2:	4646      	mov	r6, r8
  2853d4:	81cd      	strh	r5, [r1, #14]
  2853d6:	58b2      	ldr	r2, [r6, r2]
  2853d8:	730b      	strb	r3, [r1, #12]
  2853da:	820c      	strh	r4, [r1, #16]
  2853dc:	3208      	adds	r2, #8
  2853de:	9201      	str	r2, [sp, #4]
  2853e0:	2201      	movs	r2, #1
  2853e2:	608a      	str	r2, [r1, #8]
  2853e4:	f0eb fe0a 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2853e8:	2501      	movs	r5, #1
  2853ea:	e7d7      	b.n	28539c <_ZN11Application7onEventERKN6glitch6SEventE+0x40>
  2853ec:	4b2c      	ldr	r3, [pc, #176]	(2854a0 <_ZN11Application7onEventERKN6glitch6SEventE+0x144>)
  2853ee:	4641      	mov	r1, r8
  2853f0:	6930      	ldr	r0, [r6, #16]
  2853f2:	58cb      	ldr	r3, [r1, r3]
  2853f4:	2501      	movs	r5, #1
  2853f6:	681c      	ldr	r4, [r3, #0]
  2853f8:	f7f9 eacc 	blx	27e994 <_stack+0x1fe994>
  2853fc:	a90b      	add	r1, sp, #44
  2853fe:	2303      	movs	r3, #3
  285400:	604b      	str	r3, [r1, #4]
  285402:	4b29      	ldr	r3, [pc, #164]	(2854a8 <_ZN11Application7onEventERKN6glitch6SEventE+0x14c>)
  285404:	4642      	mov	r2, r8
  285406:	6088      	str	r0, [r1, #8]
  285408:	58d3      	ldr	r3, [r2, r3]
  28540a:	1c20      	adds	r0, r4, #0
  28540c:	3308      	adds	r3, #8
  28540e:	930b      	str	r3, [sp, #44]
  285410:	f0eb fdf4 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  285414:	e7c2      	b.n	28539c <_ZN11Application7onEventERKN6glitch6SEventE+0x40>
  285416:	f0ed fba9 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  28541a:	68f2      	ldr	r2, [r6, #12]
  28541c:	68b1      	ldr	r1, [r6, #8]
  28541e:	6933      	ldr	r3, [r6, #16]
  285420:	f0ec f8d2 	bl	3715c8 <_ZN12DebugConsole15onKeyboardEventEN6glitch6SEvent9SKeyInputE>
  285424:	68b2      	ldr	r2, [r6, #8]
  285426:	2a62      	cmp	r2, #98
  285428:	d01d      	beq.n	285466 <_ZN11Application7onEventERKN6glitch6SEventE+0x10a>
  28542a:	7c31      	ldrb	r1, [r6, #16]
  28542c:	468c      	mov	ip, r1
  28542e:	4b1c      	ldr	r3, [pc, #112]	(2854a0 <_ZN11Application7onEventERKN6glitch6SEventE+0x144>)
  285430:	4641      	mov	r1, r8
  285432:	7cb5      	ldrb	r5, [r6, #18]
  285434:	58cb      	ldr	r3, [r1, r3]
  285436:	7c77      	ldrb	r7, [r6, #17]
  285438:	a906      	add	r1, sp, #24
  28543a:	6818      	ldr	r0, [r3, #0]
  28543c:	68f3      	ldr	r3, [r6, #12]
  28543e:	4646      	mov	r6, r8
  285440:	2400      	movs	r4, #0
  285442:	469a      	mov	sl, r3
  285444:	4b19      	ldr	r3, [pc, #100]	(2854ac <_ZN11Application7onEventERKN6glitch6SEventE+0x150>)
  285446:	608a      	str	r2, [r1, #8]
  285448:	4652      	mov	r2, sl
  28544a:	58f3      	ldr	r3, [r6, r3]
  28544c:	748d      	strb	r5, [r1, #18]
  28544e:	604c      	str	r4, [r1, #4]
  285450:	3308      	adds	r3, #8
  285452:	9306      	str	r3, [sp, #24]
  285454:	4663      	mov	r3, ip
  285456:	60ca      	str	r2, [r1, #12]
  285458:	740b      	strb	r3, [r1, #16]
  28545a:	744f      	strb	r7, [r1, #17]
  28545c:	74cc      	strb	r4, [r1, #19]
  28545e:	f0eb fdcd 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  285462:	2501      	movs	r5, #1
  285464:	e79a      	b.n	28539c <_ZN11Application7onEventERKN6glitch6SEventE+0x40>
  285466:	7c33      	ldrb	r3, [r6, #16]
  285468:	2100      	movs	r1, #0
  28546a:	468c      	mov	ip, r1
  28546c:	2b00      	cmp	r3, #0
  28546e:	d0de      	beq.n	28542e <_ZN11Application7onEventERKN6glitch6SEventE+0xd2>
  285470:	4b0f      	ldr	r3, [pc, #60]	(2854b0 <_ZN11Application7onEventERKN6glitch6SEventE+0x154>)
  285472:	4652      	mov	r2, sl
  285474:	58d3      	ldr	r3, [r2, r3]
  285476:	6918      	ldr	r0, [r3, #16]
  285478:	2388      	movs	r3, #136
  28547a:	58c2      	ldr	r2, [r0, r3]
  28547c:	6801      	ldr	r1, [r0, #0]
  28547e:	2301      	movs	r3, #1
  285480:	0a12      	lsrs	r2, r2, #8
  285482:	4393      	bics	r3, r2
  285484:	1c1a      	adds	r2, r3, #0
  285486:	2380      	movs	r3, #128
  285488:	58cb      	ldr	r3, [r1, r3]
  28548a:	2180      	movs	r1, #128
  28548c:	0049      	lsls	r1, r1, #1
  28548e:	4798      	blx	r3
  285490:	7c33      	ldrb	r3, [r6, #16]
  285492:	68b2      	ldr	r2, [r6, #8]
  285494:	469c      	mov	ip, r3
  285496:	e7ca      	b.n	28542e <_ZN11Application7onEventERKN6glitch6SEventE+0xd2>
  285498:	000179b4 	.word	0x000179b4
  28549c:	003ee816 	.word	0x003ee816
  2854a0:	00000504 	.word	0x00000504
  2854a4:	000008c8 	.word	0x000008c8
  2854a8:	00000fb8 	.word	0x00000fb8
  2854ac:	00003534 	.word	0x00003534
  2854b0:	000179bc 	.word	0x000179bc
