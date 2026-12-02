/* _ZN6Player11stopDrivingEb
 * Player::stopDriving(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72351
 * Address: 0x003294ad  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72351
 * Status: analysis listing
 */

003294ac <_ZN6Player11stopDrivingEb>:
  3294ac:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3294ae:	6803      	ldr	r3, [r0, #0]
  3294b0:	1c04      	adds	r4, r0, #0
  3294b2:	1c0f      	adds	r7, r1, #0
  3294b4:	6ddb      	ldr	r3, [r3, #92]
  3294b6:	4798      	blx	r3
  3294b8:	4e2d      	ldr	r6, [pc, #180]	(329570 <_ZN6Player11stopDrivingEb+0xc4>)
  3294ba:	6863      	ldr	r3, [r4, #4]
  3294bc:	1d25      	adds	r5, r4, #4
  3294be:	59a1      	ldr	r1, [r4, r6]
  3294c0:	6adb      	ldr	r3, [r3, #44]
  3294c2:	1c28      	adds	r0, r5, #0
  3294c4:	4798      	blx	r3
  3294c6:	59a0      	ldr	r0, [r4, r6]
  3294c8:	238c      	movs	r3, #140
  3294ca:	6802      	ldr	r2, [r0, #0]
  3294cc:	58d3      	ldr	r3, [r2, r3]
  3294ce:	4798      	blx	r3
  3294d0:	4928      	ldr	r1, [pc, #160]	(329574 <_ZN6Player11stopDrivingEb+0xc8>)
  3294d2:	f755 e9b2 	blx	27e838 <_stack+0x1fe838>
  3294d6:	2800      	cmp	r0, #0
  3294d8:	d027      	beq.n	32952a <_ZN6Player11stopDrivingEb+0x7e>
  3294da:	6862      	ldr	r2, [r4, #4]
  3294dc:	23d4      	movs	r3, #212
  3294de:	1c28      	adds	r0, r5, #0
  3294e0:	58d3      	ldr	r3, [r2, r3]
  3294e2:	2108      	movs	r1, #8
  3294e4:	4798      	blx	r3
  3294e6:	2f00      	cmp	r7, #0
  3294e8:	d01b      	beq.n	329522 <_ZN6Player11stopDrivingEb+0x76>
  3294ea:	4b23      	ldr	r3, [pc, #140]	(329578 <_ZN6Player11stopDrivingEb+0xcc>)
  3294ec:	2201      	movs	r2, #1
  3294ee:	50e2      	str	r2, [r4, r3]
  3294f0:	1c28      	adds	r0, r5, #0
  3294f2:	f7e4 fcdd 	bl	30deb0 <_ZN9Character22teleportShapeToVehicleEv>
  3294f6:	f758 ff87 	bl	282408 <_ZN11Application11GetInstanceEv>
  3294fa:	1c06      	adds	r6, r0, #0
  3294fc:	1c28      	adds	r0, r5, #0
  3294fe:	f7e2 ffb7 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  329502:	2800      	cmp	r0, #0
  329504:	d003      	beq.n	32950e <_ZN6Player11stopDrivingEb+0x62>
  329506:	4b1d      	ldr	r3, [pc, #116]	(32957c <_ZN6Player11stopDrivingEb+0xd0>)
  329508:	58f0      	ldr	r0, [r6, r3]
  32950a:	f797 fe09 	bl	2c1120 <_ZN15CControlManager4lockEv>
  32950e:	6823      	ldr	r3, [r4, #0]
  329510:	2100      	movs	r1, #0
  329512:	1c20      	adds	r0, r4, #0
  329514:	6b5b      	ldr	r3, [r3, #52]
  329516:	4798      	blx	r3
  329518:	f7f7 fc38 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  32951c:	f7f7 fdb4 	bl	321088 <_ZN10EnvZoneMgr17StartAmbientSoundEv>
  329520:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  329522:	4b15      	ldr	r3, [pc, #84]	(329578 <_ZN6Player11stopDrivingEb+0xcc>)
  329524:	2202      	movs	r2, #2
  329526:	50e2      	str	r2, [r4, r3]
  329528:	e7e2      	b.n	3294f0 <_ZN6Player11stopDrivingEb+0x44>
  32952a:	59a0      	ldr	r0, [r4, r6]
  32952c:	f01c fff4 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  329530:	2800      	cmp	r0, #0
  329532:	d009      	beq.n	329548 <_ZN6Player11stopDrivingEb+0x9c>
  329534:	59a0      	ldr	r0, [r4, r6]
  329536:	2394      	movs	r3, #148
  329538:	6802      	ldr	r2, [r0, #0]
  32953a:	58d3      	ldr	r3, [r2, r3]
  32953c:	4798      	blx	r3
  32953e:	4910      	ldr	r1, [pc, #64]	(329580 <_ZN6Player11stopDrivingEb+0xd4>)
  329540:	f755 ea1c 	blx	27e97c <_stack+0x1fe97c>
  329544:	2800      	cmp	r0, #0
  329546:	d1c8      	bne.n	3294da <_ZN6Player11stopDrivingEb+0x2e>
  329548:	4e09      	ldr	r6, [pc, #36]	(329570 <_ZN6Player11stopDrivingEb+0xc4>)
  32954a:	59a0      	ldr	r0, [r4, r6]
  32954c:	f01d f83c 	bl	3465c8 <_ZNK7Vehicle9isOnWaterEv>
  329550:	2800      	cmp	r0, #0
  329552:	d106      	bne.n	329562 <_ZN6Player11stopDrivingEb+0xb6>
  329554:	6862      	ldr	r2, [r4, #4]
  329556:	23d4      	movs	r3, #212
  329558:	1c28      	adds	r0, r5, #0
  32955a:	58d3      	ldr	r3, [r2, r3]
  32955c:	2104      	movs	r1, #4
  32955e:	4798      	blx	r3
  329560:	e7c1      	b.n	3294e6 <_ZN6Player11stopDrivingEb+0x3a>
  329562:	59a0      	ldr	r0, [r4, r6]
  329564:	f774 ffda 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  329568:	2800      	cmp	r0, #0
  32956a:	d1f3      	bne.n	329554 <_ZN6Player11stopDrivingEb+0xa8>
  32956c:	e7b5      	b.n	3294da <_ZN6Player11stopDrivingEb+0x2e>
  32956e:	46c0      	nop			(mov r8, r8)
  329570:	0000055c 	.word	0x0000055c
  329574:	41900000 	.word	0x41900000
  329578:	00000674 	.word	0x00000674
  32957c:	000179e4 	.word	0x000179e4
  329580:	43960000 	.word	0x43960000
