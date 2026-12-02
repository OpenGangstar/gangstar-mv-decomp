/* _ZN4Path11addWaypointEN6glitch4core8vector3dIfEE
 * Path::addWaypoint(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71370
 * Address: 0x00327299  Size: 0x1bc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71370
 * Status: analysis listing
 */

00327298 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE>:
  327298:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32729a:	4657      	mov	r7, sl
  32729c:	4646      	mov	r6, r8
  32729e:	b4c0      	push	{r6, r7}
  3272a0:	6e83      	ldr	r3, [r0, #104]
  3272a2:	6ec6      	ldr	r6, [r0, #108]
  3272a4:	4a68      	ldr	r2, [pc, #416]	(327448 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1b0>)
  3272a6:	1c04      	adds	r4, r0, #0
  3272a8:	1af6      	subs	r6, r6, r3
  3272aa:	10b6      	asrs	r6, r6, #2
  3272ac:	4356      	muls	r6, r2
  3272ae:	1c0d      	adds	r5, r1, #0
  3272b0:	2700      	movs	r7, #0
  3272b2:	2e00      	cmp	r6, #0
  3272b4:	d119      	bne.n	3272ea <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x52>
  3272b6:	6fa6      	ldr	r6, [r4, #120]
  3272b8:	6fe3      	ldr	r3, [r4, #124]
  3272ba:	429e      	cmp	r6, r3
  3272bc:	d100      	bne.n	3272c0 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x28>
  3272be:	e09d      	b.n	3273fc <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x164>
  3272c0:	6037      	str	r7, [r6, #0]
  3272c2:	6fa3      	ldr	r3, [r4, #120]
  3272c4:	3304      	adds	r3, #4
  3272c6:	67a3      	str	r3, [r4, #120]
  3272c8:	6ee6      	ldr	r6, [r4, #108]
  3272ca:	6f23      	ldr	r3, [r4, #112]
  3272cc:	429e      	cmp	r6, r3
  3272ce:	d04a      	beq.n	327366 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0xce>
  3272d0:	682b      	ldr	r3, [r5, #0]
  3272d2:	6033      	str	r3, [r6, #0]
  3272d4:	686b      	ldr	r3, [r5, #4]
  3272d6:	6073      	str	r3, [r6, #4]
  3272d8:	68ab      	ldr	r3, [r5, #8]
  3272da:	60b3      	str	r3, [r6, #8]
  3272dc:	6ee3      	ldr	r3, [r4, #108]
  3272de:	330c      	adds	r3, #12
  3272e0:	66e3      	str	r3, [r4, #108]
  3272e2:	bc0c      	pop	{r2, r3}
  3272e4:	4690      	mov	r8, r2
  3272e6:	469a      	mov	sl, r3
  3272e8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3272ea:	6f42      	ldr	r2, [r0, #116]
  3272ec:	6f81      	ldr	r1, [r0, #120]
  3272ee:	3e01      	subs	r6, #1
  3272f0:	6828      	ldr	r0, [r5, #0]
  3272f2:	1a89      	subs	r1, r1, r2
  3272f4:	1089      	asrs	r1, r1, #2
  3272f6:	3901      	subs	r1, #1
  3272f8:	0089      	lsls	r1, r1, #2
  3272fa:	5889      	ldr	r1, [r1, r2]
  3272fc:	0072      	lsls	r2, r6, #1
  3272fe:	1996      	adds	r6, r2, r6
  327300:	00b6      	lsls	r6, r6, #2
  327302:	199e      	adds	r6, r3, r6
  327304:	468a      	mov	sl, r1
  327306:	6831      	ldr	r1, [r6, #0]
  327308:	f757 eacc 	blx	27e8a4 <_stack+0x1fe8a4>
  32730c:	6871      	ldr	r1, [r6, #4]
  32730e:	1c07      	adds	r7, r0, #0
  327310:	6868      	ldr	r0, [r5, #4]
  327312:	f757 eac8 	blx	27e8a4 <_stack+0x1fe8a4>
  327316:	68b1      	ldr	r1, [r6, #8]
  327318:	4680      	mov	r8, r0
  32731a:	68a8      	ldr	r0, [r5, #8]
  32731c:	f757 eac2 	blx	27e8a4 <_stack+0x1fe8a4>
  327320:	1c39      	adds	r1, r7, #0
  327322:	1c06      	adds	r6, r0, #0
  327324:	1c38      	adds	r0, r7, #0
  327326:	f757 ef32 	blx	27f18c <_stack+0x1ff18c>
  32732a:	4641      	mov	r1, r8
  32732c:	1c07      	adds	r7, r0, #0
  32732e:	4640      	mov	r0, r8
  327330:	f757 ef2c 	blx	27f18c <_stack+0x1ff18c>
  327334:	1c01      	adds	r1, r0, #0
  327336:	1c38      	adds	r0, r7, #0
  327338:	f757 ee50 	blx	27efdc <_stack+0x1fefdc>
  32733c:	1c31      	adds	r1, r6, #0
  32733e:	1c07      	adds	r7, r0, #0
  327340:	1c30      	adds	r0, r6, #0
  327342:	f757 ef24 	blx	27f18c <_stack+0x1ff18c>
  327346:	1c01      	adds	r1, r0, #0
  327348:	1c38      	adds	r0, r7, #0
  32734a:	f757 ee48 	blx	27efdc <_stack+0x1fefdc>
  32734e:	f757 ecc6 	blx	27ecdc <_stack+0x1fecdc>
  327352:	f757 e9ee 	blx	27e730 <_stack+0x1fe730>
  327356:	f757 ec26 	blx	27eba4 <_stack+0x1feba4>
  32735a:	1c01      	adds	r1, r0, #0
  32735c:	4650      	mov	r0, sl
  32735e:	f757 ee3e 	blx	27efdc <_stack+0x1fefdc>
  327362:	1c07      	adds	r7, r0, #0
  327364:	e7a7      	b.n	3272b6 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1e>
  327366:	6ea3      	ldr	r3, [r4, #104]
  327368:	4a37      	ldr	r2, [pc, #220]	(327448 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1b0>)
  32736a:	1af3      	subs	r3, r6, r3
  32736c:	109b      	asrs	r3, r3, #2
  32736e:	4353      	muls	r3, r2
  327370:	2201      	movs	r2, #1
  327372:	2b00      	cmp	r3, #0
  327374:	d000      	beq.n	327378 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0xe0>
  327376:	1c1a      	adds	r2, r3, #0
  327378:	18d3      	adds	r3, r2, r3
  32737a:	005a      	lsls	r2, r3, #1
  32737c:	18d3      	adds	r3, r2, r3
  32737e:	009b      	lsls	r3, r3, #2
  327380:	1c18      	adds	r0, r3, #0
  327382:	4698      	mov	r8, r3
  327384:	f75a f990 	bl	2816a8 <_Z11CustomAllocj>
  327388:	6ea3      	ldr	r3, [r4, #104]
  32738a:	4a2f      	ldr	r2, [pc, #188]	(327448 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1b0>)
  32738c:	1c07      	adds	r7, r0, #0
  32738e:	1af6      	subs	r6, r6, r3
  327390:	10b6      	asrs	r6, r6, #2
  327392:	4356      	muls	r6, r2
  327394:	1c02      	adds	r2, r0, #0
  327396:	2e00      	cmp	r6, #0
  327398:	dd0f      	ble.n	3273ba <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x122>
  32739a:	1c31      	adds	r1, r6, #0
  32739c:	6818      	ldr	r0, [r3, #0]
  32739e:	3901      	subs	r1, #1
  3273a0:	6010      	str	r0, [r2, #0]
  3273a2:	6858      	ldr	r0, [r3, #4]
  3273a4:	6050      	str	r0, [r2, #4]
  3273a6:	6898      	ldr	r0, [r3, #8]
  3273a8:	330c      	adds	r3, #12
  3273aa:	6090      	str	r0, [r2, #8]
  3273ac:	320c      	adds	r2, #12
  3273ae:	2900      	cmp	r1, #0
  3273b0:	d1f4      	bne.n	32739c <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x104>
  3273b2:	0072      	lsls	r2, r6, #1
  3273b4:	1992      	adds	r2, r2, r6
  3273b6:	0092      	lsls	r2, r2, #2
  3273b8:	18ba      	adds	r2, r7, r2
  3273ba:	682b      	ldr	r3, [r5, #0]
  3273bc:	6013      	str	r3, [r2, #0]
  3273be:	686b      	ldr	r3, [r5, #4]
  3273c0:	6053      	str	r3, [r2, #4]
  3273c2:	68ab      	ldr	r3, [r5, #8]
  3273c4:	1c15      	adds	r5, r2, #0
  3273c6:	350c      	adds	r5, #12
  3273c8:	6093      	str	r3, [r2, #8]
  3273ca:	6ee0      	ldr	r0, [r4, #108]
  3273cc:	6ea3      	ldr	r3, [r4, #104]
  3273ce:	4298      	cmp	r0, r3
  3273d0:	d00c      	beq.n	3273ec <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x154>
  3273d2:	1c02      	adds	r2, r0, #0
  3273d4:	3a0c      	subs	r2, #12
  3273d6:	1ad3      	subs	r3, r2, r3
  3273d8:	4a1c      	ldr	r2, [pc, #112]	(32744c <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1b4>)
  3273da:	089b      	lsrs	r3, r3, #2
  3273dc:	491c      	ldr	r1, [pc, #112]	(327450 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1b8>)
  3273de:	435a      	muls	r2, r3
  3273e0:	230c      	movs	r3, #12
  3273e2:	400a      	ands	r2, r1
  3273e4:	425b      	negs	r3, r3
  3273e6:	4353      	muls	r3, r2
  3273e8:	3b0c      	subs	r3, #12
  3273ea:	18c0      	adds	r0, r0, r3
  3273ec:	2100      	movs	r1, #0
  3273ee:	f759 ffe3 	bl	2813b8 <_Z10CustomFreePvi>
  3273f2:	66a7      	str	r7, [r4, #104]
  3273f4:	4447      	add	r7, r8
  3273f6:	66e5      	str	r5, [r4, #108]
  3273f8:	6727      	str	r7, [r4, #112]
  3273fa:	e772      	b.n	3272e2 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x4a>
  3273fc:	6f63      	ldr	r3, [r4, #116]
  3273fe:	2201      	movs	r2, #1
  327400:	1af3      	subs	r3, r6, r3
  327402:	109b      	asrs	r3, r3, #2
  327404:	2b00      	cmp	r3, #0
  327406:	d117      	bne.n	327438 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1a0>
  327408:	18d3      	adds	r3, r2, r3
  32740a:	009b      	lsls	r3, r3, #2
  32740c:	1c18      	adds	r0, r3, #0
  32740e:	469a      	mov	sl, r3
  327410:	f75a f94a 	bl	2816a8 <_Z11CustomAllocj>
  327414:	6f61      	ldr	r1, [r4, #116]
  327416:	4680      	mov	r8, r0
  327418:	1a76      	subs	r6, r6, r1
  32741a:	2e00      	cmp	r6, #0
  32741c:	d10e      	bne.n	32743c <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1a4>
  32741e:	1c06      	adds	r6, r0, #0
  327420:	c680      	stmia	r6!, {r7}
  327422:	6f60      	ldr	r0, [r4, #116]
  327424:	2100      	movs	r1, #0
  327426:	f759 ffc7 	bl	2813b8 <_Z10CustomFreePvi>
  32742a:	4643      	mov	r3, r8
  32742c:	4642      	mov	r2, r8
  32742e:	4453      	add	r3, sl
  327430:	6762      	str	r2, [r4, #116]
  327432:	67a6      	str	r6, [r4, #120]
  327434:	67e3      	str	r3, [r4, #124]
  327436:	e747      	b.n	3272c8 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x30>
  327438:	1c1a      	adds	r2, r3, #0
  32743a:	e7e5      	b.n	327408 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x170>
  32743c:	1c32      	adds	r2, r6, #0
  32743e:	f757 e87c 	blx	27e538 <_stack+0x1fe538>
  327442:	1980      	adds	r0, r0, r6
  327444:	e7eb      	b.n	32741e <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x186>
  327446:	46c0      	nop			(mov r8, r8)
  327448:	aaaaaaab 	.word	0xaaaaaaab
  32744c:	2aaaaaab 	.word	0x2aaaaaab
  327450:	3fffffff 	.word	0x3fffffff
