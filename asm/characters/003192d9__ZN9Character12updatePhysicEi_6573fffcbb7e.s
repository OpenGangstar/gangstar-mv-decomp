/* _ZN9Character12updatePhysicEi
 * Character::updatePhysic(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59985
 * Address: 0x003192d9  Size: 0x3b6
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59985
 * Status: analysis listing
 */

003192d8 <_ZN9Character12updatePhysicEi>:
  3192d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3192da:	4657      	mov	r7, sl
  3192dc:	464e      	mov	r6, r9
  3192de:	4645      	mov	r5, r8
  3192e0:	b4e0      	push	{r5, r6, r7}
  3192e2:	6803      	ldr	r3, [r0, #0]
  3192e4:	b096      	sub	sp, #88
  3192e6:	4ec9      	ldr	r6, [pc, #804]	(31960c <_ZN9Character12updatePhysicEi+0x334>)
  3192e8:	1c04      	adds	r4, r0, #0
  3192ea:	af13      	add	r7, sp, #76
  3192ec:	6ddb      	ldr	r3, [r3, #92]
  3192ee:	468a      	mov	sl, r1
  3192f0:	1c38      	adds	r0, r7, #0
  3192f2:	1c21      	adds	r1, r4, #0
  3192f4:	4dc6      	ldr	r5, [pc, #792]	(319610 <_ZN9Character12updatePhysicEi+0x338>)
  3192f6:	4798      	blx	r3
  3192f8:	59a3      	ldr	r3, [r4, r6]
  3192fa:	447d      	add	r5, pc
  3192fc:	03da      	lsls	r2, r3, #15
  3192fe:	d405      	bmi.n	31930c <_ZN9Character12updatePhysicEi+0x34>
  319300:	1c20      	adds	r0, r4, #0
  319302:	f775 fa25 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319306:	4680      	mov	r8, r0
  319308:	2800      	cmp	r0, #0
  31930a:	d017      	beq.n	31933c <_ZN9Character12updatePhysicEi+0x64>
  31930c:	4bc1      	ldr	r3, [pc, #772]	(319614 <_ZN9Character12updatePhysicEi+0x33c>)
  31930e:	2200      	movs	r2, #0
  319310:	54e2      	strb	r2, [r4, r3]
  319312:	2396      	movs	r3, #150
  319314:	00db      	lsls	r3, r3, #3
  319316:	58e2      	ldr	r2, [r4, r3]
  319318:	2a01      	cmp	r2, #1
  31931a:	d04b      	beq.n	3193b4 <_ZN9Character12updatePhysicEi+0xdc>
  31931c:	2a02      	cmp	r2, #2
  31931e:	d04c      	beq.n	3193ba <_ZN9Character12updatePhysicEi+0xe2>
  319320:	4bbd      	ldr	r3, [pc, #756]	(319618 <_ZN9Character12updatePhysicEi+0x340>)
  319322:	5ce2      	ldrb	r2, [r4, r3]
  319324:	2a00      	cmp	r2, #0
  319326:	d003      	beq.n	319330 <_ZN9Character12updatePhysicEi+0x58>
  319328:	49bc      	ldr	r1, [pc, #752]	(31961c <_ZN9Character12updatePhysicEi+0x344>)
  31932a:	2200      	movs	r2, #0
  31932c:	54e2      	strb	r2, [r4, r3]
  31932e:	5462      	strb	r2, [r4, r1]
  319330:	b016      	add	sp, #88
  319332:	bc1c      	pop	{r2, r3, r4}
  319334:	4690      	mov	r8, r2
  319336:	4699      	mov	r9, r3
  319338:	46a2      	mov	sl, r4
  31933a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31933c:	69a3      	ldr	r3, [r4, #24]
  31933e:	6822      	ldr	r2, [r4, #0]
  319340:	1c20      	adds	r0, r4, #0
  319342:	4699      	mov	r9, r3
  319344:	239c      	movs	r3, #156
  319346:	58d3      	ldr	r3, [r2, r3]
  319348:	4798      	blx	r3
  31934a:	1c03      	adds	r3, r0, #0
  31934c:	6899      	ldr	r1, [r3, #8]
  31934e:	6940      	ldr	r0, [r0, #20]
  319350:	f765 eaa8 	blx	27e8a4 <_stack+0x1fe8a4>
  319354:	4643      	mov	r3, r8
  319356:	1c02      	adds	r2, r0, #0
  319358:	1c39      	adds	r1, r7, #0
  31935a:	9300      	str	r3, [sp, #0]
  31935c:	4648      	mov	r0, r9
  31935e:	2300      	movs	r3, #0
  319360:	f795 fb68 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  319364:	4bae      	ldr	r3, [pc, #696]	(319620 <_ZN9Character12updatePhysicEi+0x348>)
  319366:	af02      	add	r7, sp, #8
  319368:	50e0      	str	r0, [r4, r3]
  31936a:	6920      	ldr	r0, [r4, #16]
  31936c:	6803      	ldr	r3, [r0, #0]
  31936e:	6b9b      	ldr	r3, [r3, #56]
  319370:	4798      	blx	r3
  319372:	1c01      	adds	r1, r0, #0
  319374:	1c38      	adds	r0, r7, #0
  319376:	f7fa fb23 	bl	3139c0 <_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2>
  31937a:	4baa      	ldr	r3, [pc, #680]	(319624 <_ZN9Character12updatePhysicEi+0x34c>)
  31937c:	5ce3      	ldrb	r3, [r4, r3]
  31937e:	2b00      	cmp	r3, #0
  319380:	d131      	bne.n	3193e6 <_ZN9Character12updatePhysicEi+0x10e>
  319382:	4ba4      	ldr	r3, [pc, #656]	(319614 <_ZN9Character12updatePhysicEi+0x33c>)
  319384:	2200      	movs	r2, #0
  319386:	54e2      	strb	r2, [r4, r3]
  319388:	4ba7      	ldr	r3, [pc, #668]	(319628 <_ZN9Character12updatePhysicEi+0x350>)
  31938a:	5ce2      	ldrb	r2, [r4, r3]
  31938c:	2a00      	cmp	r2, #0
  31938e:	d001      	beq.n	319394 <_ZN9Character12updatePhysicEi+0xbc>
  319390:	2200      	movs	r2, #0
  319392:	54e2      	strb	r2, [r4, r3]
  319394:	6920      	ldr	r0, [r4, #16]
  319396:	1c39      	adds	r1, r7, #0
  319398:	6803      	ldr	r3, [r0, #0]
  31939a:	6bdb      	ldr	r3, [r3, #60]
  31939c:	4798      	blx	r3
  31939e:	6920      	ldr	r0, [r4, #16]
  3193a0:	23b8      	movs	r3, #184
  3193a2:	2100      	movs	r1, #0
  3193a4:	6802      	ldr	r2, [r0, #0]
  3193a6:	58d3      	ldr	r3, [r2, r3]
  3193a8:	4798      	blx	r3
  3193aa:	2396      	movs	r3, #150
  3193ac:	00db      	lsls	r3, r3, #3
  3193ae:	58e2      	ldr	r2, [r4, r3]
  3193b0:	2a01      	cmp	r2, #1
  3193b2:	d1b3      	bne.n	31931c <_ZN9Character12updatePhysicEi+0x44>
  3193b4:	2202      	movs	r2, #2
  3193b6:	50e2      	str	r2, [r4, r3]
  3193b8:	e7b2      	b.n	319320 <_ZN9Character12updatePhysicEi+0x48>
  3193ba:	23aa      	movs	r3, #170
  3193bc:	00db      	lsls	r3, r3, #3
  3193be:	58e3      	ldr	r3, [r4, r3]
  3193c0:	2b00      	cmp	r3, #0
  3193c2:	d00b      	beq.n	3193dc <_ZN9Character12updatePhysicEi+0x104>
  3193c4:	6e5e      	ldr	r6, [r3, #100]
  3193c6:	2e00      	cmp	r6, #0
  3193c8:	d008      	beq.n	3193dc <_ZN9Character12updatePhysicEi+0x104>
  3193ca:	4b98      	ldr	r3, [pc, #608]	(31962c <_ZN9Character12updatePhysicEi+0x354>)
  3193cc:	58ed      	ldr	r5, [r5, r3]
  3193ce:	1c31      	adds	r1, r6, #0
  3193d0:	6828      	ldr	r0, [r5, #0]
  3193d2:	f253 faef 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  3193d6:	68b6      	ldr	r6, [r6, #8]
  3193d8:	2e00      	cmp	r6, #0
  3193da:	d1f8      	bne.n	3193ce <_ZN9Character12updatePhysicEi+0xf6>
  3193dc:	2396      	movs	r3, #150
  3193de:	00db      	lsls	r3, r3, #3
  3193e0:	2200      	movs	r2, #0
  3193e2:	50e2      	str	r2, [r4, r3]
  3193e4:	e79c      	b.n	319320 <_ZN9Character12updatePhysicEi+0x48>
  3193e6:	222c      	movs	r2, #44
  3193e8:	1912      	adds	r2, r2, r4
  3193ea:	1c10      	adds	r0, r2, #0
  3193ec:	2193      	movs	r1, #147
  3193ee:	4690      	mov	r8, r2
  3193f0:	f01c f912 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3193f4:	2800      	cmp	r0, #0
  3193f6:	d12a      	bne.n	31944e <_ZN9Character12updatePhysicEi+0x176>
  3193f8:	4b8d      	ldr	r3, [pc, #564]	(319630 <_ZN9Character12updatePhysicEi+0x358>)
  3193fa:	5ce3      	ldrb	r3, [r4, r3]
  3193fc:	2b00      	cmp	r3, #0
  3193fe:	d1c0      	bne.n	319382 <_ZN9Character12updatePhysicEi+0xaa>
  319400:	4b86      	ldr	r3, [pc, #536]	(31961c <_ZN9Character12updatePhysicEi+0x344>)
  319402:	5ce3      	ldrb	r3, [r4, r3]
  319404:	2b00      	cmp	r3, #0
  319406:	d1bc      	bne.n	319382 <_ZN9Character12updatePhysicEi+0xaa>
  319408:	4b83      	ldr	r3, [pc, #524]	(319618 <_ZN9Character12updatePhysicEi+0x340>)
  31940a:	5ce3      	ldrb	r3, [r4, r3]
  31940c:	2b00      	cmp	r3, #0
  31940e:	d1b8      	bne.n	319382 <_ZN9Character12updatePhysicEi+0xaa>
  319410:	4b85      	ldr	r3, [pc, #532]	(319628 <_ZN9Character12updatePhysicEi+0x350>)
  319412:	5ce6      	ldrb	r6, [r4, r3]
  319414:	2e00      	cmp	r6, #0
  319416:	d1b4      	bne.n	319382 <_ZN9Character12updatePhysicEi+0xaa>
  319418:	4b7e      	ldr	r3, [pc, #504]	(319614 <_ZN9Character12updatePhysicEi+0x33c>)
  31941a:	5ce3      	ldrb	r3, [r4, r3]
  31941c:	2b00      	cmp	r3, #0
  31941e:	d01a      	beq.n	319456 <_ZN9Character12updatePhysicEi+0x17e>
  319420:	2340      	movs	r3, #64
  319422:	54fe      	strb	r6, [r7, r3]
  319424:	69a3      	ldr	r3, [r4, #24]
  319426:	4983      	ldr	r1, [pc, #524]	(319634 <_ZN9Character12updatePhysicEi+0x35c>)
  319428:	6898      	ldr	r0, [r3, #8]
  31942a:	f765 ea3c 	blx	27e8a4 <_stack+0x1fe8a4>
  31942e:	4b82      	ldr	r3, [pc, #520]	(319638 <_ZN9Character12updatePhysicEi+0x360>)
  319430:	63b8      	str	r0, [r7, #56]
  319432:	54e6      	strb	r6, [r4, r3]
  319434:	1c20      	adds	r0, r4, #0
  319436:	f7f2 fe95 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  31943a:	2300      	movs	r3, #0
  31943c:	2800      	cmp	r0, #0
  31943e:	d003      	beq.n	319448 <_ZN9Character12updatePhysicEi+0x170>
  319440:	4b7e      	ldr	r3, [pc, #504]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  319442:	58e3      	ldr	r3, [r4, r3]
  319444:	425a      	negs	r2, r3
  319446:	4153      	adcs	r3, r2
  319448:	4a72      	ldr	r2, [pc, #456]	(319614 <_ZN9Character12updatePhysicEi+0x33c>)
  31944a:	54a3      	strb	r3, [r4, r2]
  31944c:	e79c      	b.n	319388 <_ZN9Character12updatePhysicEi+0xb0>
  31944e:	59a3      	ldr	r3, [r4, r6]
  319450:	069a      	lsls	r2, r3, #26
  319452:	d5d1      	bpl.n	3193f8 <_ZN9Character12updatePhysicEi+0x120>
  319454:	e795      	b.n	319382 <_ZN9Character12updatePhysicEi+0xaa>
  319456:	4650      	mov	r0, sl
  319458:	f765 ec9a 	blx	27ed90 <_stack+0x1fed90>
  31945c:	4978      	ldr	r1, [pc, #480]	(319640 <_ZN9Character12updatePhysicEi+0x368>)
  31945e:	f765 ee2a 	blx	27f0b4 <_stack+0x1ff0b4>
  319462:	2692      	movs	r6, #146
  319464:	00f6      	lsls	r6, r6, #3
  319466:	4977      	ldr	r1, [pc, #476]	(319644 <_ZN9Character12updatePhysicEi+0x36c>)
  319468:	4682      	mov	sl, r0
  31946a:	f765 ee90 	blx	27f18c <_stack+0x1ff18c>
  31946e:	59a1      	ldr	r1, [r4, r6]
  319470:	f765 edb4 	blx	27efdc <_stack+0x1fefdc>
  319474:	1c01      	adds	r1, r0, #0
  319476:	51a0      	str	r0, [r4, r6]
  319478:	4650      	mov	r0, sl
  31947a:	f765 ee88 	blx	27f18c <_stack+0x1ff18c>
  31947e:	4681      	mov	r9, r0
  319480:	1c20      	adds	r0, r4, #0
  319482:	f7f2 fe6f 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  319486:	2800      	cmp	r0, #0
  319488:	d033      	beq.n	3194f2 <_ZN9Character12updatePhysicEi+0x21a>
  31948a:	69a3      	ldr	r3, [r4, #24]
  31948c:	4969      	ldr	r1, [pc, #420]	(319634 <_ZN9Character12updatePhysicEi+0x35c>)
  31948e:	6898      	ldr	r0, [r3, #8]
  319490:	f765 ea08 	blx	27e8a4 <_stack+0x1fe8a4>
  319494:	1c06      	adds	r6, r0, #0
  319496:	2200      	movs	r2, #0
  319498:	2340      	movs	r3, #64
  31949a:	54fa      	strb	r2, [r7, r3]
  31949c:	6bb9      	ldr	r1, [r7, #56]
  31949e:	4648      	mov	r0, r9
  3194a0:	f765 ed9c 	blx	27efdc <_stack+0x1fefdc>
  3194a4:	4968      	ldr	r1, [pc, #416]	(319648 <_ZN9Character12updatePhysicEi+0x370>)
  3194a6:	4682      	mov	sl, r0
  3194a8:	f765 e9fc 	blx	27e8a4 <_stack+0x1fe8a4>
  3194ac:	1c01      	adds	r1, r0, #0
  3194ae:	1c30      	adds	r0, r6, #0
  3194b0:	f765 eb96 	blx	27ebe0 <_stack+0x1febe0>
  3194b4:	2800      	cmp	r0, #0
  3194b6:	d01f      	beq.n	3194f8 <_ZN9Character12updatePhysicEi+0x220>
  3194b8:	4b60      	ldr	r3, [pc, #384]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  3194ba:	58e3      	ldr	r3, [r4, r3]
  3194bc:	2b00      	cmp	r3, #0
  3194be:	d065      	beq.n	31958c <_ZN9Character12updatePhysicEi+0x2b4>
  3194c0:	4640      	mov	r0, r8
  3194c2:	2103      	movs	r1, #3
  3194c4:	f01c f8a8 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3194c8:	2800      	cmp	r0, #0
  3194ca:	d053      	beq.n	319574 <_ZN9Character12updatePhysicEi+0x29c>
  3194cc:	4b5b      	ldr	r3, [pc, #364]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  3194ce:	2202      	movs	r2, #2
  3194d0:	50e2      	str	r2, [r4, r3]
  3194d2:	2200      	movs	r2, #0
  3194d4:	2340      	movs	r3, #64
  3194d6:	6bb8      	ldr	r0, [r7, #56]
  3194d8:	54fa      	strb	r2, [r7, r3]
  3194da:	4649      	mov	r1, r9
  3194dc:	f765 ed7e 	blx	27efdc <_stack+0x1fefdc>
  3194e0:	2691      	movs	r6, #145
  3194e2:	63b8      	str	r0, [r7, #56]
  3194e4:	00f6      	lsls	r6, r6, #3
  3194e6:	59a0      	ldr	r0, [r4, r6]
  3194e8:	4649      	mov	r1, r9
  3194ea:	f765 e9dc 	blx	27e8a4 <_stack+0x1fe8a4>
  3194ee:	51a0      	str	r0, [r4, r6]
  3194f0:	e7a0      	b.n	319434 <_ZN9Character12updatePhysicEi+0x15c>
  3194f2:	4b4b      	ldr	r3, [pc, #300]	(319620 <_ZN9Character12updatePhysicEi+0x348>)
  3194f4:	58e6      	ldr	r6, [r4, r3]
  3194f6:	e7ce      	b.n	319496 <_ZN9Character12updatePhysicEi+0x1be>
  3194f8:	1c30      	adds	r0, r6, #0
  3194fa:	4651      	mov	r1, sl
  3194fc:	f765 eb70 	blx	27ebe0 <_stack+0x1febe0>
  319500:	2800      	cmp	r0, #0
  319502:	d004      	beq.n	31950e <_ZN9Character12updatePhysicEi+0x236>
  319504:	4b4d      	ldr	r3, [pc, #308]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  319506:	58e3      	ldr	r3, [r4, r3]
  319508:	1e5a      	subs	r2, r3, #1
  31950a:	2a01      	cmp	r2, #1
  31950c:	d9d6      	bls.n	3194bc <_ZN9Character12updatePhysicEi+0x1e4>
  31950e:	2392      	movs	r3, #146
  319510:	00db      	lsls	r3, r3, #3
  319512:	2100      	movs	r1, #0
  319514:	63be      	str	r6, [r7, #56]
  319516:	50e1      	str	r1, [r4, r3]
  319518:	2391      	movs	r3, #145
  31951a:	00db      	lsls	r3, r3, #3
  31951c:	58e6      	ldr	r6, [r4, r3]
  31951e:	1c30      	adds	r0, r6, #0
  319520:	f765 e98a 	blx	27e838 <_stack+0x1fe838>
  319524:	2800      	cmp	r0, #0
  319526:	d114      	bne.n	319552 <_ZN9Character12updatePhysicEi+0x27a>
  319528:	4b44      	ldr	r3, [pc, #272]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  31952a:	58e3      	ldr	r3, [r4, r3]
  31952c:	2b02      	cmp	r3, #2
  31952e:	d010      	beq.n	319552 <_ZN9Character12updatePhysicEi+0x27a>
  319530:	2b01      	cmp	r3, #1
  319532:	d00e      	beq.n	319552 <_ZN9Character12updatePhysicEi+0x27a>
  319534:	1c20      	adds	r0, r4, #0
  319536:	f7f2 fe15 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  31953a:	2800      	cmp	r0, #0
  31953c:	d132      	bne.n	3195a4 <_ZN9Character12updatePhysicEi+0x2cc>
  31953e:	2391      	movs	r3, #145
  319540:	00db      	lsls	r3, r3, #3
  319542:	2200      	movs	r2, #0
  319544:	50e2      	str	r2, [r4, r3]
  319546:	4a41      	ldr	r2, [pc, #260]	(31964c <_ZN9Character12updatePhysicEi+0x374>)
  319548:	2300      	movs	r3, #0
  31954a:	54a3      	strb	r3, [r4, r2]
  31954c:	4a3a      	ldr	r2, [pc, #232]	(319638 <_ZN9Character12updatePhysicEi+0x360>)
  31954e:	54a3      	strb	r3, [r4, r2]
  319550:	e770      	b.n	319434 <_ZN9Character12updatePhysicEi+0x15c>
  319552:	1c30      	adds	r0, r6, #0
  319554:	493e      	ldr	r1, [pc, #248]	(319650 <_ZN9Character12updatePhysicEi+0x378>)
  319556:	f765 ea12 	blx	27e97c <_stack+0x1fe97c>
  31955a:	2305      	movs	r3, #5
  31955c:	2800      	cmp	r0, #0
  31955e:	d106      	bne.n	31956e <_ZN9Character12updatePhysicEi+0x296>
  319560:	1c30      	adds	r0, r6, #0
  319562:	493c      	ldr	r1, [pc, #240]	(319654 <_ZN9Character12updatePhysicEi+0x37c>)
  319564:	f765 ea0a 	blx	27e97c <_stack+0x1fe97c>
  319568:	2800      	cmp	r0, #0
  31956a:	d11f      	bne.n	3195ac <_ZN9Character12updatePhysicEi+0x2d4>
  31956c:	2303      	movs	r3, #3
  31956e:	4a33      	ldr	r2, [pc, #204]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  319570:	50a3      	str	r3, [r4, r2]
  319572:	e7df      	b.n	319534 <_ZN9Character12updatePhysicEi+0x25c>
  319574:	4640      	mov	r0, r8
  319576:	2105      	movs	r1, #5
  319578:	f01c f84e 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31957c:	2800      	cmp	r0, #0
  31957e:	d1a5      	bne.n	3194cc <_ZN9Character12updatePhysicEi+0x1f4>
  319580:	4b2e      	ldr	r3, [pc, #184]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  319582:	58e3      	ldr	r3, [r4, r3]
  319584:	2b02      	cmp	r3, #2
  319586:	d000      	beq.n	31958a <_ZN9Character12updatePhysicEi+0x2b2>
  319588:	e754      	b.n	319434 <_ZN9Character12updatePhysicEi+0x15c>
  31958a:	e7a2      	b.n	3194d2 <_ZN9Character12updatePhysicEi+0x1fa>
  31958c:	1c20      	adds	r0, r4, #0
  31958e:	f7f2 ff6f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  319592:	2800      	cmp	r0, #0
  319594:	d130      	bne.n	3195f8 <_ZN9Character12updatePhysicEi+0x320>
  319596:	4b29      	ldr	r3, [pc, #164]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  319598:	2202      	movs	r2, #2
  31959a:	50e2      	str	r2, [r4, r3]
  31959c:	2201      	movs	r2, #1
  31959e:	3b2f      	subs	r3, #47
  3195a0:	54e2      	strb	r2, [r4, r3]
  3195a2:	e78d      	b.n	3194c0 <_ZN9Character12updatePhysicEi+0x1e8>
  3195a4:	1c20      	adds	r0, r4, #0
  3195a6:	f7f6 fccf 	bl	30ff48 <_ZN9Character21triggerBigWaterSplashEv>
  3195aa:	e7c8      	b.n	31953e <_ZN9Character12updatePhysicEi+0x266>
  3195ac:	4b23      	ldr	r3, [pc, #140]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  3195ae:	2204      	movs	r2, #4
  3195b0:	4920      	ldr	r1, [pc, #128]	(319634 <_ZN9Character12updatePhysicEi+0x35c>)
  3195b2:	50e2      	str	r2, [r4, r3]
  3195b4:	69a3      	ldr	r3, [r4, #24]
  3195b6:	6898      	ldr	r0, [r3, #8]
  3195b8:	f765 e974 	blx	27e8a4 <_stack+0x1fe8a4>
  3195bc:	4b18      	ldr	r3, [pc, #96]	(319620 <_ZN9Character12updatePhysicEi+0x348>)
  3195be:	1c01      	adds	r1, r0, #0
  3195c0:	58e0      	ldr	r0, [r4, r3]
  3195c2:	f765 e93a 	blx	27e838 <_stack+0x1fe838>
  3195c6:	2800      	cmp	r0, #0
  3195c8:	d0b4      	beq.n	319534 <_ZN9Character12updatePhysicEi+0x25c>
  3195ca:	2391      	movs	r3, #145
  3195cc:	00db      	lsls	r3, r3, #3
  3195ce:	58e0      	ldr	r0, [r4, r3]
  3195d0:	4920      	ldr	r1, [pc, #128]	(319654 <_ZN9Character12updatePhysicEi+0x37c>)
  3195d2:	f765 e968 	blx	27e8a4 <_stack+0x1fe8a4>
  3195d6:	491f      	ldr	r1, [pc, #124]	(319654 <_ZN9Character12updatePhysicEi+0x37c>)
  3195d8:	f765 edd8 	blx	27f18c <_stack+0x1ff18c>
  3195dc:	491e      	ldr	r1, [pc, #120]	(319658 <_ZN9Character12updatePhysicEi+0x380>)
  3195de:	f765 ed6a 	blx	27f0b4 <_stack+0x1ff0b4>
  3195e2:	f765 e9d8 	blx	27e994 <_stack+0x1fe994>
  3195e6:	6826      	ldr	r6, [r4, #0]
  3195e8:	23b8      	movs	r3, #184
  3195ea:	1c01      	adds	r1, r0, #0
  3195ec:	58f6      	ldr	r6, [r6, r3]
  3195ee:	1c20      	adds	r0, r4, #0
  3195f0:	2202      	movs	r2, #2
  3195f2:	2300      	movs	r3, #0
  3195f4:	47b0      	blx	r6
  3195f6:	e79d      	b.n	319534 <_ZN9Character12updatePhysicEi+0x25c>
  3195f8:	4640      	mov	r0, r8
  3195fa:	215d      	movs	r1, #93
  3195fc:	f01c f80c 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  319600:	2800      	cmp	r0, #0
  319602:	d02b      	beq.n	31965c <_ZN9Character12updatePhysicEi+0x384>
  319604:	4b0d      	ldr	r3, [pc, #52]	(31963c <_ZN9Character12updatePhysicEi+0x364>)
  319606:	2201      	movs	r2, #1
  319608:	50e2      	str	r2, [r4, r3]
  31960a:	e759      	b.n	3194c0 <_ZN9Character12updatePhysicEi+0x1e8>
  31960c:	00000584 	.word	0x00000584
  319610:	0035a88a 	.word	0x0035a88a
  319614:	00000665 	.word	0x00000665
  319618:	0000045a 	.word	0x0000045a
  31961c:	00000456 	.word	0x00000456
  319620:	0000054c 	.word	0x0000054c
  319624:	00000494 	.word	0x00000494
  319628:	0000045c 	.word	0x0000045c
  31962c:	000012ac 	.word	0x000012ac
  319630:	00000455 	.word	0x00000455
  319634:	430c0000 	.word	0x430c0000
  319638:	0000045d 	.word	0x0000045d
  31963c:	0000048c 	.word	0x0000048c
  319640:	447a0000 	.word	0x447a0000
  319644:	c4f52a8f 	.word	0xc4f52a8f
  319648:	42480000 	.word	0x42480000
  31964c:	000006f2 	.word	0x000006f2
  319650:	453b8000 	.word	0x453b8000
  319654:	43960000 	.word	0x43960000
  319658:	4528c000 	.word	0x4528c000
  31965c:	4640      	mov	r0, r8
  31965e:	215c      	movs	r1, #92
  319660:	f01b ffda 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  319664:	2800      	cmp	r0, #0
  319666:	d1cd      	bne.n	319604 <_ZN9Character12updatePhysicEi+0x32c>
  319668:	4640      	mov	r0, r8
  31966a:	217b      	movs	r1, #123
  31966c:	f01b ffd4 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  319670:	2800      	cmp	r0, #0
  319672:	d1c7      	bne.n	319604 <_ZN9Character12updatePhysicEi+0x32c>
  319674:	4640      	mov	r0, r8
  319676:	21a4      	movs	r1, #164
  319678:	f01b ffce 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31967c:	2800      	cmp	r0, #0
  31967e:	d1c1      	bne.n	319604 <_ZN9Character12updatePhysicEi+0x32c>
  319680:	4640      	mov	r0, r8
  319682:	2183      	movs	r1, #131
  319684:	f01b ffc8 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  319688:	2800      	cmp	r0, #0
  31968a:	d084      	beq.n	319596 <_ZN9Character12updatePhysicEi+0x2be>
  31968c:	e7ba      	b.n	319604 <_ZN9Character12updatePhysicEi+0x32c>
