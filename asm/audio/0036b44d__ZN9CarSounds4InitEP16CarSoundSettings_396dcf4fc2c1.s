/* _ZN9CarSounds4InitEP16CarSoundSettings
 * CarSounds::Init(CarSoundSettings*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62761
 * Address: 0x0036b44d  Size: 0x4d8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62761
 * Status: analysis listing
 */

0036b44c <_ZN9CarSounds4InitEP16CarSoundSettings>:
  36b44c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36b44e:	465f      	mov	r7, fp
  36b450:	4656      	mov	r6, sl
  36b452:	464d      	mov	r5, r9
  36b454:	4644      	mov	r4, r8
  36b456:	b4f0      	push	{r4, r5, r6, r7}
  36b458:	4ae8      	ldr	r2, [pc, #928]	(36b7fc <_ZN9CarSounds4InitEP16CarSoundSettings+0x3b0>)
  36b45a:	b083      	sub	sp, #12
  36b45c:	1c04      	adds	r4, r0, #0
  36b45e:	447a      	add	r2, pc
  36b460:	9201      	str	r2, [sp, #4]
  36b462:	680b      	ldr	r3, [r1, #0]
  36b464:	2201      	movs	r2, #1
  36b466:	1c0d      	adds	r5, r1, #0
  36b468:	6183      	str	r3, [r0, #24]
  36b46a:	684b      	ldr	r3, [r1, #4]
  36b46c:	61c3      	str	r3, [r0, #28]
  36b46e:	688b      	ldr	r3, [r1, #8]
  36b470:	6083      	str	r3, [r0, #8]
  36b472:	1ad3      	subs	r3, r2, r3
  36b474:	60c3      	str	r3, [r0, #12]
  36b476:	2314      	movs	r3, #20
  36b478:	6103      	str	r3, [r0, #16]
  36b47a:	2300      	movs	r3, #0
  36b47c:	6203      	str	r3, [r0, #32]
  36b47e:	9e01      	ldr	r6, [sp, #4]
  36b480:	4bdf      	ldr	r3, [pc, #892]	(36b800 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3b4>)
  36b482:	58f3      	ldr	r3, [r6, r3]
  36b484:	781b      	ldrb	r3, [r3, #0]
  36b486:	2b00      	cmp	r3, #0
  36b488:	d100      	bne.n	36b48c <_ZN9CarSounds4InitEP16CarSoundSettings+0x40>
  36b48a:	e242      	b.n	36b912 <_ZN9CarSounds4InitEP16CarSoundSettings+0x4c6>
  36b48c:	692b      	ldr	r3, [r5, #16]
  36b48e:	2200      	movs	r2, #0
  36b490:	62e3      	str	r3, [r4, #44]
  36b492:	696b      	ldr	r3, [r5, #20]
  36b494:	6323      	str	r3, [r4, #48]
  36b496:	68eb      	ldr	r3, [r5, #12]
  36b498:	6263      	str	r3, [r4, #36]
  36b49a:	62a3      	str	r3, [r4, #40]
  36b49c:	2334      	movs	r3, #52
  36b49e:	54e2      	strb	r2, [r4, r3]
  36b4a0:	23ba      	movs	r3, #186
  36b4a2:	009b      	lsls	r3, r3, #2
  36b4a4:	5cea      	ldrb	r2, [r5, r3]
  36b4a6:	2335      	movs	r3, #53
  36b4a8:	54e2      	strb	r2, [r4, r3]
  36b4aa:	23bb      	movs	r3, #187
  36b4ac:	009b      	lsls	r3, r3, #2
  36b4ae:	58e9      	ldr	r1, [r5, r3]
  36b4b0:	63a1      	str	r1, [r4, #56]
  36b4b2:	2a00      	cmp	r2, #0
  36b4b4:	d000      	beq.n	36b4b8 <_ZN9CarSounds4InitEP16CarSoundSettings+0x6c>
  36b4b6:	e228      	b.n	36b90a <_ZN9CarSounds4InitEP16CarSoundSettings+0x4be>
  36b4b8:	23ae      	movs	r3, #174
  36b4ba:	005b      	lsls	r3, r3, #1
  36b4bc:	58ef      	ldr	r7, [r5, r3]
  36b4be:	23c0      	movs	r3, #192
  36b4c0:	005b      	lsls	r3, r3, #1
  36b4c2:	64a7      	str	r7, [r4, #72]
  36b4c4:	58ea      	ldr	r2, [r5, r3]
  36b4c6:	238c      	movs	r3, #140
  36b4c8:	50e2      	str	r2, [r4, r3]
  36b4ca:	2f00      	cmp	r7, #0
  36b4cc:	dd1a      	ble.n	36b504 <_ZN9CarSounds4InitEP16CarSoundSettings+0xb8>
  36b4ce:	20b0      	movs	r0, #176
  36b4d0:	0040      	lsls	r0, r0, #1
  36b4d2:	2601      	movs	r6, #1
  36b4d4:	182a      	adds	r2, r5, r0
  36b4d6:	1c23      	adds	r3, r4, #0
  36b4d8:	4270      	negs	r0, r6
  36b4da:	3390      	adds	r3, #144
  36b4dc:	2100      	movs	r1, #0
  36b4de:	4684      	mov	ip, r0
  36b4e0:	6816      	ldr	r6, [r2, #0]
  36b4e2:	1c18      	adds	r0, r3, #0
  36b4e4:	3844      	subs	r0, #68
  36b4e6:	6006      	str	r6, [r0, #0]
  36b4e8:	3020      	adds	r0, #32
  36b4ea:	4666      	mov	r6, ip
  36b4ec:	6006      	str	r6, [r0, #0]
  36b4ee:	6a50      	ldr	r0, [r2, #36]
  36b4f0:	3101      	adds	r1, #1
  36b4f2:	6018      	str	r0, [r3, #0]
  36b4f4:	6c50      	ldr	r0, [r2, #68]
  36b4f6:	6218      	str	r0, [r3, #32]
  36b4f8:	6e50      	ldr	r0, [r2, #100]
  36b4fa:	3204      	adds	r2, #4
  36b4fc:	6418      	str	r0, [r3, #64]
  36b4fe:	3304      	adds	r3, #4
  36b500:	428f      	cmp	r7, r1
  36b502:	dced      	bgt.n	36b4e0 <_ZN9CarSounds4InitEP16CarSoundSettings+0x94>
  36b504:	9a01      	ldr	r2, [sp, #4]
  36b506:	48bf      	ldr	r0, [pc, #764]	(36b804 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3b8>)
  36b508:	2301      	movs	r3, #1
  36b50a:	1c11      	adds	r1, r2, #0
  36b50c:	4680      	mov	r8, r0
  36b50e:	2289      	movs	r2, #137
  36b510:	0092      	lsls	r2, r2, #2
  36b512:	4441      	add	r1, r8
  36b514:	200c      	movs	r0, #12
  36b516:	f716 f803 	bl	281520 <_Z11CustomAllocjPKcii>
  36b51a:	1c07      	adds	r7, r0, #0
  36b51c:	f7fe fec4 	bl	36a2a8 <_ZN9SoundFadeC1Ev>
  36b520:	23f0      	movs	r3, #240
  36b522:	50e7      	str	r7, [r4, r3]
  36b524:	2200      	movs	r2, #0
  36b526:	23f4      	movs	r3, #244
  36b528:	50e2      	str	r2, [r4, r3]
  36b52a:	23f2      	movs	r3, #242
  36b52c:	005b      	lsls	r3, r3, #1
  36b52e:	58ef      	ldr	r7, [r5, r3]
  36b530:	2282      	movs	r2, #130
  36b532:	23f8      	movs	r3, #248
  36b534:	50e7      	str	r7, [r4, r3]
  36b536:	0092      	lsls	r2, r2, #2
  36b538:	58aa      	ldr	r2, [r5, r2]
  36b53a:	239e      	movs	r3, #158
  36b53c:	005b      	lsls	r3, r3, #1
  36b53e:	50e2      	str	r2, [r4, r3]
  36b540:	2f00      	cmp	r7, #0
  36b542:	dd1b      	ble.n	36b57c <_ZN9CarSounds4InitEP16CarSoundSettings+0x130>
  36b544:	23f4      	movs	r3, #244
  36b546:	26a0      	movs	r6, #160
  36b548:	005b      	lsls	r3, r3, #1
  36b54a:	0076      	lsls	r6, r6, #1
  36b54c:	2001      	movs	r0, #1
  36b54e:	18ea      	adds	r2, r5, r3
  36b550:	19a3      	adds	r3, r4, r6
  36b552:	4246      	negs	r6, r0
  36b554:	2100      	movs	r1, #0
  36b556:	46b4      	mov	ip, r6
  36b558:	6816      	ldr	r6, [r2, #0]
  36b55a:	1c18      	adds	r0, r3, #0
  36b55c:	3844      	subs	r0, #68
  36b55e:	6006      	str	r6, [r0, #0]
  36b560:	3020      	adds	r0, #32
  36b562:	4666      	mov	r6, ip
  36b564:	6006      	str	r6, [r0, #0]
  36b566:	6a50      	ldr	r0, [r2, #36]
  36b568:	3101      	adds	r1, #1
  36b56a:	6018      	str	r0, [r3, #0]
  36b56c:	6c50      	ldr	r0, [r2, #68]
  36b56e:	6218      	str	r0, [r3, #32]
  36b570:	6e50      	ldr	r0, [r2, #100]
  36b572:	3204      	adds	r2, #4
  36b574:	6418      	str	r0, [r3, #64]
  36b576:	3304      	adds	r3, #4
  36b578:	428f      	cmp	r7, r1
  36b57a:	dced      	bgt.n	36b558 <_ZN9CarSounds4InitEP16CarSoundSettings+0x10c>
  36b57c:	9801      	ldr	r0, [sp, #4]
  36b57e:	4aa2      	ldr	r2, [pc, #648]	(36b808 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3bc>)
  36b580:	2301      	movs	r3, #1
  36b582:	1c01      	adds	r1, r0, #0
  36b584:	4441      	add	r1, r8
  36b586:	200c      	movs	r0, #12
  36b588:	f715 ffca 	bl	281520 <_Z11CustomAllocjPKcii>
  36b58c:	1c07      	adds	r7, r0, #0
  36b58e:	f7fe fe8b 	bl	36a2a8 <_ZN9SoundFadeC1Ev>
  36b592:	23d0      	movs	r3, #208
  36b594:	005b      	lsls	r3, r3, #1
  36b596:	50e7      	str	r7, [r4, r3]
  36b598:	23d2      	movs	r3, #210
  36b59a:	005b      	lsls	r3, r3, #1
  36b59c:	2200      	movs	r2, #0
  36b59e:	50e2      	str	r2, [r4, r3]
  36b5a0:	239b      	movs	r3, #155
  36b5a2:	009b      	lsls	r3, r3, #2
  36b5a4:	5cea      	ldrb	r2, [r5, r3]
  36b5a6:	23d4      	movs	r3, #212
  36b5a8:	005b      	lsls	r3, r3, #1
  36b5aa:	54e2      	strb	r2, [r4, r3]
  36b5ac:	2a00      	cmp	r2, #0
  36b5ae:	d031      	beq.n	36b614 <_ZN9CarSounds4InitEP16CarSoundSettings+0x1c8>
  36b5b0:	4b96      	ldr	r3, [pc, #600]	(36b80c <_ZN9CarSounds4InitEP16CarSoundSettings+0x3c0>)
  36b5b2:	5cea      	ldrb	r2, [r5, r3]
  36b5b4:	3bc4      	subs	r3, #196
  36b5b6:	54e2      	strb	r2, [r4, r3]
  36b5b8:	4a95      	ldr	r2, [pc, #596]	(36b810 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3c4>)
  36b5ba:	23d5      	movs	r3, #213
  36b5bc:	005b      	lsls	r3, r3, #1
  36b5be:	5caa      	ldrb	r2, [r5, r2]
  36b5c0:	54e2      	strb	r2, [r4, r3]
  36b5c2:	229c      	movs	r2, #156
  36b5c4:	0092      	lsls	r2, r2, #2
  36b5c6:	58aa      	ldr	r2, [r5, r2]
  36b5c8:	23d6      	movs	r3, #214
  36b5ca:	005b      	lsls	r3, r3, #1
  36b5cc:	50e2      	str	r2, [r4, r3]
  36b5ce:	23d8      	movs	r3, #216
  36b5d0:	2201      	movs	r2, #1
  36b5d2:	005b      	lsls	r3, r3, #1
  36b5d4:	4252      	negs	r2, r2
  36b5d6:	50e2      	str	r2, [r4, r3]
  36b5d8:	229d      	movs	r2, #157
  36b5da:	0092      	lsls	r2, r2, #2
  36b5dc:	58aa      	ldr	r2, [r5, r2]
  36b5de:	23da      	movs	r3, #218
  36b5e0:	005b      	lsls	r3, r3, #1
  36b5e2:	50e2      	str	r2, [r4, r3]
  36b5e4:	229e      	movs	r2, #158
  36b5e6:	0092      	lsls	r2, r2, #2
  36b5e8:	58aa      	ldr	r2, [r5, r2]
  36b5ea:	23dc      	movs	r3, #220
  36b5ec:	005b      	lsls	r3, r3, #1
  36b5ee:	50e2      	str	r2, [r4, r3]
  36b5f0:	229f      	movs	r2, #159
  36b5f2:	0092      	lsls	r2, r2, #2
  36b5f4:	58aa      	ldr	r2, [r5, r2]
  36b5f6:	23de      	movs	r3, #222
  36b5f8:	005b      	lsls	r3, r3, #1
  36b5fa:	50e2      	str	r2, [r4, r3]
  36b5fc:	22a0      	movs	r2, #160
  36b5fe:	0092      	lsls	r2, r2, #2
  36b600:	58aa      	ldr	r2, [r5, r2]
  36b602:	23e0      	movs	r3, #224
  36b604:	005b      	lsls	r3, r3, #1
  36b606:	50e2      	str	r2, [r4, r3]
  36b608:	22a1      	movs	r2, #161
  36b60a:	0092      	lsls	r2, r2, #2
  36b60c:	58aa      	ldr	r2, [r5, r2]
  36b60e:	23e2      	movs	r3, #226
  36b610:	005b      	lsls	r3, r3, #1
  36b612:	50e2      	str	r2, [r4, r3]
  36b614:	23a2      	movs	r3, #162
  36b616:	009b      	lsls	r3, r3, #2
  36b618:	5cea      	ldrb	r2, [r5, r3]
  36b61a:	23e4      	movs	r3, #228
  36b61c:	005b      	lsls	r3, r3, #1
  36b61e:	54e2      	strb	r2, [r4, r3]
  36b620:	2a00      	cmp	r2, #0
  36b622:	d013      	beq.n	36b64c <_ZN9CarSounds4InitEP16CarSoundSettings+0x200>
  36b624:	4b7b      	ldr	r3, [pc, #492]	(36b814 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3c8>)
  36b626:	2200      	movs	r2, #0
  36b628:	54e2      	strb	r2, [r4, r3]
  36b62a:	22a3      	movs	r2, #163
  36b62c:	0092      	lsls	r2, r2, #2
  36b62e:	58aa      	ldr	r2, [r5, r2]
  36b630:	23e6      	movs	r3, #230
  36b632:	005b      	lsls	r3, r3, #1
  36b634:	50e2      	str	r2, [r4, r3]
  36b636:	23e8      	movs	r3, #232
  36b638:	2201      	movs	r2, #1
  36b63a:	005b      	lsls	r3, r3, #1
  36b63c:	4252      	negs	r2, r2
  36b63e:	50e2      	str	r2, [r4, r3]
  36b640:	22a4      	movs	r2, #164
  36b642:	0092      	lsls	r2, r2, #2
  36b644:	58aa      	ldr	r2, [r5, r2]
  36b646:	23ea      	movs	r3, #234
  36b648:	005b      	lsls	r3, r3, #1
  36b64a:	50e2      	str	r2, [r4, r3]
  36b64c:	23a5      	movs	r3, #165
  36b64e:	009b      	lsls	r3, r3, #2
  36b650:	5cea      	ldrb	r2, [r5, r3]
  36b652:	23ec      	movs	r3, #236
  36b654:	005b      	lsls	r3, r3, #1
  36b656:	54e2      	strb	r2, [r4, r3]
  36b658:	2a00      	cmp	r2, #0
  36b65a:	d010      	beq.n	36b67e <_ZN9CarSounds4InitEP16CarSoundSettings+0x232>
  36b65c:	22a6      	movs	r2, #166
  36b65e:	0092      	lsls	r2, r2, #2
  36b660:	58aa      	ldr	r2, [r5, r2]
  36b662:	23ee      	movs	r3, #238
  36b664:	005b      	lsls	r3, r3, #1
  36b666:	50e2      	str	r2, [r4, r3]
  36b668:	23f0      	movs	r3, #240
  36b66a:	2201      	movs	r2, #1
  36b66c:	005b      	lsls	r3, r3, #1
  36b66e:	4252      	negs	r2, r2
  36b670:	50e2      	str	r2, [r4, r3]
  36b672:	22a7      	movs	r2, #167
  36b674:	0092      	lsls	r2, r2, #2
  36b676:	58aa      	ldr	r2, [r5, r2]
  36b678:	23f2      	movs	r3, #242
  36b67a:	005b      	lsls	r3, r3, #1
  36b67c:	50e2      	str	r2, [r4, r3]
  36b67e:	23a8      	movs	r3, #168
  36b680:	009b      	lsls	r3, r3, #2
  36b682:	5cea      	ldrb	r2, [r5, r3]
  36b684:	23f4      	movs	r3, #244
  36b686:	005b      	lsls	r3, r3, #1
  36b688:	54e2      	strb	r2, [r4, r3]
  36b68a:	2a00      	cmp	r2, #0
  36b68c:	d100      	bne.n	36b690 <_ZN9CarSounds4InitEP16CarSoundSettings+0x244>
  36b68e:	e0dd      	b.n	36b84c <_ZN9CarSounds4InitEP16CarSoundSettings+0x400>
  36b690:	4b61      	ldr	r3, [pc, #388]	(36b818 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3cc>)
  36b692:	5cef      	ldrb	r7, [r5, r3]
  36b694:	3bb8      	subs	r3, #184
  36b696:	54e7      	strb	r7, [r4, r3]
  36b698:	2f00      	cmp	r7, #0
  36b69a:	d000      	beq.n	36b69e <_ZN9CarSounds4InitEP16CarSoundSettings+0x252>
  36b69c:	e0df      	b.n	36b85e <_ZN9CarSounds4InitEP16CarSoundSettings+0x412>
  36b69e:	69e2      	ldr	r2, [r4, #28]
  36b6a0:	23f6      	movs	r3, #246
  36b6a2:	005b      	lsls	r3, r3, #1
  36b6a4:	50e2      	str	r2, [r4, r3]
  36b6a6:	2281      	movs	r2, #129
  36b6a8:	0093      	lsls	r3, r2, #2
  36b6aa:	69a0      	ldr	r0, [r4, #24]
  36b6ac:	469a      	mov	sl, r3
  36b6ae:	f713 eb70 	blx	27ed90 <_stack+0x1fed90>
  36b6b2:	495a      	ldr	r1, [pc, #360]	(36b81c <_ZN9CarSounds4InitEP16CarSoundSettings+0x3d0>)
  36b6b4:	4681      	mov	r9, r0
  36b6b6:	f713 ed6a 	blx	27f18c <_stack+0x1ff18c>
  36b6ba:	f713 e96c 	blx	27e994 <_stack+0x1fe994>
  36b6be:	4656      	mov	r6, sl
  36b6c0:	51a0      	str	r0, [r4, r6]
  36b6c2:	2083      	movs	r0, #131
  36b6c4:	0081      	lsls	r1, r0, #2
  36b6c6:	468a      	mov	sl, r1
  36b6c8:	4648      	mov	r0, r9
  36b6ca:	4955      	ldr	r1, [pc, #340]	(36b820 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3d4>)
  36b6cc:	f713 ed5e 	blx	27f18c <_stack+0x1ff18c>
  36b6d0:	f713 e960 	blx	27e994 <_stack+0x1fe994>
  36b6d4:	4652      	mov	r2, sl
  36b6d6:	50a0      	str	r0, [r4, r2]
  36b6d8:	2384      	movs	r3, #132
  36b6da:	4952      	ldr	r1, [pc, #328]	(36b824 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3d8>)
  36b6dc:	4648      	mov	r0, r9
  36b6de:	009e      	lsls	r6, r3, #2
  36b6e0:	f713 ed54 	blx	27f18c <_stack+0x1ff18c>
  36b6e4:	f713 e956 	blx	27e994 <_stack+0x1fe994>
  36b6e8:	69a2      	ldr	r2, [r4, #24]
  36b6ea:	2388      	movs	r3, #136
  36b6ec:	009b      	lsls	r3, r3, #2
  36b6ee:	50e2      	str	r2, [r4, r3]
  36b6f0:	2389      	movs	r3, #137
  36b6f2:	009b      	lsls	r3, r3, #2
  36b6f4:	51a0      	str	r0, [r4, r6]
  36b6f6:	50e7      	str	r7, [r4, r3]
  36b6f8:	22ac      	movs	r2, #172
  36b6fa:	0092      	lsls	r2, r2, #2
  36b6fc:	58aa      	ldr	r2, [r5, r2]
  36b6fe:	23fc      	movs	r3, #252
  36b700:	005b      	lsls	r3, r3, #1
  36b702:	50e2      	str	r2, [r4, r3]
  36b704:	2001      	movs	r0, #1
  36b706:	23fe      	movs	r3, #254
  36b708:	4241      	negs	r1, r0
  36b70a:	005b      	lsls	r3, r3, #1
  36b70c:	50e1      	str	r1, [r4, r3]
  36b70e:	23ad      	movs	r3, #173
  36b710:	009b      	lsls	r3, r3, #2
  36b712:	20fe      	movs	r0, #254
  36b714:	468a      	mov	sl, r1
  36b716:	0580      	lsls	r0, r0, #22
  36b718:	58e9      	ldr	r1, [r5, r3]
  36b71a:	f713 e8c4 	blx	27e8a4 <_stack+0x1fe8a4>
  36b71e:	2780      	movs	r7, #128
  36b720:	00bf      	lsls	r7, r7, #2
  36b722:	22af      	movs	r2, #175
  36b724:	51e0      	str	r0, [r4, r7]
  36b726:	0092      	lsls	r2, r2, #2
  36b728:	58aa      	ldr	r2, [r5, r2]
  36b72a:	2382      	movs	r3, #130
  36b72c:	009b      	lsls	r3, r3, #2
  36b72e:	50e2      	str	r2, [r4, r3]
  36b730:	22b2      	movs	r2, #178
  36b732:	0092      	lsls	r2, r2, #2
  36b734:	58aa      	ldr	r2, [r5, r2]
  36b736:	2385      	movs	r3, #133
  36b738:	009b      	lsls	r3, r3, #2
  36b73a:	50e2      	str	r2, [r4, r3]
  36b73c:	2386      	movs	r3, #134
  36b73e:	009b      	lsls	r3, r3, #2
  36b740:	4652      	mov	r2, sl
  36b742:	50e2      	str	r2, [r4, r3]
  36b744:	22b3      	movs	r2, #179
  36b746:	0092      	lsls	r2, r2, #2
  36b748:	58aa      	ldr	r2, [r5, r2]
  36b74a:	2387      	movs	r3, #135
  36b74c:	009b      	lsls	r3, r3, #2
  36b74e:	50e2      	str	r2, [r4, r3]
  36b750:	23b6      	movs	r3, #182
  36b752:	009b      	lsls	r3, r3, #2
  36b754:	58e8      	ldr	r0, [r5, r3]
  36b756:	9b01      	ldr	r3, [sp, #4]
  36b758:	278a      	movs	r7, #138
  36b75a:	00bf      	lsls	r7, r7, #2
  36b75c:	469b      	mov	fp, r3
  36b75e:	44c3      	add	fp, r8
  36b760:	51e0      	str	r0, [r4, r7]
  36b762:	4659      	mov	r1, fp
  36b764:	4a30      	ldr	r2, [pc, #192]	(36b828 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3dc>)
  36b766:	2302      	movs	r3, #2
  36b768:	0080      	lsls	r0, r0, #2
  36b76a:	f715 fed9 	bl	281520 <_Z11CustomAllocjPKcii>
  36b76e:	268b      	movs	r6, #139
  36b770:	00b1      	lsls	r1, r6, #2
  36b772:	5060      	str	r0, [r4, r1]
  36b774:	59e0      	ldr	r0, [r4, r7]
  36b776:	22a2      	movs	r2, #162
  36b778:	0092      	lsls	r2, r2, #2
  36b77a:	4689      	mov	r9, r1
  36b77c:	0080      	lsls	r0, r0, #2
  36b77e:	4659      	mov	r1, fp
  36b780:	2302      	movs	r3, #2
  36b782:	f715 fecd 	bl	281520 <_Z11CustomAllocjPKcii>
  36b786:	59e2      	ldr	r2, [r4, r7]
  36b788:	218c      	movs	r1, #140
  36b78a:	0089      	lsls	r1, r1, #2
  36b78c:	5060      	str	r0, [r4, r1]
  36b78e:	2a00      	cmp	r2, #0
  36b790:	dd11      	ble.n	36b7b6 <_ZN9CarSounds4InitEP16CarSoundSettings+0x36a>
  36b792:	20b7      	movs	r0, #183
  36b794:	2300      	movs	r3, #0
  36b796:	0080      	lsls	r0, r0, #2
  36b798:	468c      	mov	ip, r1
  36b79a:	464e      	mov	r6, r9
  36b79c:	59a1      	ldr	r1, [r4, r6]
  36b79e:	582e      	ldr	r6, [r5, r0]
  36b7a0:	009a      	lsls	r2, r3, #2
  36b7a2:	3301      	adds	r3, #1
  36b7a4:	58b6      	ldr	r6, [r6, r2]
  36b7a6:	508e      	str	r6, [r1, r2]
  36b7a8:	4666      	mov	r6, ip
  36b7aa:	59a1      	ldr	r1, [r4, r6]
  36b7ac:	4656      	mov	r6, sl
  36b7ae:	508e      	str	r6, [r1, r2]
  36b7b0:	59e2      	ldr	r2, [r4, r7]
  36b7b2:	429a      	cmp	r2, r3
  36b7b4:	dcf1      	bgt.n	36b79a <_ZN9CarSounds4InitEP16CarSoundSettings+0x34e>
  36b7b6:	1c57      	adds	r7, r2, #1
  36b7b8:	9a01      	ldr	r2, [sp, #4]
  36b7ba:	2302      	movs	r3, #2
  36b7bc:	00b8      	lsls	r0, r7, #2
  36b7be:	1c11      	adds	r1, r2, #0
  36b7c0:	22a4      	movs	r2, #164
  36b7c2:	0092      	lsls	r2, r2, #2
  36b7c4:	4441      	add	r1, r8
  36b7c6:	f715 feab 	bl	281520 <_Z11CustomAllocjPKcii>
  36b7ca:	268d      	movs	r6, #141
  36b7cc:	00b6      	lsls	r6, r6, #2
  36b7ce:	23aa      	movs	r3, #170
  36b7d0:	009b      	lsls	r3, r3, #2
  36b7d2:	51a0      	str	r0, [r4, r6]
  36b7d4:	5cea      	ldrb	r2, [r5, r3]
  36b7d6:	23f8      	movs	r3, #248
  36b7d8:	005b      	lsls	r3, r3, #1
  36b7da:	54e2      	strb	r2, [r4, r3]
  36b7dc:	2a00      	cmp	r2, #0
  36b7de:	d063      	beq.n	36b8a8 <_ZN9CarSounds4InitEP16CarSoundSettings+0x45c>
  36b7e0:	22ab      	movs	r2, #171
  36b7e2:	0092      	lsls	r2, r2, #2
  36b7e4:	58aa      	ldr	r2, [r5, r2]
  36b7e6:	23fa      	movs	r3, #250
  36b7e8:	005b      	lsls	r3, r3, #1
  36b7ea:	50e2      	str	r2, [r4, r3]
  36b7ec:	2f00      	cmp	r7, #0
  36b7ee:	dd27      	ble.n	36b840 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3f4>
  36b7f0:	21b8      	movs	r1, #184
  36b7f2:	008a      	lsls	r2, r1, #2
  36b7f4:	2300      	movs	r3, #0
  36b7f6:	4694      	mov	ip, r2
  36b7f8:	46b0      	mov	r8, r6
  36b7fa:	e019      	b.n	36b830 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3e4>
  36b7fc:	00308726 	.word	0x00308726
  36b800:	00002914 	.word	0x00002914
  36b804:	fff514b8 	.word	0xfff514b8
  36b808:	0000023a 	.word	0x0000023a
  36b80c:	0000026d 	.word	0x0000026d
  36b810:	0000026e 	.word	0x0000026e
  36b814:	000001c9 	.word	0x000001c9
  36b818:	000002a1 	.word	0x000002a1
  36b81c:	3e99999a 	.word	0x3e99999a
  36b820:	3f19999a 	.word	0x3f19999a
  36b824:	3da3d70a 	.word	0x3da3d70a
  36b828:	00000287 	.word	0x00000287
  36b82c:	4641      	mov	r1, r8
  36b82e:	5860      	ldr	r0, [r4, r1]
  36b830:	4666      	mov	r6, ip
  36b832:	59a9      	ldr	r1, [r5, r6]
  36b834:	009a      	lsls	r2, r3, #2
  36b836:	3301      	adds	r3, #1
  36b838:	5889      	ldr	r1, [r1, r2]
  36b83a:	5081      	str	r1, [r0, r2]
  36b83c:	42bb      	cmp	r3, r7
  36b83e:	d1f5      	bne.n	36b82c <_ZN9CarSounds4InitEP16CarSoundSettings+0x3e0>
  36b840:	22b9      	movs	r2, #185
  36b842:	0092      	lsls	r2, r2, #2
  36b844:	58aa      	ldr	r2, [r5, r2]
  36b846:	238e      	movs	r3, #142
  36b848:	009b      	lsls	r3, r3, #2
  36b84a:	50e2      	str	r2, [r4, r3]
  36b84c:	2301      	movs	r3, #1
  36b84e:	b003      	add	sp, #12
  36b850:	7123      	strb	r3, [r4, #4]
  36b852:	bc3c      	pop	{r2, r3, r4, r5}
  36b854:	4690      	mov	r8, r2
  36b856:	4699      	mov	r9, r3
  36b858:	46a2      	mov	sl, r4
  36b85a:	46ab      	mov	fp, r5
  36b85c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36b85e:	22a9      	movs	r2, #169
  36b860:	0092      	lsls	r2, r2, #2
  36b862:	58aa      	ldr	r2, [r5, r2]
  36b864:	23f6      	movs	r3, #246
  36b866:	005b      	lsls	r3, r3, #1
  36b868:	50e2      	str	r2, [r4, r3]
  36b86a:	22b0      	movs	r2, #176
  36b86c:	0092      	lsls	r2, r2, #2
  36b86e:	58aa      	ldr	r2, [r5, r2]
  36b870:	2383      	movs	r3, #131
  36b872:	009b      	lsls	r3, r3, #2
  36b874:	50e2      	str	r2, [r4, r3]
  36b876:	22b1      	movs	r2, #177
  36b878:	0092      	lsls	r2, r2, #2
  36b87a:	58aa      	ldr	r2, [r5, r2]
  36b87c:	2384      	movs	r3, #132
  36b87e:	009b      	lsls	r3, r3, #2
  36b880:	50e2      	str	r2, [r4, r3]
  36b882:	22ae      	movs	r2, #174
  36b884:	0092      	lsls	r2, r2, #2
  36b886:	58aa      	ldr	r2, [r5, r2]
  36b888:	2381      	movs	r3, #129
  36b88a:	009b      	lsls	r3, r3, #2
  36b88c:	50e2      	str	r2, [r4, r3]
  36b88e:	22b4      	movs	r2, #180
  36b890:	0092      	lsls	r2, r2, #2
  36b892:	58aa      	ldr	r2, [r5, r2]
  36b894:	2388      	movs	r3, #136
  36b896:	009b      	lsls	r3, r3, #2
  36b898:	50e2      	str	r2, [r4, r3]
  36b89a:	22b5      	movs	r2, #181
  36b89c:	0092      	lsls	r2, r2, #2
  36b89e:	58aa      	ldr	r2, [r5, r2]
  36b8a0:	2389      	movs	r3, #137
  36b8a2:	009b      	lsls	r3, r3, #2
  36b8a4:	50e2      	str	r2, [r4, r3]
  36b8a6:	e727      	b.n	36b6f8 <_ZN9CarSounds4InitEP16CarSoundSettings+0x2ac>
  36b8a8:	69e1      	ldr	r1, [r4, #28]
  36b8aa:	23fa      	movs	r3, #250
  36b8ac:	005b      	lsls	r3, r3, #1
  36b8ae:	50e1      	str	r1, [r4, r3]
  36b8b0:	238a      	movs	r3, #138
  36b8b2:	6002      	str	r2, [r0, #0]
  36b8b4:	009b      	lsls	r3, r3, #2
  36b8b6:	58e1      	ldr	r1, [r4, r3]
  36b8b8:	59a2      	ldr	r2, [r4, r6]
  36b8ba:	69a0      	ldr	r0, [r4, #24]
  36b8bc:	0089      	lsls	r1, r1, #2
  36b8be:	5088      	str	r0, [r1, r2]
  36b8c0:	69a0      	ldr	r0, [r4, #24]
  36b8c2:	58e7      	ldr	r7, [r4, r3]
  36b8c4:	f713 ea64 	blx	27ed90 <_stack+0x1fed90>
  36b8c8:	4680      	mov	r8, r0
  36b8ca:	1c38      	adds	r0, r7, #0
  36b8cc:	f713 ea60 	blx	27ed90 <_stack+0x1fed90>
  36b8d0:	1c01      	adds	r1, r0, #0
  36b8d2:	4640      	mov	r0, r8
  36b8d4:	f713 ebee 	blx	27f0b4 <_stack+0x1ff0b4>
  36b8d8:	f713 e85c 	blx	27e994 <_stack+0x1fe994>
  36b8dc:	1e7b      	subs	r3, r7, #1
  36b8de:	2b00      	cmp	r3, #0
  36b8e0:	d0ae      	beq.n	36b840 <_ZN9CarSounds4InitEP16CarSoundSettings+0x3f4>
  36b8e2:	009a      	lsls	r2, r3, #2
  36b8e4:	00bf      	lsls	r7, r7, #2
  36b8e6:	46b4      	mov	ip, r6
  36b8e8:	4666      	mov	r6, ip
  36b8ea:	59a1      	ldr	r1, [r4, r6]
  36b8ec:	3b01      	subs	r3, #1
  36b8ee:	59ce      	ldr	r6, [r1, r7]
  36b8f0:	3f04      	subs	r7, #4
  36b8f2:	1a36      	subs	r6, r6, r0
  36b8f4:	508e      	str	r6, [r1, r2]
  36b8f6:	3a04      	subs	r2, #4
  36b8f8:	2b00      	cmp	r3, #0
  36b8fa:	d1f5      	bne.n	36b8e8 <_ZN9CarSounds4InitEP16CarSoundSettings+0x49c>
  36b8fc:	22b9      	movs	r2, #185
  36b8fe:	0092      	lsls	r2, r2, #2
  36b900:	58aa      	ldr	r2, [r5, r2]
  36b902:	238e      	movs	r3, #142
  36b904:	009b      	lsls	r3, r3, #2
  36b906:	50e2      	str	r2, [r4, r3]
  36b908:	e7a0      	b.n	36b84c <_ZN9CarSounds4InitEP16CarSoundSettings+0x400>
  36b90a:	1c20      	adds	r0, r4, #0
  36b90c:	f7ff fbbc 	bl	36b088 <_ZN9CarSounds24SetRPMFilterCoefficientsEf>
  36b910:	e5d2      	b.n	36b4b8 <_ZN9CarSounds4InitEP16CarSoundSettings+0x6c>
  36b912:	4b03      	ldr	r3, [pc, #12]	(36b920 <_ZN9CarSounds4InitEP16CarSoundSettings+0x4d4>)
  36b914:	58f3      	ldr	r3, [r6, r3]
  36b916:	6818      	ldr	r0, [r3, #0]
  36b918:	f7ff fd7a 	bl	36b410 <_ZN9CarSounds23InitOnOffCrossFadeGainsEi>
  36b91c:	e5b6      	b.n	36b48c <_ZN9CarSounds4InitEP16CarSoundSettings+0x40>
  36b91e:	46c0      	nop			(mov r8, r8)
  36b920:	00002c18 	.word	0x00002c18
