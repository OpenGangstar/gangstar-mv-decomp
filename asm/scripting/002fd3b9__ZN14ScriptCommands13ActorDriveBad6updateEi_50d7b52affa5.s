/* _ZN14ScriptCommands13ActorDriveBad6updateEi
 * ScriptCommands::ActorDriveBad::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60765
 * Address: 0x002fd3b9  Size: 0x374
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60765
 * Status: analysis listing
 */

002fd3b8 <_ZN14ScriptCommands13ActorDriveBad6updateEi>:
  2fd3b8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2fd3ba:	4657      	mov	r7, sl
  2fd3bc:	4646      	mov	r6, r8
  2fd3be:	b4c0      	push	{r6, r7}
  2fd3c0:	4dd2      	ldr	r5, [pc, #840]	(2fd70c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x354>)
  2fd3c2:	4ed3      	ldr	r6, [pc, #844]	(2fd710 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x358>)
  2fd3c4:	1c04      	adds	r4, r0, #0
  2fd3c6:	447d      	add	r5, pc
  2fd3c8:	59ab      	ldr	r3, [r5, r6]
  2fd3ca:	4688      	mov	r8, r1
  2fd3cc:	6818      	ldr	r0, [r3, #0]
  2fd3ce:	6803      	ldr	r3, [r0, #0]
  2fd3d0:	6c5b      	ldr	r3, [r3, #68]
  2fd3d2:	4798      	blx	r3
  2fd3d4:	2800      	cmp	r0, #0
  2fd3d6:	d021      	beq.n	2fd41c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x64>
  2fd3d8:	6922      	ldr	r2, [r4, #16]
  2fd3da:	1c03      	adds	r3, r0, #0
  2fd3dc:	4290      	cmp	r0, r2
  2fd3de:	d01e      	beq.n	2fd41e <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x66>
  2fd3e0:	4bcc      	ldr	r3, [pc, #816]	(2fd714 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x35c>)
  2fd3e2:	6120      	str	r0, [r4, #16]
  2fd3e4:	6163      	str	r3, [r4, #20]
  2fd3e6:	6802      	ldr	r2, [r0, #0]
  2fd3e8:	2384      	movs	r3, #132
  2fd3ea:	58d3      	ldr	r3, [r2, r3]
  2fd3ec:	4798      	blx	r3
  2fd3ee:	2300      	movs	r3, #0
  2fd3f0:	61e3      	str	r3, [r4, #28]
  2fd3f2:	6223      	str	r3, [r4, #32]
  2fd3f4:	61a0      	str	r0, [r4, #24]
  2fd3f6:	f78b f911 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd3fa:	6843      	ldr	r3, [r0, #4]
  2fd3fc:	2101      	movs	r1, #1
  2fd3fe:	62e3      	str	r3, [r4, #44]
  2fd400:	4bc5      	ldr	r3, [pc, #788]	(2fd718 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x360>)
  2fd402:	58eb      	ldr	r3, [r5, r3]
  2fd404:	6818      	ldr	r0, [r3, #0]
  2fd406:	f7b8 fc9b 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2fd40a:	f00b fcbd 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd40e:	1c07      	adds	r7, r0, #0
  2fd410:	f7d0 fca2 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd414:	6840      	ldr	r0, [r0, #4]
  2fd416:	f7e7 fc45 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  2fd41a:	6078      	str	r0, [r7, #4]
  2fd41c:	6923      	ldr	r3, [r4, #16]
  2fd41e:	2b00      	cmp	r3, #0
  2fd420:	d029      	beq.n	2fd476 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xbe>
  2fd422:	59ae      	ldr	r6, [r5, r6]
  2fd424:	4bbc      	ldr	r3, [pc, #752]	(2fd718 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x360>)
  2fd426:	6830      	ldr	r0, [r6, #0]
  2fd428:	58eb      	ldr	r3, [r5, r3]
  2fd42a:	681f      	ldr	r7, [r3, #0]
  2fd42c:	6803      	ldr	r3, [r0, #0]
  2fd42e:	6c5b      	ldr	r3, [r3, #68]
  2fd430:	4798      	blx	r3
  2fd432:	6923      	ldr	r3, [r4, #16]
  2fd434:	1c05      	adds	r5, r0, #0
  2fd436:	4298      	cmp	r0, r3
  2fd438:	d017      	beq.n	2fd46a <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xb2>
  2fd43a:	f7d0 fc8d 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd43e:	6840      	ldr	r0, [r0, #4]
  2fd440:	f7e7 fc30 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  2fd444:	1c05      	adds	r5, r0, #0
  2fd446:	f00b fc9f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd44a:	6921      	ldr	r1, [r4, #16]
  2fd44c:	f009 ff4a 	bl	3072e4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle>
  2fd450:	4285      	cmp	r5, r0
  2fd452:	d010      	beq.n	2fd476 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xbe>
  2fd454:	f00b fc98 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd458:	6921      	ldr	r1, [r4, #16]
  2fd45a:	f00b fd25 	bl	308ea8 <_ZN13ScriptManager15returnToVehicleER7Vehicle>
  2fd45e:	1c38      	adds	r0, r7, #0
  2fd460:	2100      	movs	r1, #0
  2fd462:	f7b8 fc6d 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2fd466:	2000      	movs	r0, #0
  2fd468:	e006      	b.n	2fd478 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xc0>
  2fd46a:	6830      	ldr	r0, [r6, #0]
  2fd46c:	6803      	ldr	r3, [r0, #0]
  2fd46e:	6c5b      	ldr	r3, [r3, #68]
  2fd470:	4798      	blx	r3
  2fd472:	4285      	cmp	r5, r0
  2fd474:	d004      	beq.n	2fd480 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xc8>
  2fd476:	2000      	movs	r0, #0
  2fd478:	bc0c      	pop	{r2, r3}
  2fd47a:	4690      	mov	r8, r2
  2fd47c:	469a      	mov	sl, r3
  2fd47e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2fd480:	f7d0 fc6a 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd484:	6840      	ldr	r0, [r0, #4]
  2fd486:	f7e7 fc0d 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  2fd48a:	f00b fc7d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd48e:	f7d0 fc63 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd492:	6840      	ldr	r0, [r0, #4]
  2fd494:	f7e7 fc06 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  2fd498:	1c05      	adds	r5, r0, #0
  2fd49a:	f00b fc75 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd49e:	6843      	ldr	r3, [r0, #4]
  2fd4a0:	429d      	cmp	r5, r3
  2fd4a2:	d00e      	beq.n	2fd4c2 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x10a>
  2fd4a4:	f00b fc70 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd4a8:	6921      	ldr	r1, [r4, #16]
  2fd4aa:	f00b fce5 	bl	308e78 <_ZN13ScriptManager17returnedToVehicleER7Vehicle>
  2fd4ae:	1c38      	adds	r0, r7, #0
  2fd4b0:	2101      	movs	r1, #1
  2fd4b2:	f7b8 fc45 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2fd4b6:	6920      	ldr	r0, [r4, #16]
  2fd4b8:	2384      	movs	r3, #132
  2fd4ba:	6802      	ldr	r2, [r0, #0]
  2fd4bc:	58d3      	ldr	r3, [r2, r3]
  2fd4be:	4798      	blx	r3
  2fd4c0:	61a0      	str	r0, [r4, #24]
  2fd4c2:	6920      	ldr	r0, [r4, #16]
  2fd4c4:	2384      	movs	r3, #132
  2fd4c6:	6802      	ldr	r2, [r0, #0]
  2fd4c8:	58d3      	ldr	r3, [r2, r3]
  2fd4ca:	4798      	blx	r3
  2fd4cc:	69a3      	ldr	r3, [r4, #24]
  2fd4ce:	1c05      	adds	r5, r0, #0
  2fd4d0:	4298      	cmp	r0, r3
  2fd4d2:	d012      	beq.n	2fd4fa <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x142>
  2fd4d4:	4298      	cmp	r0, r3
  2fd4d6:	da0f      	bge.n	2fd4f8 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x140>
  2fd4d8:	1a1b      	subs	r3, r3, r0
  2fd4da:	0098      	lsls	r0, r3, #2
  2fd4dc:	18c0      	adds	r0, r0, r3
  2fd4de:	f781 ec58 	blx	27ed90 <_stack+0x1fed90>
  2fd4e2:	2100      	movs	r1, #0
  2fd4e4:	1c06      	adds	r6, r0, #0
  2fd4e6:	f781 e9a8 	blx	27e838 <_stack+0x1fe838>
  2fd4ea:	2800      	cmp	r0, #0
  2fd4ec:	d004      	beq.n	2fd4f8 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x140>
  2fd4ee:	6960      	ldr	r0, [r4, #20]
  2fd4f0:	1c31      	adds	r1, r6, #0
  2fd4f2:	f781 e9d8 	blx	27e8a4 <_stack+0x1fe8a4>
  2fd4f6:	6160      	str	r0, [r4, #20]
  2fd4f8:	61a5      	str	r5, [r4, #24]
  2fd4fa:	6923      	ldr	r3, [r4, #16]
  2fd4fc:	4a87      	ldr	r2, [pc, #540]	(2fd71c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x364>)
  2fd4fe:	2502      	movs	r5, #2
  2fd500:	1c18      	adds	r0, r3, #0
  2fd502:	5c99      	ldrb	r1, [r3, r2]
  2fd504:	4229      	tst	r1, r5
  2fd506:	d007      	beq.n	2fd518 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x160>
  2fd508:	43a9      	bics	r1, r5
  2fd50a:	5499      	strb	r1, [r3, r2]
  2fd50c:	6960      	ldr	r0, [r4, #20]
  2fd50e:	4984      	ldr	r1, [pc, #528]	(2fd720 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x368>)
  2fd510:	f781 e9c8 	blx	27e8a4 <_stack+0x1fe8a4>
  2fd514:	6160      	str	r0, [r4, #20]
  2fd516:	6920      	ldr	r0, [r4, #16]
  2fd518:	6802      	ldr	r2, [r0, #0]
  2fd51a:	238c      	movs	r3, #140
  2fd51c:	58d3      	ldr	r3, [r2, r3]
  2fd51e:	4798      	blx	r3
  2fd520:	4980      	ldr	r1, [pc, #512]	(2fd724 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x36c>)
  2fd522:	f781 e98a 	blx	27e838 <_stack+0x1fe838>
  2fd526:	2800      	cmp	r0, #0
  2fd528:	d100      	bne.n	2fd52c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x174>
  2fd52a:	e0e4      	b.n	2fd6f6 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x33e>
  2fd52c:	4642      	mov	r2, r8
  2fd52e:	0093      	lsls	r3, r2, #2
  2fd530:	4443      	add	r3, r8
  2fd532:	0098      	lsls	r0, r3, #2
  2fd534:	1818      	adds	r0, r3, r0
  2fd536:	f781 ec2c 	blx	27ed90 <_stack+0x1fed90>
  2fd53a:	4976      	ldr	r1, [pc, #472]	(2fd714 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x35c>)
  2fd53c:	f781 edba 	blx	27f0b4 <_stack+0x1ff0b4>
  2fd540:	2100      	movs	r1, #0
  2fd542:	1c05      	adds	r5, r0, #0
  2fd544:	f781 e978 	blx	27e838 <_stack+0x1fe838>
  2fd548:	2800      	cmp	r0, #0
  2fd54a:	d009      	beq.n	2fd560 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1a8>
  2fd54c:	69e0      	ldr	r0, [r4, #28]
  2fd54e:	1c29      	adds	r1, r5, #0
  2fd550:	f781 ed44 	blx	27efdc <_stack+0x1fefdc>
  2fd554:	1c29      	adds	r1, r5, #0
  2fd556:	61e0      	str	r0, [r4, #28]
  2fd558:	6960      	ldr	r0, [r4, #20]
  2fd55a:	f781 e9a4 	blx	27e8a4 <_stack+0x1fe8a4>
  2fd55e:	6160      	str	r0, [r4, #20]
  2fd560:	6920      	ldr	r0, [r4, #16]
  2fd562:	f049 f80b 	bl	34657c <_ZNK7Vehicle13hasAWheelDownEv>
  2fd566:	2800      	cmp	r0, #0
  2fd568:	d000      	beq.n	2fd56c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1b4>
  2fd56a:	e0b8      	b.n	2fd6de <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x326>
  2fd56c:	2032      	movs	r0, #50
  2fd56e:	1c03      	adds	r3, r0, #0
  2fd570:	4640      	mov	r0, r8
  2fd572:	4358      	muls	r0, r3
  2fd574:	f781 ec0c 	blx	27ed90 <_stack+0x1fed90>
  2fd578:	4966      	ldr	r1, [pc, #408]	(2fd714 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x35c>)
  2fd57a:	f781 ed9c 	blx	27f0b4 <_stack+0x1ff0b4>
  2fd57e:	2100      	movs	r1, #0
  2fd580:	1c05      	adds	r5, r0, #0
  2fd582:	f781 e95a 	blx	27e838 <_stack+0x1fe838>
  2fd586:	2201      	movs	r2, #1
  2fd588:	4692      	mov	sl, r2
  2fd58a:	2800      	cmp	r0, #0
  2fd58c:	d009      	beq.n	2fd5a2 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1ea>
  2fd58e:	6a20      	ldr	r0, [r4, #32]
  2fd590:	1c29      	adds	r1, r5, #0
  2fd592:	f781 ed24 	blx	27efdc <_stack+0x1fefdc>
  2fd596:	1c29      	adds	r1, r5, #0
  2fd598:	6220      	str	r0, [r4, #32]
  2fd59a:	6960      	ldr	r0, [r4, #20]
  2fd59c:	f781 e982 	blx	27e8a4 <_stack+0x1fe8a4>
  2fd5a0:	6160      	str	r0, [r4, #20]
  2fd5a2:	6922      	ldr	r2, [r4, #16]
  2fd5a4:	2399      	movs	r3, #153
  2fd5a6:	009b      	lsls	r3, r3, #2
  2fd5a8:	2500      	movs	r5, #0
  2fd5aa:	58d0      	ldr	r0, [r2, r3]
  2fd5ac:	1c29      	adds	r1, r5, #0
  2fd5ae:	f781 e944 	blx	27e838 <_stack+0x1fe838>
  2fd5b2:	2800      	cmp	r0, #0
  2fd5b4:	d100      	bne.n	2fd5b8 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x200>
  2fd5b6:	e08a      	b.n	2fd6ce <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x316>
  2fd5b8:	2032      	movs	r0, #50
  2fd5ba:	1c03      	adds	r3, r0, #0
  2fd5bc:	4640      	mov	r0, r8
  2fd5be:	4358      	muls	r0, r3
  2fd5c0:	f781 ebe6 	blx	27ed90 <_stack+0x1fed90>
  2fd5c4:	4953      	ldr	r1, [pc, #332]	(2fd714 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x35c>)
  2fd5c6:	f781 ed76 	blx	27f0b4 <_stack+0x1ff0b4>
  2fd5ca:	1c29      	adds	r1, r5, #0
  2fd5cc:	1c06      	adds	r6, r0, #0
  2fd5ce:	f781 e934 	blx	27e838 <_stack+0x1fe838>
  2fd5d2:	2800      	cmp	r0, #0
  2fd5d4:	d009      	beq.n	2fd5ea <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x232>
  2fd5d6:	6a60      	ldr	r0, [r4, #36]
  2fd5d8:	1c31      	adds	r1, r6, #0
  2fd5da:	f781 ed00 	blx	27efdc <_stack+0x1fefdc>
  2fd5de:	1c31      	adds	r1, r6, #0
  2fd5e0:	6260      	str	r0, [r4, #36]
  2fd5e2:	6960      	ldr	r0, [r4, #20]
  2fd5e4:	f781 e95e 	blx	27e8a4 <_stack+0x1fe8a4>
  2fd5e8:	6160      	str	r0, [r4, #20]
  2fd5ea:	f78b f817 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd5ee:	6845      	ldr	r5, [r0, #4]
  2fd5f0:	2d00      	cmp	r5, #0
  2fd5f2:	d063      	beq.n	2fd6bc <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x304>
  2fd5f4:	4642      	mov	r2, r8
  2fd5f6:	0090      	lsls	r0, r2, #2
  2fd5f8:	4440      	add	r0, r8
  2fd5fa:	0040      	lsls	r0, r0, #1
  2fd5fc:	f781 ebc8 	blx	27ed90 <_stack+0x1fed90>
  2fd600:	4944      	ldr	r1, [pc, #272]	(2fd714 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x35c>)
  2fd602:	4680      	mov	r8, r0
  2fd604:	f781 ed56 	blx	27f0b4 <_stack+0x1ff0b4>
  2fd608:	2100      	movs	r1, #0
  2fd60a:	1c06      	adds	r6, r0, #0
  2fd60c:	f781 e914 	blx	27e838 <_stack+0x1fe838>
  2fd610:	2800      	cmp	r0, #0
  2fd612:	d00d      	beq.n	2fd630 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x278>
  2fd614:	6aa0      	ldr	r0, [r4, #40]
  2fd616:	1c31      	adds	r1, r6, #0
  2fd618:	f781 ece0 	blx	27efdc <_stack+0x1fefdc>
  2fd61c:	4942      	ldr	r1, [pc, #264]	(2fd728 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x370>)
  2fd61e:	62a0      	str	r0, [r4, #40]
  2fd620:	4640      	mov	r0, r8
  2fd622:	f781 ed48 	blx	27f0b4 <_stack+0x1ff0b4>
  2fd626:	1c01      	adds	r1, r0, #0
  2fd628:	6960      	ldr	r0, [r4, #20]
  2fd62a:	f781 ecd8 	blx	27efdc <_stack+0x1fefdc>
  2fd62e:	6160      	str	r0, [r4, #20]
  2fd630:	6ae3      	ldr	r3, [r4, #44]
  2fd632:	42ab      	cmp	r3, r5
  2fd634:	d012      	beq.n	2fd65c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2a4>
  2fd636:	42ab      	cmp	r3, r5
  2fd638:	da0f      	bge.n	2fd65a <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2a2>
  2fd63a:	1aeb      	subs	r3, r5, r3
  2fd63c:	2064      	movs	r0, #100
  2fd63e:	4358      	muls	r0, r3
  2fd640:	f781 eba6 	blx	27ed90 <_stack+0x1fed90>
  2fd644:	2100      	movs	r1, #0
  2fd646:	1c06      	adds	r6, r0, #0
  2fd648:	f781 e8f6 	blx	27e838 <_stack+0x1fe838>
  2fd64c:	2800      	cmp	r0, #0
  2fd64e:	d004      	beq.n	2fd65a <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2a2>
  2fd650:	6960      	ldr	r0, [r4, #20]
  2fd652:	1c31      	adds	r1, r6, #0
  2fd654:	f781 e926 	blx	27e8a4 <_stack+0x1fe8a4>
  2fd658:	6160      	str	r0, [r4, #20]
  2fd65a:	62e5      	str	r5, [r4, #44]
  2fd65c:	6965      	ldr	r5, [r4, #20]
  2fd65e:	2600      	movs	r6, #0
  2fd660:	1c31      	adds	r1, r6, #0
  2fd662:	1c28      	adds	r0, r5, #0
  2fd664:	f781 eabc 	blx	27ebe0 <_stack+0x1febe0>
  2fd668:	2800      	cmp	r0, #0
  2fd66a:	d001      	beq.n	2fd670 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2b8>
  2fd66c:	6166      	str	r6, [r4, #20]
  2fd66e:	1c35      	adds	r5, r6, #0
  2fd670:	23b0      	movs	r3, #176
  2fd672:	4928      	ldr	r1, [pc, #160]	(2fd714 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x35c>)
  2fd674:	1c28      	adds	r0, r5, #0
  2fd676:	58fe      	ldr	r6, [r7, r3]
  2fd678:	f781 ed1c 	blx	27f0b4 <_stack+0x1ff0b4>
  2fd67c:	1c01      	adds	r1, r0, #0
  2fd67e:	1c30      	adds	r0, r6, #0
  2fd680:	f7bc fc28 	bl	2b9ed4 <_ZN5Gauge13setPercentageEf>
  2fd684:	4653      	mov	r3, sl
  2fd686:	2b00      	cmp	r3, #0
  2fd688:	d110      	bne.n	2fd6ac <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2f4>
  2fd68a:	6960      	ldr	r0, [r4, #20]
  2fd68c:	2100      	movs	r1, #0
  2fd68e:	f781 eb9e 	blx	27edcc <_stack+0x1fedcc>
  2fd692:	2800      	cmp	r0, #0
  2fd694:	d00a      	beq.n	2fd6ac <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2f4>
  2fd696:	1c38      	adds	r0, r7, #0
  2fd698:	2100      	movs	r1, #0
  2fd69a:	f7b8 fb51 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2fd69e:	f00b fb73 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd6a2:	2301      	movs	r3, #1
  2fd6a4:	425b      	negs	r3, r3
  2fd6a6:	6043      	str	r3, [r0, #4]
  2fd6a8:	2001      	movs	r0, #1
  2fd6aa:	e6e5      	b.n	2fd478 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xc0>
  2fd6ac:	f00b fb6c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd6b0:	f009 fb4c 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2fd6b4:	2800      	cmp	r0, #0
  2fd6b6:	d100      	bne.n	2fd6ba <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x302>
  2fd6b8:	e6dd      	b.n	2fd476 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xbe>
  2fd6ba:	e7ec      	b.n	2fd696 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2de>
  2fd6bc:	2600      	movs	r6, #0
  2fd6be:	6aa0      	ldr	r0, [r4, #40]
  2fd6c0:	1c31      	adds	r1, r6, #0
  2fd6c2:	f781 e8ba 	blx	27e838 <_stack+0x1fe838>
  2fd6c6:	2800      	cmp	r0, #0
  2fd6c8:	d0b2      	beq.n	2fd630 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x278>
  2fd6ca:	62a6      	str	r6, [r4, #40]
  2fd6cc:	e7b0      	b.n	2fd630 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x278>
  2fd6ce:	6a60      	ldr	r0, [r4, #36]
  2fd6d0:	1c29      	adds	r1, r5, #0
  2fd6d2:	f781 e8b2 	blx	27e838 <_stack+0x1fe838>
  2fd6d6:	2800      	cmp	r0, #0
  2fd6d8:	d087      	beq.n	2fd5ea <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x232>
  2fd6da:	6265      	str	r5, [r4, #36]
  2fd6dc:	e785      	b.n	2fd5ea <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x232>
  2fd6de:	2500      	movs	r5, #0
  2fd6e0:	1c29      	adds	r1, r5, #0
  2fd6e2:	6a20      	ldr	r0, [r4, #32]
  2fd6e4:	f781 e8a8 	blx	27e838 <_stack+0x1fe838>
  2fd6e8:	2500      	movs	r5, #0
  2fd6ea:	46aa      	mov	sl, r5
  2fd6ec:	2800      	cmp	r0, #0
  2fd6ee:	d100      	bne.n	2fd6f2 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x33a>
  2fd6f0:	e757      	b.n	2fd5a2 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1ea>
  2fd6f2:	6225      	str	r5, [r4, #32]
  2fd6f4:	e755      	b.n	2fd5a2 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1ea>
  2fd6f6:	2500      	movs	r5, #0
  2fd6f8:	69e0      	ldr	r0, [r4, #28]
  2fd6fa:	1c29      	adds	r1, r5, #0
  2fd6fc:	f781 e89c 	blx	27e838 <_stack+0x1fe838>
  2fd700:	2800      	cmp	r0, #0
  2fd702:	d100      	bne.n	2fd706 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x34e>
  2fd704:	e72c      	b.n	2fd560 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1a8>
  2fd706:	61e5      	str	r5, [r4, #28]
  2fd708:	e72a      	b.n	2fd560 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1a8>
  2fd70a:	46c0      	nop			(mov r8, r8)
  2fd70c:	003767be 	.word	0x003767be
  2fd710:	00002844 	.word	0x00002844
  2fd714:	447a0000 	.word	0x447a0000
  2fd718:	000034a4 	.word	0x000034a4
  2fd71c:	00000225 	.word	0x00000225
  2fd720:	41a00000 	.word	0x41a00000
  2fd724:	42960000 	.word	0x42960000
  2fd728:	c47a0000 	.word	0xc47a0000
