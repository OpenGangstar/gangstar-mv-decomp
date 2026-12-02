/* _ZN18SideMissionManager6updateEj
 * SideMissionManager::update(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61474
 * Address: 0x002e44b9  Size: 0x134
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61474
 * Status: analysis listing
 */

002e44b8 <_ZN18SideMissionManager6updateEj>:
  2e44b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e44ba:	4c42      	ldr	r4, [pc, #264]	(2e45c4 <_ZN18SideMissionManager6updateEj+0x10c>)
  2e44bc:	4d42      	ldr	r5, [pc, #264]	(2e45c8 <_ZN18SideMissionManager6updateEj+0x110>)
  2e44be:	b083      	sub	sp, #12
  2e44c0:	447c      	add	r4, pc
  2e44c2:	5963      	ldr	r3, [r4, r5]
  2e44c4:	1c01      	adds	r1, r0, #0
  2e44c6:	681b      	ldr	r3, [r3, #0]
  2e44c8:	2b06      	cmp	r3, #6
  2e44ca:	d817      	bhi.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e44cc:	4a3f      	ldr	r2, [pc, #252]	(2e45cc <_ZN18SideMissionManager6updateEj+0x114>)
  2e44ce:	009b      	lsls	r3, r3, #2
  2e44d0:	18a2      	adds	r2, r4, r2
  2e44d2:	58d3      	ldr	r3, [r2, r3]
  2e44d4:	189a      	adds	r2, r3, r2
  2e44d6:	4697      	mov	pc, r2
  2e44d8:	4b3d      	ldr	r3, [pc, #244]	(2e45d0 <_ZN18SideMissionManager6updateEj+0x118>)
  2e44da:	58e3      	ldr	r3, [r4, r3]
  2e44dc:	681a      	ldr	r2, [r3, #0]
  2e44de:	1a11      	subs	r1, r2, r0
  2e44e0:	6019      	str	r1, [r3, #0]
  2e44e2:	f7ff ff97 	bl	2e4414 <_ZN18SideMissionManager18isMissionAvailableEv>
  2e44e6:	2800      	cmp	r0, #0
  2e44e8:	d14f      	bne.n	2e458a <_ZN18SideMissionManager6updateEj+0xd2>
  2e44ea:	4e3a      	ldr	r6, [pc, #232]	(2e45d4 <_ZN18SideMissionManager6updateEj+0x11c>)
  2e44ec:	f7ff ffae 	bl	2e444c <_ZN18SideMissionManager11initMissionEv>
  2e44f0:	59a3      	ldr	r3, [r4, r6]
  2e44f2:	6818      	ldr	r0, [r3, #0]
  2e44f4:	2800      	cmp	r0, #0
  2e44f6:	d001      	beq.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e44f8:	f7ff f8fe 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e44fc:	f7ff ff12 	bl	2e4324 <_ZN18SideMissionManager4drawEv>
  2e4500:	b003      	add	sp, #12
  2e4502:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e4504:	5963      	ldr	r3, [r4, r5]
  2e4506:	2204      	movs	r2, #4
  2e4508:	601a      	str	r2, [r3, #0]
  2e450a:	e7f7      	b.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e450c:	4b31      	ldr	r3, [pc, #196]	(2e45d4 <_ZN18SideMissionManager6updateEj+0x11c>)
  2e450e:	58e3      	ldr	r3, [r4, r3]
  2e4510:	6818      	ldr	r0, [r3, #0]
  2e4512:	f7ff fb99 	bl	2e3c48 <_ZN11SideMission5startEv>
  2e4516:	5963      	ldr	r3, [r4, r5]
  2e4518:	2205      	movs	r2, #5
  2e451a:	601a      	str	r2, [r3, #0]
  2e451c:	e7ee      	b.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e451e:	4b2d      	ldr	r3, [pc, #180]	(2e45d4 <_ZN18SideMissionManager6updateEj+0x11c>)
  2e4520:	58e3      	ldr	r3, [r4, r3]
  2e4522:	6818      	ldr	r0, [r3, #0]
  2e4524:	f7ff f9fe 	bl	2e3924 <_ZN11SideMission6updateEi>
  2e4528:	f7ff feea 	bl	2e4300 <_ZN18SideMissionManager15isInSideMissionEv>
  2e452c:	2800      	cmp	r0, #0
  2e452e:	d1e5      	bne.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e4530:	5963      	ldr	r3, [r4, r5]
  2e4532:	2206      	movs	r2, #6
  2e4534:	601a      	str	r2, [r3, #0]
  2e4536:	e7e1      	b.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e4538:	4b26      	ldr	r3, [pc, #152]	(2e45d4 <_ZN18SideMissionManager6updateEj+0x11c>)
  2e453a:	58e6      	ldr	r6, [r4, r3]
  2e453c:	6830      	ldr	r0, [r6, #0]
  2e453e:	f7ff f8f7 	bl	2e3730 <_ZN11SideMission9getRewardEv>
  2e4542:	4b25      	ldr	r3, [pc, #148]	(2e45d8 <_ZN18SideMissionManager6updateEj+0x120>)
  2e4544:	1c07      	adds	r7, r0, #0
  2e4546:	1c39      	adds	r1, r7, #0
  2e4548:	58e3      	ldr	r3, [r4, r3]
  2e454a:	4a24      	ldr	r2, [pc, #144]	(2e45dc <_ZN18SideMissionManager6updateEj+0x124>)
  2e454c:	6818      	ldr	r0, [r3, #0]
  2e454e:	f043 ff1b 	bl	328388 <_ZN6Player7addCashEii>
  2e4552:	4b23      	ldr	r3, [pc, #140]	(2e45e0 <_ZN18SideMissionManager6updateEj+0x128>)
  2e4554:	1c39      	adds	r1, r7, #0
  2e4556:	58e3      	ldr	r3, [r4, r3]
  2e4558:	6818      	ldr	r0, [r3, #0]
  2e455a:	f7e9 f813 	bl	2cd584 <_ZN18AchievementManager17recordMissionCashEi>
  2e455e:	6830      	ldr	r0, [r6, #0]
  2e4560:	f7ff f8de 	bl	2e3720 <_ZN11SideMission8finishedEv>
  2e4564:	2800      	cmp	r0, #0
  2e4566:	d027      	beq.n	2e45b8 <_ZN18SideMissionManager6updateEj+0x100>
  2e4568:	5963      	ldr	r3, [r4, r5]
  2e456a:	2200      	movs	r2, #0
  2e456c:	601a      	str	r2, [r3, #0]
  2e456e:	e7c5      	b.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e4570:	f7ff ff6c 	bl	2e444c <_ZN18SideMissionManager11initMissionEv>
  2e4574:	4b17      	ldr	r3, [pc, #92]	(2e45d4 <_ZN18SideMissionManager6updateEj+0x11c>)
  2e4576:	58e3      	ldr	r3, [r4, r3]
  2e4578:	681b      	ldr	r3, [r3, #0]
  2e457a:	2b00      	cmp	r3, #0
  2e457c:	d0be      	beq.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e457e:	f7ff feab 	bl	2e42d8 <_ZN18SideMissionManager19setNextMissionTimerEv>
  2e4582:	5963      	ldr	r3, [r4, r5]
  2e4584:	2201      	movs	r2, #1
  2e4586:	601a      	str	r2, [r3, #0]
  2e4588:	e7b8      	b.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e458a:	f7a0 fd07 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e458e:	2200      	movs	r2, #0
  2e4590:	2300      	movs	r3, #0
  2e4592:	4914      	ldr	r1, [pc, #80]	(2e45e4 <_ZN18SideMissionManager6updateEj+0x12c>)
  2e4594:	9300      	str	r3, [sp, #0]
  2e4596:	f08a f9c9 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2e459a:	4b13      	ldr	r3, [pc, #76]	(2e45e8 <_ZN18SideMissionManager6updateEj+0x130>)
  2e459c:	4e0d      	ldr	r6, [pc, #52]	(2e45d4 <_ZN18SideMissionManager6updateEj+0x11c>)
  2e459e:	2101      	movs	r1, #1
  2e45a0:	58e3      	ldr	r3, [r4, r3]
  2e45a2:	6818      	ldr	r0, [r3, #0]
  2e45a4:	f7d1 fb94 	bl	2b5cd0 <_ZN11CHudManager13toggleRadioCBEb>
  2e45a8:	59a3      	ldr	r3, [r4, r6]
  2e45aa:	6818      	ldr	r0, [r3, #0]
  2e45ac:	f7ff f8a4 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e45b0:	5963      	ldr	r3, [r4, r5]
  2e45b2:	2202      	movs	r2, #2
  2e45b4:	601a      	str	r2, [r3, #0]
  2e45b6:	e799      	b.n	2e44ec <_ZN18SideMissionManager6updateEj+0x34>
  2e45b8:	f7ff fe8e 	bl	2e42d8 <_ZN18SideMissionManager19setNextMissionTimerEv>
  2e45bc:	5963      	ldr	r3, [r4, r5]
  2e45be:	2203      	movs	r2, #3
  2e45c0:	601a      	str	r2, [r3, #0]
  2e45c2:	e79b      	b.n	2e44fc <_ZN18SideMissionManager6updateEj+0x44>
  2e45c4:	0038f6c4 	.word	0x0038f6c4
  2e45c8:	00002410 	.word	0x00002410
  2e45cc:	fff47dd8 	.word	0xfff47dd8
  2e45d0:	000011e0 	.word	0x000011e0
  2e45d4:	00001bf4 	.word	0x00001bf4
  2e45d8:	00002844 	.word	0x00002844
  2e45dc:	00000bb8 	.word	0x00000bb8
  2e45e0:	00000950 	.word	0x00000950
  2e45e4:	0000011b 	.word	0x0000011b
  2e45e8:	000034a4 	.word	0x000034a4
