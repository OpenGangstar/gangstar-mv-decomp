/* _ZN7Vehicle13InitRUFSoundsEv
 * Vehicle::InitRUFSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60127
 * Address: 0x003494c9  Size: 0x318
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60127
 * Status: analysis listing
 */

003494c8 <_ZN7Vehicle13InitRUFSoundsEv>:
  3494c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3494ca:	465f      	mov	r7, fp
  3494cc:	4656      	mov	r6, sl
  3494ce:	464d      	mov	r5, r9
  3494d0:	4644      	mov	r4, r8
  3494d2:	b4f0      	push	{r4, r5, r6, r7}
  3494d4:	4ba3      	ldr	r3, [pc, #652]	(349764 <_ZN7Vehicle13InitRUFSoundsEv+0x29c>)
  3494d6:	49a4      	ldr	r1, [pc, #656]	(349768 <_ZN7Vehicle13InitRUFSoundsEv+0x2a0>)
  3494d8:	1c05      	adds	r5, r0, #0
  3494da:	447b      	add	r3, pc
  3494dc:	20bc      	movs	r0, #188
  3494de:	b085      	sub	sp, #20
  3494e0:	1859      	adds	r1, r3, r1
  3494e2:	4aa2      	ldr	r2, [pc, #648]	(34976c <_ZN7Vehicle13InitRUFSoundsEv+0x2a4>)
  3494e4:	0080      	lsls	r0, r0, #2
  3494e6:	2301      	movs	r3, #1
  3494e8:	f738 f81a 	bl	281520 <_Z11CustomAllocjPKcii>
  3494ec:	1c04      	adds	r4, r0, #0
  3494ee:	f020 fe6d 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  3494f2:	20f6      	movs	r0, #246
  3494f4:	2380      	movs	r3, #128
  3494f6:	22fa      	movs	r2, #250
  3494f8:	2700      	movs	r7, #0
  3494fa:	0041      	lsls	r1, r0, #1
  3494fc:	0092      	lsls	r2, r2, #2
  3494fe:	009b      	lsls	r3, r3, #2
  349500:	60a7      	str	r7, [r4, #8]
  349502:	506a      	str	r2, [r5, r1]
  349504:	50ef      	str	r7, [r5, r3]
  349506:	9202      	str	r2, [sp, #8]
  349508:	4b99      	ldr	r3, [pc, #612]	(349770 <_ZN7Vehicle13InitRUFSoundsEv+0x2a8>)
  34950a:	4a9a      	ldr	r2, [pc, #616]	(349774 <_ZN7Vehicle13InitRUFSoundsEv+0x2ac>)
  34950c:	20f8      	movs	r0, #248
  34950e:	26ec      	movs	r6, #236
  349510:	0076      	lsls	r6, r6, #1
  349512:	468a      	mov	sl, r1
  349514:	0041      	lsls	r1, r0, #1
  349516:	51ab      	str	r3, [r5, r6]
  349518:	506a      	str	r2, [r5, r1]
  34951a:	6023      	str	r3, [r4, #0]
  34951c:	4653      	mov	r3, sl
  34951e:	58ea      	ldr	r2, [r5, r3]
  349520:	23f0      	movs	r3, #240
  349522:	005b      	lsls	r3, r3, #1
  349524:	6062      	str	r2, [r4, #4]
  349526:	50ea      	str	r2, [r5, r3]
  349528:	2301      	movs	r3, #1
  34952a:	468b      	mov	fp, r1
  34952c:	2001      	movs	r0, #1
  34952e:	21ca      	movs	r1, #202
  349530:	425b      	negs	r3, r3
  349532:	004a      	lsls	r2, r1, #1
  349534:	6160      	str	r0, [r4, #20]
  349536:	6123      	str	r3, [r4, #16]
  349538:	58ab      	ldr	r3, [r5, r2]
  34953a:	4681      	mov	r9, r0
  34953c:	4690      	mov	r8, r2
  34953e:	60e3      	str	r3, [r4, #12]
  349540:	2383      	movs	r3, #131
  349542:	58a8      	ldr	r0, [r5, r2]
  349544:	009b      	lsls	r3, r3, #2
  349546:	9303      	str	r3, [sp, #12]
  349548:	f735 ec22 	blx	27ed90 <_stack+0x1fed90>
  34954c:	9903      	ldr	r1, [sp, #12]
  34954e:	23ba      	movs	r3, #186
  349550:	464a      	mov	r2, r9
  349552:	009b      	lsls	r3, r3, #2
  349554:	5068      	str	r0, [r5, r1]
  349556:	54e2      	strb	r2, [r4, r3]
  349558:	4a87      	ldr	r2, [pc, #540]	(349778 <_ZN7Vehicle13InitRUFSoundsEv+0x2b0>)
  34955a:	23bb      	movs	r3, #187
  34955c:	009b      	lsls	r3, r3, #2
  34955e:	50e2      	str	r2, [r4, r3]
  349560:	23ae      	movs	r3, #174
  349562:	005b      	lsls	r3, r3, #1
  349564:	2205      	movs	r2, #5
  349566:	4885      	ldr	r0, [pc, #532]	(34977c <_ZN7Vehicle13InitRUFSoundsEv+0x2b4>)
  349568:	50e2      	str	r2, [r4, r3]
  34956a:	23c0      	movs	r3, #192
  34956c:	005b      	lsls	r3, r3, #1
  34956e:	4a84      	ldr	r2, [pc, #528]	(349780 <_ZN7Vehicle13InitRUFSoundsEv+0x2b8>)
  349570:	50e0      	str	r0, [r4, r3]
  349572:	23b0      	movs	r3, #176
  349574:	005b      	lsls	r3, r3, #1
  349576:	50e2      	str	r2, [r4, r3]
  349578:	23b2      	movs	r3, #178
  34957a:	3a02      	subs	r2, #2
  34957c:	005b      	lsls	r3, r3, #1
  34957e:	4981      	ldr	r1, [pc, #516]	(349784 <_ZN7Vehicle13InitRUFSoundsEv+0x2bc>)
  349580:	50e2      	str	r2, [r4, r3]
  349582:	23b4      	movs	r3, #180
  349584:	005b      	lsls	r3, r3, #1
  349586:	50e1      	str	r1, [r4, r3]
  349588:	23b6      	movs	r3, #182
  34958a:	005b      	lsls	r3, r3, #1
  34958c:	3903      	subs	r1, #3
  34958e:	50e1      	str	r1, [r4, r3]
  349590:	23b8      	movs	r3, #184
  349592:	005b      	lsls	r3, r3, #1
  349594:	3101      	adds	r1, #1
  349596:	50e1      	str	r1, [r4, r3]
  349598:	23c2      	movs	r3, #194
  34959a:	005b      	lsls	r3, r3, #1
  34959c:	50e2      	str	r2, [r4, r3]
  34959e:	4a7a      	ldr	r2, [pc, #488]	(349788 <_ZN7Vehicle13InitRUFSoundsEv+0x2c0>)
  3495a0:	23c4      	movs	r3, #196
  3495a2:	005b      	lsls	r3, r3, #1
  3495a4:	4979      	ldr	r1, [pc, #484]	(34978c <_ZN7Vehicle13InitRUFSoundsEv+0x2c4>)
  3495a6:	50e2      	str	r2, [r4, r3]
  3495a8:	23c6      	movs	r3, #198
  3495aa:	005b      	lsls	r3, r3, #1
  3495ac:	4a78      	ldr	r2, [pc, #480]	(349790 <_ZN7Vehicle13InitRUFSoundsEv+0x2c8>)
  3495ae:	50e1      	str	r1, [r4, r3]
  3495b0:	23c8      	movs	r3, #200
  3495b2:	005b      	lsls	r3, r3, #1
  3495b4:	50e2      	str	r2, [r4, r3]
  3495b6:	218c      	movs	r1, #140
  3495b8:	23d2      	movs	r3, #210
  3495ba:	4642      	mov	r2, r8
  3495bc:	0189      	lsls	r1, r1, #6
  3495be:	005b      	lsls	r3, r3, #1
  3495c0:	50e7      	str	r7, [r4, r3]
  3495c2:	50a1      	str	r1, [r4, r2]
  3495c4:	23d4      	movs	r3, #212
  3495c6:	22fa      	movs	r2, #250
  3495c8:	00d2      	lsls	r2, r2, #3
  3495ca:	005b      	lsls	r3, r3, #1
  3495cc:	4871      	ldr	r0, [pc, #452]	(349794 <_ZN7Vehicle13InitRUFSoundsEv+0x2cc>)
  3495ce:	50e2      	str	r2, [r4, r3]
  3495d0:	23d6      	movs	r3, #214
  3495d2:	005b      	lsls	r3, r3, #1
  3495d4:	50e0      	str	r0, [r4, r3]
  3495d6:	4870      	ldr	r0, [pc, #448]	(349798 <_ZN7Vehicle13InitRUFSoundsEv+0x2d0>)
  3495d8:	23d8      	movs	r3, #216
  3495da:	005b      	lsls	r3, r3, #1
  3495dc:	50e0      	str	r0, [r4, r3]
  3495de:	486f      	ldr	r0, [pc, #444]	(34979c <_ZN7Vehicle13InitRUFSoundsEv+0x2d4>)
  3495e0:	23da      	movs	r3, #218
  3495e2:	005b      	lsls	r3, r3, #1
  3495e4:	50e0      	str	r0, [r4, r3]
  3495e6:	23e2      	movs	r3, #226
  3495e8:	20af      	movs	r0, #175
  3495ea:	005b      	lsls	r3, r3, #1
  3495ec:	0100      	lsls	r0, r0, #4
  3495ee:	50e0      	str	r0, [r4, r3]
  3495f0:	23e4      	movs	r3, #228
  3495f2:	2096      	movs	r0, #150
  3495f4:	005b      	lsls	r3, r3, #1
  3495f6:	0140      	lsls	r0, r0, #5
  3495f8:	50e0      	str	r0, [r4, r3]
  3495fa:	4869      	ldr	r0, [pc, #420]	(3497a0 <_ZN7Vehicle13InitRUFSoundsEv+0x2d8>)
  3495fc:	23e6      	movs	r3, #230
  3495fe:	005b      	lsls	r3, r3, #1
  349600:	50e0      	str	r0, [r4, r3]
  349602:	4868      	ldr	r0, [pc, #416]	(3497a4 <_ZN7Vehicle13InitRUFSoundsEv+0x2dc>)
  349604:	23e8      	movs	r3, #232
  349606:	005b      	lsls	r3, r3, #1
  349608:	9301      	str	r3, [sp, #4]
  34960a:	50e0      	str	r0, [r4, r3]
  34960c:	4684      	mov	ip, r0
  34960e:	59a8      	ldr	r0, [r5, r6]
  349610:	23ea      	movs	r3, #234
  349612:	005b      	lsls	r3, r3, #1
  349614:	50e0      	str	r0, [r4, r3]
  349616:	23f2      	movs	r3, #242
  349618:	005b      	lsls	r3, r3, #1
  34961a:	2006      	movs	r0, #6
  34961c:	50e0      	str	r0, [r4, r3]
  34961e:	4857      	ldr	r0, [pc, #348]	(34977c <_ZN7Vehicle13InitRUFSoundsEv+0x2b4>)
  349620:	2382      	movs	r3, #130
  349622:	009b      	lsls	r3, r3, #2
  349624:	50e0      	str	r0, [r4, r3]
  349626:	4860      	ldr	r0, [pc, #384]	(3497a8 <_ZN7Vehicle13InitRUFSoundsEv+0x2e0>)
  349628:	23f4      	movs	r3, #244
  34962a:	005b      	lsls	r3, r3, #1
  34962c:	50e0      	str	r0, [r4, r3]
  34962e:	23d1      	movs	r3, #209
  349630:	4650      	mov	r0, sl
  349632:	00db      	lsls	r3, r3, #3
  349634:	5023      	str	r3, [r4, r0]
  349636:	4b5d      	ldr	r3, [pc, #372]	(3497ac <_ZN7Vehicle13InitRUFSoundsEv+0x2e4>)
  349638:	4658      	mov	r0, fp
  34963a:	5023      	str	r3, [r4, r0]
  34963c:	485c      	ldr	r0, [pc, #368]	(3497b0 <_ZN7Vehicle13InitRUFSoundsEv+0x2e8>)
  34963e:	23fa      	movs	r3, #250
  349640:	005b      	lsls	r3, r3, #1
  349642:	50e0      	str	r0, [r4, r3]
  349644:	23fc      	movs	r3, #252
  349646:	005b      	lsls	r3, r3, #1
  349648:	3805      	subs	r0, #5
  34964a:	50e0      	str	r0, [r4, r3]
  34964c:	23fe      	movs	r3, #254
  34964e:	005b      	lsls	r3, r3, #1
  349650:	3003      	adds	r0, #3
  349652:	50e0      	str	r0, [r4, r3]
  349654:	9802      	ldr	r0, [sp, #8]
  349656:	9b03      	ldr	r3, [sp, #12]
  349658:	50e0      	str	r0, [r4, r3]
  34965a:	2084      	movs	r0, #132
  34965c:	23b9      	movs	r3, #185
  34965e:	0080      	lsls	r0, r0, #2
  349660:	00db      	lsls	r3, r3, #3
  349662:	5023      	str	r3, [r4, r0]
  349664:	4b53      	ldr	r3, [pc, #332]	(3497b4 <_ZN7Vehicle13InitRUFSoundsEv+0x2ec>)
  349666:	2085      	movs	r0, #133
  349668:	0080      	lsls	r0, r0, #2
  34966a:	5023      	str	r3, [r4, r0]
  34966c:	4b47      	ldr	r3, [pc, #284]	(34978c <_ZN7Vehicle13InitRUFSoundsEv+0x2c4>)
  34966e:	2086      	movs	r0, #134
  349670:	0080      	lsls	r0, r0, #2
  349672:	5023      	str	r3, [r4, r0]
  349674:	2087      	movs	r0, #135
  349676:	23e1      	movs	r3, #225
  349678:	0080      	lsls	r0, r0, #2
  34967a:	015b      	lsls	r3, r3, #5
  34967c:	5023      	str	r3, [r4, r0]
  34967e:	2088      	movs	r0, #136
  349680:	0080      	lsls	r0, r0, #2
  349682:	5021      	str	r1, [r4, r0]
  349684:	218b      	movs	r1, #139
  349686:	0089      	lsls	r1, r1, #2
  349688:	484b      	ldr	r0, [pc, #300]	(3497b8 <_ZN7Vehicle13InitRUFSoundsEv+0x2f0>)
  34968a:	5067      	str	r7, [r4, r1]
  34968c:	218c      	movs	r1, #140
  34968e:	0089      	lsls	r1, r1, #2
  349690:	5060      	str	r0, [r4, r1]
  349692:	484a      	ldr	r0, [pc, #296]	(3497bc <_ZN7Vehicle13InitRUFSoundsEv+0x2f4>)
  349694:	218d      	movs	r1, #141
  349696:	0089      	lsls	r1, r1, #2
  349698:	5060      	str	r0, [r4, r1]
  34969a:	218e      	movs	r1, #142
  34969c:	20e1      	movs	r0, #225
  34969e:	0089      	lsls	r1, r1, #2
  3496a0:	0100      	lsls	r0, r0, #4
  3496a2:	5060      	str	r0, [r4, r1]
  3496a4:	4846      	ldr	r0, [pc, #280]	(3497c0 <_ZN7Vehicle13InitRUFSoundsEv+0x2f8>)
  3496a6:	218f      	movs	r1, #143
  3496a8:	0089      	lsls	r1, r1, #2
  3496aa:	5060      	str	r0, [r4, r1]
  3496ac:	483b      	ldr	r0, [pc, #236]	(34979c <_ZN7Vehicle13InitRUFSoundsEv+0x2d4>)
  3496ae:	2190      	movs	r1, #144
  3496b0:	0089      	lsls	r1, r1, #2
  3496b2:	5060      	str	r0, [r4, r1]
  3496b4:	2193      	movs	r1, #147
  3496b6:	20c8      	movs	r0, #200
  3496b8:	0089      	lsls	r1, r1, #2
  3496ba:	00c0      	lsls	r0, r0, #3
  3496bc:	5060      	str	r0, [r4, r1]
  3496be:	4841      	ldr	r0, [pc, #260]	(3497c4 <_ZN7Vehicle13InitRUFSoundsEv+0x2fc>)
  3496c0:	2194      	movs	r1, #148
  3496c2:	0089      	lsls	r1, r1, #2
  3496c4:	5060      	str	r0, [r4, r1]
  3496c6:	4840      	ldr	r0, [pc, #256]	(3497c8 <_ZN7Vehicle13InitRUFSoundsEv+0x300>)
  3496c8:	2195      	movs	r1, #149
  3496ca:	0089      	lsls	r1, r1, #2
  3496cc:	5060      	str	r0, [r4, r1]
  3496ce:	483f      	ldr	r0, [pc, #252]	(3497cc <_ZN7Vehicle13InitRUFSoundsEv+0x304>)
  3496d0:	2196      	movs	r1, #150
  3496d2:	0089      	lsls	r1, r1, #2
  3496d4:	5060      	str	r0, [r4, r1]
  3496d6:	2197      	movs	r1, #151
  3496d8:	4663      	mov	r3, ip
  3496da:	0089      	lsls	r1, r1, #2
  3496dc:	5063      	str	r3, [r4, r1]
  3496de:	59a8      	ldr	r0, [r5, r6]
  3496e0:	2198      	movs	r1, #152
  3496e2:	0089      	lsls	r1, r1, #2
  3496e4:	5060      	str	r0, [r4, r1]
  3496e6:	219b      	movs	r1, #155
  3496e8:	4648      	mov	r0, r9
  3496ea:	0089      	lsls	r1, r1, #2
  3496ec:	5460      	strb	r0, [r4, r1]
  3496ee:	4938      	ldr	r1, [pc, #224]	(3497d0 <_ZN7Vehicle13InitRUFSoundsEv+0x308>)
  3496f0:	4b22      	ldr	r3, [pc, #136]	(34977c <_ZN7Vehicle13InitRUFSoundsEv+0x2b4>)
  3496f2:	5460      	strb	r0, [r4, r1]
  3496f4:	3101      	adds	r1, #1
  3496f6:	4837      	ldr	r0, [pc, #220]	(3497d4 <_ZN7Vehicle13InitRUFSoundsEv+0x30c>)
  3496f8:	5467      	strb	r7, [r4, r1]
  3496fa:	219c      	movs	r1, #156
  3496fc:	0089      	lsls	r1, r1, #2
  3496fe:	5060      	str	r0, [r4, r1]
  349700:	4835      	ldr	r0, [pc, #212]	(3497d8 <_ZN7Vehicle13InitRUFSoundsEv+0x310>)
  349702:	219d      	movs	r1, #157
  349704:	0089      	lsls	r1, r1, #2
  349706:	5060      	str	r0, [r4, r1]
  349708:	4825      	ldr	r0, [pc, #148]	(3497a0 <_ZN7Vehicle13InitRUFSoundsEv+0x2d8>)
  34970a:	219f      	movs	r1, #159
  34970c:	0089      	lsls	r1, r1, #2
  34970e:	5060      	str	r0, [r4, r1]
  349710:	21a0      	movs	r1, #160
  349712:	0089      	lsls	r1, r1, #2
  349714:	5062      	str	r2, [r4, r1]
  349716:	59a9      	ldr	r1, [r5, r6]
  349718:	22a1      	movs	r2, #161
  34971a:	0092      	lsls	r2, r2, #2
  34971c:	50a1      	str	r1, [r4, r2]
  34971e:	22a5      	movs	r2, #165
  349720:	0092      	lsls	r2, r2, #2
  349722:	54a7      	strb	r7, [r4, r2]
  349724:	22a2      	movs	r2, #162
  349726:	4649      	mov	r1, r9
  349728:	0092      	lsls	r2, r2, #2
  34972a:	54a1      	strb	r1, [r4, r2]
  34972c:	492b      	ldr	r1, [pc, #172]	(3497dc <_ZN7Vehicle13InitRUFSoundsEv+0x314>)
  34972e:	22a3      	movs	r2, #163
  349730:	0092      	lsls	r2, r2, #2
  349732:	50a1      	str	r1, [r4, r2]
  349734:	22a4      	movs	r2, #164
  349736:	0092      	lsls	r2, r2, #2
  349738:	50a3      	str	r3, [r4, r2]
  34973a:	22a8      	movs	r2, #168
  34973c:	0092      	lsls	r2, r2, #2
  34973e:	54a7      	strb	r7, [r4, r2]
  349740:	9901      	ldr	r1, [sp, #4]
  349742:	5868      	ldr	r0, [r5, r1]
  349744:	1c21      	adds	r1, r4, #0
  349746:	f021 fe81 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34974a:	1c20      	adds	r0, r4, #0
  34974c:	f022 f90c 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  349750:	1c20      	adds	r0, r4, #0
  349752:	f737 fe67 	bl	281424 <_ZdlPv>
  349756:	b005      	add	sp, #20
  349758:	bc3c      	pop	{r2, r3, r4, r5}
  34975a:	4690      	mov	r8, r2
  34975c:	4699      	mov	r9, r3
  34975e:	46a2      	mov	sl, r4
  349760:	46ab      	mov	fp, r5
  349762:	bdf0      	pop	{r4, r5, r6, r7, pc}
  349764:	0032a6aa 	.word	0x0032a6aa
  349768:	fff4eccc 	.word	0xfff4eccc
  34976c:	0000183c 	.word	0x0000183c
  349770:	00002710 	.word	0x00002710
  349774:	00002328 	.word	0x00002328
  349778:	3dcccccd 	.word	0x3dcccccd
  34977c:	42c80000 	.word	0x42c80000
  349780:	0000068d 	.word	0x0000068d
  349784:	0000068c 	.word	0x0000068c
  349788:	00000bb8 	.word	0x00000bb8
  34978c:	00001388 	.word	0x00001388
  349790:	00001e9b 	.word	0x00001e9b
  349794:	00000dac 	.word	0x00000dac
  349798:	0000170c 	.word	0x0000170c
  34979c:	000021fc 	.word	0x000021fc
  3497a0:	00001b58 	.word	0x00001b58
  3497a4:	0000222e 	.word	0x0000222e
  3497a8:	00000681 	.word	0x00000681
  3497ac:	00000686 	.word	0x00000686
  3497b0:	00000687 	.word	0x00000687
  3497b4:	00000ba9 	.word	0x00000ba9
  3497b8:	0000044c 	.word	0x0000044c
  3497bc:	00000834 	.word	0x00000834
  3497c0:	00001450 	.word	0x00001450
  3497c4:	00000a28 	.word	0x00000a28
  3497c8:	000010cc 	.word	0x000010cc
  3497cc:	000017d4 	.word	0x000017d4
  3497d0:	0000026d 	.word	0x0000026d
  3497d4:	00000683 	.word	0x00000683
  3497d8:	42480000 	.word	0x42480000
  3497dc:	0000068e 	.word	0x0000068e
