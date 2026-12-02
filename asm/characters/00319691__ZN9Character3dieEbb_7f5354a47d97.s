/* _ZN9Character3dieEbb
 * Character::die(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53715
 * Address: 0x00319691  Size: 0x280
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53715
 * Status: analysis listing
 */

00319690 <_ZN9Character3dieEbb>:
  319690:	b5f0      	push	{r4, r5, r6, r7, lr}
  319692:	6802      	ldr	r2, [r0, #0]
  319694:	238e      	movs	r3, #142
  319696:	005b      	lsls	r3, r3, #1
  319698:	58d3      	ldr	r3, [r2, r3]
  31969a:	b089      	sub	sp, #36
  31969c:	1c04      	adds	r4, r0, #0
  31969e:	1c0f      	adds	r7, r1, #0
  3196a0:	4798      	blx	r3
  3196a2:	4b91      	ldr	r3, [pc, #580]	(3198e8 <_ZN9Character3dieEbb+0x258>)
  3196a4:	2200      	movs	r2, #0
  3196a6:	4d91      	ldr	r5, [pc, #580]	(3198ec <_ZN9Character3dieEbb+0x25c>)
  3196a8:	54e2      	strb	r2, [r4, r3]
  3196aa:	3330      	adds	r3, #48
  3196ac:	33ff      	adds	r3, #255
  3196ae:	58e3      	ldr	r3, [r4, r3]
  3196b0:	447d      	add	r5, pc
  3196b2:	2b00      	cmp	r3, #0
  3196b4:	d100      	bne.n	3196b8 <_ZN9Character3dieEbb+0x28>
  3196b6:	e0e2      	b.n	31987e <_ZN9Character3dieEbb+0x1ee>
  3196b8:	2f00      	cmp	r7, #0
  3196ba:	d000      	beq.n	3196be <_ZN9Character3dieEbb+0x2e>
  3196bc:	e076      	b.n	3197ac <_ZN9Character3dieEbb+0x11c>
  3196be:	2106      	movs	r1, #6
  3196c0:	6822      	ldr	r2, [r4, #0]
  3196c2:	9100      	str	r1, [sp, #0]
  3196c4:	217d      	movs	r1, #125
  3196c6:	9101      	str	r1, [sp, #4]
  3196c8:	23c4      	movs	r3, #196
  3196ca:	2100      	movs	r1, #0
  3196cc:	9102      	str	r1, [sp, #8]
  3196ce:	005b      	lsls	r3, r3, #1
  3196d0:	58d6      	ldr	r6, [r2, r3]
  3196d2:	22fe      	movs	r2, #254
  3196d4:	2148      	movs	r1, #72
  3196d6:	0592      	lsls	r2, r2, #22
  3196d8:	2300      	movs	r3, #0
  3196da:	1c20      	adds	r0, r4, #0
  3196dc:	47b0      	blx	r6
  3196de:	4a84      	ldr	r2, [pc, #528]	(3198f0 <_ZN9Character3dieEbb+0x260>)
  3196e0:	2380      	movs	r3, #128
  3196e2:	01db      	lsls	r3, r3, #7
  3196e4:	58a1      	ldr	r1, [r4, r2]
  3196e6:	430b      	orrs	r3, r1
  3196e8:	50a3      	str	r3, [r4, r2]
  3196ea:	1c20      	adds	r0, r4, #0
  3196ec:	f775 f830 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3196f0:	2800      	cmp	r0, #0
  3196f2:	d149      	bne.n	319788 <_ZN9Character3dieEbb+0xf8>
  3196f4:	4e7f      	ldr	r6, [pc, #508]	(3198f4 <_ZN9Character3dieEbb+0x264>)
  3196f6:	59a3      	ldr	r3, [r4, r6]
  3196f8:	2b04      	cmp	r3, #4
  3196fa:	d100      	bne.n	3196fe <_ZN9Character3dieEbb+0x6e>
  3196fc:	e0ec      	b.n	3198d8 <_ZN9Character3dieEbb+0x248>
  3196fe:	2b05      	cmp	r3, #5
  319700:	d005      	beq.n	31970e <_ZN9Character3dieEbb+0x7e>
  319702:	6822      	ldr	r2, [r4, #0]
  319704:	23cc      	movs	r3, #204
  319706:	1c20      	adds	r0, r4, #0
  319708:	58d3      	ldr	r3, [r2, r3]
  31970a:	210e      	movs	r1, #14
  31970c:	4798      	blx	r3
  31970e:	1c20      	adds	r0, r4, #0
  319710:	f7f7 fa3c 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  319714:	23bc      	movs	r3, #188
  319716:	009b      	lsls	r3, r3, #2
  319718:	ae05      	add	r6, sp, #20
  31971a:	58e1      	ldr	r1, [r4, r3]
  31971c:	1c30      	adds	r0, r6, #0
  31971e:	f0cf ff3f 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  319722:	1c20      	adds	r0, r4, #0
  319724:	1c31      	adds	r1, r6, #0
  319726:	1c3a      	adds	r2, r7, #0
  319728:	f7f6 fb68 	bl	30fdfc <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb>
  31972c:	1c20      	adds	r0, r4, #0
  31972e:	f7f2 fe9f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  319732:	2800      	cmp	r0, #0
  319734:	d000      	beq.n	319738 <_ZN9Character3dieEbb+0xa8>
  319736:	e0a7      	b.n	319888 <_ZN9Character3dieEbb+0x1f8>
  319738:	1c20      	adds	r0, r4, #0
  31973a:	f788 fab1 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  31973e:	2804      	cmp	r0, #4
  319740:	d00b      	beq.n	31975a <_ZN9Character3dieEbb+0xca>
  319742:	4b6d      	ldr	r3, [pc, #436]	(3198f8 <_ZN9Character3dieEbb+0x268>)
  319744:	5ce3      	ldrb	r3, [r4, r3]
  319746:	2b00      	cmp	r3, #0
  319748:	d000      	beq.n	31974c <_ZN9Character3dieEbb+0xbc>
  31974a:	e0ba      	b.n	3198c2 <_ZN9Character3dieEbb+0x232>
  31974c:	4b6b      	ldr	r3, [pc, #428]	(3198fc <_ZN9Character3dieEbb+0x26c>)
  31974e:	58eb      	ldr	r3, [r5, r3]
  319750:	681d      	ldr	r5, [r3, #0]
  319752:	1c28      	adds	r0, r5, #0
  319754:	1c21      	adds	r1, r4, #0
  319756:	f7b3 ff5b 	bl	2cd610 <_ZN18AchievementManager11recordDeathER9Character>
  31975a:	23ab      	movs	r3, #171
  31975c:	00db      	lsls	r3, r3, #3
  31975e:	58e0      	ldr	r0, [r4, r3]
  319760:	2800      	cmp	r0, #0
  319762:	d005      	beq.n	319770 <_ZN9Character3dieEbb+0xe0>
  319764:	23a0      	movs	r3, #160
  319766:	009b      	lsls	r3, r3, #2
  319768:	58c3      	ldr	r3, [r0, r3]
  31976a:	429c      	cmp	r4, r3
  31976c:	d100      	bne.n	319770 <_ZN9Character3dieEbb+0xe0>
  31976e:	e0af      	b.n	3198d0 <_ZN9Character3dieEbb+0x240>
  319770:	4a63      	ldr	r2, [pc, #396]	(319900 <_ZN9Character3dieEbb+0x270>)
  319772:	2300      	movs	r3, #0
  319774:	2101      	movs	r1, #1
  319776:	54a3      	strb	r3, [r4, r2]
  319778:	4a62      	ldr	r2, [pc, #392]	(319904 <_ZN9Character3dieEbb+0x274>)
  31977a:	b009      	add	sp, #36
  31977c:	54a3      	strb	r3, [r4, r2]
  31977e:	4b5c      	ldr	r3, [pc, #368]	(3198f0 <_ZN9Character3dieEbb+0x260>)
  319780:	58e2      	ldr	r2, [r4, r3]
  319782:	438a      	bics	r2, r1
  319784:	50e2      	str	r2, [r4, r3]
  319786:	bdf0      	pop	{r4, r5, r6, r7, pc}
  319788:	6822      	ldr	r2, [r4, #0]
  31978a:	2386      	movs	r3, #134
  31978c:	005b      	lsls	r3, r3, #1
  31978e:	58d3      	ldr	r3, [r2, r3]
  319790:	1c20      	adds	r0, r4, #0
  319792:	4798      	blx	r3
  319794:	2392      	movs	r3, #146
  319796:	005b      	lsls	r3, r3, #1
  319798:	5cc3      	ldrb	r3, [r0, r3]
  31979a:	2b00      	cmp	r3, #0
  31979c:	d0aa      	beq.n	3196f4 <_ZN9Character3dieEbb+0x64>
  31979e:	6822      	ldr	r2, [r4, #0]
  3197a0:	23cc      	movs	r3, #204
  3197a2:	1c20      	adds	r0, r4, #0
  3197a4:	58d3      	ldr	r3, [r2, r3]
  3197a6:	211d      	movs	r1, #29
  3197a8:	4798      	blx	r3
  3197aa:	e7b0      	b.n	31970e <_ZN9Character3dieEbb+0x7e>
  3197ac:	1c26      	adds	r6, r4, #0
  3197ae:	362c      	adds	r6, #44
  3197b0:	1c30      	adds	r0, r6, #0
  3197b2:	214a      	movs	r1, #74
  3197b4:	f01b ff30 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3197b8:	2800      	cmp	r0, #0
  3197ba:	d000      	beq.n	3197be <_ZN9Character3dieEbb+0x12e>
  3197bc:	e77f      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  3197be:	1c30      	adds	r0, r6, #0
  3197c0:	2149      	movs	r1, #73
  3197c2:	f01b ff29 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3197c6:	2800      	cmp	r0, #0
  3197c8:	d000      	beq.n	3197cc <_ZN9Character3dieEbb+0x13c>
  3197ca:	e778      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  3197cc:	1c30      	adds	r0, r6, #0
  3197ce:	2148      	movs	r1, #72
  3197d0:	f01b ff22 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3197d4:	2800      	cmp	r0, #0
  3197d6:	d000      	beq.n	3197da <_ZN9Character3dieEbb+0x14a>
  3197d8:	e771      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  3197da:	1c30      	adds	r0, r6, #0
  3197dc:	211a      	movs	r1, #26
  3197de:	f01b ff1b 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3197e2:	2800      	cmp	r0, #0
  3197e4:	d000      	beq.n	3197e8 <_ZN9Character3dieEbb+0x158>
  3197e6:	e76a      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  3197e8:	1c30      	adds	r0, r6, #0
  3197ea:	211b      	movs	r1, #27
  3197ec:	f01b ff14 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3197f0:	2800      	cmp	r0, #0
  3197f2:	d000      	beq.n	3197f6 <_ZN9Character3dieEbb+0x166>
  3197f4:	e763      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  3197f6:	1c30      	adds	r0, r6, #0
  3197f8:	211c      	movs	r1, #28
  3197fa:	f01b ff0d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3197fe:	2800      	cmp	r0, #0
  319800:	d000      	beq.n	319804 <_ZN9Character3dieEbb+0x174>
  319802:	e75c      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  319804:	1c30      	adds	r0, r6, #0
  319806:	211d      	movs	r1, #29
  319808:	f01b ff06 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31980c:	2800      	cmp	r0, #0
  31980e:	d000      	beq.n	319812 <_ZN9Character3dieEbb+0x182>
  319810:	e755      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  319812:	1c30      	adds	r0, r6, #0
  319814:	211e      	movs	r1, #30
  319816:	f01b feff 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31981a:	2800      	cmp	r0, #0
  31981c:	d000      	beq.n	319820 <_ZN9Character3dieEbb+0x190>
  31981e:	e74e      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  319820:	1c30      	adds	r0, r6, #0
  319822:	215e      	movs	r1, #94
  319824:	f01b fef8 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  319828:	2800      	cmp	r0, #0
  31982a:	d000      	beq.n	31982e <_ZN9Character3dieEbb+0x19e>
  31982c:	e747      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  31982e:	1c20      	adds	r0, r4, #0
  319830:	f774 ff8e 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319834:	2800      	cmp	r0, #0
  319836:	d000      	beq.n	31983a <_ZN9Character3dieEbb+0x1aa>
  319838:	e741      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  31983a:	6922      	ldr	r2, [r4, #16]
  31983c:	238e      	movs	r3, #142
  31983e:	005b      	lsls	r3, r3, #1
  319840:	58d3      	ldr	r3, [r2, r3]
  319842:	07da      	lsls	r2, r3, #31
  319844:	d400      	bmi.n	319848 <_ZN9Character3dieEbb+0x1b8>
  319846:	e73a      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  319848:	4b2f      	ldr	r3, [pc, #188]	(319908 <_ZN9Character3dieEbb+0x278>)
  31984a:	58e2      	ldr	r2, [r4, r3]
  31984c:	2a00      	cmp	r2, #0
  31984e:	d000      	beq.n	319852 <_ZN9Character3dieEbb+0x1c2>
  319850:	e735      	b.n	3196be <_ZN9Character3dieEbb+0x2e>
  319852:	6821      	ldr	r1, [r4, #0]
  319854:	2006      	movs	r0, #6
  319856:	9000      	str	r0, [sp, #0]
  319858:	23c4      	movs	r3, #196
  31985a:	207d      	movs	r0, #125
  31985c:	9001      	str	r0, [sp, #4]
  31985e:	9202      	str	r2, [sp, #8]
  319860:	005b      	lsls	r3, r3, #1
  319862:	22fe      	movs	r2, #254
  319864:	58ce      	ldr	r6, [r1, r3]
  319866:	0592      	lsls	r2, r2, #22
  319868:	2159      	movs	r1, #89
  31986a:	2300      	movs	r3, #0
  31986c:	1c20      	adds	r0, r4, #0
  31986e:	47b0      	blx	r6
  319870:	4a1f      	ldr	r2, [pc, #124]	(3198f0 <_ZN9Character3dieEbb+0x260>)
  319872:	2380      	movs	r3, #128
  319874:	019b      	lsls	r3, r3, #6
  319876:	58a1      	ldr	r1, [r4, r2]
  319878:	430b      	orrs	r3, r1
  31987a:	50a3      	str	r3, [r4, r2]
  31987c:	e735      	b.n	3196ea <_ZN9Character3dieEbb+0x5a>
  31987e:	1c20      	adds	r0, r4, #0
  319880:	2100      	movs	r1, #0
  319882:	f7f3 f849 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  319886:	e717      	b.n	3196b8 <_ZN9Character3dieEbb+0x28>
  319888:	4b20      	ldr	r3, [pc, #128]	(31990c <_ZN9Character3dieEbb+0x27c>)
  31988a:	58ee      	ldr	r6, [r5, r3]
  31988c:	6830      	ldr	r0, [r6, #0]
  31988e:	6803      	ldr	r3, [r0, #0]
  319890:	6c9b      	ldr	r3, [r3, #72]
  319892:	4798      	blx	r3
  319894:	2800      	cmp	r0, #0
  319896:	d010      	beq.n	3198ba <_ZN9Character3dieEbb+0x22a>
  319898:	6830      	ldr	r0, [r6, #0]
  31989a:	278c      	movs	r7, #140
  31989c:	6803      	ldr	r3, [r0, #0]
  31989e:	6c9b      	ldr	r3, [r3, #72]
  3198a0:	4798      	blx	r3
  3198a2:	59c3      	ldr	r3, [r0, r7]
  3198a4:	2b00      	cmp	r3, #0
  3198a6:	d008      	beq.n	3198ba <_ZN9Character3dieEbb+0x22a>
  3198a8:	6830      	ldr	r0, [r6, #0]
  3198aa:	6803      	ldr	r3, [r0, #0]
  3198ac:	6c9b      	ldr	r3, [r3, #72]
  3198ae:	4798      	blx	r3
  3198b0:	59c0      	ldr	r0, [r0, r7]
  3198b2:	2100      	movs	r1, #0
  3198b4:	6803      	ldr	r3, [r0, #0]
  3198b6:	6c9b      	ldr	r3, [r3, #72]
  3198b8:	4798      	blx	r3
  3198ba:	1c20      	adds	r0, r4, #0
  3198bc:	f7f2 ffe0 	bl	30c880 <_ZN9Character17removeBloodPuddleEv>
  3198c0:	e73a      	b.n	319738 <_ZN9Character3dieEbb+0xa8>
  3198c2:	4b0e      	ldr	r3, [pc, #56]	(3198fc <_ZN9Character3dieEbb+0x26c>)
  3198c4:	58eb      	ldr	r3, [r5, r3]
  3198c6:	681d      	ldr	r5, [r3, #0]
  3198c8:	1c28      	adds	r0, r5, #0
  3198ca:	f7b3 fe9b 	bl	2cd604 <_ZN18AchievementManager21recordNumPplBurntStatEv>
  3198ce:	e740      	b.n	319752 <_ZN9Character3dieEbb+0xc2>
  3198d0:	2100      	movs	r1, #0
  3198d2:	f02c fee1 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  3198d6:	e74b      	b.n	319770 <_ZN9Character3dieEbb+0xe0>
  3198d8:	6822      	ldr	r2, [r4, #0]
  3198da:	23cc      	movs	r3, #204
  3198dc:	1c20      	adds	r0, r4, #0
  3198de:	58d3      	ldr	r3, [r2, r3]
  3198e0:	2118      	movs	r1, #24
  3198e2:	4798      	blx	r3
  3198e4:	59a3      	ldr	r3, [r4, r6]
  3198e6:	e70a      	b.n	3196fe <_ZN9Character3dieEbb+0x6e>
  3198e8:	0000047d 	.word	0x0000047d
  3198ec:	0035a4d4 	.word	0x0035a4d4
  3198f0:	00000584 	.word	0x00000584
  3198f4:	0000048c 	.word	0x0000048c
  3198f8:	000006e5 	.word	0x000006e5
  3198fc:	00000950 	.word	0x00000950
  319900:	00000451 	.word	0x00000451
  319904:	00000665 	.word	0x00000665
  319908:	000005ac 	.word	0x000005ac
  31990c:	00002844 	.word	0x00002844
