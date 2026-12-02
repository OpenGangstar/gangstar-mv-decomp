/* _ZN6PlayerD2Ev
 * Player::~Player()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49914
 * Address: 0x0032b6d5  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49914
 * Status: analysis listing
 */

0032b6d4 <_ZN6PlayerD2Ev>:
  32b6d4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32b6d6:	465f      	mov	r7, fp
  32b6d8:	4656      	mov	r6, sl
  32b6da:	464d      	mov	r5, r9
  32b6dc:	4644      	mov	r4, r8
  32b6de:	b4f0      	push	{r4, r5, r6, r7}
  32b6e0:	4942      	ldr	r1, [pc, #264]	(32b7ec <_ZN6PlayerD2Ev+0x118>)
  32b6e2:	4b43      	ldr	r3, [pc, #268]	(32b7f0 <_ZN6PlayerD2Ev+0x11c>)
  32b6e4:	4d43      	ldr	r5, [pc, #268]	(32b7f4 <_ZN6PlayerD2Ev+0x120>)
  32b6e6:	4688      	mov	r8, r1
  32b6e8:	44f8      	add	r8, pc
  32b6ea:	4642      	mov	r2, r8
  32b6ec:	58d3      	ldr	r3, [r2, r3]
  32b6ee:	2196      	movs	r1, #150
  32b6f0:	0089      	lsls	r1, r1, #2
  32b6f2:	1c1a      	adds	r2, r3, #0
  32b6f4:	3208      	adds	r2, #8
  32b6f6:	6002      	str	r2, [r0, #0]
  32b6f8:	32b0      	adds	r2, #176
  32b6fa:	6042      	str	r2, [r0, #4]
  32b6fc:	22f5      	movs	r2, #245
  32b6fe:	185b      	adds	r3, r3, r1
  32b700:	0092      	lsls	r2, r2, #2
  32b702:	5083      	str	r3, [r0, r2]
  32b704:	4b3c      	ldr	r3, [pc, #240]	(32b7f8 <_ZN6PlayerD2Ev+0x124>)
  32b706:	4642      	mov	r2, r8
  32b708:	1c04      	adds	r4, r0, #0
  32b70a:	58d3      	ldr	r3, [r2, r3]
  32b70c:	5961      	ldr	r1, [r4, r5]
  32b70e:	6818      	ldr	r0, [r3, #0]
  32b710:	f79c fa1e 	bl	2c7b50 <_ZNK13WeaponManager18releaseWeaponInfosEP11WeaponInfos>
  32b714:	2300      	movs	r3, #0
  32b716:	5163      	str	r3, [r4, r5]
  32b718:	1d23      	adds	r3, r4, #4
  32b71a:	1c18      	adds	r0, r3, #0
  32b71c:	469b      	mov	fp, r3
  32b71e:	f7e5 fbcf 	bl	310ec0 <_ZN9Character11cleanPhysicEv>
  32b722:	f756 fe71 	bl	282408 <_ZN11Application11GetInstanceEv>
  32b726:	4b35      	ldr	r3, [pc, #212]	(32b7fc <_ZN6PlayerD2Ev+0x128>)
  32b728:	21ed      	movs	r1, #237
  32b72a:	22eb      	movs	r2, #235
  32b72c:	58c3      	ldr	r3, [r0, r3]
  32b72e:	00c9      	lsls	r1, r1, #3
  32b730:	00d2      	lsls	r2, r2, #3
  32b732:	69db      	ldr	r3, [r3, #28]
  32b734:	1867      	adds	r7, r4, r1
  32b736:	18a6      	adds	r6, r4, r2
  32b738:	685b      	ldr	r3, [r3, #4]
  32b73a:	2500      	movs	r5, #0
  32b73c:	469a      	mov	sl, r3
  32b73e:	4b30      	ldr	r3, [pc, #192]	(32b800 <_ZN6PlayerD2Ev+0x12c>)
  32b740:	4699      	mov	r9, r3
  32b742:	4649      	mov	r1, r9
  32b744:	5863      	ldr	r3, [r4, r1]
  32b746:	42ab      	cmp	r3, r5
  32b748:	d014      	beq.n	32b774 <_ZN6PlayerD2Ev+0xa0>
  32b74a:	6830      	ldr	r0, [r6, #0]
  32b74c:	2800      	cmp	r0, #0
  32b74e:	d009      	beq.n	32b764 <_ZN6PlayerD2Ev+0x90>
  32b750:	6803      	ldr	r3, [r0, #0]
  32b752:	6e9b      	ldr	r3, [r3, #104]
  32b754:	4798      	blx	r3
  32b756:	6833      	ldr	r3, [r6, #0]
  32b758:	681a      	ldr	r2, [r3, #0]
  32b75a:	3a0c      	subs	r2, #12
  32b75c:	6810      	ldr	r0, [r2, #0]
  32b75e:	1818      	adds	r0, r3, r0
  32b760:	f756 fcc4 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  32b764:	6839      	ldr	r1, [r7, #0]
  32b766:	2900      	cmp	r1, #0
  32b768:	d004      	beq.n	32b774 <_ZN6PlayerD2Ev+0xa0>
  32b76a:	4652      	mov	r2, sl
  32b76c:	6813      	ldr	r3, [r2, #0]
  32b76e:	4650      	mov	r0, sl
  32b770:	6e1b      	ldr	r3, [r3, #96]
  32b772:	4798      	blx	r3
  32b774:	3501      	adds	r5, #1
  32b776:	371c      	adds	r7, #28
  32b778:	3604      	adds	r6, #4
  32b77a:	2d02      	cmp	r5, #2
  32b77c:	d1e1      	bne.n	32b742 <_ZN6PlayerD2Ev+0x6e>
  32b77e:	4658      	mov	r0, fp
  32b780:	f7e9 fb9c 	bl	314ebc <_ZN9Character5cleanEv>
  32b784:	69e5      	ldr	r5, [r4, #28]
  32b786:	2d00      	cmp	r5, #0
  32b788:	d005      	beq.n	32b796 <_ZN6PlayerD2Ev+0xc2>
  32b78a:	1c28      	adds	r0, r5, #0
  32b78c:	f780 fdb6 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  32b790:	1c28      	adds	r0, r5, #0
  32b792:	f755 fe47 	bl	281424 <_ZdlPv>
  32b796:	4e1b      	ldr	r6, [pc, #108]	(32b804 <_ZN6PlayerD2Ev+0x130>)
  32b798:	2300      	movs	r3, #0
  32b79a:	61e3      	str	r3, [r4, #28]
  32b79c:	59a1      	ldr	r1, [r4, r6]
  32b79e:	2900      	cmp	r1, #0
  32b7a0:	d013      	beq.n	32b7ca <_ZN6PlayerD2Ev+0xf6>
  32b7a2:	2390      	movs	r3, #144
  32b7a4:	58cd      	ldr	r5, [r1, r3]
  32b7a6:	2d00      	cmp	r5, #0
  32b7a8:	d006      	beq.n	32b7b8 <_ZN6PlayerD2Ev+0xe4>
  32b7aa:	1c28      	adds	r0, r5, #0
  32b7ac:	f762 fff2 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  32b7b0:	1c28      	adds	r0, r5, #0
  32b7b2:	f763 ff01 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  32b7b6:	59a1      	ldr	r1, [r4, r6]
  32b7b8:	4b13      	ldr	r3, [pc, #76]	(32b808 <_ZN6PlayerD2Ev+0x134>)
  32b7ba:	4642      	mov	r2, r8
  32b7bc:	58d3      	ldr	r3, [r2, r3]
  32b7be:	6818      	ldr	r0, [r3, #0]
  32b7c0:	f241 f9ce 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  32b7c4:	4b0f      	ldr	r3, [pc, #60]	(32b804 <_ZN6PlayerD2Ev+0x130>)
  32b7c6:	2200      	movs	r2, #0
  32b7c8:	50e2      	str	r2, [r4, r3]
  32b7ca:	4b10      	ldr	r3, [pc, #64]	(32b80c <_ZN6PlayerD2Ev+0x138>)
  32b7cc:	58e0      	ldr	r0, [r4, r3]
  32b7ce:	2800      	cmp	r0, #0
  32b7d0:	d002      	beq.n	32b7d8 <_ZN6PlayerD2Ev+0x104>
  32b7d2:	2100      	movs	r1, #0
  32b7d4:	f755 fdf0 	bl	2813b8 <_Z10CustomFreePvi>
  32b7d8:	4658      	mov	r0, fp
  32b7da:	f7e6 fe63 	bl	3124a4 <_ZN9CharacterD2Ev>
  32b7de:	1c20      	adds	r0, r4, #0
  32b7e0:	bc3c      	pop	{r2, r3, r4, r5}
  32b7e2:	4690      	mov	r8, r2
  32b7e4:	4699      	mov	r9, r3
  32b7e6:	46a2      	mov	sl, r4
  32b7e8:	46ab      	mov	fp, r5
  32b7ea:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32b7ec:	0034849c 	.word	0x0034849c
  32b7f0:	00001fcc 	.word	0x00001fcc
  32b7f4:	000007ec 	.word	0x000007ec
  32b7f8:	00001224 	.word	0x00001224
  32b7fc:	000179bc 	.word	0x000179bc
  32b800:	00000754 	.word	0x00000754
  32b804:	00000554 	.word	0x00000554
  32b808:	000012ac 	.word	0x000012ac
  32b80c:	000007dc 	.word	0x000007dc
