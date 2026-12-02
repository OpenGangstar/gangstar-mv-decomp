/* _ZN10Helicopter13grabSceneNodeEiPPPv
 * Helicopter::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57706
 * Address: 0x003407bd  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57706
 * Status: analysis listing
 */

003407bc <_ZN10Helicopter13grabSceneNodeEiPPPv>:
  3407bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3407be:	4657      	mov	r7, sl
  3407c0:	4646      	mov	r6, r8
  3407c2:	b4c0      	push	{r6, r7}
  3407c4:	4e55      	ldr	r6, [pc, #340]	(34091c <_ZN10Helicopter13grabSceneNodeEiPPPv+0x160>)
  3407c6:	b08f      	sub	sp, #60
  3407c8:	1c04      	adds	r4, r0, #0
  3407ca:	447e      	add	r6, pc
  3407cc:	2900      	cmp	r1, #0
  3407ce:	d100      	bne.n	3407d2 <_ZN10Helicopter13grabSceneNodeEiPPPv+0x16>
  3407d0:	211c      	movs	r1, #28
  3407d2:	aa0d      	add	r2, sp, #52
  3407d4:	1c20      	adds	r0, r4, #0
  3407d6:	f00b fa69 	bl	34bcac <_ZN7Vehicle13grabSceneNodeEiPPPv>
  3407da:	990d      	ldr	r1, [sp, #52]
  3407dc:	2388      	movs	r3, #136
  3407de:	58e2      	ldr	r2, [r4, r3]
  3407e0:	6d89      	ldr	r1, [r1, #88]
  3407e2:	4682      	mov	sl, r0
  3407e4:	2586      	movs	r5, #134
  3407e6:	6011      	str	r1, [r2, #0]
  3407e8:	990d      	ldr	r1, [sp, #52]
  3407ea:	58e2      	ldr	r2, [r4, r3]
  3407ec:	00ed      	lsls	r5, r5, #3
  3407ee:	6dc9      	ldr	r1, [r1, #92]
  3407f0:	6491      	str	r1, [r2, #72]
  3407f2:	9a0d      	ldr	r2, [sp, #52]
  3407f4:	58e1      	ldr	r1, [r4, r3]
  3407f6:	6e10      	ldr	r0, [r2, #96]
  3407f8:	2290      	movs	r2, #144
  3407fa:	5088      	str	r0, [r1, r2]
  3407fc:	58e2      	ldr	r2, [r4, r3]
  3407fe:	9b0d      	ldr	r3, [sp, #52]
  340800:	6e59      	ldr	r1, [r3, #100]
  340802:	23d8      	movs	r3, #216
  340804:	50d1      	str	r1, [r2, r3]
  340806:	9b0d      	ldr	r3, [sp, #52]
  340808:	4a45      	ldr	r2, [pc, #276]	(340920 <_ZN10Helicopter13grabSceneNodeEiPPPv+0x164>)
  34080a:	6c59      	ldr	r1, [r3, #68]
  34080c:	50a1      	str	r1, [r4, r2]
  34080e:	6cd9      	ldr	r1, [r3, #76]
  340810:	2285      	movs	r2, #133
  340812:	00d2      	lsls	r2, r2, #3
  340814:	50a1      	str	r1, [r4, r2]
  340816:	6c98      	ldr	r0, [r3, #72]
  340818:	4a42      	ldr	r2, [pc, #264]	(340924 <_ZN10Helicopter13grabSceneNodeEiPPPv+0x168>)
  34081a:	2100      	movs	r1, #0
  34081c:	50a0      	str	r0, [r4, r2]
  34081e:	6d1a      	ldr	r2, [r3, #80]
  340820:	5162      	str	r2, [r4, r5]
  340822:	6d5b      	ldr	r3, [r3, #84]
  340824:	22b2      	movs	r2, #178
  340826:	0052      	lsls	r2, r2, #1
  340828:	50a3      	str	r3, [r4, r2]
  34082a:	6803      	ldr	r3, [r0, #0]
  34082c:	6c9b      	ldr	r3, [r3, #72]
  34082e:	4798      	blx	r3
  340830:	5960      	ldr	r0, [r4, r5]
  340832:	2100      	movs	r1, #0
  340834:	6803      	ldr	r3, [r0, #0]
  340836:	6c9b      	ldr	r3, [r3, #72]
  340838:	4798      	blx	r3
  34083a:	9a0d      	ldr	r2, [sp, #52]
  34083c:	23b0      	movs	r3, #176
  34083e:	005b      	lsls	r3, r3, #1
  340840:	6e91      	ldr	r1, [r2, #104]
  340842:	50e1      	str	r1, [r4, r3]
  340844:	6ed1      	ldr	r1, [r2, #108]
  340846:	23d1      	movs	r3, #209
  340848:	009b      	lsls	r3, r3, #2
  34084a:	50e1      	str	r1, [r4, r3]
  34084c:	2900      	cmp	r1, #0
  34084e:	d010      	beq.n	340872 <_ZN10Helicopter13grabSceneNodeEiPPPv+0xb6>
  340850:	680a      	ldr	r2, [r1, #0]
  340852:	ad0c      	add	r5, sp, #48
  340854:	23f8      	movs	r3, #248
  340856:	58d3      	ldr	r3, [r2, r3]
  340858:	1c28      	adds	r0, r5, #0
  34085a:	4798      	blx	r3
  34085c:	22d2      	movs	r2, #210
  34085e:	0092      	lsls	r2, r2, #2
  340860:	18a0      	adds	r0, r4, r2
  340862:	1c29      	adds	r1, r5, #0
  340864:	f765 f982 	bl	2a5b6c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>
  340868:	980c      	ldr	r0, [sp, #48]
  34086a:	2800      	cmp	r0, #0
  34086c:	d001      	beq.n	340872 <_ZN10Helicopter13grabSceneNodeEiPPPv+0xb6>
  34086e:	f741 fc3d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  340872:	1c20      	adds	r0, r4, #0
  340874:	2100      	movs	r1, #0
  340876:	f007 fd8b 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  34087a:	1c20      	adds	r0, r4, #0
  34087c:	2101      	movs	r1, #1
  34087e:	f005 fe01 	bl	346484 <_ZN7Vehicle21enableBackfaceCullingEb>
  340882:	1c20      	adds	r0, r4, #0
  340884:	2100      	movs	r1, #0
  340886:	f005 fc9d 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  34088a:	88a3      	ldrh	r3, [r4, #4]
  34088c:	2701      	movs	r7, #1
  34088e:	423b      	tst	r3, r7
  340890:	d03d      	beq.n	34090e <_ZN10Helicopter13grabSceneNodeEiPPPv+0x152>
  340892:	1c20      	adds	r0, r4, #0
  340894:	f00a fe62 	bl	34b55c <_ZN7Vehicle10CreateBodyEv>
  340898:	4a23      	ldr	r2, [pc, #140]	(340928 <_ZN10Helicopter13grabSceneNodeEiPPPv+0x16c>)
  34089a:	ad01      	add	r5, sp, #4
  34089c:	2300      	movs	r3, #0
  34089e:	60ea      	str	r2, [r5, #12]
  3408a0:	2200      	movs	r2, #0
  3408a2:	612a      	str	r2, [r5, #16]
  3408a4:	616a      	str	r2, [r5, #20]
  3408a6:	4690      	mov	r8, r2
  3408a8:	2201      	movs	r2, #1
  3408aa:	4252      	negs	r2, r2
  3408ac:	83aa      	strh	r2, [r5, #28]
  3408ae:	4a1f      	ldr	r2, [pc, #124]	(34092c <_ZN10Helicopter13grabSceneNodeEiPPPv+0x170>)
  3408b0:	60ab      	str	r3, [r5, #8]
  3408b2:	83eb      	strh	r3, [r5, #30]
  3408b4:	606b      	str	r3, [r5, #4]
  3408b6:	4643      	mov	r3, r8
  3408b8:	622b      	str	r3, [r5, #32]
  3408ba:	626b      	str	r3, [r5, #36]
  3408bc:	23fe      	movs	r3, #254
  3408be:	58b2      	ldr	r2, [r6, r2]
  3408c0:	059b      	lsls	r3, r3, #22
  3408c2:	4e17      	ldr	r6, [pc, #92]	(340920 <_ZN10Helicopter13grabSceneNodeEiPPPv+0x164>)
  3408c4:	62ab      	str	r3, [r5, #40]
  3408c6:	2301      	movs	r3, #1
  3408c8:	836f      	strh	r7, [r5, #26]
  3408ca:	762b      	strb	r3, [r5, #24]
  3408cc:	59a0      	ldr	r0, [r4, r6]
  3408ce:	3208      	adds	r2, #8
  3408d0:	9201      	str	r2, [sp, #4]
  3408d2:	6803      	ldr	r3, [r0, #0]
  3408d4:	6b1b      	ldr	r3, [r3, #48]
  3408d6:	4798      	blx	r3
  3408d8:	68c2      	ldr	r2, [r0, #12]
  3408da:	238b      	movs	r3, #139
  3408dc:	00db      	lsls	r3, r3, #3
  3408de:	50e2      	str	r2, [r4, r3]
  3408e0:	68c0      	ldr	r0, [r0, #12]
  3408e2:	4913      	ldr	r1, [pc, #76]	(340930 <_ZN10Helicopter13grabSceneNodeEiPPPv+0x174>)
  3408e4:	f73e ebe6 	blx	27f0b4 <_stack+0x1ff0b4>
  3408e8:	62a8      	str	r0, [r5, #40]
  3408ea:	59a0      	ldr	r0, [r4, r6]
  3408ec:	23a0      	movs	r3, #160
  3408ee:	6802      	ldr	r2, [r0, #0]
  3408f0:	58d3      	ldr	r3, [r2, r3]
  3408f2:	4798      	blx	r3
  3408f4:	490e      	ldr	r1, [pc, #56]	(340930 <_ZN10Helicopter13grabSceneNodeEiPPPv+0x174>)
  3408f6:	6840      	ldr	r0, [r0, #4]
  3408f8:	f73e ebdc 	blx	27f0b4 <_stack+0x1ff0b4>
  3408fc:	4642      	mov	r2, r8
  3408fe:	2394      	movs	r3, #148
  340900:	622a      	str	r2, [r5, #32]
  340902:	6268      	str	r0, [r5, #36]
  340904:	009b      	lsls	r3, r3, #2
  340906:	58e0      	ldr	r0, [r4, r3]
  340908:	1c29      	adds	r1, r5, #0
  34090a:	f227 f88d 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  34090e:	b00f      	add	sp, #60
  340910:	4650      	mov	r0, sl
  340912:	bc0c      	pop	{r2, r3}
  340914:	4690      	mov	r8, r2
  340916:	469a      	mov	sl, r3
  340918:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34091a:	46c0      	nop			(mov r8, r8)
  34091c:	003333ba 	.word	0x003333ba
  340920:	00000424 	.word	0x00000424
  340924:	0000042c 	.word	0x0000042c
  340928:	3e4ccccd 	.word	0x3e4ccccd
  34092c:	00002cec 	.word	0x00002cec
  340930:	42c80000 	.word	0x42c80000
