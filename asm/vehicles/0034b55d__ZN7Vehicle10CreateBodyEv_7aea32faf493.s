/* _ZN7Vehicle10CreateBodyEv
 * Vehicle::CreateBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54855
 * Address: 0x0034b55d  Size: 0x4c0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54855
 * Status: analysis listing
 */

0034b55c <_ZN7Vehicle10CreateBodyEv>:
  34b55c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34b55e:	465f      	mov	r7, fp
  34b560:	4656      	mov	r6, sl
  34b562:	464d      	mov	r5, r9
  34b564:	4644      	mov	r4, r8
  34b566:	b4f0      	push	{r4, r5, r6, r7}
  34b568:	491e      	ldr	r1, [pc, #120]	(34b5e4 <_ZN7Vehicle10CreateBodyEv+0x88>)
  34b56a:	4b1f      	ldr	r3, [pc, #124]	(34b5e8 <_ZN7Vehicle10CreateBodyEv+0x8c>)
  34b56c:	b0e3      	sub	sp, #396
  34b56e:	4479      	add	r1, pc
  34b570:	58cb      	ldr	r3, [r1, r3]
  34b572:	1c04      	adds	r4, r0, #0
  34b574:	9107      	str	r1, [sp, #28]
  34b576:	6818      	ldr	r0, [r3, #0]
  34b578:	a947      	add	r1, sp, #284
  34b57a:	2300      	movs	r3, #0
  34b57c:	604b      	str	r3, [r1, #4]
  34b57e:	608b      	str	r3, [r1, #8]
  34b580:	60cb      	str	r3, [r1, #12]
  34b582:	614b      	str	r3, [r1, #20]
  34b584:	618b      	str	r3, [r1, #24]
  34b586:	61cb      	str	r3, [r1, #28]
  34b588:	620b      	str	r3, [r1, #32]
  34b58a:	624b      	str	r3, [r1, #36]
  34b58c:	9347      	str	r3, [sp, #284]
  34b58e:	2228      	movs	r2, #40
  34b590:	2301      	movs	r3, #1
  34b592:	2600      	movs	r6, #0
  34b594:	548b      	strb	r3, [r1, r2]
  34b596:	2229      	movs	r2, #41
  34b598:	548e      	strb	r6, [r1, r2]
  34b59a:	222a      	movs	r2, #42
  34b59c:	548e      	strb	r6, [r1, r2]
  34b59e:	222b      	movs	r2, #43
  34b5a0:	548b      	strb	r3, [r1, r2]
  34b5a2:	610e      	str	r6, [r1, #16]
  34b5a4:	f221 fb42 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  34b5a8:	2594      	movs	r5, #148
  34b5aa:	00ad      	lsls	r5, r5, #2
  34b5ac:	2390      	movs	r3, #144
  34b5ae:	5160      	str	r0, [r4, r5]
  34b5b0:	50c6      	str	r6, [r0, r3]
  34b5b2:	4a0e      	ldr	r2, [pc, #56]	(34b5ec <_ZN7Vehicle10CreateBodyEv+0x90>)
  34b5b4:	9b07      	ldr	r3, [sp, #28]
  34b5b6:	2058      	movs	r0, #88
  34b5b8:	920d      	str	r2, [sp, #52]
  34b5ba:	1899      	adds	r1, r3, r2
  34b5bc:	4a0c      	ldr	r2, [pc, #48]	(34b5f0 <_ZN7Vehicle10CreateBodyEv+0x94>)
  34b5be:	2301      	movs	r3, #1
  34b5c0:	f735 ffae 	bl	281520 <_Z11CustomAllocjPKcii>
  34b5c4:	2784      	movs	r7, #132
  34b5c6:	59e1      	ldr	r1, [r4, r7]
  34b5c8:	2301      	movs	r3, #1
  34b5ca:	5962      	ldr	r2, [r4, r5]
  34b5cc:	3101      	adds	r1, #1
  34b5ce:	1c06      	adds	r6, r0, #0
  34b5d0:	f75d f80e 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  34b5d4:	59e3      	ldr	r3, [r4, r7]
  34b5d6:	61a6      	str	r6, [r4, #24]
  34b5d8:	2b00      	cmp	r3, #0
  34b5da:	dd14      	ble.n	34b606 <_ZN7Vehicle10CreateBodyEv+0xaa>
  34b5dc:	2500      	movs	r5, #0
  34b5de:	1c30      	adds	r0, r6, #0
  34b5e0:	e009      	b.n	34b5f6 <_ZN7Vehicle10CreateBodyEv+0x9a>
  34b5e2:	46c0      	nop			(mov r8, r8)
  34b5e4:	00328616 	.word	0x00328616
  34b5e8:	000012ac 	.word	0x000012ac
  34b5ec:	fff4eccc 	.word	0xfff4eccc
  34b5f0:	0000048d 	.word	0x0000048d
  34b5f4:	69a0      	ldr	r0, [r4, #24]
  34b5f6:	3501      	adds	r5, #1
  34b5f8:	1c29      	adds	r1, r5, #0
  34b5fa:	2201      	movs	r2, #1
  34b5fc:	f758 f920 	bl	2a3840 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  34b600:	59e3      	ldr	r3, [r4, r7]
  34b602:	42ab      	cmp	r3, r5
  34b604:	dcf6      	bgt.n	34b5f4 <_ZN7Vehicle10CreateBodyEv+0x98>
  34b606:	23d1      	movs	r3, #209
  34b608:	009b      	lsls	r3, r3, #2
  34b60a:	58e0      	ldr	r0, [r4, r3]
  34b60c:	2800      	cmp	r0, #0
  34b60e:	d100      	bne.n	34b612 <_ZN7Vehicle10CreateBodyEv+0xb6>
  34b610:	e1a7      	b.n	34b962 <_ZN7Vehicle10CreateBodyEv+0x406>
  34b612:	6803      	ldr	r3, [r0, #0]
  34b614:	6b1b      	ldr	r3, [r3, #48]
  34b616:	4798      	blx	r3
  34b618:	6807      	ldr	r7, [r0, #0]
  34b61a:	6846      	ldr	r6, [r0, #4]
  34b61c:	68c5      	ldr	r5, [r0, #12]
  34b61e:	46b8      	mov	r8, r7
  34b620:	6907      	ldr	r7, [r0, #16]
  34b622:	1c31      	adds	r1, r6, #0
  34b624:	1c38      	adds	r0, r7, #0
  34b626:	f733 e93e 	blx	27e8a4 <_stack+0x1fe8a4>
  34b62a:	23c0      	movs	r3, #192
  34b62c:	50e0      	str	r0, [r4, r3]
  34b62e:	4641      	mov	r1, r8
  34b630:	900b      	str	r0, [sp, #44]
  34b632:	1c28      	adds	r0, r5, #0
  34b634:	f733 e936 	blx	27e8a4 <_stack+0x1fe8a4>
  34b638:	23c4      	movs	r3, #196
  34b63a:	50e0      	str	r0, [r4, r3]
  34b63c:	49df      	ldr	r1, [pc, #892]	(34b9bc <_ZN7Vehicle10CreateBodyEv+0x460>)
  34b63e:	1c28      	adds	r0, r5, #0
  34b640:	f733 ed38 	blx	27f0b4 <_stack+0x1ff0b4>
  34b644:	49dd      	ldr	r1, [pc, #884]	(34b9bc <_ZN7Vehicle10CreateBodyEv+0x460>)
  34b646:	4683      	mov	fp, r0
  34b648:	1c30      	adds	r0, r6, #0
  34b64a:	f733 ed34 	blx	27f0b4 <_stack+0x1ff0b4>
  34b64e:	1c01      	adds	r1, r0, #0
  34b650:	4658      	mov	r0, fp
  34b652:	f733 ecc4 	blx	27efdc <_stack+0x1fefdc>
  34b656:	49d9      	ldr	r1, [pc, #868]	(34b9bc <_ZN7Vehicle10CreateBodyEv+0x460>)
  34b658:	9009      	str	r0, [sp, #36]
  34b65a:	1c38      	adds	r0, r7, #0
  34b65c:	f733 ed2a 	blx	27f0b4 <_stack+0x1ff0b4>
  34b660:	4659      	mov	r1, fp
  34b662:	f733 e920 	blx	27e8a4 <_stack+0x1fe8a4>
  34b666:	2701      	movs	r7, #1
  34b668:	ad20      	add	r5, sp, #128
  34b66a:	2300      	movs	r3, #0
  34b66c:	427f      	negs	r7, r7
  34b66e:	9708      	str	r7, [sp, #32]
  34b670:	60ab      	str	r3, [r5, #8]
  34b672:	9f07      	ldr	r7, [sp, #28]
  34b674:	83eb      	strh	r3, [r5, #30]
  34b676:	4bd2      	ldr	r3, [pc, #840]	(34b9c0 <_ZN7Vehicle10CreateBodyEv+0x464>)
  34b678:	900a      	str	r0, [sp, #40]
  34b67a:	2220      	movs	r2, #32
  34b67c:	58fb      	ldr	r3, [r7, r3]
  34b67e:	4668      	mov	r0, sp
  34b680:	2780      	movs	r7, #128
  34b682:	3308      	adds	r3, #8
  34b684:	5a10      	ldrh	r0, [r2, r0]
  34b686:	930c      	str	r3, [sp, #48]
  34b688:	9320      	str	r3, [sp, #128]
  34b68a:	063f      	lsls	r7, r7, #24
  34b68c:	2304      	movs	r3, #4
  34b68e:	642b      	str	r3, [r5, #64]
  34b690:	1c3b      	adds	r3, r7, #0
  34b692:	445b      	add	r3, fp
  34b694:	622b      	str	r3, [r5, #32]
  34b696:	83a8      	strh	r0, [r5, #28]
  34b698:	2001      	movs	r0, #1
  34b69a:	6068      	str	r0, [r5, #4]
  34b69c:	9809      	ldr	r0, [sp, #36]
  34b69e:	465f      	mov	r7, fp
  34b6a0:	62af      	str	r7, [r5, #40]
  34b6a2:	632f      	str	r7, [r5, #48]
  34b6a4:	6268      	str	r0, [r5, #36]
  34b6a6:	62e8      	str	r0, [r5, #44]
  34b6a8:	49c6      	ldr	r1, [pc, #792]	(34b9c4 <_ZN7Vehicle10CreateBodyEv+0x468>)
  34b6aa:	980a      	ldr	r0, [sp, #40]
  34b6ac:	27fe      	movs	r7, #254
  34b6ae:	2600      	movs	r6, #0
  34b6b0:	2200      	movs	r2, #0
  34b6b2:	05bf      	lsls	r7, r7, #22
  34b6b4:	63ab      	str	r3, [r5, #56]
  34b6b6:	2308      	movs	r3, #8
  34b6b8:	60e9      	str	r1, [r5, #12]
  34b6ba:	762a      	strb	r2, [r5, #24]
  34b6bc:	6368      	str	r0, [r5, #52]
  34b6be:	63e8      	str	r0, [r5, #60]
  34b6c0:	616f      	str	r7, [r5, #20]
  34b6c2:	612e      	str	r6, [r5, #16]
  34b6c4:	836b      	strh	r3, [r5, #26]
  34b6c6:	69a3      	ldr	r3, [r4, #24]
  34b6c8:	2000      	movs	r0, #0
  34b6ca:	681b      	ldr	r3, [r3, #0]
  34b6cc:	3301      	adds	r3, #1
  34b6ce:	83eb      	strh	r3, [r5, #30]
  34b6d0:	ab3c      	add	r3, sp, #240
  34b6d2:	469a      	mov	sl, r3
  34b6d4:	6098      	str	r0, [r3, #8]
  34b6d6:	60d9      	str	r1, [r3, #12]
  34b6d8:	761a      	strb	r2, [r3, #24]
  34b6da:	9807      	ldr	r0, [sp, #28]
  34b6dc:	611e      	str	r6, [r3, #16]
  34b6de:	4bba      	ldr	r3, [pc, #744]	(34b9c8 <_ZN7Vehicle10CreateBodyEv+0x46c>)
  34b6e0:	58c3      	ldr	r3, [r0, r3]
  34b6e2:	4650      	mov	r0, sl
  34b6e4:	6147      	str	r7, [r0, #20]
  34b6e6:	3308      	adds	r3, #8
  34b6e8:	4698      	mov	r8, r3
  34b6ea:	933c      	str	r3, [sp, #240]
  34b6ec:	2300      	movs	r3, #0
  34b6ee:	6043      	str	r3, [r0, #4]
  34b6f0:	239a      	movs	r3, #154
  34b6f2:	446b      	add	r3, sp
  34b6f4:	469c      	mov	ip, r3
  34b6f6:	4660      	mov	r0, ip
  34b6f8:	8800      	ldrh	r0, [r0, #0]
  34b6fa:	3370      	adds	r3, #112
  34b6fc:	8018      	strh	r0, [r3, #0]
  34b6fe:	a827      	add	r0, sp, #156
  34b700:	8800      	ldrh	r0, [r0, #0]
  34b702:	ab43      	add	r3, sp, #268
  34b704:	8018      	strh	r0, [r3, #0]
  34b706:	209e      	movs	r0, #158
  34b708:	4468      	add	r0, sp
  34b70a:	8800      	ldrh	r0, [r0, #0]
  34b70c:	3302      	adds	r3, #2
  34b70e:	4684      	mov	ip, r0
  34b710:	8018      	strh	r0, [r3, #0]
  34b712:	4653      	mov	r3, sl
  34b714:	4658      	mov	r0, fp
  34b716:	6298      	str	r0, [r3, #40]
  34b718:	980a      	ldr	r0, [sp, #40]
  34b71a:	621e      	str	r6, [r3, #32]
  34b71c:	6258      	str	r0, [r3, #36]
  34b71e:	ab31      	add	r3, sp, #196
  34b720:	2000      	movs	r0, #0
  34b722:	4699      	mov	r9, r3
  34b724:	6098      	str	r0, [r3, #8]
  34b726:	60d9      	str	r1, [r3, #12]
  34b728:	761a      	strb	r2, [r3, #24]
  34b72a:	611e      	str	r6, [r3, #16]
  34b72c:	4643      	mov	r3, r8
  34b72e:	9331      	str	r3, [sp, #196]
  34b730:	464b      	mov	r3, r9
  34b732:	615f      	str	r7, [r3, #20]
  34b734:	466f      	mov	r7, sp
  34b736:	379a      	adds	r7, #154
  34b738:	883f      	ldrh	r7, [r7, #0]
  34b73a:	6058      	str	r0, [r3, #4]
  34b73c:	331a      	adds	r3, #26
  34b73e:	801f      	strh	r7, [r3, #0]
  34b740:	af27      	add	r7, sp, #156
  34b742:	883f      	ldrh	r7, [r7, #0]
  34b744:	ab38      	add	r3, sp, #224
  34b746:	4648      	mov	r0, r9
  34b748:	801f      	strh	r7, [r3, #0]
  34b74a:	4667      	mov	r7, ip
  34b74c:	3302      	adds	r3, #2
  34b74e:	801f      	strh	r7, [r3, #0]
  34b750:	9f09      	ldr	r7, [sp, #36]
  34b752:	465b      	mov	r3, fp
  34b754:	6283      	str	r3, [r0, #40]
  34b756:	6206      	str	r6, [r0, #32]
  34b758:	6247      	str	r7, [r0, #36]
  34b75a:	af0f      	add	r7, sp, #60
  34b75c:	2000      	movs	r0, #0
  34b75e:	60b8      	str	r0, [r7, #8]
  34b760:	466b      	mov	r3, sp
  34b762:	2020      	movs	r0, #32
  34b764:	5ac3      	ldrh	r3, [r0, r3]
  34b766:	60f9      	str	r1, [r7, #12]
  34b768:	2000      	movs	r0, #0
  34b76a:	2101      	movs	r1, #1
  34b76c:	8379      	strh	r1, [r7, #26]
  34b76e:	83f8      	strh	r0, [r7, #30]
  34b770:	990c      	ldr	r1, [sp, #48]
  34b772:	20c0      	movs	r0, #192
  34b774:	0040      	lsls	r0, r0, #1
  34b776:	83bb      	strh	r3, [r7, #28]
  34b778:	763a      	strb	r2, [r7, #24]
  34b77a:	2300      	movs	r3, #0
  34b77c:	2201      	movs	r2, #1
  34b77e:	4468      	add	r0, sp
  34b780:	607a      	str	r2, [r7, #4]
  34b782:	643b      	str	r3, [r7, #64]
  34b784:	4680      	mov	r8, r0
  34b786:	613e      	str	r6, [r7, #16]
  34b788:	617e      	str	r6, [r7, #20]
  34b78a:	980b      	ldr	r0, [sp, #44]
  34b78c:	910f      	str	r1, [sp, #60]
  34b78e:	498f      	ldr	r1, [pc, #572]	(34b9cc <_ZN7Vehicle10CreateBodyEv+0x470>)
  34b790:	9660      	str	r6, [sp, #384]
  34b792:	f733 ec24 	blx	27efdc <_stack+0x1fefdc>
  34b796:	21bf      	movs	r1, #191
  34b798:	0609      	lsls	r1, r1, #24
  34b79a:	f733 ecf8 	blx	27f18c <_stack+0x1ff18c>
  34b79e:	4987      	ldr	r1, [pc, #540]	(34b9bc <_ZN7Vehicle10CreateBodyEv+0x460>)
  34b7a0:	f733 ec88 	blx	27f0b4 <_stack+0x1ff0b4>
  34b7a4:	4641      	mov	r1, r8
  34b7a6:	2280      	movs	r2, #128
  34b7a8:	6048      	str	r0, [r1, #4]
  34b7aa:	4643      	mov	r3, r8
  34b7ac:	1c38      	adds	r0, r7, #0
  34b7ae:	4659      	mov	r1, fp
  34b7b0:	05d2      	lsls	r2, r2, #23
  34b7b2:	9600      	str	r6, [sp, #0]
  34b7b4:	f21e ffd4 	bl	56a760 <_ZN12b2PolygonDef8SetAsBoxEffRK6b2Vec2f>
  34b7b8:	2294      	movs	r2, #148
  34b7ba:	2301      	movs	r3, #1
  34b7bc:	763b      	strb	r3, [r7, #24]
  34b7be:	617e      	str	r6, [r7, #20]
  34b7c0:	0093      	lsls	r3, r2, #2
  34b7c2:	4698      	mov	r8, r3
  34b7c4:	58e0      	ldr	r0, [r4, r3]
  34b7c6:	1c29      	adds	r1, r5, #0
  34b7c8:	f21c f92e 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  34b7cc:	4641      	mov	r1, r8
  34b7ce:	5860      	ldr	r0, [r4, r1]
  34b7d0:	4651      	mov	r1, sl
  34b7d2:	f21c f929 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  34b7d6:	4642      	mov	r2, r8
  34b7d8:	58a0      	ldr	r0, [r4, r2]
  34b7da:	4649      	mov	r1, r9
  34b7dc:	f21c f924 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  34b7e0:	4643      	mov	r3, r8
  34b7e2:	1c39      	adds	r1, r7, #0
  34b7e4:	58e0      	ldr	r0, [r4, r3]
  34b7e6:	f21c f91f 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  34b7ea:	6823      	ldr	r3, [r4, #0]
  34b7ec:	a855      	add	r0, sp, #340
  34b7ee:	1c21      	adds	r1, r4, #0
  34b7f0:	6ddb      	ldr	r3, [r3, #92]
  34b7f2:	4647      	mov	r7, r8
  34b7f4:	59e7      	ldr	r7, [r4, r7]
  34b7f6:	4798      	blx	r3
  34b7f8:	9855      	ldr	r0, [sp, #340]
  34b7fa:	4970      	ldr	r1, [pc, #448]	(34b9bc <_ZN7Vehicle10CreateBodyEv+0x460>)
  34b7fc:	f733 ec5a 	blx	27f0b4 <_stack+0x1ff0b4>
  34b800:	6823      	ldr	r3, [r4, #0]
  34b802:	ad52      	add	r5, sp, #328
  34b804:	46ba      	mov	sl, r7
  34b806:	6ddb      	ldr	r3, [r3, #92]
  34b808:	1c07      	adds	r7, r0, #0
  34b80a:	1c21      	adds	r1, r4, #0
  34b80c:	1c28      	adds	r0, r5, #0
  34b80e:	4798      	blx	r3
  34b810:	6868      	ldr	r0, [r5, #4]
  34b812:	496a      	ldr	r1, [pc, #424]	(34b9bc <_ZN7Vehicle10CreateBodyEv+0x460>)
  34b814:	f733 ec4e 	blx	27f0b4 <_stack+0x1ff0b4>
  34b818:	ad5e      	add	r5, sp, #376
  34b81a:	6068      	str	r0, [r5, #4]
  34b81c:	6fa0      	ldr	r0, [r4, #120]
  34b81e:	496c      	ldr	r1, [pc, #432]	(34b9d0 <_ZN7Vehicle10CreateBodyEv+0x474>)
  34b820:	975e      	str	r7, [sp, #376]
  34b822:	f733 ecb4 	blx	27f18c <_stack+0x1ff18c>
  34b826:	1c29      	adds	r1, r5, #0
  34b828:	1c02      	adds	r2, r0, #0
  34b82a:	4650      	mov	r0, sl
  34b82c:	f21b fe9a 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  34b830:	4641      	mov	r1, r8
  34b832:	5860      	ldr	r0, [r4, r1]
  34b834:	f21b ff2c 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  34b838:	4659      	mov	r1, fp
  34b83a:	4658      	mov	r0, fp
  34b83c:	f733 ebce 	blx	27efdc <_stack+0x1fefdc>
  34b840:	9909      	ldr	r1, [sp, #36]
  34b842:	1c07      	adds	r7, r0, #0
  34b844:	980a      	ldr	r0, [sp, #40]
  34b846:	f733 e82e 	blx	27e8a4 <_stack+0x1fe8a4>
  34b84a:	1c01      	adds	r1, r0, #0
  34b84c:	1c38      	adds	r0, r7, #0
  34b84e:	f733 ebc6 	blx	27efdc <_stack+0x1fefdc>
  34b852:	2398      	movs	r3, #152
  34b854:	4682      	mov	sl, r0
  34b856:	58e0      	ldr	r0, [r4, r3]
  34b858:	f732 efe2 	blx	27e820 <_stack+0x1fe820>
  34b85c:	4659      	mov	r1, fp
  34b85e:	4681      	mov	r9, r0
  34b860:	1c38      	adds	r0, r7, #0
  34b862:	f733 ec94 	blx	27f18c <_stack+0x1ff18c>
  34b866:	1c01      	adds	r1, r0, #0
  34b868:	f733 ebb8 	blx	27efdc <_stack+0x1fefdc>
  34b86c:	4651      	mov	r1, sl
  34b86e:	1c07      	adds	r7, r0, #0
  34b870:	4650      	mov	r0, sl
  34b872:	f733 ec8c 	blx	27f18c <_stack+0x1ff18c>
  34b876:	1c01      	adds	r1, r0, #0
  34b878:	1c38      	adds	r0, r7, #0
  34b87a:	f733 ebb0 	blx	27efdc <_stack+0x1fefdc>
  34b87e:	1c01      	adds	r1, r0, #0
  34b880:	4648      	mov	r0, r9
  34b882:	f733 ec84 	blx	27f18c <_stack+0x1ff18c>
  34b886:	4953      	ldr	r1, [pc, #332]	(34b9d4 <_ZN7Vehicle10CreateBodyEv+0x478>)
  34b888:	f733 ec14 	blx	27f0b4 <_stack+0x1ff0b4>
  34b88c:	2396      	movs	r3, #150
  34b88e:	009b      	lsls	r3, r3, #2
  34b890:	50e6      	str	r6, [r4, r3]
  34b892:	2397      	movs	r3, #151
  34b894:	009b      	lsls	r3, r3, #2
  34b896:	50e6      	str	r6, [r4, r3]
  34b898:	2395      	movs	r3, #149
  34b89a:	009b      	lsls	r3, r3, #2
  34b89c:	464a      	mov	r2, r9
  34b89e:	2598      	movs	r5, #152
  34b8a0:	2795      	movs	r7, #149
  34b8a2:	00ad      	lsls	r5, r5, #2
  34b8a4:	50e2      	str	r2, [r4, r3]
  34b8a6:	00bf      	lsls	r7, r7, #2
  34b8a8:	4643      	mov	r3, r8
  34b8aa:	5160      	str	r0, [r4, r5]
  34b8ac:	19e1      	adds	r1, r4, r7
  34b8ae:	58e0      	ldr	r0, [r4, r3]
  34b8b0:	f21b fff2 	bl	567898 <_ZN6b2Body7SetMassEPK10b2MassData>
  34b8b4:	23b0      	movs	r3, #176
  34b8b6:	005b      	lsls	r3, r3, #1
  34b8b8:	58e5      	ldr	r5, [r4, r3]
  34b8ba:	2d00      	cmp	r5, #0
  34b8bc:	d100      	bne.n	34b8c0 <_ZN7Vehicle10CreateBodyEv+0x364>
  34b8be:	e08d      	b.n	34b9dc <_ZN7Vehicle10CreateBodyEv+0x480>
  34b8c0:	9a07      	ldr	r2, [sp, #28]
  34b8c2:	9b0d      	ldr	r3, [sp, #52]
  34b8c4:	4640      	mov	r0, r8
  34b8c6:	5827      	ldr	r7, [r4, r0]
  34b8c8:	18d1      	adds	r1, r2, r3
  34b8ca:	2024      	movs	r0, #36
  34b8cc:	4a42      	ldr	r2, [pc, #264]	(34b9d8 <_ZN7Vehicle10CreateBodyEv+0x47c>)
  34b8ce:	2300      	movs	r3, #0
  34b8d0:	f735 fe26 	bl	281520 <_Z11CustomAllocjPKcii>
  34b8d4:	9908      	ldr	r1, [sp, #32]
  34b8d6:	1c05      	adds	r5, r0, #0
  34b8d8:	2000      	movs	r0, #0
  34b8da:	9002      	str	r0, [sp, #8]
  34b8dc:	9103      	str	r1, [sp, #12]
  34b8de:	1c33      	adds	r3, r6, #0
  34b8e0:	1c28      	adds	r0, r5, #0
  34b8e2:	1c21      	adds	r1, r4, #0
  34b8e4:	1c32      	adds	r2, r6, #0
  34b8e6:	9600      	str	r6, [sp, #0]
  34b8e8:	9601      	str	r6, [sp, #4]
  34b8ea:	9604      	str	r6, [sp, #16]
  34b8ec:	9605      	str	r6, [sp, #20]
  34b8ee:	f742 ff65 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  34b8f2:	2390      	movs	r3, #144
  34b8f4:	50fd      	str	r5, [r7, r3]
  34b8f6:	2294      	movs	r2, #148
  34b8f8:	0092      	lsls	r2, r2, #2
  34b8fa:	6820      	ldr	r0, [r4, #0]
  34b8fc:	58a1      	ldr	r1, [r4, r2]
  34b8fe:	2390      	movs	r3, #144
  34b900:	2290      	movs	r2, #144
  34b902:	005b      	lsls	r3, r3, #1
  34b904:	58c3      	ldr	r3, [r0, r3]
  34b906:	5889      	ldr	r1, [r1, r2]
  34b908:	1c20      	adds	r0, r4, #0
  34b90a:	4798      	blx	r3
  34b90c:	2384      	movs	r3, #132
  34b90e:	58e3      	ldr	r3, [r4, r3]
  34b910:	2b00      	cmp	r3, #0
  34b912:	dd1f      	ble.n	34b954 <_ZN7Vehicle10CreateBodyEv+0x3f8>
  34b914:	2298      	movs	r2, #152
  34b916:	2300      	movs	r3, #0
  34b918:	2084      	movs	r0, #132
  34b91a:	2500      	movs	r5, #0
  34b91c:	2700      	movs	r7, #0
  34b91e:	2688      	movs	r6, #136
  34b920:	4691      	mov	r9, r2
  34b922:	469b      	mov	fp, r3
  34b924:	4680      	mov	r8, r0
  34b926:	59a3      	ldr	r3, [r4, r6]
  34b928:	4649      	mov	r1, r9
  34b92a:	5860      	ldr	r0, [r4, r1]
  34b92c:	195b      	adds	r3, r3, r5
  34b92e:	469a      	mov	sl, r3
  34b930:	f732 ef76 	blx	27e820 <_stack+0x1fe820>
  34b934:	21fa      	movs	r1, #250
  34b936:	0589      	lsls	r1, r1, #22
  34b938:	f733 ec28 	blx	27f18c <_stack+0x1ff18c>
  34b93c:	4652      	mov	r2, sl
  34b93e:	6390      	str	r0, [r2, #56]
  34b940:	59a3      	ldr	r3, [r4, r6]
  34b942:	4658      	mov	r0, fp
  34b944:	4641      	mov	r1, r8
  34b946:	195b      	adds	r3, r3, r5
  34b948:	63d8      	str	r0, [r3, #60]
  34b94a:	5863      	ldr	r3, [r4, r1]
  34b94c:	3701      	adds	r7, #1
  34b94e:	3548      	adds	r5, #72
  34b950:	42bb      	cmp	r3, r7
  34b952:	dce8      	bgt.n	34b926 <_ZN7Vehicle10CreateBodyEv+0x3ca>
  34b954:	b063      	add	sp, #396
  34b956:	bc3c      	pop	{r2, r3, r4, r5}
  34b958:	4690      	mov	r8, r2
  34b95a:	4699      	mov	r9, r3
  34b95c:	46a2      	mov	sl, r4
  34b95e:	46ab      	mov	fp, r5
  34b960:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34b962:	239e      	movs	r3, #158
  34b964:	009b      	lsls	r3, r3, #2
  34b966:	58e0      	ldr	r0, [r4, r3]
  34b968:	ae5b      	add	r6, sp, #364
  34b96a:	6803      	ldr	r3, [r0, #0]
  34b96c:	6b1b      	ldr	r3, [r3, #48]
  34b96e:	4798      	blx	r3
  34b970:	6823      	ldr	r3, [r4, #0]
  34b972:	6801      	ldr	r1, [r0, #0]
  34b974:	6842      	ldr	r2, [r0, #4]
  34b976:	68c5      	ldr	r5, [r0, #12]
  34b978:	6907      	ldr	r7, [r0, #16]
  34b97a:	6ddb      	ldr	r3, [r3, #92]
  34b97c:	4688      	mov	r8, r1
  34b97e:	1c30      	adds	r0, r6, #0
  34b980:	1c21      	adds	r1, r4, #0
  34b982:	4692      	mov	sl, r2
  34b984:	4798      	blx	r3
  34b986:	995b      	ldr	r1, [sp, #364]
  34b988:	1c28      	adds	r0, r5, #0
  34b98a:	f732 ef8c 	blx	27e8a4 <_stack+0x1fe8a4>
  34b98e:	6871      	ldr	r1, [r6, #4]
  34b990:	1c05      	adds	r5, r0, #0
  34b992:	1c38      	adds	r0, r7, #0
  34b994:	f732 ef86 	blx	27e8a4 <_stack+0x1fe8a4>
  34b998:	6823      	ldr	r3, [r4, #0]
  34b99a:	ae58      	add	r6, sp, #352
  34b99c:	1c21      	adds	r1, r4, #0
  34b99e:	6ddb      	ldr	r3, [r3, #92]
  34b9a0:	1c07      	adds	r7, r0, #0
  34b9a2:	1c30      	adds	r0, r6, #0
  34b9a4:	4798      	blx	r3
  34b9a6:	4640      	mov	r0, r8
  34b9a8:	9958      	ldr	r1, [sp, #352]
  34b9aa:	f732 ef7c 	blx	27e8a4 <_stack+0x1fe8a4>
  34b9ae:	6871      	ldr	r1, [r6, #4]
  34b9b0:	4680      	mov	r8, r0
  34b9b2:	4650      	mov	r0, sl
  34b9b4:	f732 ef76 	blx	27e8a4 <_stack+0x1fe8a4>
  34b9b8:	1c06      	adds	r6, r0, #0
  34b9ba:	e632      	b.n	34b622 <_ZN7Vehicle10CreateBodyEv+0xc6>
  34b9bc:	42c80000 	.word	0x42c80000
  34b9c0:	000035ac 	.word	0x000035ac
  34b9c4:	3e4ccccd 	.word	0x3e4ccccd
  34b9c8:	00002cec 	.word	0x00002cec
  34b9cc:	43480000 	.word	0x43480000
  34b9d0:	bc8efa35 	.word	0xbc8efa35
  34b9d4:	41400000 	.word	0x41400000
  34b9d8:	000004dc 	.word	0x000004dc
  34b9dc:	4642      	mov	r2, r8
  34b9de:	58a2      	ldr	r2, [r4, r2]
  34b9e0:	9b07      	ldr	r3, [sp, #28]
  34b9e2:	9f0d      	ldr	r7, [sp, #52]
  34b9e4:	4690      	mov	r8, r2
  34b9e6:	2024      	movs	r0, #36
  34b9e8:	19d9      	adds	r1, r3, r7
  34b9ea:	4a0b      	ldr	r2, [pc, #44]	(34ba18 <_ZN7Vehicle10CreateBodyEv+0x4bc>)
  34b9ec:	2300      	movs	r3, #0
  34b9ee:	f735 fd97 	bl	281520 <_Z11CustomAllocjPKcii>
  34b9f2:	1c07      	adds	r7, r0, #0
  34b9f4:	9808      	ldr	r0, [sp, #32]
  34b9f6:	1c21      	adds	r1, r4, #0
  34b9f8:	1c33      	adds	r3, r6, #0
  34b9fa:	9003      	str	r0, [sp, #12]
  34b9fc:	1c32      	adds	r2, r6, #0
  34b9fe:	1c38      	adds	r0, r7, #0
  34ba00:	9600      	str	r6, [sp, #0]
  34ba02:	9601      	str	r6, [sp, #4]
  34ba04:	9502      	str	r5, [sp, #8]
  34ba06:	9604      	str	r6, [sp, #16]
  34ba08:	9605      	str	r6, [sp, #20]
  34ba0a:	f742 fed7 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  34ba0e:	2390      	movs	r3, #144
  34ba10:	4641      	mov	r1, r8
  34ba12:	50cf      	str	r7, [r1, r3]
  34ba14:	e76f      	b.n	34b8f6 <_ZN7Vehicle10CreateBodyEv+0x39a>
  34ba16:	46c0      	nop			(mov r8, r8)
  34ba18:	000004de 	.word	0x000004de
