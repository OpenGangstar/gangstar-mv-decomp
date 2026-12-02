/* _ZN6Weapon13reloadMolotovEP11WeaponInfos
 * Weapon::reloadMolotov(WeaponInfos*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60041
 * Address: 0x002c57f9  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60041
 * Status: analysis listing
 */

002c57f8 <_ZN6Weapon13reloadMolotovEP11WeaponInfos>:
  2c57f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c57fa:	2384      	movs	r3, #132
  2c57fc:	4c2d      	ldr	r4, [pc, #180]	(2c58b4 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0xbc>)
  2c57fe:	58c3      	ldr	r3, [r0, r3]
  2c5800:	b085      	sub	sp, #20
  2c5802:	447c      	add	r4, pc
  2c5804:	1c05      	adds	r5, r0, #0
  2c5806:	1c0e      	adds	r6, r1, #0
  2c5808:	2b00      	cmp	r3, #0
  2c580a:	d001      	beq.n	2c5810 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0x18>
  2c580c:	b005      	add	sp, #20
  2c580e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c5810:	f7ff fe90 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c5814:	2800      	cmp	r0, #0
  2c5816:	dd42      	ble.n	2c589e <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0xa6>
  2c5818:	88aa      	ldrh	r2, [r5, #4]
  2c581a:	2302      	movs	r3, #2
  2c581c:	4f26      	ldr	r7, [pc, #152]	(2c58b8 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0xc0>)
  2c581e:	4313      	orrs	r3, r2
  2c5820:	80ab      	strh	r3, [r5, #4]
  2c5822:	1c28      	adds	r0, r5, #0
  2c5824:	f7ff fef4 	bl	2c5610 <_ZN6Weapon4showEv>
  2c5828:	59e3      	ldr	r3, [r4, r7]
  2c582a:	219e      	movs	r1, #158
  2c582c:	2684      	movs	r6, #132
  2c582e:	6818      	ldr	r0, [r3, #0]
  2c5830:	f7d9 fabe 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  2c5834:	4921      	ldr	r1, [pc, #132]	(2c58bc <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0xc4>)
  2c5836:	51a8      	str	r0, [r5, r6]
  2c5838:	6928      	ldr	r0, [r5, #16]
  2c583a:	1861      	adds	r1, r4, r1
  2c583c:	f124 ff5a 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c5840:	2800      	cmp	r0, #0
  2c5842:	d01e      	beq.n	2c5882 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0x8a>
  2c5844:	6803      	ldr	r3, [r0, #0]
  2c5846:	59aa      	ldr	r2, [r5, r6]
  2c5848:	6ddb      	ldr	r3, [r3, #92]
  2c584a:	6911      	ldr	r1, [r2, #16]
  2c584c:	4798      	blx	r3
  2c584e:	59ab      	ldr	r3, [r5, r6]
  2c5850:	2101      	movs	r1, #1
  2c5852:	691b      	ldr	r3, [r3, #16]
  2c5854:	681a      	ldr	r2, [r3, #0]
  2c5856:	3a0c      	subs	r2, #12
  2c5858:	6812      	ldr	r2, [r2, #0]
  2c585a:	189b      	adds	r3, r3, r2
  2c585c:	685a      	ldr	r2, [r3, #4]
  2c585e:	3201      	adds	r2, #1
  2c5860:	605a      	str	r2, [r3, #4]
  2c5862:	59ab      	ldr	r3, [r5, r6]
  2c5864:	6918      	ldr	r0, [r3, #16]
  2c5866:	6803      	ldr	r3, [r0, #0]
  2c5868:	6c9b      	ldr	r3, [r3, #72]
  2c586a:	4798      	blx	r3
  2c586c:	59ab      	ldr	r3, [r5, r6]
  2c586e:	a901      	add	r1, sp, #4
  2c5870:	6918      	ldr	r0, [r3, #16]
  2c5872:	2394      	movs	r3, #148
  2c5874:	6802      	ldr	r2, [r0, #0]
  2c5876:	58d3      	ldr	r3, [r2, r3]
  2c5878:	4a11      	ldr	r2, [pc, #68]	(2c58c0 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0xc8>)
  2c587a:	9201      	str	r2, [sp, #4]
  2c587c:	604a      	str	r2, [r1, #4]
  2c587e:	608a      	str	r2, [r1, #8]
  2c5880:	4798      	blx	r3
  2c5882:	2384      	movs	r3, #132
  2c5884:	58ea      	ldr	r2, [r5, r3]
  2c5886:	6315      	str	r5, [r2, #48]
  2c5888:	59e2      	ldr	r2, [r4, r7]
  2c588a:	58e9      	ldr	r1, [r5, r3]
  2c588c:	2324      	movs	r3, #36
  2c588e:	6810      	ldr	r0, [r2, #0]
  2c5890:	4a0c      	ldr	r2, [pc, #48]	(2c58c4 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0xcc>)
  2c5892:	5ccb      	ldrb	r3, [r1, r3]
  2c5894:	58a2      	ldr	r2, [r4, r2]
  2c5896:	56d1      	ldrsb	r1, [r2, r3]
  2c5898:	f7d8 f806 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  2c589c:	e7b6      	b.n	2c580c <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0x14>
  2c589e:	2e00      	cmp	r6, #0
  2c58a0:	d0ba      	beq.n	2c5818 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0x20>
  2c58a2:	4b09      	ldr	r3, [pc, #36]	(2c58c8 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0xd0>)
  2c58a4:	1c31      	adds	r1, r6, #0
  2c58a6:	58e3      	ldr	r3, [r4, r3]
  2c58a8:	6818      	ldr	r0, [r3, #0]
  2c58aa:	f002 f82f 	bl	2c790c <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  2c58ae:	2800      	cmp	r0, #0
  2c58b0:	d0ac      	beq.n	2c580c <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0x14>
  2c58b2:	e7b1      	b.n	2c5818 <_ZN6Weapon13reloadMolotovEP11WeaponInfos+0x20>
  2c58b4:	003ae382 	.word	0x003ae382
  2c58b8:	000021ac 	.word	0x000021ac
  2c58bc:	fff46a0c 	.word	0xfff46a0c
  2c58c0:	3c23d70a 	.word	0x3c23d70a
  2c58c4:	000005a4 	.word	0x000005a4
  2c58c8:	00001224 	.word	0x00001224
