/* _ZN18SideMissionManager4drawEv
 * SideMissionManager::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47747
 * Address: 0x002e4325  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47747
 * Status: analysis listing
 */

002e4324 <_ZN18SideMissionManager4drawEv>:
  2e4324:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e4326:	4657      	mov	r7, sl
  2e4328:	464e      	mov	r6, r9
  2e432a:	4645      	mov	r5, r8
  2e432c:	b4e0      	push	{r5, r6, r7}
  2e432e:	4c33      	ldr	r4, [pc, #204]	(2e43fc <_ZN18SideMissionManager4drawEv+0xd8>)
  2e4330:	4d33      	ldr	r5, [pc, #204]	(2e4400 <_ZN18SideMissionManager4drawEv+0xdc>)
  2e4332:	b086      	sub	sp, #24
  2e4334:	447c      	add	r4, pc
  2e4336:	5963      	ldr	r3, [r4, r5]
  2e4338:	681b      	ldr	r3, [r3, #0]
  2e433a:	9305      	str	r3, [sp, #20]
  2e433c:	4b31      	ldr	r3, [pc, #196]	(2e4404 <_ZN18SideMissionManager4drawEv+0xe0>)
  2e433e:	58e6      	ldr	r6, [r4, r3]
  2e4340:	6833      	ldr	r3, [r6, #0]
  2e4342:	2b00      	cmp	r3, #0
  2e4344:	d022      	beq.n	2e438c <_ZN18SideMissionManager4drawEv+0x68>
  2e4346:	f7e9 fd07 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2e434a:	6840      	ldr	r0, [r0, #4]
  2e434c:	f000 fd00 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  2e4350:	2804      	cmp	r0, #4
  2e4352:	d01b      	beq.n	2e438c <_ZN18SideMissionManager4drawEv+0x68>
  2e4354:	f7ff ffd4 	bl	2e4300 <_ZN18SideMissionManager15isInSideMissionEv>
  2e4358:	2800      	cmp	r0, #0
  2e435a:	d009      	beq.n	2e4370 <_ZN18SideMissionManager4drawEv+0x4c>
  2e435c:	6830      	ldr	r0, [r6, #0]
  2e435e:	f7ff f9dd 	bl	2e371c <_ZN11SideMission8getTimerEv>
  2e4362:	1e06      	subs	r6, r0, #0
  2e4364:	db04      	blt.n	2e4370 <_ZN18SideMissionManager4drawEv+0x4c>
  2e4366:	4b28      	ldr	r3, [pc, #160]	(2e4408 <_ZN18SideMissionManager4drawEv+0xe4>)
  2e4368:	58e3      	ldr	r3, [r4, r3]
  2e436a:	781b      	ldrb	r3, [r3, #0]
  2e436c:	2b00      	cmp	r3, #0
  2e436e:	d018      	beq.n	2e43a2 <_ZN18SideMissionManager4drawEv+0x7e>
  2e4370:	f071 fdb4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e4374:	2110      	movs	r1, #16
  2e4376:	f070 fb1d 	bl	3549b4 <_ZNK11MenuManager7getTextENS_5eTextE>
  2e437a:	2800      	cmp	r0, #0
  2e437c:	d006      	beq.n	2e438c <_ZN18SideMissionManager4drawEv+0x68>
  2e437e:	f071 fdad 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e4382:	2110      	movs	r1, #16
  2e4384:	2200      	movs	r2, #0
  2e4386:	2300      	movs	r3, #0
  2e4388:	f070 fd3e 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e438c:	5963      	ldr	r3, [r4, r5]
  2e438e:	9a05      	ldr	r2, [sp, #20]
  2e4390:	681b      	ldr	r3, [r3, #0]
  2e4392:	429a      	cmp	r2, r3
  2e4394:	d12f      	bne.n	2e43f6 <_ZN18SideMissionManager4drawEv+0xd2>
  2e4396:	b006      	add	sp, #24
  2e4398:	bc1c      	pop	{r2, r3, r4}
  2e439a:	4690      	mov	r8, r2
  2e439c:	4699      	mov	r9, r3
  2e439e:	46a2      	mov	sl, r4
  2e43a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e43a2:	4b1a      	ldr	r3, [pc, #104]	(2e440c <_ZN18SideMissionManager4drawEv+0xe8>)
  2e43a4:	1c30      	adds	r0, r6, #0
  2e43a6:	491a      	ldr	r1, [pc, #104]	(2e4410 <_ZN18SideMissionManager4drawEv+0xec>)
  2e43a8:	191b      	adds	r3, r3, r4
  2e43aa:	4698      	mov	r8, r3
  2e43ac:	f79a ea26 	blx	27e7fc <_stack+0x1fe7fc>
  2e43b0:	21fa      	movs	r1, #250
  2e43b2:	4682      	mov	sl, r0
  2e43b4:	0089      	lsls	r1, r1, #2
  2e43b6:	1c30      	adds	r0, r6, #0
  2e43b8:	f79a ea20 	blx	27e7fc <_stack+0x1fe7fc>
  2e43bc:	213c      	movs	r1, #60
  2e43be:	f79a ecb8 	blx	27ed30 <_stack+0x1fed30>
  2e43c2:	4689      	mov	r9, r1
  2e43c4:	21fa      	movs	r1, #250
  2e43c6:	1c30      	adds	r0, r6, #0
  2e43c8:	0089      	lsls	r1, r1, #2
  2e43ca:	f79a ecb2 	blx	27ed30 <_stack+0x1fed30>
  2e43ce:	1c08      	adds	r0, r1, #0
  2e43d0:	210a      	movs	r1, #10
  2e43d2:	f79a ea14 	blx	27e7fc <_stack+0x1fe7fc>
  2e43d6:	af02      	add	r7, sp, #8
  2e43d8:	4641      	mov	r1, r8
  2e43da:	4652      	mov	r2, sl
  2e43dc:	464b      	mov	r3, r9
  2e43de:	9000      	str	r0, [sp, #0]
  2e43e0:	1c38      	adds	r0, r7, #0
  2e43e2:	f79a ed7e 	blx	27eee0 <_stack+0x1feee0>
  2e43e6:	f071 fd79 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e43ea:	2110      	movs	r1, #16
  2e43ec:	1c3a      	adds	r2, r7, #0
  2e43ee:	2300      	movs	r3, #0
  2e43f0:	f070 fd0a 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e43f4:	e7ca      	b.n	2e438c <_ZN18SideMissionManager4drawEv+0x68>
  2e43f6:	f79a ea2c 	blx	27e850 <_stack+0x1fe850>
  2e43fa:	46c0      	nop			(mov r8, r8)
  2e43fc:	0038f850 	.word	0x0038f850
  2e4400:	00002ec8 	.word	0x00002ec8
  2e4404:	00001bf4 	.word	0x00001bf4
  2e4408:	00000b18 	.word	0x00000b18
  2e440c:	fff47ee4 	.word	0xfff47ee4
  2e4410:	0000ea60 	.word	0x0000ea60
