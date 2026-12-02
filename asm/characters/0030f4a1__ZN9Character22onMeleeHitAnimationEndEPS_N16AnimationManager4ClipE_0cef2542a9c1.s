/* _ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeHitAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67993
 * Address: 0x0030f4a1  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67993
 * Status: analysis listing
 */

0030f4a0 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE>:
  30f4a0:	b084      	sub	sp, #16
  30f4a2:	b5f0      	push	{r4, r5, r6, r7, lr}
  30f4a4:	b085      	sub	sp, #20
  30f4a6:	4f56      	ldr	r7, [pc, #344]	(30f600 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x160>)
  30f4a8:	1c04      	adds	r4, r0, #0
  30f4aa:	a80b      	add	r0, sp, #44
  30f4ac:	6042      	str	r2, [r0, #4]
  30f4ae:	6083      	str	r3, [r0, #8]
  30f4b0:	4d54      	ldr	r5, [pc, #336]	(30f604 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x164>)
  30f4b2:	59e3      	ldr	r3, [r4, r7]
  30f4b4:	910b      	str	r1, [sp, #44]
  30f4b6:	447d      	add	r5, pc
  30f4b8:	2b00      	cmp	r3, #0
  30f4ba:	d064      	beq.n	30f586 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xe6>
  30f4bc:	2b00      	cmp	r3, #0
  30f4be:	dd20      	ble.n	30f502 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x62>
  30f4c0:	2386      	movs	r3, #134
  30f4c2:	00db      	lsls	r3, r3, #3
  30f4c4:	5ce3      	ldrb	r3, [r4, r3]
  30f4c6:	2b00      	cmp	r3, #0
  30f4c8:	d01b      	beq.n	30f502 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x62>
  30f4ca:	2387      	movs	r3, #135
  30f4cc:	00db      	lsls	r3, r3, #3
  30f4ce:	58e2      	ldr	r2, [r4, r3]
  30f4d0:	2600      	movs	r6, #0
  30f4d2:	3201      	adds	r2, #1
  30f4d4:	50e2      	str	r2, [r4, r3]
  30f4d6:	2a02      	cmp	r2, #2
  30f4d8:	dd00      	ble.n	30f4dc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x3c>
  30f4da:	e077      	b.n	30f5cc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x12c>
  30f4dc:	4a48      	ldr	r2, [pc, #288]	(30f600 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x160>)
  30f4de:	58a3      	ldr	r3, [r4, r2]
  30f4e0:	3b01      	subs	r3, #1
  30f4e2:	50a3      	str	r3, [r4, r2]
  30f4e4:	2b00      	cmp	r3, #0
  30f4e6:	dc00      	bgt.n	30f4ea <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4a>
  30f4e8:	e085      	b.n	30f5f6 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x156>
  30f4ea:	f772 ff8d 	bl	282408 <_ZN11Application11GetInstanceEv>
  30f4ee:	4b46      	ldr	r3, [pc, #280]	(30f608 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x168>)
  30f4f0:	58c3      	ldr	r3, [r0, r3]
  30f4f2:	6a18      	ldr	r0, [r3, #32]
  30f4f4:	6803      	ldr	r3, [r0, #0]
  30f4f6:	691b      	ldr	r3, [r3, #16]
  30f4f8:	4798      	blx	r3
  30f4fa:	23d1      	movs	r3, #209
  30f4fc:	00db      	lsls	r3, r3, #3
  30f4fe:	50e0      	str	r0, [r4, r3]
  30f500:	e03b      	b.n	30f57a <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xda>
  30f502:	2687      	movs	r6, #135
  30f504:	00f6      	lsls	r6, r6, #3
  30f506:	59a3      	ldr	r3, [r4, r6]
  30f508:	2b00      	cmp	r3, #0
  30f50a:	db4d      	blt.n	30f5a8 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x108>
  30f50c:	f78f fe9e 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f510:	59a3      	ldr	r3, [r4, r6]
  30f512:	1c27      	adds	r7, r4, #0
  30f514:	372c      	adds	r7, #44
  30f516:	3371      	adds	r3, #113
  30f518:	1c39      	adds	r1, r7, #0
  30f51a:	2267      	movs	r2, #103
  30f51c:	9300      	str	r3, [sp, #0]
  30f51e:	1c3b      	adds	r3, r7, #0
  30f520:	f020 fc8a 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30f524:	f78f fe92 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f528:	1c39      	adds	r1, r7, #0
  30f52a:	2267      	movs	r2, #103
  30f52c:	f020 fc68 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30f530:	2600      	movs	r6, #0
  30f532:	2800      	cmp	r0, #0
  30f534:	dd11      	ble.n	30f55a <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xba>
  30f536:	2101      	movs	r1, #1
  30f538:	9100      	str	r1, [sp, #0]
  30f53a:	217d      	movs	r1, #125
  30f53c:	9101      	str	r1, [sp, #4]
  30f53e:	4933      	ldr	r1, [pc, #204]	(30f60c <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x16c>)
  30f540:	6822      	ldr	r2, [r4, #0]
  30f542:	23c4      	movs	r3, #196
  30f544:	5869      	ldr	r1, [r5, r1]
  30f546:	005b      	lsls	r3, r3, #1
  30f548:	1c20      	adds	r0, r4, #0
  30f54a:	9102      	str	r1, [sp, #8]
  30f54c:	58d5      	ldr	r5, [r2, r3]
  30f54e:	22fe      	movs	r2, #254
  30f550:	2167      	movs	r1, #103
  30f552:	0592      	lsls	r2, r2, #22
  30f554:	2300      	movs	r3, #0
  30f556:	47a8      	blx	r5
  30f558:	1c06      	adds	r6, r0, #0
  30f55a:	2387      	movs	r3, #135
  30f55c:	2201      	movs	r2, #1
  30f55e:	00db      	lsls	r3, r3, #3
  30f560:	4252      	negs	r2, r2
  30f562:	50e2      	str	r2, [r4, r3]
  30f564:	2301      	movs	r3, #1
  30f566:	9300      	str	r3, [sp, #0]
  30f568:	22fe      	movs	r2, #254
  30f56a:	237d      	movs	r3, #125
  30f56c:	9301      	str	r3, [sp, #4]
  30f56e:	1c20      	adds	r0, r4, #0
  30f570:	2101      	movs	r1, #1
  30f572:	0592      	lsls	r2, r2, #22
  30f574:	2300      	movs	r3, #0
  30f576:	f7ff ff5d 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  30f57a:	b005      	add	sp, #20
  30f57c:	1c30      	adds	r0, r6, #0
  30f57e:	bcf0      	pop	{r4, r5, r6, r7}
  30f580:	bc08      	pop	{r3}
  30f582:	b004      	add	sp, #16
  30f584:	4718      	bx	r3
  30f586:	f772 ff3f 	bl	282408 <_ZN11Application11GetInstanceEv>
  30f58a:	4b1f      	ldr	r3, [pc, #124]	(30f608 <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x168>)
  30f58c:	2601      	movs	r6, #1
  30f58e:	58c3      	ldr	r3, [r0, r3]
  30f590:	6a18      	ldr	r0, [r3, #32]
  30f592:	6803      	ldr	r3, [r0, #0]
  30f594:	691b      	ldr	r3, [r3, #16]
  30f596:	4798      	blx	r3
  30f598:	23d1      	movs	r3, #209
  30f59a:	00db      	lsls	r3, r3, #3
  30f59c:	58e3      	ldr	r3, [r4, r3]
  30f59e:	1ac0      	subs	r0, r0, r3
  30f5a0:	28f9      	cmp	r0, #249
  30f5a2:	d9ea      	bls.n	30f57a <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xda>
  30f5a4:	59e3      	ldr	r3, [r4, r7]
  30f5a6:	e789      	b.n	30f4bc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x1c>
  30f5a8:	2101      	movs	r1, #1
  30f5aa:	6822      	ldr	r2, [r4, #0]
  30f5ac:	9100      	str	r1, [sp, #0]
  30f5ae:	217d      	movs	r1, #125
  30f5b0:	9101      	str	r1, [sp, #4]
  30f5b2:	23c4      	movs	r3, #196
  30f5b4:	2100      	movs	r1, #0
  30f5b6:	9102      	str	r1, [sp, #8]
  30f5b8:	005b      	lsls	r3, r3, #1
  30f5ba:	58d5      	ldr	r5, [r2, r3]
  30f5bc:	22fe      	movs	r2, #254
  30f5be:	1c20      	adds	r0, r4, #0
  30f5c0:	2101      	movs	r1, #1
  30f5c2:	0592      	lsls	r2, r2, #22
  30f5c4:	2300      	movs	r3, #0
  30f5c6:	47a8      	blx	r5
  30f5c8:	1c06      	adds	r6, r0, #0
  30f5ca:	e7d6      	b.n	30f57a <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0xda>
  30f5cc:	2201      	movs	r2, #1
  30f5ce:	4252      	negs	r2, r2
  30f5d0:	2101      	movs	r1, #1
  30f5d2:	50e2      	str	r2, [r4, r3]
  30f5d4:	9100      	str	r1, [sp, #0]
  30f5d6:	6822      	ldr	r2, [r4, #0]
  30f5d8:	217d      	movs	r1, #125
  30f5da:	9101      	str	r1, [sp, #4]
  30f5dc:	23c4      	movs	r3, #196
  30f5de:	2100      	movs	r1, #0
  30f5e0:	9102      	str	r1, [sp, #8]
  30f5e2:	005b      	lsls	r3, r3, #1
  30f5e4:	58d5      	ldr	r5, [r2, r3]
  30f5e6:	22fe      	movs	r2, #254
  30f5e8:	1c20      	adds	r0, r4, #0
  30f5ea:	2101      	movs	r1, #1
  30f5ec:	0592      	lsls	r2, r2, #22
  30f5ee:	2300      	movs	r3, #0
  30f5f0:	47a8      	blx	r5
  30f5f2:	1c06      	adds	r6, r0, #0
  30f5f4:	e772      	b.n	30f4dc <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x3c>
  30f5f6:	2386      	movs	r3, #134
  30f5f8:	00db      	lsls	r3, r3, #3
  30f5fa:	2200      	movs	r2, #0
  30f5fc:	54e2      	strb	r2, [r4, r3]
  30f5fe:	e774      	b.n	30f4ea <_ZN9Character22onMeleeHitAnimationEndEPS_N16AnimationManager4ClipE+0x4a>
  30f600:	00000434 	.word	0x00000434
  30f604:	003646ce 	.word	0x003646ce
  30f608:	000179bc 	.word	0x000179bc
  30f60c:	000007cc 	.word	0x000007cc
