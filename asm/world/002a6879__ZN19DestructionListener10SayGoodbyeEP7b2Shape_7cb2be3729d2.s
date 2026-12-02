/* _ZN19DestructionListener10SayGoodbyeEP7b2Shape
 * DestructionListener::SayGoodbye(b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56135
 * Address: 0x002a6879  Size: 0x14c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructionListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56135
 * Status: analysis listing
 */

002a6878 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape>:
  2a6878:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a687a:	465f      	mov	r7, fp
  2a687c:	4656      	mov	r6, sl
  2a687e:	464d      	mov	r5, r9
  2a6880:	4644      	mov	r4, r8
  2a6882:	b4f0      	push	{r4, r5, r6, r7}
  2a6884:	4f44      	ldr	r7, [pc, #272]	(2a6998 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x120>)
  2a6886:	1c0e      	adds	r6, r1, #0
  2a6888:	4944      	ldr	r1, [pc, #272]	(2a699c <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x124>)
  2a688a:	447f      	add	r7, pc
  2a688c:	22f5      	movs	r2, #245
  2a688e:	587b      	ldr	r3, [r7, r1]
  2a6890:	4688      	mov	r8, r1
  2a6892:	0091      	lsls	r1, r2, #2
  2a6894:	681b      	ldr	r3, [r3, #0]
  2a6896:	22f6      	movs	r2, #246
  2a6898:	468a      	mov	sl, r1
  2a689a:	0091      	lsls	r1, r2, #2
  2a689c:	22f7      	movs	r2, #247
  2a689e:	4689      	mov	r9, r1
  2a68a0:	0091      	lsls	r1, r2, #2
  2a68a2:	681c      	ldr	r4, [r3, #0]
  2a68a4:	468b      	mov	fp, r1
  2a68a6:	e007      	b.n	2a68b8 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x40>
  2a68a8:	68e3      	ldr	r3, [r4, #12]
  2a68aa:	42b3      	cmp	r3, r6
  2a68ac:	d00a      	beq.n	2a68c4 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x4c>
  2a68ae:	6825      	ldr	r5, [r4, #0]
  2a68b0:	4642      	mov	r2, r8
  2a68b2:	58bb      	ldr	r3, [r7, r2]
  2a68b4:	1c2c      	adds	r4, r5, #0
  2a68b6:	681b      	ldr	r3, [r3, #0]
  2a68b8:	429c      	cmp	r4, r3
  2a68ba:	d03a      	beq.n	2a6932 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xba>
  2a68bc:	68a3      	ldr	r3, [r4, #8]
  2a68be:	42b3      	cmp	r3, r6
  2a68c0:	d1f2      	bne.n	2a68a8 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x30>
  2a68c2:	68e3      	ldr	r3, [r4, #12]
  2a68c4:	68db      	ldr	r3, [r3, #12]
  2a68c6:	2290      	movs	r2, #144
  2a68c8:	589b      	ldr	r3, [r3, r2]
  2a68ca:	2b00      	cmp	r3, #0
  2a68cc:	d024      	beq.n	2a6918 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xa0>
  2a68ce:	681d      	ldr	r5, [r3, #0]
  2a68d0:	2d00      	cmp	r5, #0
  2a68d2:	d021      	beq.n	2a6918 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xa0>
  2a68d4:	1c28      	adds	r0, r5, #0
  2a68d6:	f7f6 ffb3 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a68da:	2800      	cmp	r0, #0
  2a68dc:	d017      	beq.n	2a690e <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x96>
  2a68de:	4a30      	ldr	r2, [pc, #192]	(2a69a0 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x128>)
  2a68e0:	2300      	movs	r3, #0
  2a68e2:	4651      	mov	r1, sl
  2a68e4:	546b      	strb	r3, [r5, r1]
  2a68e6:	2101      	movs	r1, #1
  2a68e8:	54a9      	strb	r1, [r5, r2]
  2a68ea:	492e      	ldr	r1, [pc, #184]	(2a69a4 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x12c>)
  2a68ec:	464a      	mov	r2, r9
  2a68ee:	54ab      	strb	r3, [r5, r2]
  2a68f0:	546b      	strb	r3, [r5, r1]
  2a68f2:	465a      	mov	r2, fp
  2a68f4:	2104      	movs	r1, #4
  2a68f6:	50a9      	str	r1, [r5, r2]
  2a68f8:	22f8      	movs	r2, #248
  2a68fa:	2101      	movs	r1, #1
  2a68fc:	0092      	lsls	r2, r2, #2
  2a68fe:	4249      	negs	r1, r1
  2a6900:	50a9      	str	r1, [r5, r2]
  2a6902:	22f9      	movs	r2, #249
  2a6904:	0092      	lsls	r2, r2, #2
  2a6906:	2100      	movs	r1, #0
  2a6908:	50a9      	str	r1, [r5, r2]
  2a690a:	4a27      	ldr	r2, [pc, #156]	(2a69a8 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x130>)
  2a690c:	50ab      	str	r3, [r5, r2]
  2a690e:	69a8      	ldr	r0, [r5, #24]
  2a6910:	2800      	cmp	r0, #0
  2a6912:	d001      	beq.n	2a6918 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xa0>
  2a6914:	f7fc fe48 	bl	2a35a8 <_ZN16PhysicAttributes20ClearBroadPhasePairsEv>
  2a6918:	6825      	ldr	r5, [r4, #0]
  2a691a:	6863      	ldr	r3, [r4, #4]
  2a691c:	1c20      	adds	r0, r4, #0
  2a691e:	3008      	adds	r0, #8
  2a6920:	601d      	str	r5, [r3, #0]
  2a6922:	606b      	str	r3, [r5, #4]
  2a6924:	f7fc fc42 	bl	2a31ac <_ZN21ManagedBroadPhasePairD1Ev>
  2a6928:	1c20      	adds	r0, r4, #0
  2a692a:	2100      	movs	r1, #0
  2a692c:	f7da fd44 	bl	2813b8 <_Z10CustomFreePvi>
  2a6930:	e7be      	b.n	2a68b0 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x38>
  2a6932:	491e      	ldr	r1, [pc, #120]	(2a69ac <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x134>)
  2a6934:	2200      	movs	r2, #0
  2a6936:	587b      	ldr	r3, [r7, r1]
  2a6938:	6858      	ldr	r0, [r3, #4]
  2a693a:	42b0      	cmp	r0, r6
  2a693c:	d019      	beq.n	2a6972 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xfa>
  2a693e:	4a1c      	ldr	r2, [pc, #112]	(2a69b0 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x138>)
  2a6940:	5898      	ldr	r0, [r3, r2]
  2a6942:	2201      	movs	r2, #1
  2a6944:	42b0      	cmp	r0, r6
  2a6946:	d014      	beq.n	2a6972 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xfa>
  2a6948:	4a1a      	ldr	r2, [pc, #104]	(2a69b4 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x13c>)
  2a694a:	5898      	ldr	r0, [r3, r2]
  2a694c:	2202      	movs	r2, #2
  2a694e:	42b0      	cmp	r0, r6
  2a6950:	d00f      	beq.n	2a6972 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xfa>
  2a6952:	4a19      	ldr	r2, [pc, #100]	(2a69b8 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x140>)
  2a6954:	5898      	ldr	r0, [r3, r2]
  2a6956:	2203      	movs	r2, #3
  2a6958:	42b0      	cmp	r0, r6
  2a695a:	d00a      	beq.n	2a6972 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xfa>
  2a695c:	4a17      	ldr	r2, [pc, #92]	(2a69bc <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x144>)
  2a695e:	589b      	ldr	r3, [r3, r2]
  2a6960:	42b3      	cmp	r3, r6
  2a6962:	d005      	beq.n	2a6970 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xf8>
  2a6964:	bc3c      	pop	{r2, r3, r4, r5}
  2a6966:	4690      	mov	r8, r2
  2a6968:	4699      	mov	r9, r3
  2a696a:	46a2      	mov	sl, r4
  2a696c:	46ab      	mov	fp, r5
  2a696e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a6970:	2204      	movs	r2, #4
  2a6972:	2399      	movs	r3, #153
  2a6974:	011b      	lsls	r3, r3, #4
  2a6976:	5879      	ldr	r1, [r7, r1]
  2a6978:	4353      	muls	r3, r2
  2a697a:	18ca      	adds	r2, r1, r3
  2a697c:	4910      	ldr	r1, [pc, #64]	(2a69c0 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0x148>)
  2a697e:	1853      	adds	r3, r2, r1
  2a6980:	2100      	movs	r1, #0
  2a6982:	6019      	str	r1, [r3, #0]
  2a6984:	2301      	movs	r3, #1
  2a6986:	425b      	negs	r3, r3
  2a6988:	6293      	str	r3, [r2, #40]
  2a698a:	2300      	movs	r3, #0
  2a698c:	61d3      	str	r3, [r2, #28]
  2a698e:	6213      	str	r3, [r2, #32]
  2a6990:	6253      	str	r3, [r2, #36]
  2a6992:	6051      	str	r1, [r2, #4]
  2a6994:	e7e6      	b.n	2a6964 <_ZN19DestructionListener10SayGoodbyeEP7b2Shape+0xec>
  2a6996:	46c0      	nop			(mov r8, r8)
  2a6998:	003cd2fa 	.word	0x003cd2fa
  2a699c:	00001794 	.word	0x00001794
  2a69a0:	000003d7 	.word	0x000003d7
  2a69a4:	000003d9 	.word	0x000003d9
  2a69a8:	0000042c 	.word	0x0000042c
  2a69ac:	00000800 	.word	0x00000800
  2a69b0:	00000994 	.word	0x00000994
  2a69b4:	00001324 	.word	0x00001324
  2a69b8:	00001cb4 	.word	0x00001cb4
  2a69bc:	00002644 	.word	0x00002644
  2a69c0:	0000098c 	.word	0x0000098c
