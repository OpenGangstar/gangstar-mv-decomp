/* _ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE
 * SpawnPoint::Load(Structs::SpawnPoint const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65725
 * Address: 0x0032e371  Size: 0x1e0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65725
 * Status: analysis listing
 */

0032e370 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE>:
  32e370:	b5f0      	push	{r4, r5, r6, r7, lr}
  32e372:	465f      	mov	r7, fp
  32e374:	4656      	mov	r6, sl
  32e376:	464d      	mov	r5, r9
  32e378:	4644      	mov	r4, r8
  32e37a:	b4f0      	push	{r4, r5, r6, r7}
  32e37c:	b085      	sub	sp, #20
  32e37e:	1c05      	adds	r5, r0, #0
  32e380:	6a48      	ldr	r0, [r1, #36]
  32e382:	1c0c      	adds	r4, r1, #0
  32e384:	f750 ed04 	blx	27ed90 <_stack+0x1fed90>
  32e388:	1c07      	adds	r7, r0, #0
  32e38a:	6aa0      	ldr	r0, [r4, #40]
  32e38c:	f750 ed00 	blx	27ed90 <_stack+0x1fed90>
  32e390:	4680      	mov	r8, r0
  32e392:	6ae0      	ldr	r0, [r4, #44]
  32e394:	f750 ecfc 	blx	27ed90 <_stack+0x1fed90>
  32e398:	4641      	mov	r1, r8
  32e39a:	60a9      	str	r1, [r5, #8]
  32e39c:	606f      	str	r7, [r5, #4]
  32e39e:	60e8      	str	r0, [r5, #12]
  32e3a0:	6b20      	ldr	r0, [r4, #48]
  32e3a2:	f750 ecf6 	blx	27ed90 <_stack+0x1fed90>
  32e3a6:	4680      	mov	r8, r0
  32e3a8:	6b60      	ldr	r0, [r4, #52]
  32e3aa:	f750 ecf2 	blx	27ed90 <_stack+0x1fed90>
  32e3ae:	4682      	mov	sl, r0
  32e3b0:	6ba0      	ldr	r0, [r4, #56]
  32e3b2:	f750 ecee 	blx	27ed90 <_stack+0x1fed90>
  32e3b6:	4957      	ldr	r1, [pc, #348]	(32e514 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1a4>)
  32e3b8:	4683      	mov	fp, r0
  32e3ba:	4640      	mov	r0, r8
  32e3bc:	f750 eee6 	blx	27f18c <_stack+0x1ff18c>
  32e3c0:	4954      	ldr	r1, [pc, #336]	(32e514 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1a4>)
  32e3c2:	4681      	mov	r9, r0
  32e3c4:	4650      	mov	r0, sl
  32e3c6:	f750 eee2 	blx	27f18c <_stack+0x1ff18c>
  32e3ca:	4952      	ldr	r1, [pc, #328]	(32e514 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1a4>)
  32e3cc:	4680      	mov	r8, r0
  32e3ce:	4658      	mov	r0, fp
  32e3d0:	f750 eedc 	blx	27f18c <_stack+0x1ff18c>
  32e3d4:	4649      	mov	r1, r9
  32e3d6:	1c03      	adds	r3, r0, #0
  32e3d8:	4642      	mov	r2, r8
  32e3da:	4668      	mov	r0, sp
  32e3dc:	f771 faa4 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32e3e0:	9b00      	ldr	r3, [sp, #0]
  32e3e2:	466f      	mov	r7, sp
  32e3e4:	4e4c      	ldr	r6, [pc, #304]	(32e518 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1a8>)
  32e3e6:	612b      	str	r3, [r5, #16]
  32e3e8:	687b      	ldr	r3, [r7, #4]
  32e3ea:	447e      	add	r6, pc
  32e3ec:	616b      	str	r3, [r5, #20]
  32e3ee:	68bb      	ldr	r3, [r7, #8]
  32e3f0:	61ab      	str	r3, [r5, #24]
  32e3f2:	68fb      	ldr	r3, [r7, #12]
  32e3f4:	61eb      	str	r3, [r5, #28]
  32e3f6:	6c23      	ldr	r3, [r4, #64]
  32e3f8:	842b      	strh	r3, [r5, #32]
  32e3fa:	6d23      	ldr	r3, [r4, #80]
  32e3fc:	846b      	strh	r3, [r5, #34]
  32e3fe:	6ce3      	ldr	r3, [r4, #76]
  32e400:	62ab      	str	r3, [r5, #40]
  32e402:	6ce3      	ldr	r3, [r4, #76]
  32e404:	3b03      	subs	r3, #3
  32e406:	2b16      	cmp	r3, #22
  32e408:	d93b      	bls.n	32e482 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x112>
  32e40a:	4b44      	ldr	r3, [pc, #272]	(32e51c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1ac>)
  32e40c:	58f3      	ldr	r3, [r6, r3]
  32e40e:	469a      	mov	sl, r3
  32e410:	4b43      	ldr	r3, [pc, #268]	(32e520 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1b0>)
  32e412:	6861      	ldr	r1, [r4, #4]
  32e414:	58f3      	ldr	r3, [r6, r3]
  32e416:	6818      	ldr	r0, [r3, #0]
  32e418:	f76f ff40 	bl	29e29c <_ZN17GameObjectManager19GetMetatypeFromNameEPKc>
  32e41c:	4b41      	ldr	r3, [pc, #260]	(32e524 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1b4>)
  32e41e:	0600      	lsls	r0, r0, #24
  32e420:	0e00      	lsrs	r0, r0, #24
  32e422:	58f7      	ldr	r7, [r6, r3]
  32e424:	222c      	movs	r2, #44
  32e426:	54a8      	strb	r0, [r5, r2]
  32e428:	5c3b      	ldrb	r3, [r7, r0]
  32e42a:	4690      	mov	r8, r2
  32e42c:	2b00      	cmp	r3, #0
  32e42e:	d02e      	beq.n	32e48e <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x11e>
  32e430:	4b3d      	ldr	r3, [pc, #244]	(32e528 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1b8>)
  32e432:	469c      	mov	ip, r3
  32e434:	4661      	mov	r1, ip
  32e436:	5873      	ldr	r3, [r6, r1]
  32e438:	0080      	lsls	r0, r0, #2
  32e43a:	58c3      	ldr	r3, [r0, r3]
  32e43c:	1c28      	adds	r0, r5, #0
  32e43e:	6899      	ldr	r1, [r3, #8]
  32e440:	68da      	ldr	r2, [r3, #12]
  32e442:	f7fe f885 	bl	32c550 <_ZN10SpawnPoint14resetSpawnTimeEii>
  32e446:	69a0      	ldr	r0, [r4, #24]
  32e448:	2800      	cmp	r0, #0
  32e44a:	d001      	beq.n	32e450 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xe0>
  32e44c:	f752 ffe4 	bl	281418 <_ZdaPv>
  32e450:	6860      	ldr	r0, [r4, #4]
  32e452:	2800      	cmp	r0, #0
  32e454:	d001      	beq.n	32e45a <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xea>
  32e456:	f752 ffdf 	bl	281418 <_ZdaPv>
  32e45a:	69e0      	ldr	r0, [r4, #28]
  32e45c:	2800      	cmp	r0, #0
  32e45e:	d001      	beq.n	32e464 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xf4>
  32e460:	f752 ffda 	bl	281418 <_ZdaPv>
  32e464:	6ca0      	ldr	r0, [r4, #72]
  32e466:	2800      	cmp	r0, #0
  32e468:	d001      	beq.n	32e46e <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xfe>
  32e46a:	f752 ffd5 	bl	281418 <_ZdaPv>
  32e46e:	1c28      	adds	r0, r5, #0
  32e470:	f7ff ff24 	bl	32e2bc <_ZN10SpawnPoint3addEPS_>
  32e474:	b005      	add	sp, #20
  32e476:	bc3c      	pop	{r2, r3, r4, r5}
  32e478:	4690      	mov	r8, r2
  32e47a:	4699      	mov	r9, r3
  32e47c:	46a2      	mov	sl, r4
  32e47e:	46ab      	mov	fp, r5
  32e480:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32e482:	4a2a      	ldr	r2, [pc, #168]	(32e52c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1bc>)
  32e484:	009b      	lsls	r3, r3, #2
  32e486:	18b2      	adds	r2, r6, r2
  32e488:	58d3      	ldr	r3, [r2, r3]
  32e48a:	189a      	adds	r2, r3, r2
  32e48c:	4697      	mov	pc, r2
  32e48e:	6c63      	ldr	r3, [r4, #68]
  32e490:	4927      	ldr	r1, [pc, #156]	(32e530 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1c0>)
  32e492:	543b      	strb	r3, [r7, r0]
  32e494:	5ca8      	ldrb	r0, [r5, r2]
  32e496:	1871      	adds	r1, r6, r1
  32e498:	4a26      	ldr	r2, [pc, #152]	(32e534 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1c4>)
  32e49a:	4681      	mov	r9, r0
  32e49c:	2302      	movs	r3, #2
  32e49e:	5c38      	ldrb	r0, [r7, r0]
  32e4a0:	f753 f83e 	bl	281520 <_Z11CustomAllocjPKcii>
  32e4a4:	4b24      	ldr	r3, [pc, #144]	(32e538 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1c8>)
  32e4a6:	4649      	mov	r1, r9
  32e4a8:	58f2      	ldr	r2, [r6, r3]
  32e4aa:	008b      	lsls	r3, r1, #2
  32e4ac:	5098      	str	r0, [r3, r2]
  32e4ae:	4b1e      	ldr	r3, [pc, #120]	(32e528 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1b8>)
  32e4b0:	4640      	mov	r0, r8
  32e4b2:	5c29      	ldrb	r1, [r5, r0]
  32e4b4:	469c      	mov	ip, r3
  32e4b6:	58f3      	ldr	r3, [r6, r3]
  32e4b8:	0089      	lsls	r1, r1, #2
  32e4ba:	4650      	mov	r0, sl
  32e4bc:	50c8      	str	r0, [r1, r3]
  32e4be:	4641      	mov	r1, r8
  32e4c0:	5c68      	ldrb	r0, [r5, r1]
  32e4c2:	5c3b      	ldrb	r3, [r7, r0]
  32e4c4:	2b00      	cmp	r3, #0
  32e4c6:	d0b5      	beq.n	32e434 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xc4>
  32e4c8:	4692      	mov	sl, r2
  32e4ca:	222c      	movs	r2, #44
  32e4cc:	2300      	movs	r3, #0
  32e4ce:	4690      	mov	r8, r2
  32e4d0:	0080      	lsls	r0, r0, #2
  32e4d2:	4651      	mov	r1, sl
  32e4d4:	5842      	ldr	r2, [r0, r1]
  32e4d6:	6ca1      	ldr	r1, [r4, #72]
  32e4d8:	0098      	lsls	r0, r3, #2
  32e4da:	5841      	ldr	r1, [r0, r1]
  32e4dc:	54d1      	strb	r1, [r2, r3]
  32e4de:	4642      	mov	r2, r8
  32e4e0:	5ca8      	ldrb	r0, [r5, r2]
  32e4e2:	3301      	adds	r3, #1
  32e4e4:	5c3a      	ldrb	r2, [r7, r0]
  32e4e6:	429a      	cmp	r2, r3
  32e4e8:	dcf2      	bgt.n	32e4d0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x160>
  32e4ea:	e7a3      	b.n	32e434 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xc4>
  32e4ec:	4b13      	ldr	r3, [pc, #76]	(32e53c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1cc>)
  32e4ee:	58f3      	ldr	r3, [r6, r3]
  32e4f0:	469a      	mov	sl, r3
  32e4f2:	e78d      	b.n	32e410 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xa0>
  32e4f4:	4b12      	ldr	r3, [pc, #72]	(32e540 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1d0>)
  32e4f6:	58f3      	ldr	r3, [r6, r3]
  32e4f8:	469a      	mov	sl, r3
  32e4fa:	e789      	b.n	32e410 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xa0>
  32e4fc:	4b11      	ldr	r3, [pc, #68]	(32e544 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1d4>)
  32e4fe:	58f3      	ldr	r3, [r6, r3]
  32e500:	469a      	mov	sl, r3
  32e502:	e785      	b.n	32e410 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xa0>
  32e504:	4b10      	ldr	r3, [pc, #64]	(32e548 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1d8>)
  32e506:	58f3      	ldr	r3, [r6, r3]
  32e508:	469a      	mov	sl, r3
  32e50a:	e781      	b.n	32e410 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xa0>
  32e50c:	4b0f      	ldr	r3, [pc, #60]	(32e54c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1dc>)
  32e50e:	58f3      	ldr	r3, [r6, r3]
  32e510:	469a      	mov	sl, r3
  32e512:	e77d      	b.n	32e410 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0xa0>
  32e514:	3c8efa35 	.word	0x3c8efa35
  32e518:	0034579a 	.word	0x0034579a
  32e51c:	00001e84 	.word	0x00001e84
  32e520:	000021ac 	.word	0x000021ac
  32e524:	000035c0 	.word	0x000035c0
  32e528:	000009c0 	.word	0x000009c0
  32e52c:	fff4a530 	.word	0xfff4a530
  32e530:	fff4a6f8 	.word	0xfff4a6f8
  32e534:	0000015d 	.word	0x0000015d
  32e538:	00001850 	.word	0x00001850
  32e53c:	00002c90 	.word	0x00002c90
  32e540:	00001270 	.word	0x00001270
  32e544:	00003430 	.word	0x00003430
  32e548:	000005f8 	.word	0x000005f8
  32e54c:	00001cf4 	.word	0x00001cf4
