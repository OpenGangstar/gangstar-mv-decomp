/* _ZN7Vehicle9OnDespawnEv
 * Vehicle::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48835
 * Address: 0x0034e545  Size: 0x11c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48835
 * Status: analysis listing
 */

0034e544 <_ZN7Vehicle9OnDespawnEv>:
  34e544:	b5f0      	push	{r4, r5, r6, r7, lr}
  34e546:	4657      	mov	r7, sl
  34e548:	464e      	mov	r6, r9
  34e54a:	4645      	mov	r5, r8
  34e54c:	b4e0      	push	{r5, r6, r7}
  34e54e:	493f      	ldr	r1, [pc, #252]	(34e64c <_ZN7Vehicle9OnDespawnEv+0x108>)
  34e550:	1c04      	adds	r4, r0, #0
  34e552:	25a0      	movs	r5, #160
  34e554:	4689      	mov	r9, r1
  34e556:	f7f8 ff35 	bl	3473c4 <_ZN7Vehicle25notifyCharactersOfDespawnEv>
  34e55a:	1c20      	adds	r0, r4, #0
  34e55c:	f751 f88a 	bl	29f674 <_ZN11LevelObject9OnDespawnEv>
  34e560:	4a3b      	ldr	r2, [pc, #236]	(34e650 <_ZN7Vehicle9OnDespawnEv+0x10c>)
  34e562:	23f3      	movs	r3, #243
  34e564:	009b      	lsls	r3, r3, #2
  34e566:	50e2      	str	r2, [r4, r3]
  34e568:	88a2      	ldrh	r2, [r4, #4]
  34e56a:	4b3a      	ldr	r3, [pc, #232]	(34e654 <_ZN7Vehicle9OnDespawnEv+0x110>)
  34e56c:	1c20      	adds	r0, r4, #0
  34e56e:	00ad      	lsls	r5, r5, #2
  34e570:	4013      	ands	r3, r2
  34e572:	80a3      	strh	r3, [r4, #4]
  34e574:	f7fd fe80 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34e578:	2100      	movs	r1, #0
  34e57a:	1c20      	adds	r0, r4, #0
  34e57c:	f7ff fef0 	bl	34e360 <_ZN7Vehicle6repairEb>
  34e580:	6822      	ldr	r2, [r4, #0]
  34e582:	23a4      	movs	r3, #164
  34e584:	1c20      	adds	r0, r4, #0
  34e586:	58d3      	ldr	r3, [r2, r3]
  34e588:	4798      	blx	r3
  34e58a:	6822      	ldr	r2, [r4, #0]
  34e58c:	23b4      	movs	r3, #180
  34e58e:	1c20      	adds	r0, r4, #0
  34e590:	58d3      	ldr	r3, [r2, r3]
  34e592:	4798      	blx	r3
  34e594:	1c20      	adds	r0, r4, #0
  34e596:	2101      	movs	r1, #1
  34e598:	f7fd fd5a 	bl	34c050 <_ZN7Vehicle14_cleanupSoundsEb>
  34e59c:	2300      	movs	r3, #0
  34e59e:	6763      	str	r3, [r4, #116]
  34e5a0:	5963      	ldr	r3, [r4, r5]
  34e5a2:	44f9      	add	r9, pc
  34e5a4:	2b00      	cmp	r3, #0
  34e5a6:	d009      	beq.n	34e5bc <_ZN7Vehicle9OnDespawnEv+0x78>
  34e5a8:	8899      	ldrh	r1, [r3, #4]
  34e5aa:	2280      	movs	r2, #128
  34e5ac:	430a      	orrs	r2, r1
  34e5ae:	809a      	strh	r2, [r3, #4]
  34e5b0:	5960      	ldr	r0, [r4, r5]
  34e5b2:	f7c6 fe37 	bl	315224 <_ZN9Character15reparentToWorldEv>
  34e5b6:	5960      	ldr	r0, [r4, r5]
  34e5b8:	f741 fde6 	bl	290188 <_ZN9GS3DStuff12forceDespawnEP11LevelObject>
  34e5bc:	4926      	ldr	r1, [pc, #152]	(34e658 <_ZN7Vehicle9OnDespawnEv+0x114>)
  34e5be:	2682      	movs	r6, #130
  34e5c0:	00f6      	lsls	r6, r6, #3
  34e5c2:	59a3      	ldr	r3, [r4, r6]
  34e5c4:	5862      	ldr	r2, [r4, r1]
  34e5c6:	4293      	cmp	r3, r2
  34e5c8:	d025      	beq.n	34e616 <_ZN7Vehicle9OnDespawnEv+0xd2>
  34e5ca:	1ad2      	subs	r2, r2, r3
  34e5cc:	1092      	asrs	r2, r2, #2
  34e5ce:	2a00      	cmp	r2, #0
  34e5d0:	d01f      	beq.n	34e612 <_ZN7Vehicle9OnDespawnEv+0xce>
  34e5d2:	2280      	movs	r2, #128
  34e5d4:	2700      	movs	r7, #0
  34e5d6:	2500      	movs	r5, #0
  34e5d8:	4692      	mov	sl, r2
  34e5da:	4688      	mov	r8, r1
  34e5dc:	00bf      	lsls	r7, r7, #2
  34e5de:	59db      	ldr	r3, [r3, r7]
  34e5e0:	2b00      	cmp	r3, #0
  34e5e2:	d00b      	beq.n	34e5fc <_ZN7Vehicle9OnDespawnEv+0xb8>
  34e5e4:	889a      	ldrh	r2, [r3, #4]
  34e5e6:	4651      	mov	r1, sl
  34e5e8:	430a      	orrs	r2, r1
  34e5ea:	809a      	strh	r2, [r3, #4]
  34e5ec:	59a3      	ldr	r3, [r4, r6]
  34e5ee:	59d8      	ldr	r0, [r3, r7]
  34e5f0:	f7c6 fe18 	bl	315224 <_ZN9Character15reparentToWorldEv>
  34e5f4:	59a3      	ldr	r3, [r4, r6]
  34e5f6:	59d8      	ldr	r0, [r3, r7]
  34e5f8:	f741 fdc6 	bl	290188 <_ZN9GS3DStuff12forceDespawnEP11LevelObject>
  34e5fc:	4643      	mov	r3, r8
  34e5fe:	58e2      	ldr	r2, [r4, r3]
  34e600:	59a3      	ldr	r3, [r4, r6]
  34e602:	3501      	adds	r5, #1
  34e604:	1c2f      	adds	r7, r5, #0
  34e606:	1ad1      	subs	r1, r2, r3
  34e608:	1089      	asrs	r1, r1, #2
  34e60a:	42a9      	cmp	r1, r5
  34e60c:	d8e6      	bhi.n	34e5dc <_ZN7Vehicle9OnDespawnEv+0x98>
  34e60e:	429a      	cmp	r2, r3
  34e610:	d001      	beq.n	34e616 <_ZN7Vehicle9OnDespawnEv+0xd2>
  34e612:	4a11      	ldr	r2, [pc, #68]	(34e658 <_ZN7Vehicle9OnDespawnEv+0x114>)
  34e614:	50a3      	str	r3, [r4, r2]
  34e616:	2100      	movs	r1, #0
  34e618:	1c20      	adds	r0, r4, #0
  34e61a:	f7f8 f83d 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  34e61e:	4b0f      	ldr	r3, [pc, #60]	(34e65c <_ZN7Vehicle9OnDespawnEv+0x118>)
  34e620:	4649      	mov	r1, r9
  34e622:	58ca      	ldr	r2, [r1, r3]
  34e624:	2324      	movs	r3, #36
  34e626:	5ce3      	ldrb	r3, [r4, r3]
  34e628:	5cd3      	ldrb	r3, [r2, r3]
  34e62a:	2bff      	cmp	r3, #255
  34e62c:	d008      	beq.n	34e640 <_ZN7Vehicle9OnDespawnEv+0xfc>
  34e62e:	6823      	ldr	r3, [r4, #0]
  34e630:	1c20      	adds	r0, r4, #0
  34e632:	685b      	ldr	r3, [r3, #4]
  34e634:	4798      	blx	r3
  34e636:	bc1c      	pop	{r2, r3, r4}
  34e638:	4690      	mov	r8, r2
  34e63a:	4699      	mov	r9, r3
  34e63c:	46a2      	mov	sl, r4
  34e63e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34e640:	6920      	ldr	r0, [r4, #16]
  34e642:	2100      	movs	r1, #0
  34e644:	6803      	ldr	r3, [r0, #0]
  34e646:	6c9b      	ldr	r3, [r3, #72]
  34e648:	4798      	blx	r3
  34e64a:	e7f4      	b.n	34e636 <_ZN7Vehicle9OnDespawnEv+0xf2>
  34e64c:	003255e2 	.word	0x003255e2
  34e650:	ffffec78 	.word	0xffffec78
  34e654:	ffffefff 	.word	0xffffefff
  34e658:	00000414 	.word	0x00000414
  34e65c:	00001e74 	.word	0x00001e74
