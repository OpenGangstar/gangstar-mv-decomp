/* _ZN6Player6moveToEP11LevelObject
 * Player::moveTo(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60898
 * Address: 0x0032b3b9  Size: 0x11c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60898
 * Status: analysis listing
 */

0032b3b8 <_ZN6Player6moveToEP11LevelObject>:
  32b3b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  32b3ba:	4657      	mov	r7, sl
  32b3bc:	4646      	mov	r6, r8
  32b3be:	b4c0      	push	{r6, r7}
  32b3c0:	1d05      	adds	r5, r0, #4
  32b3c2:	1c04      	adds	r4, r0, #0
  32b3c4:	b085      	sub	sp, #20
  32b3c6:	1c28      	adds	r0, r5, #0
  32b3c8:	1c0e      	adds	r6, r1, #0
  32b3ca:	f763 f9c1 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  32b3ce:	2800      	cmp	r0, #0
  32b3d0:	d000      	beq.n	32b3d4 <_ZN6Player6moveToEP11LevelObject+0x1c>
  32b3d2:	e074      	b.n	32b4be <_ZN6Player6moveToEP11LevelObject+0x106>
  32b3d4:	1c30      	adds	r0, r6, #0
  32b3d6:	f772 f9cd 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  32b3da:	2800      	cmp	r0, #0
  32b3dc:	d032      	beq.n	32b444 <_ZN6Player6moveToEP11LevelObject+0x8c>
  32b3de:	6823      	ldr	r3, [r4, #0]
  32b3e0:	1c20      	adds	r0, r4, #0
  32b3e2:	1c31      	adds	r1, r6, #0
  32b3e4:	6a5b      	ldr	r3, [r3, #36]
  32b3e6:	4798      	blx	r3
  32b3e8:	4b38      	ldr	r3, [pc, #224]	(32b4cc <_ZN6Player6moveToEP11LevelObject+0x114>)
  32b3ea:	2201      	movs	r2, #1
  32b3ec:	1c28      	adds	r0, r5, #0
  32b3ee:	50e6      	str	r6, [r4, r3]
  32b3f0:	4b37      	ldr	r3, [pc, #220]	(32b4d0 <_ZN6Player6moveToEP11LevelObject+0x118>)
  32b3f2:	54e2      	strb	r2, [r4, r3]
  32b3f4:	f7e1 f83c 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32b3f8:	2800      	cmp	r0, #0
  32b3fa:	d04e      	beq.n	32b49a <_ZN6Player6moveToEP11LevelObject+0xe2>
  32b3fc:	1c28      	adds	r0, r5, #0
  32b3fe:	f7e1 f837 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32b402:	2800      	cmp	r0, #0
  32b404:	d00a      	beq.n	32b41c <_ZN6Player6moveToEP11LevelObject+0x64>
  32b406:	27a0      	movs	r7, #160
  32b408:	00bf      	lsls	r7, r7, #2
  32b40a:	59f1      	ldr	r1, [r6, r7]
  32b40c:	2900      	cmp	r1, #0
  32b40e:	d005      	beq.n	32b41c <_ZN6Player6moveToEP11LevelObject+0x64>
  32b410:	1c30      	adds	r0, r6, #0
  32b412:	f022 fe23 	bl	34e05c <_ZN7Vehicle12addPassengerEP9Character>
  32b416:	59f0      	ldr	r0, [r6, r7]
  32b418:	f7ea fd20 	bl	315e5c <_ZN9Character15initAsPassengerEv>
  32b41c:	6823      	ldr	r3, [r4, #0]
  32b41e:	1c20      	adds	r0, r4, #0
  32b420:	6d9b      	ldr	r3, [r3, #88]
  32b422:	4798      	blx	r3
  32b424:	23b1      	movs	r3, #177
  32b426:	00db      	lsls	r3, r3, #3
  32b428:	58e1      	ldr	r1, [r4, r3]
  32b42a:	2280      	movs	r2, #128
  32b42c:	0412      	lsls	r2, r2, #16
  32b42e:	430a      	orrs	r2, r1
  32b430:	50e2      	str	r2, [r4, r3]
  32b432:	6823      	ldr	r3, [r4, #0]
  32b434:	1c20      	adds	r0, r4, #0
  32b436:	6c5b      	ldr	r3, [r3, #68]
  32b438:	4798      	blx	r3
  32b43a:	6802      	ldr	r2, [r0, #0]
  32b43c:	23f0      	movs	r3, #240
  32b43e:	58d3      	ldr	r3, [r2, r3]
  32b440:	4798      	blx	r3
  32b442:	e004      	b.n	32b44e <_ZN6Player6moveToEP11LevelObject+0x96>
  32b444:	6823      	ldr	r3, [r4, #0]
  32b446:	1c20      	adds	r0, r4, #0
  32b448:	1c31      	adds	r1, r6, #0
  32b44a:	6d1b      	ldr	r3, [r3, #80]
  32b44c:	4798      	blx	r3
  32b44e:	1c28      	adds	r0, r5, #0
  32b450:	f7e1 f80e 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32b454:	2800      	cmp	r0, #0
  32b456:	d003      	beq.n	32b460 <_ZN6Player6moveToEP11LevelObject+0xa8>
  32b458:	20fa      	movs	r0, #250
  32b45a:	0580      	lsls	r0, r0, #22
  32b45c:	f000 fd78 	bl	32bf50 <_ZN10SpawnPoint23IgnoreIgnoreSpawnRadiusEf>
  32b460:	69e3      	ldr	r3, [r4, #28]
  32b462:	1c30      	adds	r0, r6, #0
  32b464:	4698      	mov	r8, r3
  32b466:	6833      	ldr	r3, [r6, #0]
  32b468:	6d5b      	ldr	r3, [r3, #84]
  32b46a:	4798      	blx	r3
  32b46c:	6833      	ldr	r3, [r6, #0]
  32b46e:	4682      	mov	sl, r0
  32b470:	1c30      	adds	r0, r6, #0
  32b472:	6d9b      	ldr	r3, [r3, #88]
  32b474:	4798      	blx	r3
  32b476:	6863      	ldr	r3, [r4, #4]
  32b478:	ae01      	add	r6, sp, #4
  32b47a:	1c07      	adds	r7, r0, #0
  32b47c:	1c29      	adds	r1, r5, #0
  32b47e:	1c30      	adds	r0, r6, #0
  32b480:	6ddb      	ldr	r3, [r3, #92]
  32b482:	4798      	blx	r3
  32b484:	4640      	mov	r0, r8
  32b486:	4651      	mov	r1, sl
  32b488:	1c3a      	adds	r2, r7, #0
  32b48a:	1c33      	adds	r3, r6, #0
  32b48c:	f784 fb4a 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32b490:	b005      	add	sp, #20
  32b492:	bc0c      	pop	{r2, r3}
  32b494:	4690      	mov	r8, r2
  32b496:	469a      	mov	sl, r3
  32b498:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32b49a:	23a0      	movs	r3, #160
  32b49c:	009b      	lsls	r3, r3, #2
  32b49e:	58f3      	ldr	r3, [r6, r3]
  32b4a0:	2b00      	cmp	r3, #0
  32b4a2:	d0ab      	beq.n	32b3fc <_ZN6Player6moveToEP11LevelObject+0x44>
  32b4a4:	1c28      	adds	r0, r5, #0
  32b4a6:	f7ea fcd9 	bl	315e5c <_ZN9Character15initAsPassengerEv>
  32b4aa:	1c30      	adds	r0, r6, #0
  32b4ac:	1c29      	adds	r1, r5, #0
  32b4ae:	f022 fdd5 	bl	34e05c <_ZN7Vehicle12addPassengerEP9Character>
  32b4b2:	1c20      	adds	r0, r4, #0
  32b4b4:	2101      	movs	r1, #1
  32b4b6:	2200      	movs	r2, #0
  32b4b8:	f7fd f862 	bl	328580 <_ZN6Player12switchWeaponEib>
  32b4bc:	e7c7      	b.n	32b44e <_ZN6Player6moveToEP11LevelObject+0x96>
  32b4be:	6823      	ldr	r3, [r4, #0]
  32b4c0:	1c20      	adds	r0, r4, #0
  32b4c2:	2101      	movs	r1, #1
  32b4c4:	6e1b      	ldr	r3, [r3, #96]
  32b4c6:	4798      	blx	r3
  32b4c8:	e784      	b.n	32b3d4 <_ZN6Player6moveToEP11LevelObject+0x1c>
  32b4ca:	46c0      	nop			(mov r8, r8)
  32b4cc:	00000704 	.word	0x00000704
  32b4d0:	00000457 	.word	0x00000457
