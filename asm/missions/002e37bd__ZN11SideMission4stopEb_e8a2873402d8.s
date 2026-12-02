/* _ZN11SideMission4stopEb
 * SideMission::stop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60476
 * Address: 0x002e37bd  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60476
 * Status: analysis listing
 */

002e37bc <_ZN11SideMission4stopEb>:
  2e37bc:	b570      	push	{r4, r5, r6, lr}
  2e37be:	4d46      	ldr	r5, [pc, #280]	(2e38d8 <_ZN11SideMission4stopEb+0x11c>)
  2e37c0:	b084      	sub	sp, #16
  2e37c2:	1c04      	adds	r4, r0, #0
  2e37c4:	447d      	add	r5, pc
  2e37c6:	1c0e      	adds	r6, r1, #0
  2e37c8:	f7ff ffa4 	bl	2e3714 <_ZN11SideMission10inProgressEv>
  2e37cc:	2800      	cmp	r0, #0
  2e37ce:	d058      	beq.n	2e3882 <_ZN11SideMission4stopEb+0xc6>
  2e37d0:	2e00      	cmp	r6, #0
  2e37d2:	d15c      	bne.n	2e388e <_ZN11SideMission4stopEb+0xd2>
  2e37d4:	f025 fad8 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e37d8:	f024 f82a 	bl	307830 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  2e37dc:	69a3      	ldr	r3, [r4, #24]
  2e37de:	2b00      	cmp	r3, #0
  2e37e0:	d02f      	beq.n	2e3842 <_ZN11SideMission4stopEb+0x86>
  2e37e2:	8899      	ldrh	r1, [r3, #4]
  2e37e4:	2280      	movs	r2, #128
  2e37e6:	430a      	orrs	r2, r1
  2e37e8:	809a      	strh	r2, [r3, #4]
  2e37ea:	4b3c      	ldr	r3, [pc, #240]	(2e38dc <_ZN11SideMission4stopEb+0x120>)
  2e37ec:	69a1      	ldr	r1, [r4, #24]
  2e37ee:	58ee      	ldr	r6, [r5, r3]
  2e37f0:	6830      	ldr	r0, [r6, #0]
  2e37f2:	6803      	ldr	r3, [r0, #0]
  2e37f4:	689b      	ldr	r3, [r3, #8]
  2e37f6:	4798      	blx	r3
  2e37f8:	6830      	ldr	r0, [r6, #0]
  2e37fa:	69a1      	ldr	r1, [r4, #24]
  2e37fc:	2200      	movs	r2, #0
  2e37fe:	f7ba f947 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  2e3802:	69a0      	ldr	r0, [r4, #24]
  2e3804:	21d9      	movs	r1, #217
  2e3806:	2201      	movs	r2, #1
  2e3808:	302c      	adds	r0, #44
  2e380a:	f051 ff1d 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  2e380e:	2800      	cmp	r0, #0
  2e3810:	d039      	beq.n	2e3886 <_ZN11SideMission4stopEb+0xca>
  2e3812:	69a0      	ldr	r0, [r4, #24]
  2e3814:	2106      	movs	r1, #6
  2e3816:	23c2      	movs	r3, #194
  2e3818:	6802      	ldr	r2, [r0, #0]
  2e381a:	9100      	str	r1, [sp, #0]
  2e381c:	217d      	movs	r1, #125
  2e381e:	9101      	str	r1, [sp, #4]
  2e3820:	2100      	movs	r1, #0
  2e3822:	9102      	str	r1, [sp, #8]
  2e3824:	005b      	lsls	r3, r3, #1
  2e3826:	58d6      	ldr	r6, [r2, r3]
  2e3828:	2101      	movs	r1, #1
  2e382a:	22fe      	movs	r2, #254
  2e382c:	4249      	negs	r1, r1
  2e382e:	0592      	lsls	r2, r2, #22
  2e3830:	2300      	movs	r3, #0
  2e3832:	47b0      	blx	r6
  2e3834:	69a0      	ldr	r0, [r4, #24]
  2e3836:	23f4      	movs	r3, #244
  2e3838:	2100      	movs	r1, #0
  2e383a:	6802      	ldr	r2, [r0, #0]
  2e383c:	58d3      	ldr	r3, [r2, r3]
  2e383e:	2201      	movs	r2, #1
  2e3840:	4798      	blx	r3
  2e3842:	2300      	movs	r3, #0
  2e3844:	6123      	str	r3, [r4, #16]
  2e3846:	4b26      	ldr	r3, [pc, #152]	(2e38e0 <_ZN11SideMission4stopEb+0x124>)
  2e3848:	1c20      	adds	r0, r4, #0
  2e384a:	60e3      	str	r3, [r4, #12]
  2e384c:	2300      	movs	r3, #0
  2e384e:	6063      	str	r3, [r4, #4]
  2e3850:	6823      	ldr	r3, [r4, #0]
  2e3852:	691b      	ldr	r3, [r3, #16]
  2e3854:	4798      	blx	r3
  2e3856:	4b23      	ldr	r3, [pc, #140]	(2e38e4 <_ZN11SideMission4stopEb+0x128>)
  2e3858:	58eb      	ldr	r3, [r5, r3]
  2e385a:	681b      	ldr	r3, [r3, #0]
  2e385c:	429c      	cmp	r4, r3
  2e385e:	d02f      	beq.n	2e38c0 <_ZN11SideMission4stopEb+0x104>
  2e3860:	4b21      	ldr	r3, [pc, #132]	(2e38e8 <_ZN11SideMission4stopEb+0x12c>)
  2e3862:	58eb      	ldr	r3, [r5, r3]
  2e3864:	681b      	ldr	r3, [r3, #0]
  2e3866:	429c      	cmp	r4, r3
  2e3868:	d030      	beq.n	2e38cc <_ZN11SideMission4stopEb+0x110>
  2e386a:	4b20      	ldr	r3, [pc, #128]	(2e38ec <_ZN11SideMission4stopEb+0x130>)
  2e386c:	58eb      	ldr	r3, [r5, r3]
  2e386e:	681b      	ldr	r3, [r3, #0]
  2e3870:	429c      	cmp	r4, r3
  2e3872:	d01f      	beq.n	2e38b4 <_ZN11SideMission4stopEb+0xf8>
  2e3874:	f072 fb32 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e3878:	2110      	movs	r1, #16
  2e387a:	2200      	movs	r2, #0
  2e387c:	2300      	movs	r3, #0
  2e387e:	f071 fac3 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e3882:	b004      	add	sp, #16
  2e3884:	bd70      	pop	{r4, r5, r6, pc}
  2e3886:	69a0      	ldr	r0, [r4, #24]
  2e3888:	f032 fed2 	bl	316630 <_ZN9Character8goToIdleEv>
  2e388c:	e7d9      	b.n	2e3842 <_ZN11SideMission4stopEb+0x86>
  2e388e:	4b18      	ldr	r3, [pc, #96]	(2e38f0 <_ZN11SideMission4stopEb+0x134>)
  2e3890:	4918      	ldr	r1, [pc, #96]	(2e38f4 <_ZN11SideMission4stopEb+0x138>)
  2e3892:	58eb      	ldr	r3, [r5, r3]
  2e3894:	681a      	ldr	r2, [r3, #0]
  2e3896:	23c4      	movs	r3, #196
  2e3898:	58d0      	ldr	r0, [r2, r3]
  2e389a:	2309      	movs	r3, #9
  2e389c:	4a16      	ldr	r2, [pc, #88]	(2e38f8 <_ZN11SideMission4stopEb+0x13c>)
  2e389e:	f7d7 fdc9 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e38a2:	f025 fa71 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e38a6:	f023 ffc3 	bl	307830 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  2e38aa:	69a3      	ldr	r3, [r4, #24]
  2e38ac:	2b00      	cmp	r3, #0
  2e38ae:	d000      	beq.n	2e38b2 <_ZN11SideMission4stopEb+0xf6>
  2e38b0:	e797      	b.n	2e37e2 <_ZN11SideMission4stopEb+0x26>
  2e38b2:	e7c6      	b.n	2e3842 <_ZN11SideMission4stopEb+0x86>
  2e38b4:	4b11      	ldr	r3, [pc, #68]	(2e38fc <_ZN11SideMission4stopEb+0x140>)
  2e38b6:	58eb      	ldr	r3, [r5, r3]
  2e38b8:	6818      	ldr	r0, [r3, #0]
  2e38ba:	f7e9 fda1 	bl	2cd400 <_ZN18AchievementManager25clearAmbulanceSideMissionEv>
  2e38be:	e7d9      	b.n	2e3874 <_ZN11SideMission4stopEb+0xb8>
  2e38c0:	4b0e      	ldr	r3, [pc, #56]	(2e38fc <_ZN11SideMission4stopEb+0x140>)
  2e38c2:	58eb      	ldr	r3, [r5, r3]
  2e38c4:	6818      	ldr	r0, [r3, #0]
  2e38c6:	f7e9 fda1 	bl	2cd40c <_ZN18AchievementManager20clearTaxiSideMissionEv>
  2e38ca:	e7d3      	b.n	2e3874 <_ZN11SideMission4stopEb+0xb8>
  2e38cc:	4b0b      	ldr	r3, [pc, #44]	(2e38fc <_ZN11SideMission4stopEb+0x140>)
  2e38ce:	58eb      	ldr	r3, [r5, r3]
  2e38d0:	6818      	ldr	r0, [r3, #0]
  2e38d2:	f7e9 fd8f 	bl	2cd3f4 <_ZN18AchievementManager24clearDeliverySideMissionEv>
  2e38d6:	e7cd      	b.n	2e3874 <_ZN11SideMission4stopEb+0xb8>
  2e38d8:	003903c0 	.word	0x003903c0
  2e38dc:	000021ac 	.word	0x000021ac
  2e38e0:	ffffd8f1 	.word	0xffffd8f1
  2e38e4:	00000644 	.word	0x00000644
  2e38e8:	000024a0 	.word	0x000024a0
  2e38ec:	00002ba0 	.word	0x00002ba0
  2e38f0:	000034a4 	.word	0x000034a4
  2e38f4:	00003058 	.word	0x00003058
  2e38f8:	00000bb8 	.word	0x00000bb8
  2e38fc:	00000950 	.word	0x00000950
