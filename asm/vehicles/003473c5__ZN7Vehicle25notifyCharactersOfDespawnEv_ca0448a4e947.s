/* _ZN7Vehicle25notifyCharactersOfDespawnEv
 * Vehicle::notifyCharactersOfDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48460
 * Address: 0x003473c5  Size: 0x244
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48460
 * Status: analysis listing
 */

003473c4 <_ZN7Vehicle25notifyCharactersOfDespawnEv>:
  3473c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3473c6:	465f      	mov	r7, fp
  3473c8:	4656      	mov	r6, sl
  3473ca:	464d      	mov	r5, r9
  3473cc:	4644      	mov	r4, r8
  3473ce:	b4f0      	push	{r4, r5, r6, r7}
  3473d0:	4a81      	ldr	r2, [pc, #516]	(3475d8 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x214>)
  3473d2:	4b82      	ldr	r3, [pc, #520]	(3475dc <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x218>)
  3473d4:	b083      	sub	sp, #12
  3473d6:	447a      	add	r2, pc
  3473d8:	58d3      	ldr	r3, [r2, r3]
  3473da:	1c05      	adds	r5, r0, #0
  3473dc:	2100      	movs	r1, #0
  3473de:	6818      	ldr	r0, [r3, #0]
  3473e0:	9201      	str	r2, [sp, #4]
  3473e2:	f756 fb3d 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  3473e6:	1e04      	subs	r4, r0, #0
  3473e8:	d037      	beq.n	34745a <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x96>
  3473ea:	23ac      	movs	r3, #172
  3473ec:	00da      	lsls	r2, r3, #3
  3473ee:	4b7c      	ldr	r3, [pc, #496]	(3475e0 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x21c>)
  3473f0:	4690      	mov	r8, r2
  3473f2:	2286      	movs	r2, #134
  3473f4:	0052      	lsls	r2, r2, #1
  3473f6:	4699      	mov	r9, r3
  3473f8:	238a      	movs	r3, #138
  3473fa:	9200      	str	r2, [sp, #0]
  3473fc:	005a      	lsls	r2, r3, #1
  3473fe:	4b79      	ldr	r3, [pc, #484]	(3475e4 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x220>)
  347400:	4692      	mov	sl, r2
  347402:	4647      	mov	r7, r8
  347404:	469b      	mov	fp, r3
  347406:	1c20      	adds	r0, r4, #0
  347408:	f756 fa1a 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  34740c:	2800      	cmp	r0, #0
  34740e:	d021      	beq.n	347454 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x90>
  347410:	59e3      	ldr	r3, [r4, r7]
  347412:	429d      	cmp	r5, r3
  347414:	d100      	bne.n	347418 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x54>
  347416:	e06e      	b.n	3474f6 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x132>
  347418:	464a      	mov	r2, r9
  34741a:	58a3      	ldr	r3, [r4, r2]
  34741c:	429d      	cmp	r5, r3
  34741e:	d059      	beq.n	3474d4 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x110>
  347420:	6823      	ldr	r3, [r4, #0]
  347422:	9a00      	ldr	r2, [sp, #0]
  347424:	1c20      	adds	r0, r4, #0
  347426:	589b      	ldr	r3, [r3, r2]
  347428:	4798      	blx	r3
  34742a:	4285      	cmp	r5, r0
  34742c:	d05b      	beq.n	3474e6 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x122>
  34742e:	4a6e      	ldr	r2, [pc, #440]	(3475e8 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x224>)
  347430:	58a3      	ldr	r3, [r4, r2]
  347432:	2b00      	cmp	r3, #0
  347434:	d006      	beq.n	347444 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x80>
  347436:	68de      	ldr	r6, [r3, #12]
  347438:	682b      	ldr	r3, [r5, #0]
  34743a:	1c28      	adds	r0, r5, #0
  34743c:	6fdb      	ldr	r3, [r3, #124]
  34743e:	4798      	blx	r3
  347440:	42b0      	cmp	r0, r6
  347442:	d05b      	beq.n	3474fc <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x138>
  347444:	4652      	mov	r2, sl
  347446:	58ab      	ldr	r3, [r5, r2]
  347448:	429c      	cmp	r4, r3
  34744a:	d05e      	beq.n	34750a <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x146>
  34744c:	465a      	mov	r2, fp
  34744e:	58a3      	ldr	r3, [r4, r2]
  347450:	42ab      	cmp	r3, r5
  347452:	d067      	beq.n	347524 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x160>
  347454:	68e4      	ldr	r4, [r4, #12]
  347456:	2c00      	cmp	r4, #0
  347458:	d1d5      	bne.n	347406 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x42>
  34745a:	9a01      	ldr	r2, [sp, #4]
  34745c:	4b63      	ldr	r3, [pc, #396]	(3475ec <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x228>)
  34745e:	58d3      	ldr	r3, [r2, r3]
  347460:	681c      	ldr	r4, [r3, #0]
  347462:	4b63      	ldr	r3, [pc, #396]	(3475f0 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x22c>)
  347464:	58e2      	ldr	r2, [r4, r3]
  347466:	4295      	cmp	r5, r2
  347468:	d100      	bne.n	34746c <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xa8>
  34746a:	e077      	b.n	34755c <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x198>
  34746c:	23ca      	movs	r3, #202
  34746e:	00db      	lsls	r3, r3, #3
  347470:	58e2      	ldr	r2, [r4, r3]
  347472:	4295      	cmp	r5, r2
  347474:	d100      	bne.n	347478 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xb4>
  347476:	e096      	b.n	3475a6 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x1e2>
  347478:	6823      	ldr	r3, [r4, #0]
  34747a:	1c20      	adds	r0, r4, #0
  34747c:	6c5b      	ldr	r3, [r3, #68]
  34747e:	4798      	blx	r3
  347480:	4285      	cmp	r5, r0
  347482:	d100      	bne.n	347486 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xc2>
  347484:	e097      	b.n	3475b6 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x1f2>
  347486:	23e2      	movs	r3, #226
  347488:	00db      	lsls	r3, r3, #3
  34748a:	58e2      	ldr	r2, [r4, r3]
  34748c:	42aa      	cmp	r2, r5
  34748e:	d068      	beq.n	347562 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x19e>
  347490:	4b58      	ldr	r3, [pc, #352]	(3475f4 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x230>)
  347492:	58e2      	ldr	r2, [r4, r3]
  347494:	42aa      	cmp	r2, r5
  347496:	d06a      	beq.n	34756e <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x1aa>
  347498:	2686      	movs	r6, #134
  34749a:	00f6      	lsls	r6, r6, #3
  34749c:	59a3      	ldr	r3, [r4, r6]
  34749e:	2b00      	cmp	r3, #0
  3474a0:	d006      	beq.n	3474b0 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xec>
  3474a2:	68df      	ldr	r7, [r3, #12]
  3474a4:	682b      	ldr	r3, [r5, #0]
  3474a6:	1c28      	adds	r0, r5, #0
  3474a8:	6fdb      	ldr	r3, [r3, #124]
  3474aa:	4798      	blx	r3
  3474ac:	42b8      	cmp	r0, r7
  3474ae:	d061      	beq.n	347574 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x1b0>
  3474b0:	23e1      	movs	r3, #225
  3474b2:	00db      	lsls	r3, r3, #3
  3474b4:	58e3      	ldr	r3, [r4, r3]
  3474b6:	429d      	cmp	r5, r3
  3474b8:	d100      	bne.n	3474bc <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xf8>
  3474ba:	e087      	b.n	3475cc <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x208>
  3474bc:	2398      	movs	r3, #152
  3474be:	00db      	lsls	r3, r3, #3
  3474c0:	58e2      	ldr	r2, [r4, r3]
  3474c2:	42aa      	cmp	r2, r5
  3474c4:	d059      	beq.n	34757a <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x1b6>
  3474c6:	b003      	add	sp, #12
  3474c8:	bc3c      	pop	{r2, r3, r4, r5}
  3474ca:	4690      	mov	r8, r2
  3474cc:	4699      	mov	r9, r3
  3474ce:	46a2      	mov	sl, r4
  3474d0:	46ab      	mov	fp, r5
  3474d2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3474d4:	2300      	movs	r3, #0
  3474d6:	50a3      	str	r3, [r4, r2]
  3474d8:	9a00      	ldr	r2, [sp, #0]
  3474da:	6823      	ldr	r3, [r4, #0]
  3474dc:	1c20      	adds	r0, r4, #0
  3474de:	589b      	ldr	r3, [r3, r2]
  3474e0:	4798      	blx	r3
  3474e2:	4285      	cmp	r5, r0
  3474e4:	d1a3      	bne.n	34742e <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x6a>
  3474e6:	6822      	ldr	r2, [r4, #0]
  3474e8:	2384      	movs	r3, #132
  3474ea:	005b      	lsls	r3, r3, #1
  3474ec:	58d3      	ldr	r3, [r2, r3]
  3474ee:	1c20      	adds	r0, r4, #0
  3474f0:	2100      	movs	r1, #0
  3474f2:	4798      	blx	r3
  3474f4:	e79b      	b.n	34742e <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x6a>
  3474f6:	2200      	movs	r2, #0
  3474f8:	51e2      	str	r2, [r4, r7]
  3474fa:	e78d      	b.n	347418 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x54>
  3474fc:	4b3a      	ldr	r3, [pc, #232]	(3475e8 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x224>)
  3474fe:	2200      	movs	r2, #0
  347500:	50e2      	str	r2, [r4, r3]
  347502:	4652      	mov	r2, sl
  347504:	58ab      	ldr	r3, [r5, r2]
  347506:	429c      	cmp	r4, r3
  347508:	d1a0      	bne.n	34744c <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x88>
  34750a:	1c20      	adds	r0, r4, #0
  34750c:	2100      	movs	r1, #0
  34750e:	f7c5 fbc3 	bl	30cc98 <_ZN9Character16setTaggedVehicleEP7Vehicle>
  347512:	6823      	ldr	r3, [r4, #0]
  347514:	1c20      	adds	r0, r4, #0
  347516:	2100      	movs	r1, #0
  347518:	6adb      	ldr	r3, [r3, #44]
  34751a:	4798      	blx	r3
  34751c:	465a      	mov	r2, fp
  34751e:	58a3      	ldr	r3, [r4, r2]
  347520:	42ab      	cmp	r3, r5
  347522:	d197      	bne.n	347454 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x90>
  347524:	4b34      	ldr	r3, [pc, #208]	(3475f8 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x234>)
  347526:	2200      	movs	r2, #0
  347528:	1c20      	adds	r0, r4, #0
  34752a:	54e2      	strb	r2, [r4, r3]
  34752c:	2200      	movs	r2, #0
  34752e:	465b      	mov	r3, fp
  347530:	50e2      	str	r2, [r4, r3]
  347532:	6823      	ldr	r3, [r4, #0]
  347534:	6fdb      	ldr	r3, [r3, #124]
  347536:	4798      	blx	r3
  347538:	6e46      	ldr	r6, [r0, #100]
  34753a:	2e00      	cmp	r6, #0
  34753c:	d100      	bne.n	347540 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x17c>
  34753e:	e789      	b.n	347454 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x90>
  347540:	4b2e      	ldr	r3, [pc, #184]	(3475fc <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x238>)
  347542:	9a01      	ldr	r2, [sp, #4]
  347544:	46a0      	mov	r8, r4
  347546:	58d3      	ldr	r3, [r2, r3]
  347548:	1c1c      	adds	r4, r3, #0
  34754a:	1c31      	adds	r1, r6, #0
  34754c:	6820      	ldr	r0, [r4, #0]
  34754e:	f225 fa31 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  347552:	68b6      	ldr	r6, [r6, #8]
  347554:	2e00      	cmp	r6, #0
  347556:	d1f8      	bne.n	34754a <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x186>
  347558:	4644      	mov	r4, r8
  34755a:	e77b      	b.n	347454 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x90>
  34755c:	2200      	movs	r2, #0
  34755e:	50e2      	str	r2, [r4, r3]
  347560:	e784      	b.n	34746c <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xa8>
  347562:	2200      	movs	r2, #0
  347564:	50e2      	str	r2, [r4, r3]
  347566:	4b23      	ldr	r3, [pc, #140]	(3475f4 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x230>)
  347568:	58e2      	ldr	r2, [r4, r3]
  34756a:	42aa      	cmp	r2, r5
  34756c:	d194      	bne.n	347498 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xd4>
  34756e:	2200      	movs	r2, #0
  347570:	50e2      	str	r2, [r4, r3]
  347572:	e791      	b.n	347498 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xd4>
  347574:	2300      	movs	r3, #0
  347576:	51a3      	str	r3, [r4, r6]
  347578:	e79a      	b.n	3474b0 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xec>
  34757a:	2200      	movs	r2, #0
  34757c:	4920      	ldr	r1, [pc, #128]	(347600 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x23c>)
  34757e:	50e2      	str	r2, [r4, r3]
  347580:	6863      	ldr	r3, [r4, #4]
  347582:	5462      	strb	r2, [r4, r1]
  347584:	1d20      	adds	r0, r4, #4
  347586:	6fdb      	ldr	r3, [r3, #124]
  347588:	4798      	blx	r3
  34758a:	6e44      	ldr	r4, [r0, #100]
  34758c:	2c00      	cmp	r4, #0
  34758e:	d09a      	beq.n	3474c6 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x102>
  347590:	4b1a      	ldr	r3, [pc, #104]	(3475fc <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x238>)
  347592:	9a01      	ldr	r2, [sp, #4]
  347594:	58d5      	ldr	r5, [r2, r3]
  347596:	1c21      	adds	r1, r4, #0
  347598:	6828      	ldr	r0, [r5, #0]
  34759a:	f225 fa0b 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  34759e:	68a4      	ldr	r4, [r4, #8]
  3475a0:	2c00      	cmp	r4, #0
  3475a2:	d1f8      	bne.n	347596 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x1d2>
  3475a4:	e78f      	b.n	3474c6 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x102>
  3475a6:	2200      	movs	r2, #0
  3475a8:	50e2      	str	r2, [r4, r3]
  3475aa:	1c20      	adds	r0, r4, #0
  3475ac:	2100      	movs	r1, #0
  3475ae:	2201      	movs	r2, #1
  3475b0:	f7e2 fa3e 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  3475b4:	e760      	b.n	347478 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xb4>
  3475b6:	6823      	ldr	r3, [r4, #0]
  3475b8:	2100      	movs	r1, #0
  3475ba:	1c20      	adds	r0, r4, #0
  3475bc:	6a5b      	ldr	r3, [r3, #36]
  3475be:	4798      	blx	r3
  3475c0:	4b10      	ldr	r3, [pc, #64]	(347604 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0x240>)
  3475c2:	2102      	movs	r1, #2
  3475c4:	58e2      	ldr	r2, [r4, r3]
  3475c6:	438a      	bics	r2, r1
  3475c8:	50e2      	str	r2, [r4, r3]
  3475ca:	e75c      	b.n	347486 <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xc2>
  3475cc:	1c20      	adds	r0, r4, #0
  3475ce:	2100      	movs	r1, #0
  3475d0:	f7e3 f80e 	bl	32a5f0 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  3475d4:	e772      	b.n	3474bc <_ZN7Vehicle25notifyCharactersOfDespawnEv+0xf8>
  3475d6:	46c0      	nop			(mov r8, r8)
  3475d8:	0032c7ae 	.word	0x0032c7ae
  3475dc:	000021ac 	.word	0x000021ac
  3475e0:	0000064c 	.word	0x0000064c
  3475e4:	000004bc 	.word	0x000004bc
  3475e8:	0000042c 	.word	0x0000042c
  3475ec:	00002844 	.word	0x00002844
  3475f0:	00000564 	.word	0x00000564
  3475f4:	00000704 	.word	0x00000704
  3475f8:	000006f1 	.word	0x000006f1
  3475fc:	000012ac 	.word	0x000012ac
  347600:	000006f5 	.word	0x000006f5
  347604:	00000464 	.word	0x00000464
