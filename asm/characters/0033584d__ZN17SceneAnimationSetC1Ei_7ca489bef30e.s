/* _ZN17SceneAnimationSetC1Ei
 * SceneAnimationSet::SceneAnimationSet(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57132
 * Address: 0x0033584d  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57132
 * Status: analysis listing
 */

0033584c <_ZN17SceneAnimationSetC1Ei>:
  33584c:	b570      	push	{r4, r5, r6, lr}
  33584e:	4c23      	ldr	r4, [pc, #140]	(3358dc <_ZN17SceneAnimationSetC1Ei+0x90>)
  335850:	4b23      	ldr	r3, [pc, #140]	(3358e0 <_ZN17SceneAnimationSetC1Ei+0x94>)
  335852:	1c0e      	adds	r6, r1, #0
  335854:	447c      	add	r4, pc
  335856:	58e3      	ldr	r3, [r4, r3]
  335858:	4922      	ldr	r1, [pc, #136]	(3358e4 <_ZN17SceneAnimationSetC1Ei+0x98>)
  33585a:	1c05      	adds	r5, r0, #0
  33585c:	3308      	adds	r3, #8
  33585e:	6003      	str	r3, [r0, #0]
  335860:	1861      	adds	r1, r4, r1
  335862:	221b      	movs	r2, #27
  335864:	2301      	movs	r3, #1
  335866:	2068      	movs	r0, #104
  335868:	f74b fe5a 	bl	281520 <_Z11CustomAllocjPKcii>
  33586c:	2301      	movs	r3, #1
  33586e:	6043      	str	r3, [r0, #4]
  335870:	4b1d      	ldr	r3, [pc, #116]	(3358e8 <_ZN17SceneAnimationSetC1Ei+0x9c>)
  335872:	2100      	movs	r1, #0
  335874:	2200      	movs	r2, #0
  335876:	58e3      	ldr	r3, [r4, r3]
  335878:	3308      	adds	r3, #8
  33587a:	6003      	str	r3, [r0, #0]
  33587c:	2300      	movs	r3, #0
  33587e:	6083      	str	r3, [r0, #8]
  335880:	60c3      	str	r3, [r0, #12]
  335882:	6103      	str	r3, [r0, #16]
  335884:	6143      	str	r3, [r0, #20]
  335886:	6183      	str	r3, [r0, #24]
  335888:	61c3      	str	r3, [r0, #28]
  33588a:	6203      	str	r3, [r0, #32]
  33588c:	6243      	str	r3, [r0, #36]
  33588e:	6283      	str	r3, [r0, #40]
  335890:	62c3      	str	r3, [r0, #44]
  335892:	6303      	str	r3, [r0, #48]
  335894:	6343      	str	r3, [r0, #52]
  335896:	6383      	str	r3, [r0, #56]
  335898:	6403      	str	r3, [r0, #64]
  33589a:	6443      	str	r3, [r0, #68]
  33589c:	6483      	str	r3, [r0, #72]
  33589e:	64c3      	str	r3, [r0, #76]
  3358a0:	6503      	str	r3, [r0, #80]
  3358a2:	6543      	str	r3, [r0, #84]
  3358a4:	6583      	str	r3, [r0, #88]
  3358a6:	65c3      	str	r3, [r0, #92]
  3358a8:	6603      	str	r3, [r0, #96]
  3358aa:	6643      	str	r3, [r0, #100]
  3358ac:	1c2b      	adds	r3, r5, #0
  3358ae:	6068      	str	r0, [r5, #4]
  3358b0:	3308      	adds	r3, #8
  3358b2:	310c      	adds	r1, #12
  3358b4:	601a      	str	r2, [r3, #0]
  3358b6:	605a      	str	r2, [r3, #4]
  3358b8:	609a      	str	r2, [r3, #8]
  3358ba:	330c      	adds	r3, #12
  3358bc:	2930      	cmp	r1, #48
  3358be:	d1f8      	bne.n	3358b2 <_ZN17SceneAnimationSetC1Ei+0x66>
  3358c0:	6868      	ldr	r0, [r5, #4]
  3358c2:	4a0a      	ldr	r2, [pc, #40]	(3358ec <_ZN17SceneAnimationSetC1Ei+0xa0>)
  3358c4:	00b6      	lsls	r6, r6, #2
  3358c6:	6803      	ldr	r3, [r0, #0]
  3358c8:	58a2      	ldr	r2, [r4, r2]
  3358ca:	6adb      	ldr	r3, [r3, #44]
  3358cc:	58b1      	ldr	r1, [r6, r2]
  3358ce:	4798      	blx	r3
  3358d0:	6868      	ldr	r0, [r5, #4]
  3358d2:	6803      	ldr	r3, [r0, #0]
  3358d4:	6b9b      	ldr	r3, [r3, #56]
  3358d6:	4798      	blx	r3
  3358d8:	1c28      	adds	r0, r5, #0
  3358da:	bd70      	pop	{r4, r5, r6, pc}
  3358dc:	0033e330 	.word	0x0033e330
  3358e0:	00001570 	.word	0x00001570
  3358e4:	fff4dd58 	.word	0xfff4dd58
  3358e8:	00002c14 	.word	0x00002c14
  3358ec:	00002678 	.word	0x00002678
