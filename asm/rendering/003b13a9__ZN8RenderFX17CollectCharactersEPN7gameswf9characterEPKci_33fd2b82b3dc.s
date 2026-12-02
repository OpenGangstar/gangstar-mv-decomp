/* _ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci
 * RenderFX::CollectCharacters(gameswf::character*, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55718
 * Address: 0x003b13a9  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55718
 * Status: analysis listing
 */

003b13a8 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci>:
  3b13a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b13aa:	4657      	mov	r7, sl
  3b13ac:	464e      	mov	r6, r9
  3b13ae:	4645      	mov	r5, r8
  3b13b0:	b4e0      	push	{r5, r6, r7}
  3b13b2:	1c0d      	adds	r5, r1, #0
  3b13b4:	1c19      	adds	r1, r3, #0
  3b13b6:	4682      	mov	sl, r0
  3b13b8:	4691      	mov	r9, r2
  3b13ba:	4698      	mov	r8, r3
  3b13bc:	2401      	movs	r4, #1
  3b13be:	07c9      	lsls	r1, r1, #31
  3b13c0:	d501      	bpl.n	3b13c6 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x1e>
  3b13c2:	23ab      	movs	r3, #171
  3b13c4:	5cec      	ldrb	r4, [r5, r3]
  3b13c6:	682b      	ldr	r3, [r5, #0]
  3b13c8:	1c28      	adds	r0, r5, #0
  3b13ca:	2102      	movs	r1, #2
  3b13cc:	689b      	ldr	r3, [r3, #8]
  3b13ce:	4798      	blx	r3
  3b13d0:	2800      	cmp	r0, #0
  3b13d2:	d002      	beq.n	3b13da <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x32>
  3b13d4:	4642      	mov	r2, r8
  3b13d6:	0792      	lsls	r2, r2, #30
  3b13d8:	d43c      	bmi.n	3b1454 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xac>
  3b13da:	2c00      	cmp	r4, #0
  3b13dc:	d035      	beq.n	3b144a <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xa2>
  3b13de:	464b      	mov	r3, r9
  3b13e0:	2b00      	cmp	r3, #0
  3b13e2:	d00a      	beq.n	3b13fa <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x52>
  3b13e4:	2344      	movs	r3, #68
  3b13e6:	56eb      	ldrsb	r3, [r5, r3]
  3b13e8:	1c28      	adds	r0, r5, #0
  3b13ea:	3045      	adds	r0, #69
  3b13ec:	3301      	adds	r3, #1
  3b13ee:	d036      	beq.n	3b145e <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xb6>
  3b13f0:	4649      	mov	r1, r9
  3b13f2:	f6cd ee0c 	blx	27f00c <_stack+0x1ff00c>
  3b13f6:	2800      	cmp	r0, #0
  3b13f8:	d00d      	beq.n	3b1416 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x6e>
  3b13fa:	4641      	mov	r1, r8
  3b13fc:	0749      	lsls	r1, r1, #29
  3b13fe:	d435      	bmi.n	3b146c <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xc4>
  3b1400:	4652      	mov	r2, sl
  3b1402:	6893      	ldr	r3, [r2, #8]
  3b1404:	68d2      	ldr	r2, [r2, #12]
  3b1406:	1c5c      	adds	r4, r3, #1
  3b1408:	4294      	cmp	r4, r2
  3b140a:	dc37      	bgt.n	3b147c <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xd4>
  3b140c:	4651      	mov	r1, sl
  3b140e:	684a      	ldr	r2, [r1, #4]
  3b1410:	009b      	lsls	r3, r3, #2
  3b1412:	509d      	str	r5, [r3, r2]
  3b1414:	608c      	str	r4, [r1, #8]
  3b1416:	682b      	ldr	r3, [r5, #0]
  3b1418:	1c28      	adds	r0, r5, #0
  3b141a:	2102      	movs	r1, #2
  3b141c:	689b      	ldr	r3, [r3, #8]
  3b141e:	4798      	blx	r3
  3b1420:	2800      	cmp	r0, #0
  3b1422:	d012      	beq.n	3b144a <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xa2>
  3b1424:	23bc      	movs	r3, #188
  3b1426:	58eb      	ldr	r3, [r5, r3]
  3b1428:	2b00      	cmp	r3, #0
  3b142a:	dd0e      	ble.n	3b144a <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xa2>
  3b142c:	2400      	movs	r4, #0
  3b142e:	26b8      	movs	r6, #184
  3b1430:	27bc      	movs	r7, #188
  3b1432:	59ab      	ldr	r3, [r5, r6]
  3b1434:	00a2      	lsls	r2, r4, #2
  3b1436:	4650      	mov	r0, sl
  3b1438:	58d1      	ldr	r1, [r2, r3]
  3b143a:	4643      	mov	r3, r8
  3b143c:	464a      	mov	r2, r9
  3b143e:	f7ff ffb3 	bl	3b13a8 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci>
  3b1442:	59eb      	ldr	r3, [r5, r7]
  3b1444:	3401      	adds	r4, #1
  3b1446:	429c      	cmp	r4, r3
  3b1448:	dbf3      	blt.n	3b1432 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x8a>
  3b144a:	bc1c      	pop	{r2, r3, r4}
  3b144c:	4690      	mov	r8, r2
  3b144e:	4699      	mov	r9, r3
  3b1450:	46a2      	mov	sl, r4
  3b1452:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b1454:	23fa      	movs	r3, #250
  3b1456:	5ceb      	ldrb	r3, [r5, r3]
  3b1458:	2b00      	cmp	r3, #0
  3b145a:	d0f6      	beq.n	3b144a <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xa2>
  3b145c:	e7bd      	b.n	3b13da <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x32>
  3b145e:	6d28      	ldr	r0, [r5, #80]
  3b1460:	4649      	mov	r1, r9
  3b1462:	f6cd edd4 	blx	27f00c <_stack+0x1ff00c>
  3b1466:	2800      	cmp	r0, #0
  3b1468:	d1c7      	bne.n	3b13fa <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x52>
  3b146a:	e7d4      	b.n	3b1416 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x6e>
  3b146c:	2344      	movs	r3, #68
  3b146e:	56eb      	ldrsb	r3, [r5, r3]
  3b1470:	1e5a      	subs	r2, r3, #1
  3b1472:	3301      	adds	r3, #1
  3b1474:	d00b      	beq.n	3b148e <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xe6>
  3b1476:	2a00      	cmp	r2, #0
  3b1478:	d0cd      	beq.n	3b1416 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x6e>
  3b147a:	e7c1      	b.n	3b1400 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x58>
  3b147c:	4650      	mov	r0, sl
  3b147e:	1061      	asrs	r1, r4, #1
  3b1480:	1909      	adds	r1, r1, r4
  3b1482:	3004      	adds	r0, #4
  3b1484:	f7c6 fb8a 	bl	377b9c <_ZN7gameswf5arrayIPNS_9characterEE7reserveEi>
  3b1488:	4651      	mov	r1, sl
  3b148a:	688b      	ldr	r3, [r1, #8]
  3b148c:	e7be      	b.n	3b140c <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0x64>
  3b148e:	6caa      	ldr	r2, [r5, #72]
  3b1490:	3a01      	subs	r2, #1
  3b1492:	e7f0      	b.n	3b1476 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci+0xce>
