/* _ZN7Vehicle24InitV12LamborghiniSoundsEv
 * Vehicle::InitV12LamborghiniSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56341
 * Address: 0x0034a37d  Size: 0x374
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56341
 * Status: analysis listing
 */

0034a37c <_ZN7Vehicle24InitV12LamborghiniSoundsEv>:
  34a37c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34a37e:	465f      	mov	r7, fp
  34a380:	4656      	mov	r6, sl
  34a382:	464d      	mov	r5, r9
  34a384:	4644      	mov	r4, r8
  34a386:	b4f0      	push	{r4, r5, r6, r7}
  34a388:	4baf      	ldr	r3, [pc, #700]	(34a648 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2cc>)
  34a38a:	49b0      	ldr	r1, [pc, #704]	(34a64c <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2d0>)
  34a38c:	1c05      	adds	r5, r0, #0
  34a38e:	447b      	add	r3, pc
  34a390:	20bc      	movs	r0, #188
  34a392:	b085      	sub	sp, #20
  34a394:	1859      	adds	r1, r3, r1
  34a396:	4aae      	ldr	r2, [pc, #696]	(34a650 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2d4>)
  34a398:	0080      	lsls	r0, r0, #2
  34a39a:	2301      	movs	r3, #1
  34a39c:	f737 f8c0 	bl	281520 <_Z11CustomAllocjPKcii>
  34a3a0:	1c04      	adds	r4, r0, #0
  34a3a2:	f01f ff13 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34a3a6:	21f6      	movs	r1, #246
  34a3a8:	23fa      	movs	r3, #250
  34a3aa:	2700      	movs	r7, #0
  34a3ac:	004a      	lsls	r2, r1, #1
  34a3ae:	009b      	lsls	r3, r3, #2
  34a3b0:	2080      	movs	r0, #128
  34a3b2:	60a7      	str	r7, [r4, #8]
  34a3b4:	4692      	mov	sl, r2
  34a3b6:	50ab      	str	r3, [r5, r2]
  34a3b8:	0080      	lsls	r0, r0, #2
  34a3ba:	4aa6      	ldr	r2, [pc, #664]	(34a654 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2d8>)
  34a3bc:	502f      	str	r7, [r5, r0]
  34a3be:	9001      	str	r0, [sp, #4]
  34a3c0:	9302      	str	r3, [sp, #8]
  34a3c2:	20f8      	movs	r0, #248
  34a3c4:	26ec      	movs	r6, #236
  34a3c6:	23fa      	movs	r3, #250
  34a3c8:	0076      	lsls	r6, r6, #1
  34a3ca:	0041      	lsls	r1, r0, #1
  34a3cc:	011b      	lsls	r3, r3, #4
  34a3ce:	51aa      	str	r2, [r5, r6]
  34a3d0:	506b      	str	r3, [r5, r1]
  34a3d2:	6022      	str	r2, [r4, #0]
  34a3d4:	4653      	mov	r3, sl
  34a3d6:	58ea      	ldr	r2, [r5, r3]
  34a3d8:	23f0      	movs	r3, #240
  34a3da:	005b      	lsls	r3, r3, #1
  34a3dc:	6062      	str	r2, [r4, #4]
  34a3de:	50ea      	str	r2, [r5, r3]
  34a3e0:	2301      	movs	r3, #1
  34a3e2:	468b      	mov	fp, r1
  34a3e4:	2001      	movs	r0, #1
  34a3e6:	21ca      	movs	r1, #202
  34a3e8:	425b      	negs	r3, r3
  34a3ea:	004a      	lsls	r2, r1, #1
  34a3ec:	6160      	str	r0, [r4, #20]
  34a3ee:	6123      	str	r3, [r4, #16]
  34a3f0:	58ab      	ldr	r3, [r5, r2]
  34a3f2:	4681      	mov	r9, r0
  34a3f4:	4690      	mov	r8, r2
  34a3f6:	60e3      	str	r3, [r4, #12]
  34a3f8:	2383      	movs	r3, #131
  34a3fa:	58a8      	ldr	r0, [r5, r2]
  34a3fc:	009b      	lsls	r3, r3, #2
  34a3fe:	9303      	str	r3, [sp, #12]
  34a400:	f734 ecc6 	blx	27ed90 <_stack+0x1fed90>
  34a404:	9903      	ldr	r1, [sp, #12]
  34a406:	23ba      	movs	r3, #186
  34a408:	464a      	mov	r2, r9
  34a40a:	009b      	lsls	r3, r3, #2
  34a40c:	5068      	str	r0, [r5, r1]
  34a40e:	54e2      	strb	r2, [r4, r3]
  34a410:	4a91      	ldr	r2, [pc, #580]	(34a658 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2dc>)
  34a412:	23bb      	movs	r3, #187
  34a414:	009b      	lsls	r3, r3, #2
  34a416:	50e2      	str	r2, [r4, r3]
  34a418:	23ae      	movs	r3, #174
  34a41a:	4890      	ldr	r0, [pc, #576]	(34a65c <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2e0>)
  34a41c:	005b      	lsls	r3, r3, #1
  34a41e:	2206      	movs	r2, #6
  34a420:	50e2      	str	r2, [r4, r3]
  34a422:	23c0      	movs	r3, #192
  34a424:	005b      	lsls	r3, r3, #1
  34a426:	498e      	ldr	r1, [pc, #568]	(34a660 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2e4>)
  34a428:	50e0      	str	r0, [r4, r3]
  34a42a:	23b0      	movs	r3, #176
  34a42c:	005b      	lsls	r3, r3, #1
  34a42e:	4a8d      	ldr	r2, [pc, #564]	(34a664 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2e8>)
  34a430:	50e1      	str	r1, [r4, r3]
  34a432:	23b2      	movs	r3, #178
  34a434:	005b      	lsls	r3, r3, #1
  34a436:	50e2      	str	r2, [r4, r3]
  34a438:	23b4      	movs	r3, #180
  34a43a:	005b      	lsls	r3, r3, #1
  34a43c:	3a02      	subs	r2, #2
  34a43e:	50e2      	str	r2, [r4, r3]
  34a440:	23b6      	movs	r3, #182
  34a442:	005b      	lsls	r3, r3, #1
  34a444:	3201      	adds	r2, #1
  34a446:	50e2      	str	r2, [r4, r3]
  34a448:	23b8      	movs	r3, #184
  34a44a:	005b      	lsls	r3, r3, #1
  34a44c:	3a03      	subs	r2, #3
  34a44e:	50e2      	str	r2, [r4, r3]
  34a450:	22ba      	movs	r2, #186
  34a452:	23d2      	movs	r3, #210
  34a454:	00db      	lsls	r3, r3, #3
  34a456:	0052      	lsls	r2, r2, #1
  34a458:	50a3      	str	r3, [r4, r2]
  34a45a:	21fa      	movs	r1, #250
  34a45c:	22c2      	movs	r2, #194
  34a45e:	4684      	mov	ip, r0
  34a460:	0052      	lsls	r2, r2, #1
  34a462:	00c9      	lsls	r1, r1, #3
  34a464:	4880      	ldr	r0, [pc, #512]	(34a668 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2ec>)
  34a466:	50a1      	str	r1, [r4, r2]
  34a468:	22c4      	movs	r2, #196
  34a46a:	0052      	lsls	r2, r2, #1
  34a46c:	497f      	ldr	r1, [pc, #508]	(34a66c <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2f0>)
  34a46e:	50a0      	str	r0, [r4, r2]
  34a470:	22c6      	movs	r2, #198
  34a472:	0052      	lsls	r2, r2, #1
  34a474:	487e      	ldr	r0, [pc, #504]	(34a670 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2f4>)
  34a476:	50a1      	str	r1, [r4, r2]
  34a478:	22c8      	movs	r2, #200
  34a47a:	0052      	lsls	r2, r2, #1
  34a47c:	50a0      	str	r0, [r4, r2]
  34a47e:	22fa      	movs	r2, #250
  34a480:	4641      	mov	r1, r8
  34a482:	487c      	ldr	r0, [pc, #496]	(34a674 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2f8>)
  34a484:	0152      	lsls	r2, r2, #5
  34a486:	5062      	str	r2, [r4, r1]
  34a488:	22cc      	movs	r2, #204
  34a48a:	0052      	lsls	r2, r2, #1
  34a48c:	50a0      	str	r0, [r4, r2]
  34a48e:	22d2      	movs	r2, #210
  34a490:	0052      	lsls	r2, r2, #1
  34a492:	4979      	ldr	r1, [pc, #484]	(34a678 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2fc>)
  34a494:	50a7      	str	r7, [r4, r2]
  34a496:	22d4      	movs	r2, #212
  34a498:	0052      	lsls	r2, r2, #1
  34a49a:	50a1      	str	r1, [r4, r2]
  34a49c:	4977      	ldr	r1, [pc, #476]	(34a67c <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x300>)
  34a49e:	22d6      	movs	r2, #214
  34a4a0:	0052      	lsls	r2, r2, #1
  34a4a2:	50a1      	str	r1, [r4, r2]
  34a4a4:	4976      	ldr	r1, [pc, #472]	(34a680 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x304>)
  34a4a6:	22d8      	movs	r2, #216
  34a4a8:	0052      	lsls	r2, r2, #1
  34a4aa:	50a1      	str	r1, [r4, r2]
  34a4ac:	4975      	ldr	r1, [pc, #468]	(34a684 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x308>)
  34a4ae:	22da      	movs	r2, #218
  34a4b0:	0052      	lsls	r2, r2, #1
  34a4b2:	50a1      	str	r1, [r4, r2]
  34a4b4:	4974      	ldr	r1, [pc, #464]	(34a688 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x30c>)
  34a4b6:	22dc      	movs	r2, #220
  34a4b8:	0052      	lsls	r2, r2, #1
  34a4ba:	50a1      	str	r1, [r4, r2]
  34a4bc:	4973      	ldr	r1, [pc, #460]	(34a68c <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x310>)
  34a4be:	22e2      	movs	r2, #226
  34a4c0:	0052      	lsls	r2, r2, #1
  34a4c2:	50a1      	str	r1, [r4, r2]
  34a4c4:	4972      	ldr	r1, [pc, #456]	(34a690 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x314>)
  34a4c6:	22e4      	movs	r2, #228
  34a4c8:	0052      	lsls	r2, r2, #1
  34a4ca:	50a1      	str	r1, [r4, r2]
  34a4cc:	4971      	ldr	r1, [pc, #452]	(34a694 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x318>)
  34a4ce:	22e6      	movs	r2, #230
  34a4d0:	0052      	lsls	r2, r2, #1
  34a4d2:	50a1      	str	r1, [r4, r2]
  34a4d4:	4970      	ldr	r1, [pc, #448]	(34a698 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x31c>)
  34a4d6:	22e8      	movs	r2, #232
  34a4d8:	0052      	lsls	r2, r2, #1
  34a4da:	50a1      	str	r1, [r4, r2]
  34a4dc:	4680      	mov	r8, r0
  34a4de:	21ea      	movs	r1, #234
  34a4e0:	30a2      	adds	r0, #162
  34a4e2:	0049      	lsls	r1, r1, #1
  34a4e4:	30ff      	adds	r0, #255
  34a4e6:	5060      	str	r0, [r4, r1]
  34a4e8:	59a9      	ldr	r1, [r5, r6]
  34a4ea:	2007      	movs	r0, #7
  34a4ec:	51a1      	str	r1, [r4, r6]
  34a4ee:	21f2      	movs	r1, #242
  34a4f0:	0049      	lsls	r1, r1, #1
  34a4f2:	5060      	str	r0, [r4, r1]
  34a4f4:	2182      	movs	r1, #130
  34a4f6:	4660      	mov	r0, ip
  34a4f8:	0089      	lsls	r1, r1, #2
  34a4fa:	5060      	str	r0, [r4, r1]
  34a4fc:	4858      	ldr	r0, [pc, #352]	(34a660 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2e4>)
  34a4fe:	21f4      	movs	r1, #244
  34a500:	0049      	lsls	r1, r1, #1
  34a502:	5060      	str	r0, [r4, r1]
  34a504:	4965      	ldr	r1, [pc, #404]	(34a69c <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x320>)
  34a506:	4650      	mov	r0, sl
  34a508:	5021      	str	r1, [r4, r0]
  34a50a:	4658      	mov	r0, fp
  34a50c:	3104      	adds	r1, #4
  34a50e:	5021      	str	r1, [r4, r0]
  34a510:	4863      	ldr	r0, [pc, #396]	(34a6a0 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x324>)
  34a512:	21fa      	movs	r1, #250
  34a514:	0049      	lsls	r1, r1, #1
  34a516:	5060      	str	r0, [r4, r1]
  34a518:	21fc      	movs	r1, #252
  34a51a:	0049      	lsls	r1, r1, #1
  34a51c:	3001      	adds	r0, #1
  34a51e:	5060      	str	r0, [r4, r1]
  34a520:	21fe      	movs	r1, #254
  34a522:	0049      	lsls	r1, r1, #1
  34a524:	3803      	subs	r0, #3
  34a526:	5060      	str	r0, [r4, r1]
  34a528:	9901      	ldr	r1, [sp, #4]
  34a52a:	5063      	str	r3, [r4, r1]
  34a52c:	9802      	ldr	r0, [sp, #8]
  34a52e:	9b03      	ldr	r3, [sp, #12]
  34a530:	495c      	ldr	r1, [pc, #368]	(34a6a4 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x328>)
  34a532:	50e0      	str	r0, [r4, r3]
  34a534:	2384      	movs	r3, #132
  34a536:	009b      	lsls	r3, r3, #2
  34a538:	50e1      	str	r1, [r4, r3]
  34a53a:	494b      	ldr	r1, [pc, #300]	(34a668 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2ec>)
  34a53c:	2385      	movs	r3, #133
  34a53e:	009b      	lsls	r3, r3, #2
  34a540:	484a      	ldr	r0, [pc, #296]	(34a66c <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2f0>)
  34a542:	50e1      	str	r1, [r4, r3]
  34a544:	2386      	movs	r3, #134
  34a546:	009b      	lsls	r3, r3, #2
  34a548:	4949      	ldr	r1, [pc, #292]	(34a670 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x2f4>)
  34a54a:	50e0      	str	r0, [r4, r3]
  34a54c:	2387      	movs	r3, #135
  34a54e:	009b      	lsls	r3, r3, #2
  34a550:	50e1      	str	r1, [r4, r3]
  34a552:	2388      	movs	r3, #136
  34a554:	4640      	mov	r0, r8
  34a556:	009b      	lsls	r3, r3, #2
  34a558:	50e0      	str	r0, [r4, r3]
  34a55a:	238b      	movs	r3, #139
  34a55c:	009b      	lsls	r3, r3, #2
  34a55e:	4952      	ldr	r1, [pc, #328]	(34a6a8 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x32c>)
  34a560:	50e7      	str	r7, [r4, r3]
  34a562:	238c      	movs	r3, #140
  34a564:	009b      	lsls	r3, r3, #2
  34a566:	50e1      	str	r1, [r4, r3]
  34a568:	4950      	ldr	r1, [pc, #320]	(34a6ac <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x330>)
  34a56a:	238d      	movs	r3, #141
  34a56c:	009b      	lsls	r3, r3, #2
  34a56e:	50e1      	str	r1, [r4, r3]
  34a570:	494f      	ldr	r1, [pc, #316]	(34a6b0 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x334>)
  34a572:	238e      	movs	r3, #142
  34a574:	009b      	lsls	r3, r3, #2
  34a576:	50e1      	str	r1, [r4, r3]
  34a578:	494e      	ldr	r1, [pc, #312]	(34a6b4 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x338>)
  34a57a:	238f      	movs	r3, #143
  34a57c:	009b      	lsls	r3, r3, #2
  34a57e:	50e1      	str	r1, [r4, r3]
  34a580:	494d      	ldr	r1, [pc, #308]	(34a6b8 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x33c>)
  34a582:	2390      	movs	r3, #144
  34a584:	009b      	lsls	r3, r3, #2
  34a586:	50e1      	str	r1, [r4, r3]
  34a588:	494c      	ldr	r1, [pc, #304]	(34a6bc <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x340>)
  34a58a:	2391      	movs	r3, #145
  34a58c:	009b      	lsls	r3, r3, #2
  34a58e:	50e1      	str	r1, [r4, r3]
  34a590:	494b      	ldr	r1, [pc, #300]	(34a6c0 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x344>)
  34a592:	2393      	movs	r3, #147
  34a594:	009b      	lsls	r3, r3, #2
  34a596:	50e1      	str	r1, [r4, r3]
  34a598:	494a      	ldr	r1, [pc, #296]	(34a6c4 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x348>)
  34a59a:	2394      	movs	r3, #148
  34a59c:	009b      	lsls	r3, r3, #2
  34a59e:	50e1      	str	r1, [r4, r3]
  34a5a0:	4949      	ldr	r1, [pc, #292]	(34a6c8 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x34c>)
  34a5a2:	2395      	movs	r3, #149
  34a5a4:	009b      	lsls	r3, r3, #2
  34a5a6:	50e1      	str	r1, [r4, r3]
  34a5a8:	4948      	ldr	r1, [pc, #288]	(34a6cc <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x350>)
  34a5aa:	2396      	movs	r3, #150
  34a5ac:	009b      	lsls	r3, r3, #2
  34a5ae:	50e1      	str	r1, [r4, r3]
  34a5b0:	4947      	ldr	r1, [pc, #284]	(34a6d0 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x354>)
  34a5b2:	2397      	movs	r3, #151
  34a5b4:	009b      	lsls	r3, r3, #2
  34a5b6:	50e1      	str	r1, [r4, r3]
  34a5b8:	4946      	ldr	r1, [pc, #280]	(34a6d4 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x358>)
  34a5ba:	2398      	movs	r3, #152
  34a5bc:	009b      	lsls	r3, r3, #2
  34a5be:	50e1      	str	r1, [r4, r3]
  34a5c0:	59a9      	ldr	r1, [r5, r6]
  34a5c2:	2399      	movs	r3, #153
  34a5c4:	009b      	lsls	r3, r3, #2
  34a5c6:	50e1      	str	r1, [r4, r3]
  34a5c8:	239b      	movs	r3, #155
  34a5ca:	4649      	mov	r1, r9
  34a5cc:	009b      	lsls	r3, r3, #2
  34a5ce:	54e1      	strb	r1, [r4, r3]
  34a5d0:	4b41      	ldr	r3, [pc, #260]	(34a6d8 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x35c>)
  34a5d2:	4660      	mov	r0, ip
  34a5d4:	54e1      	strb	r1, [r4, r3]
  34a5d6:	3301      	adds	r3, #1
  34a5d8:	4940      	ldr	r1, [pc, #256]	(34a6dc <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x360>)
  34a5da:	54e7      	strb	r7, [r4, r3]
  34a5dc:	239c      	movs	r3, #156
  34a5de:	009b      	lsls	r3, r3, #2
  34a5e0:	50e1      	str	r1, [r4, r3]
  34a5e2:	493f      	ldr	r1, [pc, #252]	(34a6e0 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x364>)
  34a5e4:	239d      	movs	r3, #157
  34a5e6:	009b      	lsls	r3, r3, #2
  34a5e8:	50e1      	str	r1, [r4, r3]
  34a5ea:	493e      	ldr	r1, [pc, #248]	(34a6e4 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x368>)
  34a5ec:	239f      	movs	r3, #159
  34a5ee:	009b      	lsls	r3, r3, #2
  34a5f0:	50e1      	str	r1, [r4, r3]
  34a5f2:	493d      	ldr	r1, [pc, #244]	(34a6e8 <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x36c>)
  34a5f4:	23a0      	movs	r3, #160
  34a5f6:	009b      	lsls	r3, r3, #2
  34a5f8:	50e1      	str	r1, [r4, r3]
  34a5fa:	59a9      	ldr	r1, [r5, r6]
  34a5fc:	23a1      	movs	r3, #161
  34a5fe:	009b      	lsls	r3, r3, #2
  34a600:	50e1      	str	r1, [r4, r3]
  34a602:	23a2      	movs	r3, #162
  34a604:	4649      	mov	r1, r9
  34a606:	009b      	lsls	r3, r3, #2
  34a608:	54e1      	strb	r1, [r4, r3]
  34a60a:	4938      	ldr	r1, [pc, #224]	(34a6ec <_ZN7Vehicle24InitV12LamborghiniSoundsEv+0x370>)
  34a60c:	23a3      	movs	r3, #163
  34a60e:	009b      	lsls	r3, r3, #2
  34a610:	50e1      	str	r1, [r4, r3]
  34a612:	23a4      	movs	r3, #164
  34a614:	009b      	lsls	r3, r3, #2
  34a616:	50e0      	str	r0, [r4, r3]
  34a618:	23a5      	movs	r3, #165
  34a61a:	009b      	lsls	r3, r3, #2
  34a61c:	54e7      	strb	r7, [r4, r3]
  34a61e:	23a8      	movs	r3, #168
  34a620:	009b      	lsls	r3, r3, #2
  34a622:	54e7      	strb	r7, [r4, r3]
  34a624:	58a8      	ldr	r0, [r5, r2]
  34a626:	1c21      	adds	r1, r4, #0
  34a628:	f020 ff10 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34a62c:	1c20      	adds	r0, r4, #0
  34a62e:	f021 f99b 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34a632:	1c20      	adds	r0, r4, #0
  34a634:	f736 fef6 	bl	281424 <_ZdlPv>
  34a638:	b005      	add	sp, #20
  34a63a:	bc3c      	pop	{r2, r3, r4, r5}
  34a63c:	4690      	mov	r8, r2
  34a63e:	4699      	mov	r9, r3
  34a640:	46a2      	mov	sl, r4
  34a642:	46ab      	mov	fp, r5
  34a644:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34a646:	46c0      	nop			(mov r8, r8)
  34a648:	003297f6 	.word	0x003297f6
  34a64c:	fff4eccc 	.word	0xfff4eccc
  34a650:	00001558 	.word	0x00001558
  34a654:	00001388 	.word	0x00001388
  34a658:	3dcccccd 	.word	0x3dcccccd
  34a65c:	42c80000 	.word	0x42c80000
  34a660:	0000068f 	.word	0x0000068f
  34a664:	0000069b 	.word	0x0000069b
  34a668:	00000bb8 	.word	0x00000bb8
  34a66c:	00001194 	.word	0x00001194
  34a670:	00001964 	.word	0x00001964
  34a674:	00001d62 	.word	0x00001d62
  34a678:	0000074d 	.word	0x0000074d
  34a67c:	00000cd7 	.word	0x00000cd7
  34a680:	00001212 	.word	0x00001212
  34a684:	00001815 	.word	0x00001815
  34a688:	00001e82 	.word	0x00001e82
  34a68c:	0000094c 	.word	0x0000094c
  34a690:	00000e8d 	.word	0x00000e8d
  34a694:	000014ce 	.word	0x000014ce
  34a698:	00001b02 	.word	0x00001b02
  34a69c:	00000692 	.word	0x00000692
  34a6a0:	00000693 	.word	0x00000693
  34a6a4:	0000091f 	.word	0x0000091f
  34a6a8:	000004ec 	.word	0x000004ec
  34a6ac:	00000a34 	.word	0x00000a34
  34a6b0:	00000d36 	.word	0x00000d36
  34a6b4:	000011a4 	.word	0x000011a4
  34a6b8:	000017a1 	.word	0x000017a1
  34a6bc:	00001d88 	.word	0x00001d88
  34a6c0:	0000069e 	.word	0x0000069e
  34a6c4:	00000ba3 	.word	0x00000ba3
  34a6c8:	00000eb8 	.word	0x00000eb8
  34a6cc:	00001412 	.word	0x00001412
  34a6d0:	00001a52 	.word	0x00001a52
  34a6d4:	00001e5e 	.word	0x00001e5e
  34a6d8:	0000026d 	.word	0x0000026d
  34a6dc:	00000695 	.word	0x00000695
  34a6e0:	42480000 	.word	0x42480000
  34a6e4:	000011a2 	.word	0x000011a2
  34a6e8:	00000ba9 	.word	0x00000ba9
  34a6ec:	0000069c 	.word	0x0000069c
