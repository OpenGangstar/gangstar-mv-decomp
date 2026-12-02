/* _ZN14ScriptCommands12ObjectEnable5setupEv
 * ScriptCommands::ObjectEnable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58781
 * Address: 0x002f3479  Size: 0x118
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58781
 * Status: analysis listing
 */

002f3478 <_ZN14ScriptCommands12ObjectEnable5setupEv>:
  2f3478:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f347a:	4657      	mov	r7, sl
  2f347c:	464e      	mov	r6, r9
  2f347e:	4645      	mov	r5, r8
  2f3480:	b4e0      	push	{r5, r6, r7}
  2f3482:	1c06      	adds	r6, r0, #0
  2f3484:	b08c      	sub	sp, #48
  2f3486:	69f1      	ldr	r1, [r6, #28]
  2f3488:	6840      	ldr	r0, [r0, #4]
  2f348a:	f7f4 fcf5 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f348e:	6873      	ldr	r3, [r6, #4]
  2f3490:	1c04      	adds	r4, r0, #0
  2f3492:	6158      	str	r0, [r3, #20]
  2f3494:	6870      	ldr	r0, [r6, #4]
  2f3496:	6971      	ldr	r1, [r6, #20]
  2f3498:	f7f4 fcee 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f349c:	1c05      	adds	r5, r0, #0
  2f349e:	1c20      	adds	r0, r4, #0
  2f34a0:	f7ac f93e 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2f34a4:	2800      	cmp	r0, #0
  2f34a6:	d058      	beq.n	2f355a <_ZN14ScriptCommands12ObjectEnable5setupEv+0xe2>
  2f34a8:	88a3      	ldrh	r3, [r4, #4]
  2f34aa:	051a      	lsls	r2, r3, #20
  2f34ac:	d450      	bmi.n	2f3550 <_ZN14ScriptCommands12ObjectEnable5setupEv+0xd8>
  2f34ae:	4a36      	ldr	r2, [pc, #216]	(2f3588 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x110>)
  2f34b0:	1c20      	adds	r0, r4, #0
  2f34b2:	4013      	ands	r3, r2
  2f34b4:	6822      	ldr	r2, [r4, #0]
  2f34b6:	80a3      	strh	r3, [r4, #4]
  2f34b8:	23a8      	movs	r3, #168
  2f34ba:	58d3      	ldr	r3, [r2, r3]
  2f34bc:	4798      	blx	r3
  2f34be:	6823      	ldr	r3, [r4, #0]
  2f34c0:	1c28      	adds	r0, r5, #0
  2f34c2:	6f5f      	ldr	r7, [r3, #116]
  2f34c4:	682b      	ldr	r3, [r5, #0]
  2f34c6:	6e1b      	ldr	r3, [r3, #96]
  2f34c8:	4798      	blx	r3
  2f34ca:	1c01      	adds	r1, r0, #0
  2f34cc:	1c20      	adds	r0, r4, #0
  2f34ce:	47b8      	blx	r7
  2f34d0:	6823      	ldr	r3, [r4, #0]
  2f34d2:	af09      	add	r7, sp, #36
  2f34d4:	1c38      	adds	r0, r7, #0
  2f34d6:	6edb      	ldr	r3, [r3, #108]
  2f34d8:	1c29      	adds	r1, r5, #0
  2f34da:	4698      	mov	r8, r3
  2f34dc:	682b      	ldr	r3, [r5, #0]
  2f34de:	6ddb      	ldr	r3, [r3, #92]
  2f34e0:	4798      	blx	r3
  2f34e2:	1c39      	adds	r1, r7, #0
  2f34e4:	1c20      	adds	r0, r4, #0
  2f34e6:	47c0      	blx	r8
  2f34e8:	69a3      	ldr	r3, [r4, #24]
  2f34ea:	1c28      	adds	r0, r5, #0
  2f34ec:	af06      	add	r7, sp, #24
  2f34ee:	4698      	mov	r8, r3
  2f34f0:	682b      	ldr	r3, [r5, #0]
  2f34f2:	6d5b      	ldr	r3, [r3, #84]
  2f34f4:	4798      	blx	r3
  2f34f6:	682b      	ldr	r3, [r5, #0]
  2f34f8:	4682      	mov	sl, r0
  2f34fa:	1c28      	adds	r0, r5, #0
  2f34fc:	6d9b      	ldr	r3, [r3, #88]
  2f34fe:	4798      	blx	r3
  2f3500:	6823      	ldr	r3, [r4, #0]
  2f3502:	4681      	mov	r9, r0
  2f3504:	1c21      	adds	r1, r4, #0
  2f3506:	6ddb      	ldr	r3, [r3, #92]
  2f3508:	1c38      	adds	r0, r7, #0
  2f350a:	4798      	blx	r3
  2f350c:	4640      	mov	r0, r8
  2f350e:	4651      	mov	r1, sl
  2f3510:	464a      	mov	r2, r9
  2f3512:	1c3b      	adds	r3, r7, #0
  2f3514:	f7bc fb06 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  2f3518:	1c20      	adds	r0, r4, #0
  2f351a:	f7aa f991 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f351e:	2800      	cmp	r0, #0
  2f3520:	d006      	beq.n	2f3530 <_ZN14ScriptCommands12ObjectEnable5setupEv+0xb8>
  2f3522:	4b1a      	ldr	r3, [pc, #104]	(2f358c <_ZN14ScriptCommands12ObjectEnable5setupEv+0x114>)
  2f3524:	2100      	movs	r1, #0
  2f3526:	58e0      	ldr	r0, [r4, r3]
  2f3528:	f78b e986 	blx	27e838 <_stack+0x1fe838>
  2f352c:	2800      	cmp	r0, #0
  2f352e:	d116      	bne.n	2f355e <_ZN14ScriptCommands12ObjectEnable5setupEv+0xe6>
  2f3530:	1c20      	adds	r0, r4, #0
  2f3532:	f7aa f985 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f3536:	2800      	cmp	r0, #0
  2f3538:	d004      	beq.n	2f3544 <_ZN14ScriptCommands12ObjectEnable5setupEv+0xcc>
  2f353a:	2220      	movs	r2, #32
  2f353c:	5cb2      	ldrb	r2, [r6, r2]
  2f353e:	2398      	movs	r3, #152
  2f3540:	00db      	lsls	r3, r3, #3
  2f3542:	54e2      	strb	r2, [r4, r3]
  2f3544:	b00c      	add	sp, #48
  2f3546:	bc1c      	pop	{r2, r3, r4}
  2f3548:	4690      	mov	r8, r2
  2f354a:	4699      	mov	r9, r3
  2f354c:	46a2      	mov	sl, r4
  2f354e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f3550:	6822      	ldr	r2, [r4, #0]
  2f3552:	23ac      	movs	r3, #172
  2f3554:	1c20      	adds	r0, r4, #0
  2f3556:	58d3      	ldr	r3, [r2, r3]
  2f3558:	4798      	blx	r3
  2f355a:	88a3      	ldrh	r3, [r4, #4]
  2f355c:	e7a7      	b.n	2f34ae <_ZN14ScriptCommands12ObjectEnable5setupEv+0x36>
  2f355e:	682b      	ldr	r3, [r5, #0]
  2f3560:	af03      	add	r7, sp, #12
  2f3562:	1c29      	adds	r1, r5, #0
  2f3564:	1c38      	adds	r0, r7, #0
  2f3566:	6ddb      	ldr	r3, [r3, #92]
  2f3568:	4798      	blx	r3
  2f356a:	682b      	ldr	r3, [r5, #0]
  2f356c:	1c28      	adds	r0, r5, #0
  2f356e:	6e1b      	ldr	r3, [r3, #96]
  2f3570:	4798      	blx	r3
  2f3572:	6883      	ldr	r3, [r0, #8]
  2f3574:	1c39      	adds	r1, r7, #0
  2f3576:	9300      	str	r3, [sp, #0]
  2f3578:	68c3      	ldr	r3, [r0, #12]
  2f357a:	9301      	str	r3, [sp, #4]
  2f357c:	6802      	ldr	r2, [r0, #0]
  2f357e:	6843      	ldr	r3, [r0, #4]
  2f3580:	1c20      	adds	r0, r4, #0
  2f3582:	f01a faa5 	bl	30dad0 <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE>
  2f3586:	e7d3      	b.n	2f3530 <_ZN14ScriptCommands12ObjectEnable5setupEv+0xb8>
  2f3588:	fffff7ff 	.word	0xfffff7ff
  2f358c:	0000063c 	.word	0x0000063c
