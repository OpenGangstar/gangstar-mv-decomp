/* _ZN4Boat13grabSceneNodeEiPPPv
 * Boat::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66055
 * Address: 0x003367b9  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66055
 * Status: analysis listing
 */

003367b8 <_ZN4Boat13grabSceneNodeEiPPPv>:
  3367b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3367ba:	4657      	mov	r7, sl
  3367bc:	4646      	mov	r6, r8
  3367be:	b4c0      	push	{r6, r7}
  3367c0:	4d6c      	ldr	r5, [pc, #432]	(336974 <_ZN4Boat13grabSceneNodeEiPPPv+0x1bc>)
  3367c2:	b085      	sub	sp, #20
  3367c4:	1c04      	adds	r4, r0, #0
  3367c6:	447d      	add	r5, pc
  3367c8:	2900      	cmp	r1, #0
  3367ca:	d100      	bne.n	3367ce <_ZN4Boat13grabSceneNodeEiPPPv+0x16>
  3367cc:	211a      	movs	r1, #26
  3367ce:	aa03      	add	r2, sp, #12
  3367d0:	1c20      	adds	r0, r4, #0
  3367d2:	f015 fa6b 	bl	34bcac <_ZN7Vehicle13grabSceneNodeEiPPPv>
  3367d6:	9903      	ldr	r1, [sp, #12]
  3367d8:	2388      	movs	r3, #136
  3367da:	58e2      	ldr	r2, [r4, r3]
  3367dc:	6c49      	ldr	r1, [r1, #68]
  3367de:	4e66      	ldr	r6, [pc, #408]	(336978 <_ZN4Boat13grabSceneNodeEiPPPv+0x1c0>)
  3367e0:	4680      	mov	r8, r0
  3367e2:	6011      	str	r1, [r2, #0]
  3367e4:	58e2      	ldr	r2, [r4, r3]
  3367e6:	9b03      	ldr	r3, [sp, #12]
  3367e8:	6c99      	ldr	r1, [r3, #72]
  3367ea:	2390      	movs	r3, #144
  3367ec:	50d1      	str	r1, [r2, r3]
  3367ee:	9b03      	ldr	r3, [sp, #12]
  3367f0:	6cda      	ldr	r2, [r3, #76]
  3367f2:	51a2      	str	r2, [r4, r6]
  3367f4:	6d59      	ldr	r1, [r3, #84]
  3367f6:	4a61      	ldr	r2, [pc, #388]	(33697c <_ZN4Boat13grabSceneNodeEiPPPv+0x1c4>)
  3367f8:	50a1      	str	r1, [r4, r2]
  3367fa:	6d99      	ldr	r1, [r3, #88]
  3367fc:	2285      	movs	r2, #133
  3367fe:	00d2      	lsls	r2, r2, #3
  336800:	50a1      	str	r1, [r4, r2]
  336802:	6dda      	ldr	r2, [r3, #92]
  336804:	4b5e      	ldr	r3, [pc, #376]	(336980 <_ZN4Boat13grabSceneNodeEiPPPv+0x1c8>)
  336806:	50e2      	str	r2, [r4, r3]
  336808:	f77d f88e 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33680c:	1c07      	adds	r7, r0, #0
  33680e:	1c20      	adds	r0, r4, #0
  336810:	f767 feb6 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  336814:	2800      	cmp	r0, #0
  336816:	d000      	beq.n	33681a <_ZN4Boat13grabSceneNodeEiPPPv+0x62>
  336818:	e087      	b.n	33692a <_ZN4Boat13grabSceneNodeEiPPPv+0x172>
  33681a:	2385      	movs	r3, #133
  33681c:	00db      	lsls	r3, r3, #3
  33681e:	58e3      	ldr	r3, [r4, r3]
  336820:	2b00      	cmp	r3, #0
  336822:	d100      	bne.n	336826 <_ZN4Boat13grabSceneNodeEiPPPv+0x6e>
  336824:	e09f      	b.n	336966 <_ZN4Boat13grabSceneNodeEiPPPv+0x1ae>
  336826:	9b03      	ldr	r3, [sp, #12]
  336828:	6e19      	ldr	r1, [r3, #96]
  33682a:	2387      	movs	r3, #135
  33682c:	00db      	lsls	r3, r3, #3
  33682e:	50e1      	str	r1, [r4, r3]
  336830:	2385      	movs	r3, #133
  336832:	00db      	lsls	r3, r3, #3
  336834:	58e3      	ldr	r3, [r4, r3]
  336836:	2b00      	cmp	r3, #0
  336838:	d023      	beq.n	336882 <_ZN4Boat13grabSceneNodeEiPPPv+0xca>
  33683a:	2300      	movs	r3, #0
  33683c:	2200      	movs	r2, #0
  33683e:	1c38      	adds	r0, r7, #0
  336840:	9300      	str	r3, [sp, #0]
  336842:	f77d fb8d 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  336846:	2686      	movs	r6, #134
  336848:	00f6      	lsls	r6, r6, #3
  33684a:	51a0      	str	r0, [r4, r6]
  33684c:	6803      	ldr	r3, [r0, #0]
  33684e:	2100      	movs	r1, #0
  336850:	6c9b      	ldr	r3, [r3, #72]
  336852:	4798      	blx	r3
  336854:	59a0      	ldr	r0, [r4, r6]
  336856:	f0b2 fe4d 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  33685a:	6803      	ldr	r3, [r0, #0]
  33685c:	6898      	ldr	r0, [r3, #8]
  33685e:	6803      	ldr	r3, [r0, #0]
  336860:	6c5b      	ldr	r3, [r3, #68]
  336862:	4798      	blx	r3
  336864:	2800      	cmp	r0, #0
  336866:	d003      	beq.n	336870 <_ZN4Boat13grabSceneNodeEiPPPv+0xb8>
  336868:	6803      	ldr	r3, [r0, #0]
  33686a:	2100      	movs	r1, #0
  33686c:	6c9b      	ldr	r3, [r3, #72]
  33686e:	4798      	blx	r3
  336870:	2385      	movs	r3, #133
  336872:	00db      	lsls	r3, r3, #3
  336874:	58e0      	ldr	r0, [r4, r3]
  336876:	2386      	movs	r3, #134
  336878:	00db      	lsls	r3, r3, #3
  33687a:	6802      	ldr	r2, [r0, #0]
  33687c:	58e1      	ldr	r1, [r4, r3]
  33687e:	6dd3      	ldr	r3, [r2, #92]
  336880:	4798      	blx	r3
  336882:	4b3f      	ldr	r3, [pc, #252]	(336980 <_ZN4Boat13grabSceneNodeEiPPPv+0x1c8>)
  336884:	58e3      	ldr	r3, [r4, r3]
  336886:	2b00      	cmp	r3, #0
  336888:	d023      	beq.n	3368d2 <_ZN4Boat13grabSceneNodeEiPPPv+0x11a>
  33688a:	2387      	movs	r3, #135
  33688c:	00db      	lsls	r3, r3, #3
  33688e:	58e1      	ldr	r1, [r4, r3]
  336890:	2200      	movs	r2, #0
  336892:	2300      	movs	r3, #0
  336894:	1c38      	adds	r0, r7, #0
  336896:	9300      	str	r3, [sp, #0]
  336898:	f77d fb62 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  33689c:	4e39      	ldr	r6, [pc, #228]	(336984 <_ZN4Boat13grabSceneNodeEiPPPv+0x1cc>)
  33689e:	2100      	movs	r1, #0
  3368a0:	51a0      	str	r0, [r4, r6]
  3368a2:	6803      	ldr	r3, [r0, #0]
  3368a4:	6c9b      	ldr	r3, [r3, #72]
  3368a6:	4798      	blx	r3
  3368a8:	59a0      	ldr	r0, [r4, r6]
  3368aa:	f0b2 fe23 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3368ae:	6803      	ldr	r3, [r0, #0]
  3368b0:	6898      	ldr	r0, [r3, #8]
  3368b2:	6803      	ldr	r3, [r0, #0]
  3368b4:	6c5b      	ldr	r3, [r3, #68]
  3368b6:	4798      	blx	r3
  3368b8:	2800      	cmp	r0, #0
  3368ba:	d003      	beq.n	3368c4 <_ZN4Boat13grabSceneNodeEiPPPv+0x10c>
  3368bc:	6803      	ldr	r3, [r0, #0]
  3368be:	2100      	movs	r1, #0
  3368c0:	6c9b      	ldr	r3, [r3, #72]
  3368c2:	4798      	blx	r3
  3368c4:	4b2e      	ldr	r3, [pc, #184]	(336980 <_ZN4Boat13grabSceneNodeEiPPPv+0x1c8>)
  3368c6:	4a2f      	ldr	r2, [pc, #188]	(336984 <_ZN4Boat13grabSceneNodeEiPPPv+0x1cc>)
  3368c8:	58e0      	ldr	r0, [r4, r3]
  3368ca:	58a1      	ldr	r1, [r4, r2]
  3368cc:	6803      	ldr	r3, [r0, #0]
  3368ce:	6ddb      	ldr	r3, [r3, #92]
  3368d0:	4798      	blx	r3
  3368d2:	9b03      	ldr	r3, [sp, #12]
  3368d4:	482c      	ldr	r0, [pc, #176]	(336988 <_ZN4Boat13grabSceneNodeEiPPPv+0x1d0>)
  3368d6:	2684      	movs	r6, #132
  3368d8:	6d1b      	ldr	r3, [r3, #80]
  3368da:	00f6      	lsls	r6, r6, #3
  3368dc:	1828      	adds	r0, r5, r0
  3368de:	51a3      	str	r3, [r4, r6]
  3368e0:	2116      	movs	r1, #22
  3368e2:	f760 ff03 	bl	2976ec <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>
  3368e6:	2100      	movs	r1, #0
  3368e8:	1c02      	adds	r2, r0, #0
  3368ea:	59a0      	ldr	r0, [r4, r6]
  3368ec:	f75a f8ba 	bl	290a64 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>
  3368f0:	59a0      	ldr	r0, [r4, r6]
  3368f2:	25d4      	movs	r5, #212
  3368f4:	2191      	movs	r1, #145
  3368f6:	6803      	ldr	r3, [r0, #0]
  3368f8:	595b      	ldr	r3, [r3, r5]
  3368fa:	4798      	blx	r3
  3368fc:	239e      	movs	r3, #158
  3368fe:	009b      	lsls	r3, r3, #2
  336900:	58e0      	ldr	r0, [r4, r3]
  336902:	21c8      	movs	r1, #200
  336904:	6803      	ldr	r3, [r0, #0]
  336906:	595b      	ldr	r3, [r3, r5]
  336908:	4798      	blx	r3
  33690a:	1c20      	adds	r0, r4, #0
  33690c:	2101      	movs	r1, #1
  33690e:	f00f fdb9 	bl	346484 <_ZN7Vehicle21enableBackfaceCullingEb>
  336912:	88a3      	ldrh	r3, [r4, #4]
  336914:	07da      	lsls	r2, r3, #31
  336916:	d502      	bpl.n	33691e <_ZN4Boat13grabSceneNodeEiPPPv+0x166>
  336918:	1c20      	adds	r0, r4, #0
  33691a:	f014 fe1f 	bl	34b55c <_ZN7Vehicle10CreateBodyEv>
  33691e:	b005      	add	sp, #20
  336920:	4640      	mov	r0, r8
  336922:	bc0c      	pop	{r2, r3}
  336924:	4690      	mov	r8, r2
  336926:	469a      	mov	sl, r3
  336928:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33692a:	9b03      	ldr	r3, [sp, #12]
  33692c:	2200      	movs	r2, #0
  33692e:	1c38      	adds	r0, r7, #0
  336930:	6e59      	ldr	r1, [r3, #100]
  336932:	4b16      	ldr	r3, [pc, #88]	(33698c <_ZN4Boat13grabSceneNodeEiPPPv+0x1d4>)
  336934:	50e1      	str	r1, [r4, r3]
  336936:	2300      	movs	r3, #0
  336938:	9300      	str	r3, [sp, #0]
  33693a:	f77d fb11 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  33693e:	229f      	movs	r2, #159
  336940:	0093      	lsls	r3, r2, #2
  336942:	50e0      	str	r0, [r4, r3]
  336944:	469a      	mov	sl, r3
  336946:	6803      	ldr	r3, [r0, #0]
  336948:	2100      	movs	r1, #0
  33694a:	6c9b      	ldr	r3, [r3, #72]
  33694c:	4798      	blx	r3
  33694e:	59a0      	ldr	r0, [r4, r6]
  336950:	4652      	mov	r2, sl
  336952:	58a1      	ldr	r1, [r4, r2]
  336954:	6803      	ldr	r3, [r0, #0]
  336956:	6ddb      	ldr	r3, [r3, #92]
  336958:	4798      	blx	r3
  33695a:	2385      	movs	r3, #133
  33695c:	00db      	lsls	r3, r3, #3
  33695e:	58e3      	ldr	r3, [r4, r3]
  336960:	2b00      	cmp	r3, #0
  336962:	d000      	beq.n	336966 <_ZN4Boat13grabSceneNodeEiPPPv+0x1ae>
  336964:	e75f      	b.n	336826 <_ZN4Boat13grabSceneNodeEiPPPv+0x6e>
  336966:	4b06      	ldr	r3, [pc, #24]	(336980 <_ZN4Boat13grabSceneNodeEiPPPv+0x1c8>)
  336968:	58e3      	ldr	r3, [r4, r3]
  33696a:	2b00      	cmp	r3, #0
  33696c:	d000      	beq.n	336970 <_ZN4Boat13grabSceneNodeEiPPPv+0x1b8>
  33696e:	e75a      	b.n	336826 <_ZN4Boat13grabSceneNodeEiPPPv+0x6e>
  336970:	e7af      	b.n	3368d2 <_ZN4Boat13grabSceneNodeEiPPPv+0x11a>
  336972:	46c0      	nop			(mov r8, r8)
  336974:	0033d3be 	.word	0x0033d3be
  336978:	0000041c 	.word	0x0000041c
  33697c:	00000424 	.word	0x00000424
  336980:	0000042c 	.word	0x0000042c
  336984:	00000434 	.word	0x00000434
  336988:	fff4e058 	.word	0xfff4e058
  33698c:	00000454 	.word	0x00000454
