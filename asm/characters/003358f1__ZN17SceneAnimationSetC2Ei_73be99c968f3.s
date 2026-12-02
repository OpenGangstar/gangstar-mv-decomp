/* _ZN17SceneAnimationSetC2Ei
 * SceneAnimationSet::SceneAnimationSet(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59039
 * Address: 0x003358f1  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59039
 * Status: analysis listing
 */

003358f0 <_ZN17SceneAnimationSetC2Ei>:
  3358f0:	b570      	push	{r4, r5, r6, lr}
  3358f2:	4c23      	ldr	r4, [pc, #140]	(335980 <_ZN17SceneAnimationSetC2Ei+0x90>)
  3358f4:	4b23      	ldr	r3, [pc, #140]	(335984 <_ZN17SceneAnimationSetC2Ei+0x94>)
  3358f6:	1c0e      	adds	r6, r1, #0
  3358f8:	447c      	add	r4, pc
  3358fa:	58e3      	ldr	r3, [r4, r3]
  3358fc:	4922      	ldr	r1, [pc, #136]	(335988 <_ZN17SceneAnimationSetC2Ei+0x98>)
  3358fe:	1c05      	adds	r5, r0, #0
  335900:	3308      	adds	r3, #8
  335902:	6003      	str	r3, [r0, #0]
  335904:	1861      	adds	r1, r4, r1
  335906:	221b      	movs	r2, #27
  335908:	2301      	movs	r3, #1
  33590a:	2068      	movs	r0, #104
  33590c:	f74b fe08 	bl	281520 <_Z11CustomAllocjPKcii>
  335910:	2301      	movs	r3, #1
  335912:	6043      	str	r3, [r0, #4]
  335914:	4b1d      	ldr	r3, [pc, #116]	(33598c <_ZN17SceneAnimationSetC2Ei+0x9c>)
  335916:	2100      	movs	r1, #0
  335918:	2200      	movs	r2, #0
  33591a:	58e3      	ldr	r3, [r4, r3]
  33591c:	3308      	adds	r3, #8
  33591e:	6003      	str	r3, [r0, #0]
  335920:	2300      	movs	r3, #0
  335922:	6083      	str	r3, [r0, #8]
  335924:	60c3      	str	r3, [r0, #12]
  335926:	6103      	str	r3, [r0, #16]
  335928:	6143      	str	r3, [r0, #20]
  33592a:	6183      	str	r3, [r0, #24]
  33592c:	61c3      	str	r3, [r0, #28]
  33592e:	6203      	str	r3, [r0, #32]
  335930:	6243      	str	r3, [r0, #36]
  335932:	6283      	str	r3, [r0, #40]
  335934:	62c3      	str	r3, [r0, #44]
  335936:	6303      	str	r3, [r0, #48]
  335938:	6343      	str	r3, [r0, #52]
  33593a:	6383      	str	r3, [r0, #56]
  33593c:	6403      	str	r3, [r0, #64]
  33593e:	6443      	str	r3, [r0, #68]
  335940:	6483      	str	r3, [r0, #72]
  335942:	64c3      	str	r3, [r0, #76]
  335944:	6503      	str	r3, [r0, #80]
  335946:	6543      	str	r3, [r0, #84]
  335948:	6583      	str	r3, [r0, #88]
  33594a:	65c3      	str	r3, [r0, #92]
  33594c:	6603      	str	r3, [r0, #96]
  33594e:	6643      	str	r3, [r0, #100]
  335950:	1c2b      	adds	r3, r5, #0
  335952:	6068      	str	r0, [r5, #4]
  335954:	3308      	adds	r3, #8
  335956:	310c      	adds	r1, #12
  335958:	601a      	str	r2, [r3, #0]
  33595a:	605a      	str	r2, [r3, #4]
  33595c:	609a      	str	r2, [r3, #8]
  33595e:	330c      	adds	r3, #12
  335960:	2930      	cmp	r1, #48
  335962:	d1f8      	bne.n	335956 <_ZN17SceneAnimationSetC2Ei+0x66>
  335964:	6868      	ldr	r0, [r5, #4]
  335966:	4a0a      	ldr	r2, [pc, #40]	(335990 <_ZN17SceneAnimationSetC2Ei+0xa0>)
  335968:	00b6      	lsls	r6, r6, #2
  33596a:	6803      	ldr	r3, [r0, #0]
  33596c:	58a2      	ldr	r2, [r4, r2]
  33596e:	6adb      	ldr	r3, [r3, #44]
  335970:	58b1      	ldr	r1, [r6, r2]
  335972:	4798      	blx	r3
  335974:	6868      	ldr	r0, [r5, #4]
  335976:	6803      	ldr	r3, [r0, #0]
  335978:	6b9b      	ldr	r3, [r3, #56]
  33597a:	4798      	blx	r3
  33597c:	1c28      	adds	r0, r5, #0
  33597e:	bd70      	pop	{r4, r5, r6, pc}
  335980:	0033e28c 	.word	0x0033e28c
  335984:	00001570 	.word	0x00001570
  335988:	fff4dd58 	.word	0xfff4dd58
  33598c:	00002c14 	.word	0x00002c14
  335990:	00002678 	.word	0x00002678
