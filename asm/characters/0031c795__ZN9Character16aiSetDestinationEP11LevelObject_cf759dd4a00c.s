/* _ZN9Character16aiSetDestinationEP11LevelObject
 * Character::aiSetDestination(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60228
 * Address: 0x0031c795  Size: 0x118
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60228
 * Status: analysis listing
 */

0031c794 <_ZN9Character16aiSetDestinationEP11LevelObject>:
  31c794:	b5f0      	push	{r4, r5, r6, r7, lr}
  31c796:	4647      	mov	r7, r8
  31c798:	b480      	push	{r7}
  31c79a:	4b3f      	ldr	r3, [pc, #252]	(31c898 <_ZN9Character16aiSetDestinationEP11LevelObject+0x104>)
  31c79c:	1c04      	adds	r4, r0, #0
  31c79e:	1c0d      	adds	r5, r1, #0
  31c7a0:	50e1      	str	r1, [r4, r3]
  31c7a2:	2900      	cmp	r1, #0
  31c7a4:	d020      	beq.n	31c7e8 <_ZN9Character16aiSetDestinationEP11LevelObject+0x54>
  31c7a6:	1c08      	adds	r0, r1, #0
  31c7a8:	f780 ffe4 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  31c7ac:	2800      	cmp	r0, #0
  31c7ae:	d015      	beq.n	31c7dc <_ZN9Character16aiSetDestinationEP11LevelObject+0x48>
  31c7b0:	692b      	ldr	r3, [r5, #16]
  31c7b2:	2b00      	cmp	r3, #0
  31c7b4:	d018      	beq.n	31c7e8 <_ZN9Character16aiSetDestinationEP11LevelObject+0x54>
  31c7b6:	4d38      	ldr	r5, [pc, #224]	(31c898 <_ZN9Character16aiSetDestinationEP11LevelObject+0x104>)
  31c7b8:	238a      	movs	r3, #138
  31c7ba:	00db      	lsls	r3, r3, #3
  31c7bc:	2601      	movs	r6, #1
  31c7be:	54e6      	strb	r6, [r4, r3]
  31c7c0:	5960      	ldr	r0, [r4, r5]
  31c7c2:	f781 f83d 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31c7c6:	2800      	cmp	r0, #0
  31c7c8:	d019      	beq.n	31c7fe <_ZN9Character16aiSetDestinationEP11LevelObject+0x6a>
  31c7ca:	5960      	ldr	r0, [r4, r5]
  31c7cc:	4b33      	ldr	r3, [pc, #204]	(31c89c <_ZN9Character16aiSetDestinationEP11LevelObject+0x108>)
  31c7ce:	58c3      	ldr	r3, [r0, r3]
  31c7d0:	055a      	lsls	r2, r3, #21
  31c7d2:	d42b      	bmi.n	31c82c <_ZN9Character16aiSetDestinationEP11LevelObject+0x98>
  31c7d4:	4a32      	ldr	r2, [pc, #200]	(31c8a0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x10c>)
  31c7d6:	4b33      	ldr	r3, [pc, #204]	(31c8a4 <_ZN9Character16aiSetDestinationEP11LevelObject+0x110>)
  31c7d8:	50e2      	str	r2, [r4, r3]
  31c7da:	e009      	b.n	31c7f0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x5c>
  31c7dc:	1c28      	adds	r0, r5, #0
  31c7de:	f781 f82f 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31c7e2:	2800      	cmp	r0, #0
  31c7e4:	d0e7      	beq.n	31c7b6 <_ZN9Character16aiSetDestinationEP11LevelObject+0x22>
  31c7e6:	e7e3      	b.n	31c7b0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x1c>
  31c7e8:	238a      	movs	r3, #138
  31c7ea:	00db      	lsls	r3, r3, #3
  31c7ec:	2200      	movs	r2, #0
  31c7ee:	54e2      	strb	r2, [r4, r3]
  31c7f0:	23c9      	movs	r3, #201
  31c7f2:	00db      	lsls	r3, r3, #3
  31c7f4:	2200      	movs	r2, #0
  31c7f6:	54e2      	strb	r2, [r4, r3]
  31c7f8:	bc04      	pop	{r2}
  31c7fa:	4690      	mov	r8, r2
  31c7fc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31c7fe:	5960      	ldr	r0, [r4, r5]
  31c800:	f780 ffb8 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  31c804:	2800      	cmp	r0, #0
  31c806:	d004      	beq.n	31c812 <_ZN9Character16aiSetDestinationEP11LevelObject+0x7e>
  31c808:	4a26      	ldr	r2, [pc, #152]	(31c8a4 <_ZN9Character16aiSetDestinationEP11LevelObject+0x110>)
  31c80a:	23e1      	movs	r3, #225
  31c80c:	009b      	lsls	r3, r3, #2
  31c80e:	50a3      	str	r3, [r4, r2]
  31c810:	e7ee      	b.n	31c7f0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x5c>
  31c812:	1c20      	adds	r0, r4, #0
  31c814:	f7ef fbee 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31c818:	2800      	cmp	r0, #0
  31c81a:	d103      	bne.n	31c824 <_ZN9Character16aiSetDestinationEP11LevelObject+0x90>
  31c81c:	4b21      	ldr	r3, [pc, #132]	(31c8a4 <_ZN9Character16aiSetDestinationEP11LevelObject+0x110>)
  31c81e:	22e1      	movs	r2, #225
  31c820:	50e2      	str	r2, [r4, r3]
  31c822:	e7e5      	b.n	31c7f0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x5c>
  31c824:	4a20      	ldr	r2, [pc, #128]	(31c8a8 <_ZN9Character16aiSetDestinationEP11LevelObject+0x114>)
  31c826:	4b1f      	ldr	r3, [pc, #124]	(31c8a4 <_ZN9Character16aiSetDestinationEP11LevelObject+0x110>)
  31c828:	50e2      	str	r2, [r4, r3]
  31c82a:	e7e1      	b.n	31c7f0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x5c>
  31c82c:	6803      	ldr	r3, [r0, #0]
  31c82e:	2786      	movs	r7, #134
  31c830:	007f      	lsls	r7, r7, #1
  31c832:	59db      	ldr	r3, [r3, r7]
  31c834:	4798      	blx	r3
  31c836:	2800      	cmp	r0, #0
  31c838:	d0cc      	beq.n	31c7d4 <_ZN9Character16aiSetDestinationEP11LevelObject+0x40>
  31c83a:	23ce      	movs	r3, #206
  31c83c:	00da      	lsls	r2, r3, #3
  31c83e:	58a3      	ldr	r3, [r4, r2]
  31c840:	4690      	mov	r8, r2
  31c842:	2b00      	cmp	r3, #0
  31c844:	d00c      	beq.n	31c860 <_ZN9Character16aiSetDestinationEP11LevelObject+0xcc>
  31c846:	4d14      	ldr	r5, [pc, #80]	(31c898 <_ZN9Character16aiSetDestinationEP11LevelObject+0x104>)
  31c848:	2386      	movs	r3, #134
  31c84a:	005b      	lsls	r3, r3, #1
  31c84c:	5960      	ldr	r0, [r4, r5]
  31c84e:	6802      	ldr	r2, [r0, #0]
  31c850:	58d3      	ldr	r3, [r2, r3]
  31c852:	4798      	blx	r3
  31c854:	4a13      	ldr	r2, [pc, #76]	(31c8a4 <_ZN9Character16aiSetDestinationEP11LevelObject+0x110>)
  31c856:	23e1      	movs	r3, #225
  31c858:	009b      	lsls	r3, r3, #2
  31c85a:	5160      	str	r0, [r4, r5]
  31c85c:	50a3      	str	r3, [r4, r2]
  31c85e:	e7c7      	b.n	31c7f0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x5c>
  31c860:	5960      	ldr	r0, [r4, r5]
  31c862:	6803      	ldr	r3, [r0, #0]
  31c864:	59db      	ldr	r3, [r3, r7]
  31c866:	4798      	blx	r3
  31c868:	1c05      	adds	r5, r0, #0
  31c86a:	f781 fe4b 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  31c86e:	2800      	cmp	r0, #0
  31c870:	d009      	beq.n	31c886 <_ZN9Character16aiSetDestinationEP11LevelObject+0xf2>
  31c872:	682a      	ldr	r2, [r5, #0]
  31c874:	23ec      	movs	r3, #236
  31c876:	1c28      	adds	r0, r5, #0
  31c878:	58d3      	ldr	r3, [r2, r3]
  31c87a:	1c21      	adds	r1, r4, #0
  31c87c:	4798      	blx	r3
  31c87e:	23ce      	movs	r3, #206
  31c880:	00db      	lsls	r3, r3, #3
  31c882:	50e0      	str	r0, [r4, r3]
  31c884:	e7df      	b.n	31c846 <_ZN9Character16aiSetDestinationEP11LevelObject+0xb2>
  31c886:	1c28      	adds	r0, r5, #0
  31c888:	f781 fe48 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  31c88c:	2800      	cmp	r0, #0
  31c88e:	d1f0      	bne.n	31c872 <_ZN9Character16aiSetDestinationEP11LevelObject+0xde>
  31c890:	4643      	mov	r3, r8
  31c892:	50e6      	str	r6, [r4, r3]
  31c894:	e7d7      	b.n	31c846 <_ZN9Character16aiSetDestinationEP11LevelObject+0xb2>
  31c896:	46c0      	nop			(mov r8, r8)
  31c898:	000004d4 	.word	0x000004d4
  31c89c:	00000584 	.word	0x00000584
  31c8a0:	00001c39 	.word	0x00001c39
  31c8a4:	0000053c 	.word	0x0000053c
  31c8a8:	0000f424 	.word	0x0000f424
