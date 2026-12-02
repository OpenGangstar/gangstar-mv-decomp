/* _ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_
 * PhysicAttributes::IntersectSegmentWithHeightMap(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70392
 * Address: 0x002b23c5  Size: 0x24c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70392
 * Status: analysis listing
 */

002b23c4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_>:
  2b23c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b23c6:	465f      	mov	r7, fp
  2b23c8:	4656      	mov	r6, sl
  2b23ca:	464d      	mov	r5, r9
  2b23cc:	4644      	mov	r4, r8
  2b23ce:	b4f0      	push	{r4, r5, r6, r7}
  2b23d0:	b0c5      	sub	sp, #276
  2b23d2:	9306      	str	r3, [sp, #24]
  2b23d4:	9005      	str	r0, [sp, #20]
  2b23d6:	1c0c      	adds	r4, r1, #0
  2b23d8:	6810      	ldr	r0, [r2, #0]
  2b23da:	6809      	ldr	r1, [r1, #0]
  2b23dc:	4690      	mov	r8, r2
  2b23de:	f7cc ea62 	blx	27e8a4 <_stack+0x1fe8a4>
  2b23e2:	4642      	mov	r2, r8
  2b23e4:	6861      	ldr	r1, [r4, #4]
  2b23e6:	4683      	mov	fp, r0
  2b23e8:	6850      	ldr	r0, [r2, #4]
  2b23ea:	f7cc ea5c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b23ee:	4643      	mov	r3, r8
  2b23f0:	1c07      	adds	r7, r0, #0
  2b23f2:	68a1      	ldr	r1, [r4, #8]
  2b23f4:	6898      	ldr	r0, [r3, #8]
  2b23f6:	f7cc ea56 	blx	27e8a4 <_stack+0x1fe8a4>
  2b23fa:	2280      	movs	r2, #128
  2b23fc:	0612      	lsls	r2, r2, #24
  2b23fe:	4692      	mov	sl, r2
  2b2400:	2280      	movs	r2, #128
  2b2402:	0612      	lsls	r2, r2, #24
  2b2404:	4681      	mov	r9, r0
  2b2406:	2100      	movs	r1, #0
  2b2408:	18b8      	adds	r0, r7, r2
  2b240a:	f7cc eec0 	blx	27f18c <_stack+0x1ff18c>
  2b240e:	44da      	add	sl, fp
  2b2410:	4649      	mov	r1, r9
  2b2412:	9007      	str	r0, [sp, #28]
  2b2414:	4650      	mov	r0, sl
  2b2416:	f7cc eeba 	blx	27f18c <_stack+0x1ff18c>
  2b241a:	1c01      	adds	r1, r0, #0
  2b241c:	9807      	ldr	r0, [sp, #28]
  2b241e:	f7cc edde 	blx	27efdc <_stack+0x1fefdc>
  2b2422:	2380      	movs	r3, #128
  2b2424:	061b      	lsls	r3, r3, #24
  2b2426:	1c19      	adds	r1, r3, #0
  2b2428:	4449      	add	r1, r9
  2b242a:	9041      	str	r0, [sp, #260]
  2b242c:	1c38      	adds	r0, r7, #0
  2b242e:	f7cc eeae 	blx	27f18c <_stack+0x1ff18c>
  2b2432:	2100      	movs	r1, #0
  2b2434:	4681      	mov	r9, r0
  2b2436:	4658      	mov	r0, fp
  2b2438:	f7cc eea8 	blx	27f18c <_stack+0x1ff18c>
  2b243c:	1c01      	adds	r1, r0, #0
  2b243e:	4648      	mov	r0, r9
  2b2440:	f7cc edcc 	blx	27efdc <_stack+0x1fefdc>
  2b2444:	ad41      	add	r5, sp, #260
  2b2446:	6068      	str	r0, [r5, #4]
  2b2448:	4651      	mov	r1, sl
  2b244a:	4650      	mov	r0, sl
  2b244c:	f7cc ee9e 	blx	27f18c <_stack+0x1ff18c>
  2b2450:	1c39      	adds	r1, r7, #0
  2b2452:	4682      	mov	sl, r0
  2b2454:	1c38      	adds	r0, r7, #0
  2b2456:	f7cc ee9a 	blx	27f18c <_stack+0x1ff18c>
  2b245a:	1c01      	adds	r1, r0, #0
  2b245c:	4650      	mov	r0, sl
  2b245e:	f7cc edbe 	blx	27efdc <_stack+0x1fefdc>
  2b2462:	60a8      	str	r0, [r5, #8]
  2b2464:	1c28      	adds	r0, r5, #0
  2b2466:	f7dd fd07 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2b246a:	9841      	ldr	r0, [sp, #260]
  2b246c:	686a      	ldr	r2, [r5, #4]
  2b246e:	68ad      	ldr	r5, [r5, #8]
  2b2470:	af3d      	add	r7, sp, #244
  2b2472:	903d      	str	r0, [sp, #244]
  2b2474:	607a      	str	r2, [r7, #4]
  2b2476:	6821      	ldr	r1, [r4, #0]
  2b2478:	60bd      	str	r5, [r7, #8]
  2b247a:	4692      	mov	sl, r2
  2b247c:	f7cc ee86 	blx	27f18c <_stack+0x1ff18c>
  2b2480:	6861      	ldr	r1, [r4, #4]
  2b2482:	4681      	mov	r9, r0
  2b2484:	4650      	mov	r0, sl
  2b2486:	f7cc ee82 	blx	27f18c <_stack+0x1ff18c>
  2b248a:	1c01      	adds	r1, r0, #0
  2b248c:	4648      	mov	r0, r9
  2b248e:	f7cc eda6 	blx	27efdc <_stack+0x1fefdc>
  2b2492:	68a1      	ldr	r1, [r4, #8]
  2b2494:	4682      	mov	sl, r0
  2b2496:	1c28      	adds	r0, r5, #0
  2b2498:	f7cc ee78 	blx	27f18c <_stack+0x1ff18c>
  2b249c:	1c01      	adds	r1, r0, #0
  2b249e:	4650      	mov	r0, sl
  2b24a0:	f7cc ed9c 	blx	27efdc <_stack+0x1fefdc>
  2b24a4:	2380      	movs	r3, #128
  2b24a6:	061b      	lsls	r3, r3, #24
  2b24a8:	18c0      	adds	r0, r0, r3
  2b24aa:	ad09      	add	r5, sp, #36
  2b24ac:	60f8      	str	r0, [r7, #12]
  2b24ae:	1c28      	adds	r0, r5, #0
  2b24b0:	f7f2 fe76 	bl	2a51a0 <_ZN10PhysicInfoC1Ev>
  2b24b4:	9a05      	ldr	r2, [sp, #20]
  2b24b6:	4e53      	ldr	r6, [pc, #332]	(2b2604 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x240>)
  2b24b8:	6b13      	ldr	r3, [r2, #48]
  2b24ba:	4a53      	ldr	r2, [pc, #332]	(2b2608 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x244>)
  2b24bc:	447e      	add	r6, pc
  2b24be:	8859      	ldrh	r1, [r3, #2]
  2b24c0:	4291      	cmp	r1, r2
  2b24c2:	d100      	bne.n	2b24c6 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x102>
  2b24c4:	e095      	b.n	2b25f2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x22e>
  2b24c6:	881a      	ldrh	r2, [r3, #0]
  2b24c8:	802a      	strh	r2, [r5, #0]
  2b24ca:	885a      	ldrh	r2, [r3, #2]
  2b24cc:	806a      	strh	r2, [r5, #2]
  2b24ce:	685a      	ldr	r2, [r3, #4]
  2b24d0:	606a      	str	r2, [r5, #4]
  2b24d2:	689a      	ldr	r2, [r3, #8]
  2b24d4:	60aa      	str	r2, [r5, #8]
  2b24d6:	68da      	ldr	r2, [r3, #12]
  2b24d8:	60ea      	str	r2, [r5, #12]
  2b24da:	691a      	ldr	r2, [r3, #16]
  2b24dc:	612a      	str	r2, [r5, #16]
  2b24de:	695a      	ldr	r2, [r3, #20]
  2b24e0:	616a      	str	r2, [r5, #20]
  2b24e2:	699a      	ldr	r2, [r3, #24]
  2b24e4:	61aa      	str	r2, [r5, #24]
  2b24e6:	69da      	ldr	r2, [r3, #28]
  2b24e8:	61ea      	str	r2, [r5, #28]
  2b24ea:	6a1a      	ldr	r2, [r3, #32]
  2b24ec:	622a      	str	r2, [r5, #32]
  2b24ee:	6a5a      	ldr	r2, [r3, #36]
  2b24f0:	626a      	str	r2, [r5, #36]
  2b24f2:	2250      	movs	r2, #80
  2b24f4:	5a99      	ldrh	r1, [r3, r2]
  2b24f6:	52a9      	strh	r1, [r5, r2]
  2b24f8:	2252      	movs	r2, #82
  2b24fa:	5a99      	ldrh	r1, [r3, r2]
  2b24fc:	52a9      	strh	r1, [r5, r2]
  2b24fe:	2254      	movs	r2, #84
  2b2500:	5a9b      	ldrh	r3, [r3, r2]
  2b2502:	1c29      	adds	r1, r5, #0
  2b2504:	52ab      	strh	r3, [r5, r2]
  2b2506:	4b41      	ldr	r3, [pc, #260]	(2b260c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x248>)
  2b2508:	58f3      	ldr	r3, [r6, r3]
  2b250a:	881a      	ldrh	r2, [r3, #0]
  2b250c:	3204      	adds	r2, #4
  2b250e:	801a      	strh	r2, [r3, #0]
  2b2510:	9a06      	ldr	r2, [sp, #24]
  2b2512:	4643      	mov	r3, r8
  2b2514:	9300      	str	r3, [sp, #0]
  2b2516:	9201      	str	r2, [sp, #4]
  2b2518:	9b4e      	ldr	r3, [sp, #312]
  2b251a:	9805      	ldr	r0, [sp, #20]
  2b251c:	1c3a      	adds	r2, r7, #0
  2b251e:	9302      	str	r3, [sp, #8]
  2b2520:	1c23      	adds	r3, r4, #0
  2b2522:	f7fe fe6f 	bl	2b1204 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_>
  2b2526:	2800      	cmp	r0, #0
  2b2528:	d063      	beq.n	2b25f2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x22e>
  2b252a:	9b06      	ldr	r3, [sp, #24]
  2b252c:	2b00      	cmp	r3, #0
  2b252e:	d060      	beq.n	2b25f2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x22e>
  2b2530:	6818      	ldr	r0, [r3, #0]
  2b2532:	6821      	ldr	r1, [r4, #0]
  2b2534:	f7cc e9b6 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2538:	9a06      	ldr	r2, [sp, #24]
  2b253a:	1c06      	adds	r6, r0, #0
  2b253c:	6861      	ldr	r1, [r4, #4]
  2b253e:	6850      	ldr	r0, [r2, #4]
  2b2540:	f7cc e9b0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2544:	9b06      	ldr	r3, [sp, #24]
  2b2546:	1c07      	adds	r7, r0, #0
  2b2548:	68a1      	ldr	r1, [r4, #8]
  2b254a:	6898      	ldr	r0, [r3, #8]
  2b254c:	f7cc e9aa 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2550:	1c31      	adds	r1, r6, #0
  2b2552:	1c05      	adds	r5, r0, #0
  2b2554:	1c30      	adds	r0, r6, #0
  2b2556:	f7cc ee1a 	blx	27f18c <_stack+0x1ff18c>
  2b255a:	1c39      	adds	r1, r7, #0
  2b255c:	1c06      	adds	r6, r0, #0
  2b255e:	1c38      	adds	r0, r7, #0
  2b2560:	f7cc ee14 	blx	27f18c <_stack+0x1ff18c>
  2b2564:	1c01      	adds	r1, r0, #0
  2b2566:	1c30      	adds	r0, r6, #0
  2b2568:	f7cc ed38 	blx	27efdc <_stack+0x1fefdc>
  2b256c:	1c29      	adds	r1, r5, #0
  2b256e:	1c06      	adds	r6, r0, #0
  2b2570:	1c28      	adds	r0, r5, #0
  2b2572:	f7cc ee0c 	blx	27f18c <_stack+0x1ff18c>
  2b2576:	1c01      	adds	r1, r0, #0
  2b2578:	1c30      	adds	r0, r6, #0
  2b257a:	f7cc ed30 	blx	27efdc <_stack+0x1fefdc>
  2b257e:	f7cc ebae 	blx	27ecdc <_stack+0x1fecdc>
  2b2582:	f7cc e8d6 	blx	27e730 <_stack+0x1fe730>
  2b2586:	f7cc eb0e 	blx	27eba4 <_stack+0x1feba4>
  2b258a:	4642      	mov	r2, r8
  2b258c:	6821      	ldr	r1, [r4, #0]
  2b258e:	1c07      	adds	r7, r0, #0
  2b2590:	6810      	ldr	r0, [r2, #0]
  2b2592:	f7cc e988 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2596:	4643      	mov	r3, r8
  2b2598:	1c05      	adds	r5, r0, #0
  2b259a:	6861      	ldr	r1, [r4, #4]
  2b259c:	6858      	ldr	r0, [r3, #4]
  2b259e:	f7cc e982 	blx	27e8a4 <_stack+0x1fe8a4>
  2b25a2:	4642      	mov	r2, r8
  2b25a4:	1c06      	adds	r6, r0, #0
  2b25a6:	68a1      	ldr	r1, [r4, #8]
  2b25a8:	6890      	ldr	r0, [r2, #8]
  2b25aa:	f7cc e97c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b25ae:	1c29      	adds	r1, r5, #0
  2b25b0:	1c04      	adds	r4, r0, #0
  2b25b2:	1c28      	adds	r0, r5, #0
  2b25b4:	f7cc edea 	blx	27f18c <_stack+0x1ff18c>
  2b25b8:	1c31      	adds	r1, r6, #0
  2b25ba:	1c05      	adds	r5, r0, #0
  2b25bc:	1c30      	adds	r0, r6, #0
  2b25be:	f7cc ede6 	blx	27f18c <_stack+0x1ff18c>
  2b25c2:	1c01      	adds	r1, r0, #0
  2b25c4:	1c28      	adds	r0, r5, #0
  2b25c6:	f7cc ed0a 	blx	27efdc <_stack+0x1fefdc>
  2b25ca:	1c21      	adds	r1, r4, #0
  2b25cc:	1c05      	adds	r5, r0, #0
  2b25ce:	1c20      	adds	r0, r4, #0
  2b25d0:	f7cc eddc 	blx	27f18c <_stack+0x1ff18c>
  2b25d4:	1c01      	adds	r1, r0, #0
  2b25d6:	1c28      	adds	r0, r5, #0
  2b25d8:	f7cc ed00 	blx	27efdc <_stack+0x1fefdc>
  2b25dc:	f7cc eb7e 	blx	27ecdc <_stack+0x1fecdc>
  2b25e0:	f7cc e8a6 	blx	27e730 <_stack+0x1fe730>
  2b25e4:	f7cc eade 	blx	27eba4 <_stack+0x1feba4>
  2b25e8:	1c01      	adds	r1, r0, #0
  2b25ea:	1c38      	adds	r0, r7, #0
  2b25ec:	f7cc ed62 	blx	27f0b4 <_stack+0x1ff0b4>
  2b25f0:	e001      	b.n	2b25f6 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_+0x232>
  2b25f2:	20fe      	movs	r0, #254
  2b25f4:	0580      	lsls	r0, r0, #22
  2b25f6:	b045      	add	sp, #276
  2b25f8:	bc3c      	pop	{r2, r3, r4, r5}
  2b25fa:	4690      	mov	r8, r2
  2b25fc:	4699      	mov	r9, r3
  2b25fe:	46a2      	mov	sl, r4
  2b2600:	46ab      	mov	fp, r5
  2b2602:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b2604:	003c16c8 	.word	0x003c16c8
  2b2608:	00005ffd 	.word	0x00005ffd
  2b260c:	00002d18 	.word	0x00002d18
