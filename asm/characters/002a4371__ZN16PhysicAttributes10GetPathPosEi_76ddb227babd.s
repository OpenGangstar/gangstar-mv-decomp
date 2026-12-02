/* _ZN16PhysicAttributes10GetPathPosEi
 * PhysicAttributes::GetPathPos(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53281
 * Address: 0x002a4371  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53281
 * Status: analysis listing
 */

002a4370 <_ZN16PhysicAttributes10GetPathPosEi>:
  2a4370:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a4372:	465f      	mov	r7, fp
  2a4374:	4656      	mov	r6, sl
  2a4376:	464d      	mov	r5, r9
  2a4378:	4644      	mov	r4, r8
  2a437a:	b4f0      	push	{r4, r5, r6, r7}
  2a437c:	1c04      	adds	r4, r0, #0
  2a437e:	6d48      	ldr	r0, [r1, #84]
  2a4380:	4d47      	ldr	r5, [pc, #284]	(2a44a0 <_ZN16PhysicAttributes10GetPathPosEi+0x130>)
  2a4382:	b089      	sub	sp, #36
  2a4384:	3801      	subs	r0, #1
  2a4386:	447d      	add	r5, pc
  2a4388:	4290      	cmp	r0, r2
  2a438a:	dc0d      	bgt.n	2a43a8 <_ZN16PhysicAttributes10GetPathPosEi+0x38>
  2a438c:	4290      	cmp	r0, r2
  2a438e:	d047      	beq.n	2a4420 <_ZN16PhysicAttributes10GetPathPosEi+0xb0>
  2a4390:	2300      	movs	r3, #0
  2a4392:	6023      	str	r3, [r4, #0]
  2a4394:	6063      	str	r3, [r4, #4]
  2a4396:	60a3      	str	r3, [r4, #8]
  2a4398:	b009      	add	sp, #36
  2a439a:	1c20      	adds	r0, r4, #0
  2a439c:	bc3c      	pop	{r2, r3, r4, r5}
  2a439e:	4690      	mov	r8, r2
  2a43a0:	4699      	mov	r9, r3
  2a43a2:	46a2      	mov	sl, r4
  2a43a4:	46ab      	mov	fp, r5
  2a43a6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a43a8:	6bce      	ldr	r6, [r1, #60]
  2a43aa:	0051      	lsls	r1, r2, #1
  2a43ac:	1889      	adds	r1, r1, r2
  2a43ae:	00c9      	lsls	r1, r1, #3
  2a43b0:	1871      	adds	r1, r6, r1
  2a43b2:	8848      	ldrh	r0, [r1, #2]
  2a43b4:	3201      	adds	r2, #1
  2a43b6:	9001      	str	r0, [sp, #4]
  2a43b8:	0050      	lsls	r0, r2, #1
  2a43ba:	1882      	adds	r2, r0, r2
  2a43bc:	00d0      	lsls	r0, r2, #3
  2a43be:	4a39      	ldr	r2, [pc, #228]	(2a44a4 <_ZN16PhysicAttributes10GetPathPosEi+0x134>)
  2a43c0:	1830      	adds	r0, r6, r0
  2a43c2:	8807      	ldrh	r7, [r0, #0]
  2a43c4:	58aa      	ldr	r2, [r5, r2]
  2a43c6:	9e01      	ldr	r6, [sp, #4]
  2a43c8:	8840      	ldrh	r0, [r0, #2]
  2a43ca:	6812      	ldr	r2, [r2, #0]
  2a43cc:	8809      	ldrh	r1, [r1, #0]
  2a43ce:	00b5      	lsls	r5, r6, #2
  2a43d0:	0080      	lsls	r0, r0, #2
  2a43d2:	58ad      	ldr	r5, [r5, r2]
  2a43d4:	5880      	ldr	r0, [r0, r2]
  2a43d6:	004a      	lsls	r2, r1, #1
  2a43d8:	4694      	mov	ip, r2
  2a43da:	007a      	lsls	r2, r7, #1
  2a43dc:	46ab      	mov	fp, r5
  2a43de:	2600      	movs	r6, #0
  2a43e0:	1880      	adds	r0, r0, r2
  2a43e2:	4665      	mov	r5, ip
  2a43e4:	469c      	mov	ip, r3
  2a43e6:	1c23      	adds	r3, r4, #0
  2a43e8:	468a      	mov	sl, r1
  2a43ea:	4681      	mov	r9, r0
  2a43ec:	1c34      	adds	r4, r6, #0
  2a43ee:	4698      	mov	r8, r3
  2a43f0:	465a      	mov	r2, fp
  2a43f2:	4650      	mov	r0, sl
  2a43f4:	5b57      	ldrh	r7, [r2, r5]
  2a43f6:	1833      	adds	r3, r6, r0
  2a43f8:	464a      	mov	r2, r9
  2a43fa:	2100      	movs	r1, #0
  2a43fc:	8810      	ldrh	r0, [r2, #0]
  2a43fe:	42b8      	cmp	r0, r7
  2a4400:	d009      	beq.n	2a4416 <_ZN16PhysicAttributes10GetPathPosEi+0xa6>
  2a4402:	3101      	adds	r1, #1
  2a4404:	3202      	adds	r2, #2
  2a4406:	2903      	cmp	r1, #3
  2a4408:	d1f8      	bne.n	2a43fc <_ZN16PhysicAttributes10GetPathPosEi+0x8c>
  2a440a:	3601      	adds	r6, #1
  2a440c:	3502      	adds	r5, #2
  2a440e:	2e03      	cmp	r6, #3
  2a4410:	d1ee      	bne.n	2a43f0 <_ZN16PhysicAttributes10GetPathPosEi+0x80>
  2a4412:	4644      	mov	r4, r8
  2a4414:	e7bc      	b.n	2a4390 <_ZN16PhysicAttributes10GetPathPosEi+0x20>
  2a4416:	2c00      	cmp	r4, #0
  2a4418:	d109      	bne.n	2a442e <_ZN16PhysicAttributes10GetPathPosEi+0xbe>
  2a441a:	469c      	mov	ip, r3
  2a441c:	2401      	movs	r4, #1
  2a441e:	e7f0      	b.n	2a4402 <_ZN16PhysicAttributes10GetPathPosEi+0x92>
  2a4420:	6c8b      	ldr	r3, [r1, #72]
  2a4422:	6023      	str	r3, [r4, #0]
  2a4424:	6ccb      	ldr	r3, [r1, #76]
  2a4426:	6063      	str	r3, [r4, #4]
  2a4428:	6d0b      	ldr	r3, [r1, #80]
  2a442a:	60a3      	str	r3, [r4, #8]
  2a442c:	e7b4      	b.n	2a4398 <_ZN16PhysicAttributes10GetPathPosEi+0x28>
  2a442e:	af05      	add	r7, sp, #20
  2a4430:	1c1d      	adds	r5, r3, #0
  2a4432:	4662      	mov	r2, ip
  2a4434:	ae02      	add	r6, sp, #8
  2a4436:	1c38      	adds	r0, r7, #0
  2a4438:	9901      	ldr	r1, [sp, #4]
  2a443a:	f7fe fdd9 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2a443e:	1c2a      	adds	r2, r5, #0
  2a4440:	1c30      	adds	r0, r6, #0
  2a4442:	9901      	ldr	r1, [sp, #4]
  2a4444:	f7fe fdd4 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2a4448:	9902      	ldr	r1, [sp, #8]
  2a444a:	9805      	ldr	r0, [sp, #20]
  2a444c:	f7da edc6 	blx	27efdc <_stack+0x1fefdc>
  2a4450:	21fc      	movs	r1, #252
  2a4452:	0589      	lsls	r1, r1, #22
  2a4454:	f7da ee9a 	blx	27f18c <_stack+0x1ff18c>
  2a4458:	6871      	ldr	r1, [r6, #4]
  2a445a:	1c05      	adds	r5, r0, #0
  2a445c:	6878      	ldr	r0, [r7, #4]
  2a445e:	f7da edbe 	blx	27efdc <_stack+0x1fefdc>
  2a4462:	21fc      	movs	r1, #252
  2a4464:	0589      	lsls	r1, r1, #22
  2a4466:	f7da ee92 	blx	27f18c <_stack+0x1ff18c>
  2a446a:	4644      	mov	r4, r8
  2a446c:	68b1      	ldr	r1, [r6, #8]
  2a446e:	4680      	mov	r8, r0
  2a4470:	68b8      	ldr	r0, [r7, #8]
  2a4472:	f7da edb4 	blx	27efdc <_stack+0x1fefdc>
  2a4476:	21fc      	movs	r1, #252
  2a4478:	0589      	lsls	r1, r1, #22
  2a447a:	f7da ee88 	blx	27f18c <_stack+0x1ff18c>
  2a447e:	2100      	movs	r1, #0
  2a4480:	1c06      	adds	r6, r0, #0
  2a4482:	1c28      	adds	r0, r5, #0
  2a4484:	f7da edaa 	blx	27efdc <_stack+0x1fefdc>
  2a4488:	2100      	movs	r1, #0
  2a448a:	6020      	str	r0, [r4, #0]
  2a448c:	4640      	mov	r0, r8
  2a448e:	f7da eda6 	blx	27efdc <_stack+0x1fefdc>
  2a4492:	4905      	ldr	r1, [pc, #20]	(2a44a8 <_ZN16PhysicAttributes10GetPathPosEi+0x138>)
  2a4494:	6060      	str	r0, [r4, #4]
  2a4496:	1c30      	adds	r0, r6, #0
  2a4498:	f7da eda0 	blx	27efdc <_stack+0x1fefdc>
  2a449c:	60a0      	str	r0, [r4, #8]
  2a449e:	e77b      	b.n	2a4398 <_ZN16PhysicAttributes10GetPathPosEi+0x28>
  2a44a0:	003cf7fe 	.word	0x003cf7fe
  2a44a4:	000024c4 	.word	0x000024c4
  2a44a8:	40400000 	.word	0x40400000
