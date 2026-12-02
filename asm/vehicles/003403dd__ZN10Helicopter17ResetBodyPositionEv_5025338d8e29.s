/* _ZN10Helicopter17ResetBodyPositionEv
 * Helicopter::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63930
 * Address: 0x003403dd  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63930
 * Status: analysis listing
 */

003403dc <_ZN10Helicopter17ResetBodyPositionEv>:
  3403dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3403de:	465f      	mov	r7, fp
  3403e0:	4656      	mov	r6, sl
  3403e2:	464d      	mov	r5, r9
  3403e4:	4644      	mov	r4, r8
  3403e6:	b4f0      	push	{r4, r5, r6, r7}
  3403e8:	b091      	sub	sp, #68
  3403ea:	1c05      	adds	r5, r0, #0
  3403ec:	f75f f998 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  3403f0:	2800      	cmp	r0, #0
  3403f2:	d100      	bne.n	3403f6 <_ZN10Helicopter17ResetBodyPositionEv+0x1a>
  3403f4:	e086      	b.n	340504 <_ZN10Helicopter17ResetBodyPositionEv+0x128>
  3403f6:	ae0b      	add	r6, sp, #44
  3403f8:	2400      	movs	r4, #0
  3403fa:	6074      	str	r4, [r6, #4]
  3403fc:	60b4      	str	r4, [r6, #8]
  3403fe:	682b      	ldr	r3, [r5, #0]
  340400:	940b      	str	r4, [sp, #44]
  340402:	1c28      	adds	r0, r5, #0
  340404:	6e1b      	ldr	r3, [r3, #96]
  340406:	4798      	blx	r3
  340408:	1c31      	adds	r1, r6, #0
  34040a:	f765 fb71 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  34040e:	2394      	movs	r3, #148
  340410:	009b      	lsls	r3, r3, #2
  340412:	58eb      	ldr	r3, [r5, r3]
  340414:	a808      	add	r0, sp, #32
  340416:	1c29      	adds	r1, r5, #0
  340418:	469a      	mov	sl, r3
  34041a:	682b      	ldr	r3, [r5, #0]
  34041c:	af05      	add	r7, sp, #20
  34041e:	6ddb      	ldr	r3, [r3, #92]
  340420:	4798      	blx	r3
  340422:	9808      	ldr	r0, [sp, #32]
  340424:	493c      	ldr	r1, [pc, #240]	(340518 <_ZN10Helicopter17ResetBodyPositionEv+0x13c>)
  340426:	f73e ee46 	blx	27f0b4 <_stack+0x1ff0b4>
  34042a:	682b      	ldr	r3, [r5, #0]
  34042c:	4680      	mov	r8, r0
  34042e:	1c29      	adds	r1, r5, #0
  340430:	6ddb      	ldr	r3, [r3, #92]
  340432:	1c38      	adds	r0, r7, #0
  340434:	4798      	blx	r3
  340436:	6878      	ldr	r0, [r7, #4]
  340438:	4937      	ldr	r1, [pc, #220]	(340518 <_ZN10Helicopter17ResetBodyPositionEv+0x13c>)
  34043a:	f73e ee3c 	blx	27f0b4 <_stack+0x1ff0b4>
  34043e:	af0e      	add	r7, sp, #56
  340440:	4642      	mov	r2, r8
  340442:	920e      	str	r2, [sp, #56]
  340444:	6078      	str	r0, [r7, #4]
  340446:	68b0      	ldr	r0, [r6, #8]
  340448:	4934      	ldr	r1, [pc, #208]	(34051c <_ZN10Helicopter17ResetBodyPositionEv+0x140>)
  34044a:	f73e eea0 	blx	27f18c <_stack+0x1ff18c>
  34044e:	1c39      	adds	r1, r7, #0
  340450:	1c02      	adds	r2, r0, #0
  340452:	4650      	mov	r0, sl
  340454:	f227 f886 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  340458:	1c28      	adds	r0, r5, #0
  34045a:	f006 f9a3 	bl	3467a4 <_ZN7Vehicle16resetPreviousPosEv>
  34045e:	682b      	ldr	r3, [r5, #0]
  340460:	ae02      	add	r6, sp, #8
  340462:	1c30      	adds	r0, r6, #0
  340464:	6ddb      	ldr	r3, [r3, #92]
  340466:	1c29      	adds	r1, r5, #0
  340468:	4798      	blx	r3
  34046a:	2384      	movs	r3, #132
  34046c:	68b6      	ldr	r6, [r6, #8]
  34046e:	58e8      	ldr	r0, [r5, r3]
  340470:	9601      	str	r6, [sp, #4]
  340472:	2800      	cmp	r0, #0
  340474:	dd4d      	ble.n	340512 <_ZN10Helicopter17ResetBodyPositionEv+0x136>
  340476:	2388      	movs	r3, #136
  340478:	2600      	movs	r6, #0
  34047a:	46a2      	mov	sl, r4
  34047c:	46a1      	mov	r9, r4
  34047e:	2700      	movs	r7, #0
  340480:	469b      	mov	fp, r3
  340482:	465a      	mov	r2, fp
  340484:	58ac      	ldr	r4, [r5, r2]
  340486:	22a0      	movs	r2, #160
  340488:	3701      	adds	r7, #1
  34048a:	19a4      	adds	r4, r4, r6
  34048c:	6820      	ldr	r0, [r4, #0]
  34048e:	3648      	adds	r6, #72
  340490:	6803      	ldr	r3, [r0, #0]
  340492:	589b      	ldr	r3, [r3, r2]
  340494:	4798      	blx	r3
  340496:	6801      	ldr	r1, [r0, #0]
  340498:	6840      	ldr	r0, [r0, #4]
  34049a:	2300      	movs	r3, #0
  34049c:	6223      	str	r3, [r4, #32]
  34049e:	61a1      	str	r1, [r4, #24]
  3404a0:	61e0      	str	r0, [r4, #28]
  3404a2:	9a01      	ldr	r2, [sp, #4]
  3404a4:	4680      	mov	r8, r0
  3404a6:	4648      	mov	r0, r9
  3404a8:	6162      	str	r2, [r4, #20]
  3404aa:	f73e ed98 	blx	27efdc <_stack+0x1fefdc>
  3404ae:	4641      	mov	r1, r8
  3404b0:	4681      	mov	r9, r0
  3404b2:	4650      	mov	r0, sl
  3404b4:	f73e ed92 	blx	27efdc <_stack+0x1fefdc>
  3404b8:	2384      	movs	r3, #132
  3404ba:	4682      	mov	sl, r0
  3404bc:	58e8      	ldr	r0, [r5, r3]
  3404be:	42b8      	cmp	r0, r7
  3404c0:	dcdf      	bgt.n	340482 <_ZN10Helicopter17ResetBodyPositionEv+0xa6>
  3404c2:	f73e ec66 	blx	27ed90 <_stack+0x1fed90>
  3404c6:	1c01      	adds	r1, r0, #0
  3404c8:	20fe      	movs	r0, #254
  3404ca:	0580      	lsls	r0, r0, #22
  3404cc:	f73e edf2 	blx	27f0b4 <_stack+0x1ff0b4>
  3404d0:	1c06      	adds	r6, r0, #0
  3404d2:	1c31      	adds	r1, r6, #0
  3404d4:	4648      	mov	r0, r9
  3404d6:	f73e ee5a 	blx	27f18c <_stack+0x1ff18c>
  3404da:	248e      	movs	r4, #142
  3404dc:	00a4      	lsls	r4, r4, #2
  3404de:	5128      	str	r0, [r5, r4]
  3404e0:	1c31      	adds	r1, r6, #0
  3404e2:	4650      	mov	r0, sl
  3404e4:	f73e ee52 	blx	27f18c <_stack+0x1ff18c>
  3404e8:	248f      	movs	r4, #143
  3404ea:	00a4      	lsls	r4, r4, #2
  3404ec:	5128      	str	r0, [r5, r4]
  3404ee:	2100      	movs	r1, #0
  3404f0:	1c30      	adds	r0, r6, #0
  3404f2:	f73e ee4c 	blx	27f18c <_stack+0x1ff18c>
  3404f6:	4a0a      	ldr	r2, [pc, #40]	(340520 <_ZN10Helicopter17ResetBodyPositionEv+0x144>)
  3404f8:	2490      	movs	r4, #144
  3404fa:	23ff      	movs	r3, #255
  3404fc:	00a4      	lsls	r4, r4, #2
  3404fe:	009b      	lsls	r3, r3, #2
  340500:	5128      	str	r0, [r5, r4]
  340502:	50ea      	str	r2, [r5, r3]
  340504:	b011      	add	sp, #68
  340506:	bc3c      	pop	{r2, r3, r4, r5}
  340508:	4690      	mov	r8, r2
  34050a:	4699      	mov	r9, r3
  34050c:	46a2      	mov	sl, r4
  34050e:	46ab      	mov	fp, r5
  340510:	bdf0      	pop	{r4, r5, r6, r7, pc}
  340512:	46a2      	mov	sl, r4
  340514:	46a1      	mov	r9, r4
  340516:	e7d4      	b.n	3404c2 <_ZN10Helicopter17ResetBodyPositionEv+0xe6>
  340518:	42c80000 	.word	0x42c80000
  34051c:	bc8efa35 	.word	0xbc8efa35
  340520:	447a0000 	.word	0x447a0000
