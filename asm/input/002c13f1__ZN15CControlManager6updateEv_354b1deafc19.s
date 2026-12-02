/* _ZN15CControlManager6updateEv
 * CControlManager::update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58511
 * Address: 0x002c13f1  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58511
 * Status: analysis listing
 */

002c13f0 <_ZN15CControlManager6updateEv>:
  2c13f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c13f2:	4647      	mov	r7, r8
  2c13f4:	b480      	push	{r7}
  2c13f6:	4c54      	ldr	r4, [pc, #336]	(2c1548 <_ZN15CControlManager6updateEv+0x158>)
  2c13f8:	b084      	sub	sp, #16
  2c13fa:	1c05      	adds	r5, r0, #0
  2c13fc:	447c      	add	r4, pc
  2c13fe:	f047 fcc3 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c1402:	f045 fca9 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c1406:	2800      	cmp	r0, #0
  2c1408:	d102      	bne.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c140a:	69eb      	ldr	r3, [r5, #28]
  2c140c:	2b06      	cmp	r3, #6
  2c140e:	d903      	bls.n	2c1418 <_ZN15CControlManager6updateEv+0x28>
  2c1410:	b004      	add	sp, #16
  2c1412:	bc04      	pop	{r2}
  2c1414:	4690      	mov	r8, r2
  2c1416:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c1418:	4a4c      	ldr	r2, [pc, #304]	(2c154c <_ZN15CControlManager6updateEv+0x15c>)
  2c141a:	009b      	lsls	r3, r3, #2
  2c141c:	18a2      	adds	r2, r4, r2
  2c141e:	58d3      	ldr	r3, [r2, r3]
  2c1420:	189a      	adds	r2, r3, r2
  2c1422:	4697      	mov	pc, r2
  2c1424:	6828      	ldr	r0, [r5, #0]
  2c1426:	2800      	cmp	r0, #0
  2c1428:	d004      	beq.n	2c1434 <_ZN15CControlManager6updateEv+0x44>
  2c142a:	6803      	ldr	r3, [r0, #0]
  2c142c:	699b      	ldr	r3, [r3, #24]
  2c142e:	4798      	blx	r3
  2c1430:	2800      	cmp	r0, #0
  2c1432:	d0ed      	beq.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c1434:	2306      	movs	r3, #6
  2c1436:	61eb      	str	r3, [r5, #28]
  2c1438:	e7ea      	b.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c143a:	6828      	ldr	r0, [r5, #0]
  2c143c:	2301      	movs	r3, #1
  2c143e:	766b      	strb	r3, [r5, #25]
  2c1440:	2800      	cmp	r0, #0
  2c1442:	d006      	beq.n	2c1452 <_ZN15CControlManager6updateEv+0x62>
  2c1444:	6803      	ldr	r3, [r0, #0]
  2c1446:	6a1b      	ldr	r3, [r3, #32]
  2c1448:	4798      	blx	r3
  2c144a:	6828      	ldr	r0, [r5, #0]
  2c144c:	6803      	ldr	r3, [r0, #0]
  2c144e:	691b      	ldr	r3, [r3, #16]
  2c1450:	4798      	blx	r3
  2c1452:	2305      	movs	r3, #5
  2c1454:	61eb      	str	r3, [r5, #28]
  2c1456:	e7db      	b.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c1458:	6a6b      	ldr	r3, [r5, #36]
  2c145a:	622b      	str	r3, [r5, #32]
  2c145c:	2300      	movs	r3, #0
  2c145e:	61eb      	str	r3, [r5, #28]
  2c1460:	e7d6      	b.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c1462:	4b3b      	ldr	r3, [pc, #236]	(2c1550 <_ZN15CControlManager6updateEv+0x160>)
  2c1464:	58e3      	ldr	r3, [r4, r3]
  2c1466:	2400      	movs	r4, #0
  2c1468:	601c      	str	r4, [r3, #0]
  2c146a:	6828      	ldr	r0, [r5, #0]
  2c146c:	6803      	ldr	r3, [r0, #0]
  2c146e:	69db      	ldr	r3, [r3, #28]
  2c1470:	4798      	blx	r3
  2c1472:	2303      	movs	r3, #3
  2c1474:	766c      	strb	r4, [r5, #25]
  2c1476:	61eb      	str	r3, [r5, #28]
  2c1478:	e7ca      	b.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c147a:	4f35      	ldr	r7, [pc, #212]	(2c1550 <_ZN15CControlManager6updateEv+0x160>)
  2c147c:	59e6      	ldr	r6, [r4, r7]
  2c147e:	6833      	ldr	r3, [r6, #0]
  2c1480:	2b00      	cmp	r3, #0
  2c1482:	d048      	beq.n	2c1516 <_ZN15CControlManager6updateEv+0x126>
  2c1484:	4668      	mov	r0, sp
  2c1486:	2100      	movs	r1, #0
  2c1488:	f7bd ebb0 	blx	27ebec <_stack+0x1febec>
  2c148c:	9b00      	ldr	r3, [sp, #0]
  2c148e:	6828      	ldr	r0, [r5, #0]
  2c1490:	9e01      	ldr	r6, [sp, #4]
  2c1492:	4698      	mov	r8, r3
  2c1494:	6803      	ldr	r3, [r0, #0]
  2c1496:	695b      	ldr	r3, [r3, #20]
  2c1498:	4798      	blx	r3
  2c149a:	2800      	cmp	r0, #0
  2c149c:	d10f      	bne.n	2c14be <_ZN15CControlManager6updateEv+0xce>
  2c149e:	482d      	ldr	r0, [pc, #180]	(2c1554 <_ZN15CControlManager6updateEv+0x164>)
  2c14a0:	21fa      	movs	r1, #250
  2c14a2:	0089      	lsls	r1, r1, #2
  2c14a4:	1c02      	adds	r2, r0, #0
  2c14a6:	4640      	mov	r0, r8
  2c14a8:	4350      	muls	r0, r2
  2c14aa:	1980      	adds	r0, r0, r6
  2c14ac:	f7bd e9a6 	blx	27e7fc <_stack+0x1fe7fc>
  2c14b0:	59e3      	ldr	r3, [r4, r7]
  2c14b2:	22fa      	movs	r2, #250
  2c14b4:	0152      	lsls	r2, r2, #5
  2c14b6:	681b      	ldr	r3, [r3, #0]
  2c14b8:	189b      	adds	r3, r3, r2
  2c14ba:	4298      	cmp	r0, r3
  2c14bc:	dda8      	ble.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c14be:	2302      	movs	r3, #2
  2c14c0:	61eb      	str	r3, [r5, #28]
  2c14c2:	e7a5      	b.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c14c4:	2301      	movs	r3, #1
  2c14c6:	766b      	strb	r3, [r5, #25]
  2c14c8:	6a2b      	ldr	r3, [r5, #32]
  2c14ca:	2b01      	cmp	r3, #1
  2c14cc:	d035      	beq.n	2c153a <_ZN15CControlManager6updateEv+0x14a>
  2c14ce:	2b01      	cmp	r3, #1
  2c14d0:	dd14      	ble.n	2c14fc <_ZN15CControlManager6updateEv+0x10c>
  2c14d2:	2b02      	cmp	r3, #2
  2c14d4:	d034      	beq.n	2c1540 <_ZN15CControlManager6updateEv+0x150>
  2c14d6:	2b03      	cmp	r3, #3
  2c14d8:	d101      	bne.n	2c14de <_ZN15CControlManager6updateEv+0xee>
  2c14da:	692b      	ldr	r3, [r5, #16]
  2c14dc:	602b      	str	r3, [r5, #0]
  2c14de:	7eeb      	ldrb	r3, [r5, #27]
  2c14e0:	2b00      	cmp	r3, #0
  2c14e2:	d010      	beq.n	2c1506 <_ZN15CControlManager6updateEv+0x116>
  2c14e4:	6828      	ldr	r0, [r5, #0]
  2c14e6:	491c      	ldr	r1, [pc, #112]	(2c1558 <_ZN15CControlManager6updateEv+0x168>)
  2c14e8:	6803      	ldr	r3, [r0, #0]
  2c14ea:	68db      	ldr	r3, [r3, #12]
  2c14ec:	4798      	blx	r3
  2c14ee:	2301      	movs	r3, #1
  2c14f0:	61eb      	str	r3, [r5, #28]
  2c14f2:	4b17      	ldr	r3, [pc, #92]	(2c1550 <_ZN15CControlManager6updateEv+0x160>)
  2c14f4:	2200      	movs	r2, #0
  2c14f6:	58e3      	ldr	r3, [r4, r3]
  2c14f8:	601a      	str	r2, [r3, #0]
  2c14fa:	e789      	b.n	2c1410 <_ZN15CControlManager6updateEv+0x20>
  2c14fc:	2b00      	cmp	r3, #0
  2c14fe:	d1ee      	bne.n	2c14de <_ZN15CControlManager6updateEv+0xee>
  2c1500:	686b      	ldr	r3, [r5, #4]
  2c1502:	602b      	str	r3, [r5, #0]
  2c1504:	e7eb      	b.n	2c14de <_ZN15CControlManager6updateEv+0xee>
  2c1506:	6828      	ldr	r0, [r5, #0]
  2c1508:	2301      	movs	r3, #1
  2c150a:	76ab      	strb	r3, [r5, #26]
  2c150c:	6803      	ldr	r3, [r0, #0]
  2c150e:	4913      	ldr	r1, [pc, #76]	(2c155c <_ZN15CControlManager6updateEv+0x16c>)
  2c1510:	68db      	ldr	r3, [r3, #12]
  2c1512:	4798      	blx	r3
  2c1514:	e7eb      	b.n	2c14ee <_ZN15CControlManager6updateEv+0xfe>
  2c1516:	aa02      	add	r2, sp, #8
  2c1518:	1c10      	adds	r0, r2, #0
  2c151a:	2100      	movs	r1, #0
  2c151c:	4690      	mov	r8, r2
  2c151e:	f7bd eb66 	blx	27ebec <_stack+0x1febec>
  2c1522:	4b0c      	ldr	r3, [pc, #48]	(2c1554 <_ZN15CControlManager6updateEv+0x164>)
  2c1524:	9802      	ldr	r0, [sp, #8]
  2c1526:	4642      	mov	r2, r8
  2c1528:	21fa      	movs	r1, #250
  2c152a:	4358      	muls	r0, r3
  2c152c:	6853      	ldr	r3, [r2, #4]
  2c152e:	0089      	lsls	r1, r1, #2
  2c1530:	18c0      	adds	r0, r0, r3
  2c1532:	f7bd e964 	blx	27e7fc <_stack+0x1fe7fc>
  2c1536:	6030      	str	r0, [r6, #0]
  2c1538:	e7a4      	b.n	2c1484 <_ZN15CControlManager6updateEv+0x94>
  2c153a:	68ab      	ldr	r3, [r5, #8]
  2c153c:	602b      	str	r3, [r5, #0]
  2c153e:	e7ce      	b.n	2c14de <_ZN15CControlManager6updateEv+0xee>
  2c1540:	68eb      	ldr	r3, [r5, #12]
  2c1542:	602b      	str	r3, [r5, #0]
  2c1544:	e7cb      	b.n	2c14de <_ZN15CControlManager6updateEv+0xee>
  2c1546:	46c0      	nop			(mov r8, r8)
  2c1548:	003b2788 	.word	0x003b2788
  2c154c:	fff46244 	.word	0xfff46244
  2c1550:	00003600 	.word	0x00003600
  2c1554:	000f4240 	.word	0x000f4240
  2c1558:	3e99999a 	.word	0x3e99999a
  2c155c:	bf800000 	.word	0xbf800000
