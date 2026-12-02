/* _ZN3Car13grabSceneNodeEiPPPv
 * Car::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64626
 * Address: 0x0033a739  Size: 0x1c8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64626
 * Status: analysis listing
 */

0033a738 <_ZN3Car13grabSceneNodeEiPPPv>:
  33a738:	b5f0      	push	{r4, r5, r6, r7, lr}
  33a73a:	465f      	mov	r7, fp
  33a73c:	4656      	mov	r6, sl
  33a73e:	464d      	mov	r5, r9
  33a740:	4644      	mov	r4, r8
  33a742:	b4f0      	push	{r4, r5, r6, r7}
  33a744:	b08d      	sub	sp, #52
  33a746:	1c04      	adds	r4, r0, #0
  33a748:	2900      	cmp	r1, #0
  33a74a:	d100      	bne.n	33a74e <_ZN3Car13grabSceneNodeEiPPPv+0x16>
  33a74c:	211a      	movs	r1, #26
  33a74e:	aa0b      	add	r2, sp, #44
  33a750:	1c20      	adds	r0, r4, #0
  33a752:	f011 faab 	bl	34bcac <_ZN7Vehicle13grabSceneNodeEiPPPv>
  33a756:	990b      	ldr	r1, [sp, #44]
  33a758:	9003      	str	r0, [sp, #12]
  33a75a:	2388      	movs	r3, #136
  33a75c:	6c49      	ldr	r1, [r1, #68]
  33a75e:	58e2      	ldr	r2, [r4, r3]
  33a760:	6011      	str	r1, [r2, #0]
  33a762:	990b      	ldr	r1, [sp, #44]
  33a764:	58e2      	ldr	r2, [r4, r3]
  33a766:	6c89      	ldr	r1, [r1, #72]
  33a768:	6491      	str	r1, [r2, #72]
  33a76a:	9a0b      	ldr	r2, [sp, #44]
  33a76c:	58e1      	ldr	r1, [r4, r3]
  33a76e:	6cd0      	ldr	r0, [r2, #76]
  33a770:	2290      	movs	r2, #144
  33a772:	5088      	str	r0, [r1, r2]
  33a774:	58e2      	ldr	r2, [r4, r3]
  33a776:	9b0b      	ldr	r3, [sp, #44]
  33a778:	6d19      	ldr	r1, [r3, #80]
  33a77a:	23d8      	movs	r3, #216
  33a77c:	50d1      	str	r1, [r2, r3]
  33a77e:	9b0b      	ldr	r3, [sp, #44]
  33a780:	22b2      	movs	r2, #178
  33a782:	0052      	lsls	r2, r2, #1
  33a784:	6d59      	ldr	r1, [r3, #84]
  33a786:	50a1      	str	r1, [r4, r2]
  33a788:	6d99      	ldr	r1, [r3, #88]
  33a78a:	22b0      	movs	r2, #176
  33a78c:	0052      	lsls	r2, r2, #1
  33a78e:	50a1      	str	r1, [r4, r2]
  33a790:	6e19      	ldr	r1, [r3, #96]
  33a792:	22d1      	movs	r2, #209
  33a794:	0092      	lsls	r2, r2, #2
  33a796:	50a1      	str	r1, [r4, r2]
  33a798:	2900      	cmp	r1, #0
  33a79a:	d011      	beq.n	33a7c0 <_ZN3Car13grabSceneNodeEiPPPv+0x88>
  33a79c:	680a      	ldr	r2, [r1, #0]
  33a79e:	ad0a      	add	r5, sp, #40
  33a7a0:	23f8      	movs	r3, #248
  33a7a2:	58d3      	ldr	r3, [r2, r3]
  33a7a4:	1c28      	adds	r0, r5, #0
  33a7a6:	4798      	blx	r3
  33a7a8:	22d2      	movs	r2, #210
  33a7aa:	0092      	lsls	r2, r2, #2
  33a7ac:	18a0      	adds	r0, r4, r2
  33a7ae:	1c29      	adds	r1, r5, #0
  33a7b0:	f76b f9dc 	bl	2a5b6c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>
  33a7b4:	980a      	ldr	r0, [sp, #40]
  33a7b6:	2800      	cmp	r0, #0
  33a7b8:	d001      	beq.n	33a7be <_ZN3Car13grabSceneNodeEiPPPv+0x86>
  33a7ba:	f747 fc97 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  33a7be:	9b0b      	ldr	r3, [sp, #44]
  33a7c0:	6e5a      	ldr	r2, [r3, #100]
  33a7c2:	2584      	movs	r5, #132
  33a7c4:	00ed      	lsls	r5, r5, #3
  33a7c6:	5162      	str	r2, [r4, r5]
  33a7c8:	3201      	adds	r2, #1
  33a7ca:	d016      	beq.n	33a7fa <_ZN3Car13grabSceneNodeEiPPPv+0xc2>
  33a7cc:	f779 f8ac 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a7d0:	5961      	ldr	r1, [r4, r5]
  33a7d2:	2300      	movs	r3, #0
  33a7d4:	2200      	movs	r2, #0
  33a7d6:	9300      	str	r3, [sp, #0]
  33a7d8:	f779 fbc2 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  33a7dc:	259f      	movs	r5, #159
  33a7de:	00ad      	lsls	r5, r5, #2
  33a7e0:	5160      	str	r0, [r4, r5]
  33a7e2:	6803      	ldr	r3, [r0, #0]
  33a7e4:	2100      	movs	r1, #0
  33a7e6:	6c9b      	ldr	r3, [r3, #72]
  33a7e8:	4798      	blx	r3
  33a7ea:	239e      	movs	r3, #158
  33a7ec:	009b      	lsls	r3, r3, #2
  33a7ee:	58e0      	ldr	r0, [r4, r3]
  33a7f0:	5961      	ldr	r1, [r4, r5]
  33a7f2:	6803      	ldr	r3, [r0, #0]
  33a7f4:	6ddb      	ldr	r3, [r3, #92]
  33a7f6:	4798      	blx	r3
  33a7f8:	9b0b      	ldr	r3, [sp, #44]
  33a7fa:	6ddb      	ldr	r3, [r3, #92]
  33a7fc:	4a3f      	ldr	r2, [pc, #252]	(33a8fc <_ZN3Car13grabSceneNodeEiPPPv+0x1c4>)
  33a7fe:	50a3      	str	r3, [r4, r2]
  33a800:	2384      	movs	r3, #132
  33a802:	58e3      	ldr	r3, [r4, r3]
  33a804:	2b00      	cmp	r3, #0
  33a806:	dd5e      	ble.n	33a8c6 <_ZN3Car13grabSceneNodeEiPPPv+0x18e>
  33a808:	ab07      	add	r3, sp, #28
  33a80a:	4698      	mov	r8, r3
  33a80c:	466b      	mov	r3, sp
  33a80e:	2500      	movs	r5, #0
  33a810:	3310      	adds	r3, #16
  33a812:	46aa      	mov	sl, r5
  33a814:	9302      	str	r3, [sp, #8]
  33a816:	2688      	movs	r6, #136
  33a818:	4693      	mov	fp, r2
  33a81a:	59a7      	ldr	r7, [r4, r6]
  33a81c:	f779 f884 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a820:	465a      	mov	r2, fp
  33a822:	58a1      	ldr	r1, [r4, r2]
  33a824:	2300      	movs	r3, #0
  33a826:	2200      	movs	r2, #0
  33a828:	9300      	str	r3, [sp, #0]
  33a82a:	f779 fb99 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  33a82e:	197f      	adds	r7, r7, r5
  33a830:	6078      	str	r0, [r7, #4]
  33a832:	59a3      	ldr	r3, [r4, r6]
  33a834:	2100      	movs	r1, #0
  33a836:	195b      	adds	r3, r3, r5
  33a838:	6858      	ldr	r0, [r3, #4]
  33a83a:	6803      	ldr	r3, [r0, #0]
  33a83c:	6c9b      	ldr	r3, [r3, #72]
  33a83e:	4798      	blx	r3
  33a840:	59a3      	ldr	r3, [r4, r6]
  33a842:	195b      	adds	r3, r3, r5
  33a844:	6858      	ldr	r0, [r3, #4]
  33a846:	f0ae fe55 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  33a84a:	6803      	ldr	r3, [r0, #0]
  33a84c:	6898      	ldr	r0, [r3, #8]
  33a84e:	6803      	ldr	r3, [r0, #0]
  33a850:	6c5b      	ldr	r3, [r3, #68]
  33a852:	4798      	blx	r3
  33a854:	2800      	cmp	r0, #0
  33a856:	d003      	beq.n	33a860 <_ZN3Car13grabSceneNodeEiPPPv+0x128>
  33a858:	6803      	ldr	r3, [r0, #0]
  33a85a:	2100      	movs	r1, #0
  33a85c:	6c1b      	ldr	r3, [r3, #64]
  33a85e:	4798      	blx	r3
  33a860:	59a3      	ldr	r3, [r4, r6]
  33a862:	195b      	adds	r3, r3, r5
  33a864:	6818      	ldr	r0, [r3, #0]
  33a866:	6859      	ldr	r1, [r3, #4]
  33a868:	6802      	ldr	r2, [r0, #0]
  33a86a:	6dd3      	ldr	r3, [r2, #92]
  33a86c:	4798      	blx	r3
  33a86e:	59a3      	ldr	r3, [r4, r6]
  33a870:	22a4      	movs	r2, #164
  33a872:	195b      	adds	r3, r3, r5
  33a874:	685f      	ldr	r7, [r3, #4]
  33a876:	683b      	ldr	r3, [r7, #0]
  33a878:	589b      	ldr	r3, [r3, r2]
  33a87a:	4699      	mov	r9, r3
  33a87c:	23fc      	movs	r3, #252
  33a87e:	58e0      	ldr	r0, [r4, r3]
  33a880:	0840      	lsrs	r0, r0, #1
  33a882:	f743 efce 	blx	27e820 <_stack+0x1fe820>
  33a886:	2280      	movs	r2, #128
  33a888:	0612      	lsls	r2, r2, #24
  33a88a:	4643      	mov	r3, r8
  33a88c:	1880      	adds	r0, r0, r2
  33a88e:	2200      	movs	r2, #0
  33a890:	601a      	str	r2, [r3, #0]
  33a892:	605a      	str	r2, [r3, #4]
  33a894:	6098      	str	r0, [r3, #8]
  33a896:	4641      	mov	r1, r8
  33a898:	1c38      	adds	r0, r7, #0
  33a89a:	47c8      	blx	r9
  33a89c:	59a3      	ldr	r3, [r4, r6]
  33a89e:	22b8      	movs	r2, #184
  33a8a0:	2100      	movs	r1, #0
  33a8a2:	195b      	adds	r3, r3, r5
  33a8a4:	6858      	ldr	r0, [r3, #4]
  33a8a6:	6803      	ldr	r3, [r0, #0]
  33a8a8:	589b      	ldr	r3, [r3, r2]
  33a8aa:	4798      	blx	r3
  33a8ac:	59a3      	ldr	r3, [r4, r6]
  33a8ae:	9802      	ldr	r0, [sp, #8]
  33a8b0:	195b      	adds	r3, r3, r5
  33a8b2:	6859      	ldr	r1, [r3, #4]
  33a8b4:	f0ae fe74 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  33a8b8:	2301      	movs	r3, #1
  33a8ba:	2284      	movs	r2, #132
  33a8bc:	449a      	add	sl, r3
  33a8be:	58a3      	ldr	r3, [r4, r2]
  33a8c0:	3548      	adds	r5, #72
  33a8c2:	4553      	cmp	r3, sl
  33a8c4:	dca9      	bgt.n	33a81a <_ZN3Car13grabSceneNodeEiPPPv+0xe2>
  33a8c6:	1c20      	adds	r0, r4, #0
  33a8c8:	2100      	movs	r1, #0
  33a8ca:	f00d fd61 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  33a8ce:	1c20      	adds	r0, r4, #0
  33a8d0:	2101      	movs	r1, #1
  33a8d2:	f00b fdd7 	bl	346484 <_ZN7Vehicle21enableBackfaceCullingEb>
  33a8d6:	1c20      	adds	r0, r4, #0
  33a8d8:	2100      	movs	r1, #0
  33a8da:	f00b fc73 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  33a8de:	88a3      	ldrh	r3, [r4, #4]
  33a8e0:	07da      	lsls	r2, r3, #31
  33a8e2:	d502      	bpl.n	33a8ea <_ZN3Car13grabSceneNodeEiPPPv+0x1b2>
  33a8e4:	1c20      	adds	r0, r4, #0
  33a8e6:	f010 fe39 	bl	34b55c <_ZN7Vehicle10CreateBodyEv>
  33a8ea:	9803      	ldr	r0, [sp, #12]
  33a8ec:	b00d      	add	sp, #52
  33a8ee:	bc3c      	pop	{r2, r3, r4, r5}
  33a8f0:	4690      	mov	r8, r2
  33a8f2:	4699      	mov	r9, r3
  33a8f4:	46a2      	mov	sl, r4
  33a8f6:	46ab      	mov	fp, r5
  33a8f8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33a8fa:	46c0      	nop			(mov r8, r8)
  33a8fc:	0000041c 	.word	0x0000041c
