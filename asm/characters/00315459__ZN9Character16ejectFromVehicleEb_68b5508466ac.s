/* _ZN9Character16ejectFromVehicleEb
 * Character::ejectFromVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53734
 * Address: 0x00315459  Size: 0x180
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53734
 * Status: analysis listing
 */

00315458 <_ZN9Character16ejectFromVehicleEb>:
  315458:	b5f0      	push	{r4, r5, r6, r7, lr}
  31545a:	4657      	mov	r7, sl
  31545c:	4646      	mov	r6, r8
  31545e:	b4c0      	push	{r6, r7}
  315460:	25ab      	movs	r5, #171
  315462:	00ed      	lsls	r5, r5, #3
  315464:	1c04      	adds	r4, r0, #0
  315466:	5940      	ldr	r0, [r0, r5]
  315468:	b09d      	sub	sp, #116
  31546a:	468a      	mov	sl, r1
  31546c:	2800      	cmp	r0, #0
  31546e:	d068      	beq.n	315542 <_ZN9Character16ejectFromVehicleEb+0xea>
  315470:	4e56      	ldr	r6, [pc, #344]	(3155cc <_ZN9Character16ejectFromVehicleEb+0x174>)
  315472:	2320      	movs	r3, #32
  315474:	59a2      	ldr	r2, [r4, r6]
  315476:	4313      	orrs	r3, r2
  315478:	51a3      	str	r3, [r4, r6]
  31547a:	f789 f843 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  31547e:	2800      	cmp	r0, #0
  315480:	d069      	beq.n	315556 <_ZN9Character16ejectFromVehicleEb+0xfe>
  315482:	59a2      	ldr	r2, [r4, r6]
  315484:	2380      	movs	r3, #128
  315486:	031b      	lsls	r3, r3, #12
  315488:	4313      	orrs	r3, r2
  31548a:	51a3      	str	r3, [r4, r6]
  31548c:	1c20      	adds	r0, r4, #0
  31548e:	f7ff fec9 	bl	315224 <_ZN9Character15reparentToWorldEv>
  315492:	1c20      	adds	r0, r4, #0
  315494:	f7fb fb16 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  315498:	6920      	ldr	r0, [r4, #16]
  31549a:	ad05      	add	r5, sp, #20
  31549c:	26ab      	movs	r6, #171
  31549e:	6803      	ldr	r3, [r0, #0]
  3154a0:	00f6      	lsls	r6, r6, #3
  3154a2:	af19      	add	r7, sp, #100
  3154a4:	6b9b      	ldr	r3, [r3, #56]
  3154a6:	4798      	blx	r3
  3154a8:	1c01      	adds	r1, r0, #0
  3154aa:	1c28      	adds	r0, r5, #0
  3154ac:	f7fe fa88 	bl	3139c0 <_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2>
  3154b0:	2000      	movs	r0, #0
  3154b2:	2340      	movs	r3, #64
  3154b4:	54e8      	strb	r0, [r5, r3]
  3154b6:	59a1      	ldr	r1, [r4, r6]
  3154b8:	4680      	mov	r8, r0
  3154ba:	1c38      	adds	r0, r7, #0
  3154bc:	680b      	ldr	r3, [r1, #0]
  3154be:	6ddb      	ldr	r3, [r3, #92]
  3154c0:	4798      	blx	r3
  3154c2:	68bb      	ldr	r3, [r7, #8]
  3154c4:	1c29      	adds	r1, r5, #0
  3154c6:	63ab      	str	r3, [r5, #56]
  3154c8:	6920      	ldr	r0, [r4, #16]
  3154ca:	6803      	ldr	r3, [r0, #0]
  3154cc:	6bdb      	ldr	r3, [r3, #60]
  3154ce:	4798      	blx	r3
  3154d0:	4a3e      	ldr	r2, [pc, #248]	(3155cc <_ZN9Character16ejectFromVehicleEb+0x174>)
  3154d2:	493f      	ldr	r1, [pc, #252]	(3155d0 <_ZN9Character16ejectFromVehicleEb+0x178>)
  3154d4:	4640      	mov	r0, r8
  3154d6:	58a3      	ldr	r3, [r4, r2]
  3154d8:	4019      	ands	r1, r3
  3154da:	4b3e      	ldr	r3, [pc, #248]	(3155d4 <_ZN9Character16ejectFromVehicleEb+0x17c>)
  3154dc:	54e0      	strb	r0, [r4, r3]
  3154de:	2380      	movs	r3, #128
  3154e0:	025b      	lsls	r3, r3, #9
  3154e2:	430b      	orrs	r3, r1
  3154e4:	50a3      	str	r3, [r4, r2]
  3154e6:	4652      	mov	r2, sl
  3154e8:	2a00      	cmp	r2, #0
  3154ea:	d12f      	bne.n	31554c <_ZN9Character16ejectFromVehicleEb+0xf4>
  3154ec:	59a0      	ldr	r0, [r4, r6]
  3154ee:	f031 f811 	bl	346514 <_ZN7Vehicle22getRightEjectAnimationEv>
  3154f2:	1c07      	adds	r7, r0, #0
  3154f4:	25ab      	movs	r5, #171
  3154f6:	2100      	movs	r1, #0
  3154f8:	1c20      	adds	r0, r4, #0
  3154fa:	00ed      	lsls	r5, r5, #3
  3154fc:	f7f7 fa0c 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  315500:	5961      	ldr	r1, [r4, r5]
  315502:	2392      	movs	r3, #146
  315504:	005b      	lsls	r3, r3, #1
  315506:	5cce      	ldrb	r6, [r1, r3]
  315508:	2e00      	cmp	r6, #0
  31550a:	d02f      	beq.n	31556c <_ZN9Character16ejectFromVehicleEb+0x114>
  31550c:	6823      	ldr	r3, [r4, #0]
  31550e:	ad16      	add	r5, sp, #88
  315510:	4652      	mov	r2, sl
  315512:	1c28      	adds	r0, r5, #0
  315514:	6ede      	ldr	r6, [r3, #108]
  315516:	f031 fb7f 	bl	346c18 <_ZNK7Vehicle15getDoorPositionEi>
  31551a:	1c29      	adds	r1, r5, #0
  31551c:	1c20      	adds	r0, r4, #0
  31551e:	47b0      	blx	r6
  315520:	4b2a      	ldr	r3, [pc, #168]	(3155cc <_ZN9Character16ejectFromVehicleEb+0x174>)
  315522:	2120      	movs	r1, #32
  315524:	58e2      	ldr	r2, [r4, r3]
  315526:	438a      	bics	r2, r1
  315528:	50e2      	str	r2, [r4, r3]
  31552a:	3b32      	subs	r3, #50
  31552c:	2200      	movs	r2, #0
  31552e:	3bff      	subs	r3, #255
  315530:	54e2      	strb	r2, [r4, r3]
  315532:	25ab      	movs	r5, #171
  315534:	00ed      	lsls	r5, r5, #3
  315536:	5960      	ldr	r0, [r4, r5]
  315538:	23a0      	movs	r3, #160
  31553a:	009b      	lsls	r3, r3, #2
  31553c:	58c3      	ldr	r3, [r0, r3]
  31553e:	429c      	cmp	r4, r3
  315540:	d038      	beq.n	3155b4 <_ZN9Character16ejectFromVehicleEb+0x15c>
  315542:	b01d      	add	sp, #116
  315544:	bc0c      	pop	{r2, r3}
  315546:	4690      	mov	r8, r2
  315548:	469a      	mov	sl, r3
  31554a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31554c:	59a0      	ldr	r0, [r4, r6]
  31554e:	f030 ffdf 	bl	346510 <_ZN7Vehicle21getLeftEjectAnimationEv>
  315552:	1c07      	adds	r7, r0, #0
  315554:	e7ce      	b.n	3154f4 <_ZN9Character16ejectFromVehicleEb+0x9c>
  315556:	5960      	ldr	r0, [r4, r5]
  315558:	f788 ffc8 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  31555c:	2800      	cmp	r0, #0
  31555e:	d095      	beq.n	31548c <_ZN9Character16ejectFromVehicleEb+0x34>
  315560:	59a2      	ldr	r2, [r4, r6]
  315562:	2380      	movs	r3, #128
  315564:	035b      	lsls	r3, r3, #13
  315566:	4313      	orrs	r3, r2
  315568:	51a3      	str	r3, [r4, r6]
  31556a:	e78f      	b.n	31548c <_ZN9Character16ejectFromVehicleEb+0x34>
  31556c:	f789 fe6e 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  315570:	1c21      	adds	r1, r4, #0
  315572:	312c      	adds	r1, #44
  315574:	1c3a      	adds	r2, r7, #0
  315576:	f01a fc43 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  31557a:	2800      	cmp	r0, #0
  31557c:	dd23      	ble.n	3155c6 <_ZN9Character16ejectFromVehicleEb+0x16e>
  31557e:	6822      	ldr	r2, [r4, #0]
  315580:	2106      	movs	r1, #6
  315582:	9100      	str	r1, [sp, #0]
  315584:	23c4      	movs	r3, #196
  315586:	217d      	movs	r1, #125
  315588:	9101      	str	r1, [sp, #4]
  31558a:	005b      	lsls	r3, r3, #1
  31558c:	9602      	str	r6, [sp, #8]
  31558e:	58d6      	ldr	r6, [r2, r3]
  315590:	22fe      	movs	r2, #254
  315592:	1c20      	adds	r0, r4, #0
  315594:	1c39      	adds	r1, r7, #0
  315596:	0592      	lsls	r2, r2, #22
  315598:	2300      	movs	r3, #0
  31559a:	47b0      	blx	r6
  31559c:	5960      	ldr	r0, [r4, r5]
  31559e:	f788 ffc9 	bl	29e534 <_ZN17GameObjectManager5isCarEP11LevelObject>
  3155a2:	2800      	cmp	r0, #0
  3155a4:	d0c5      	beq.n	315532 <_ZN9Character16ejectFromVehicleEb+0xda>
  3155a6:	6822      	ldr	r2, [r4, #0]
  3155a8:	23cc      	movs	r3, #204
  3155aa:	1c20      	adds	r0, r4, #0
  3155ac:	58d3      	ldr	r3, [r2, r3]
  3155ae:	211b      	movs	r1, #27
  3155b0:	4798      	blx	r3
  3155b2:	e7be      	b.n	315532 <_ZN9Character16ejectFromVehicleEb+0xda>
  3155b4:	6802      	ldr	r2, [r0, #0]
  3155b6:	23f4      	movs	r3, #244
  3155b8:	58d3      	ldr	r3, [r2, r3]
  3155ba:	4798      	blx	r3
  3155bc:	5960      	ldr	r0, [r4, r5]
  3155be:	2100      	movs	r1, #0
  3155c0:	f031 f86a 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  3155c4:	e7bd      	b.n	315542 <_ZN9Character16ejectFromVehicleEb+0xea>
  3155c6:	5961      	ldr	r1, [r4, r5]
  3155c8:	e7a0      	b.n	31550c <_ZN9Character16ejectFromVehicleEb+0xb4>
  3155ca:	46c0      	nop			(mov r8, r8)
  3155cc:	00000584 	.word	0x00000584
  3155d0:	ff7fffff 	.word	0xff7fffff
  3155d4:	00000453 	.word	0x00000453
