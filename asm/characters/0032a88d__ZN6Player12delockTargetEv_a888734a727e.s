/* _ZN6Player12delockTargetEv
 * Player::delockTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62037
 * Address: 0x0032a88d  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62037
 * Status: analysis listing
 */

0032a88c <_ZN6Player12delockTargetEv>:
  32a88c:	b570      	push	{r4, r5, r6, lr}
  32a88e:	4b2b      	ldr	r3, [pc, #172]	(32a93c <_ZN6Player12delockTargetEv+0xb0>)
  32a890:	1c04      	adds	r4, r0, #0
  32a892:	1d05      	adds	r5, r0, #4
  32a894:	5cc3      	ldrb	r3, [r0, r3]
  32a896:	2b00      	cmp	r3, #0
  32a898:	d117      	bne.n	32a8ca <_ZN6Player12delockTargetEv+0x3e>
  32a89a:	4a29      	ldr	r2, [pc, #164]	(32a940 <_ZN6Player12delockTargetEv+0xb4>)
  32a89c:	2300      	movs	r3, #0
  32a89e:	1c28      	adds	r0, r5, #0
  32a8a0:	54a3      	strb	r3, [r4, r2]
  32a8a2:	3a01      	subs	r2, #1
  32a8a4:	54a3      	strb	r3, [r4, r2]
  32a8a6:	f7e1 fde3 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32a8aa:	2800      	cmp	r0, #0
  32a8ac:	d125      	bne.n	32a8fa <_ZN6Player12delockTargetEv+0x6e>
  32a8ae:	23ca      	movs	r3, #202
  32a8b0:	00db      	lsls	r3, r3, #3
  32a8b2:	2200      	movs	r2, #0
  32a8b4:	50e2      	str	r2, [r4, r3]
  32a8b6:	23d1      	movs	r3, #209
  32a8b8:	00db      	lsls	r3, r3, #3
  32a8ba:	58e3      	ldr	r3, [r4, r3]
  32a8bc:	2b00      	cmp	r3, #0
  32a8be:	d103      	bne.n	32a8c8 <_ZN6Player12delockTargetEv+0x3c>
  32a8c0:	23cf      	movs	r3, #207
  32a8c2:	00db      	lsls	r3, r3, #3
  32a8c4:	2201      	movs	r2, #1
  32a8c6:	54e2      	strb	r2, [r4, r3]
  32a8c8:	bd70      	pop	{r4, r5, r6, pc}
  32a8ca:	f757 fd9d 	bl	282408 <_ZN11Application11GetInstanceEv>
  32a8ce:	4b1d      	ldr	r3, [pc, #116]	(32a944 <_ZN6Player12delockTargetEv+0xb8>)
  32a8d0:	26d1      	movs	r6, #209
  32a8d2:	00f6      	lsls	r6, r6, #3
  32a8d4:	58c3      	ldr	r3, [r0, r3]
  32a8d6:	6a18      	ldr	r0, [r3, #32]
  32a8d8:	6803      	ldr	r3, [r0, #0]
  32a8da:	691b      	ldr	r3, [r3, #16]
  32a8dc:	4798      	blx	r3
  32a8de:	23d3      	movs	r3, #211
  32a8e0:	6822      	ldr	r2, [r4, #0]
  32a8e2:	00db      	lsls	r3, r3, #3
  32a8e4:	50e0      	str	r0, [r4, r3]
  32a8e6:	51a0      	str	r0, [r4, r6]
  32a8e8:	2388      	movs	r3, #136
  32a8ea:	58d3      	ldr	r3, [r2, r3]
  32a8ec:	1c20      	adds	r0, r4, #0
  32a8ee:	4798      	blx	r3
  32a8f0:	2800      	cmp	r0, #0
  32a8f2:	d008      	beq.n	32a906 <_ZN6Player12delockTargetEv+0x7a>
  32a8f4:	2300      	movs	r3, #0
  32a8f6:	51a3      	str	r3, [r4, r6]
  32a8f8:	e7cf      	b.n	32a89a <_ZN6Player12delockTargetEv+0xe>
  32a8fa:	f7f8 fe83 	bl	323604 <_ZN4Lock11getInstanceEv>
  32a8fe:	2100      	movs	r1, #0
  32a900:	f7f8 fc1c 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  32a904:	e7d3      	b.n	32a8ae <_ZN6Player12delockTargetEv+0x22>
  32a906:	1c20      	adds	r0, r4, #0
  32a908:	3030      	adds	r0, #48
  32a90a:	2179      	movs	r1, #121
  32a90c:	f00a fe74 	bl	3355f8 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  32a910:	2800      	cmp	r0, #0
  32a912:	d00e      	beq.n	32a932 <_ZN6Player12delockTargetEv+0xa6>
  32a914:	1c28      	adds	r0, r5, #0
  32a916:	f7ee fabf 	bl	318e98 <_ZN9Character10drawWeaponEv>
  32a91a:	f757 fd75 	bl	282408 <_ZN11Application11GetInstanceEv>
  32a91e:	4b09      	ldr	r3, [pc, #36]	(32a944 <_ZN6Player12delockTargetEv+0xb8>)
  32a920:	58c3      	ldr	r3, [r0, r3]
  32a922:	6a18      	ldr	r0, [r3, #32]
  32a924:	6803      	ldr	r3, [r0, #0]
  32a926:	691b      	ldr	r3, [r3, #16]
  32a928:	4798      	blx	r3
  32a92a:	23d1      	movs	r3, #209
  32a92c:	00db      	lsls	r3, r3, #3
  32a92e:	50e0      	str	r0, [r4, r3]
  32a930:	e7b3      	b.n	32a89a <_ZN6Player12delockTargetEv+0xe>
  32a932:	1c28      	adds	r0, r5, #0
  32a934:	217d      	movs	r1, #125
  32a936:	f7e1 ffef 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  32a93a:	e7eb      	b.n	32a914 <_ZN6Player12delockTargetEv+0x88>
  32a93c:	00000679 	.word	0x00000679
  32a940:	0000067a 	.word	0x0000067a
  32a944:	000179bc 	.word	0x000179bc
