/* _ZN9Character11lowerWeaponEb
 * Character::lowerWeapon(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64896
 * Address: 0x00317395  Size: 0x134
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64896
 * Status: analysis listing
 */

00317394 <_ZN9Character11lowerWeaponEb>:
  317394:	b570      	push	{r4, r5, r6, lr}
  317396:	23cf      	movs	r3, #207
  317398:	009b      	lsls	r3, r3, #2
  31739a:	1c04      	adds	r4, r0, #0
  31739c:	b084      	sub	sp, #16
  31739e:	58c0      	ldr	r0, [r0, r3]
  3173a0:	1c0d      	adds	r5, r1, #0
  3173a2:	f018 fd0f 	bl	32fdc4 <_ZN16AnimationManager15isFullAnimationEi>
  3173a6:	2800      	cmp	r0, #0
  3173a8:	d03b      	beq.n	317422 <_ZN9Character11lowerWeaponEb+0x8e>
  3173aa:	1c20      	adds	r0, r4, #0
  3173ac:	f777 f9d0 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3173b0:	1e06      	subs	r6, r0, #0
  3173b2:	d042      	beq.n	31743a <_ZN9Character11lowerWeaponEb+0xa6>
  3173b4:	6823      	ldr	r3, [r4, #0]
  3173b6:	2686      	movs	r6, #134
  3173b8:	0076      	lsls	r6, r6, #1
  3173ba:	599b      	ldr	r3, [r3, r6]
  3173bc:	1c20      	adds	r0, r4, #0
  3173be:	4798      	blx	r3
  3173c0:	f787 f8a0 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  3173c4:	2800      	cmp	r0, #0
  3173c6:	d051      	beq.n	31746c <_ZN9Character11lowerWeaponEb+0xd8>
  3173c8:	6822      	ldr	r2, [r4, #0]
  3173ca:	2386      	movs	r3, #134
  3173cc:	005b      	lsls	r3, r3, #1
  3173ce:	58d3      	ldr	r3, [r2, r3]
  3173d0:	1c20      	adds	r0, r4, #0
  3173d2:	4798      	blx	r3
  3173d4:	f02e feac 	bl	346130 <_ZNK7Vehicle9isStoppedEv>
  3173d8:	2800      	cmp	r0, #0
  3173da:	d060      	beq.n	31749e <_ZN9Character11lowerWeaponEb+0x10a>
  3173dc:	2106      	movs	r1, #6
  3173de:	6822      	ldr	r2, [r4, #0]
  3173e0:	9100      	str	r1, [sp, #0]
  3173e2:	217d      	movs	r1, #125
  3173e4:	9101      	str	r1, [sp, #4]
  3173e6:	23c4      	movs	r3, #196
  3173e8:	2100      	movs	r1, #0
  3173ea:	005b      	lsls	r3, r3, #1
  3173ec:	9102      	str	r1, [sp, #8]
  3173ee:	58d6      	ldr	r6, [r2, r3]
  3173f0:	22fe      	movs	r2, #254
  3173f2:	1c20      	adds	r0, r4, #0
  3173f4:	219f      	movs	r1, #159
  3173f6:	0592      	lsls	r2, r2, #22
  3173f8:	2300      	movs	r3, #0
  3173fa:	47b0      	blx	r6
  3173fc:	1c20      	adds	r0, r4, #0
  3173fe:	f7f7 fce1 	bl	30edc4 <_ZN9Character18updateSubAnimationEv>
  317402:	22d2      	movs	r2, #210
  317404:	2300      	movs	r3, #0
  317406:	00d2      	lsls	r2, r2, #3
  317408:	50a3      	str	r3, [r4, r2]
  31740a:	2295      	movs	r2, #149
  31740c:	00d2      	lsls	r2, r2, #3
  31740e:	54a3      	strb	r3, [r4, r2]
  317410:	4a2b      	ldr	r2, [pc, #172]	(3174c0 <_ZN9Character11lowerWeaponEb+0x12c>)
  317412:	54a3      	strb	r3, [r4, r2]
  317414:	2d00      	cmp	r5, #0
  317416:	d002      	beq.n	31741e <_ZN9Character11lowerWeaponEb+0x8a>
  317418:	32dc      	adds	r2, #220
  31741a:	32ff      	adds	r2, #255
  31741c:	50a3      	str	r3, [r4, r2]
  31741e:	b004      	add	sp, #16
  317420:	bd70      	pop	{r4, r5, r6, pc}
  317422:	1c20      	adds	r0, r4, #0
  317424:	302c      	adds	r0, #44
  317426:	2179      	movs	r1, #121
  317428:	f01e f8e6 	bl	3355f8 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  31742c:	2800      	cmp	r0, #0
  31742e:	d1e5      	bne.n	3173fc <_ZN9Character11lowerWeaponEb+0x68>
  317430:	1c20      	adds	r0, r4, #0
  317432:	217d      	movs	r1, #125
  317434:	f7f5 fa70 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  317438:	e7e0      	b.n	3173fc <_ZN9Character11lowerWeaponEb+0x68>
  31743a:	4b22      	ldr	r3, [pc, #136]	(3174c4 <_ZN9Character11lowerWeaponEb+0x130>)
  31743c:	58e3      	ldr	r3, [r4, r3]
  31743e:	03da      	lsls	r2, r3, #15
  317440:	d4b8      	bmi.n	3173b4 <_ZN9Character11lowerWeaponEb+0x20>
  317442:	1c20      	adds	r0, r4, #0
  317444:	f7f4 fe8e 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  317448:	2800      	cmp	r0, #0
  31744a:	d018      	beq.n	31747e <_ZN9Character11lowerWeaponEb+0xea>
  31744c:	6822      	ldr	r2, [r4, #0]
  31744e:	2106      	movs	r1, #6
  317450:	9100      	str	r1, [sp, #0]
  317452:	23c4      	movs	r3, #196
  317454:	217d      	movs	r1, #125
  317456:	9101      	str	r1, [sp, #4]
  317458:	005b      	lsls	r3, r3, #1
  31745a:	9602      	str	r6, [sp, #8]
  31745c:	58d6      	ldr	r6, [r2, r3]
  31745e:	22fe      	movs	r2, #254
  317460:	1c20      	adds	r0, r4, #0
  317462:	2186      	movs	r1, #134
  317464:	0592      	lsls	r2, r2, #22
  317466:	2300      	movs	r3, #0
  317468:	47b0      	blx	r6
  31746a:	e7c7      	b.n	3173fc <_ZN9Character11lowerWeaponEb+0x68>
  31746c:	6823      	ldr	r3, [r4, #0]
  31746e:	1c20      	adds	r0, r4, #0
  317470:	599b      	ldr	r3, [r3, r6]
  317472:	4798      	blx	r3
  317474:	f787 f852 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  317478:	2800      	cmp	r0, #0
  31747a:	d0bf      	beq.n	3173fc <_ZN9Character11lowerWeaponEb+0x68>
  31747c:	e7a4      	b.n	3173c8 <_ZN9Character11lowerWeaponEb+0x34>
  31747e:	6822      	ldr	r2, [r4, #0]
  317480:	2106      	movs	r1, #6
  317482:	9100      	str	r1, [sp, #0]
  317484:	23c4      	movs	r3, #196
  317486:	217d      	movs	r1, #125
  317488:	9101      	str	r1, [sp, #4]
  31748a:	9002      	str	r0, [sp, #8]
  31748c:	005b      	lsls	r3, r3, #1
  31748e:	58d6      	ldr	r6, [r2, r3]
  317490:	22fe      	movs	r2, #254
  317492:	1c20      	adds	r0, r4, #0
  317494:	2153      	movs	r1, #83
  317496:	0592      	lsls	r2, r2, #22
  317498:	2300      	movs	r3, #0
  31749a:	47b0      	blx	r6
  31749c:	e7ae      	b.n	3173fc <_ZN9Character11lowerWeaponEb+0x68>
  31749e:	6822      	ldr	r2, [r4, #0]
  3174a0:	2106      	movs	r1, #6
  3174a2:	9100      	str	r1, [sp, #0]
  3174a4:	23c4      	movs	r3, #196
  3174a6:	217d      	movs	r1, #125
  3174a8:	9101      	str	r1, [sp, #4]
  3174aa:	9002      	str	r0, [sp, #8]
  3174ac:	005b      	lsls	r3, r3, #1
  3174ae:	58d6      	ldr	r6, [r2, r3]
  3174b0:	22fe      	movs	r2, #254
  3174b2:	1c20      	adds	r0, r4, #0
  3174b4:	219c      	movs	r1, #156
  3174b6:	0592      	lsls	r2, r2, #22
  3174b8:	2300      	movs	r3, #0
  3174ba:	47b0      	blx	r6
  3174bc:	e79e      	b.n	3173fc <_ZN9Character11lowerWeaponEb+0x68>
  3174be:	46c0      	nop			(mov r8, r8)
  3174c0:	000004a9 	.word	0x000004a9
  3174c4:	00000584 	.word	0x00000584
