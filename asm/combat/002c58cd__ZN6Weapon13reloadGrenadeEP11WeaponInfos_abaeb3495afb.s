/* _ZN6Weapon13reloadGrenadeEP11WeaponInfos
 * Weapon::reloadGrenade(WeaponInfos*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57842
 * Address: 0x002c58cd  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57842
 * Status: analysis listing
 */

002c58cc <_ZN6Weapon13reloadGrenadeEP11WeaponInfos>:
  2c58cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c58ce:	2380      	movs	r3, #128
  2c58d0:	4c2d      	ldr	r4, [pc, #180]	(2c5988 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0xbc>)
  2c58d2:	58c3      	ldr	r3, [r0, r3]
  2c58d4:	b085      	sub	sp, #20
  2c58d6:	447c      	add	r4, pc
  2c58d8:	1c05      	adds	r5, r0, #0
  2c58da:	1c0e      	adds	r6, r1, #0
  2c58dc:	2b00      	cmp	r3, #0
  2c58de:	d001      	beq.n	2c58e4 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0x18>
  2c58e0:	b005      	add	sp, #20
  2c58e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c58e4:	f7ff fe26 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c58e8:	2800      	cmp	r0, #0
  2c58ea:	dd42      	ble.n	2c5972 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0xa6>
  2c58ec:	88aa      	ldrh	r2, [r5, #4]
  2c58ee:	2302      	movs	r3, #2
  2c58f0:	4f26      	ldr	r7, [pc, #152]	(2c598c <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0xc0>)
  2c58f2:	4313      	orrs	r3, r2
  2c58f4:	80ab      	strh	r3, [r5, #4]
  2c58f6:	1c28      	adds	r0, r5, #0
  2c58f8:	f7ff fe8a 	bl	2c5610 <_ZN6Weapon4showEv>
  2c58fc:	59e3      	ldr	r3, [r4, r7]
  2c58fe:	217b      	movs	r1, #123
  2c5900:	2680      	movs	r6, #128
  2c5902:	6818      	ldr	r0, [r3, #0]
  2c5904:	f7d9 fa54 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  2c5908:	4921      	ldr	r1, [pc, #132]	(2c5990 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0xc4>)
  2c590a:	51a8      	str	r0, [r5, r6]
  2c590c:	6928      	ldr	r0, [r5, #16]
  2c590e:	1861      	adds	r1, r4, r1
  2c5910:	f124 fef0 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c5914:	2800      	cmp	r0, #0
  2c5916:	d01e      	beq.n	2c5956 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0x8a>
  2c5918:	6803      	ldr	r3, [r0, #0]
  2c591a:	59aa      	ldr	r2, [r5, r6]
  2c591c:	6ddb      	ldr	r3, [r3, #92]
  2c591e:	6911      	ldr	r1, [r2, #16]
  2c5920:	4798      	blx	r3
  2c5922:	59ab      	ldr	r3, [r5, r6]
  2c5924:	2101      	movs	r1, #1
  2c5926:	691b      	ldr	r3, [r3, #16]
  2c5928:	681a      	ldr	r2, [r3, #0]
  2c592a:	3a0c      	subs	r2, #12
  2c592c:	6812      	ldr	r2, [r2, #0]
  2c592e:	189b      	adds	r3, r3, r2
  2c5930:	685a      	ldr	r2, [r3, #4]
  2c5932:	3201      	adds	r2, #1
  2c5934:	605a      	str	r2, [r3, #4]
  2c5936:	59ab      	ldr	r3, [r5, r6]
  2c5938:	6918      	ldr	r0, [r3, #16]
  2c593a:	6803      	ldr	r3, [r0, #0]
  2c593c:	6c9b      	ldr	r3, [r3, #72]
  2c593e:	4798      	blx	r3
  2c5940:	59ab      	ldr	r3, [r5, r6]
  2c5942:	a901      	add	r1, sp, #4
  2c5944:	6918      	ldr	r0, [r3, #16]
  2c5946:	2394      	movs	r3, #148
  2c5948:	6802      	ldr	r2, [r0, #0]
  2c594a:	58d3      	ldr	r3, [r2, r3]
  2c594c:	4a11      	ldr	r2, [pc, #68]	(2c5994 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0xc8>)
  2c594e:	9201      	str	r2, [sp, #4]
  2c5950:	604a      	str	r2, [r1, #4]
  2c5952:	608a      	str	r2, [r1, #8]
  2c5954:	4798      	blx	r3
  2c5956:	2380      	movs	r3, #128
  2c5958:	58ea      	ldr	r2, [r5, r3]
  2c595a:	6315      	str	r5, [r2, #48]
  2c595c:	59e2      	ldr	r2, [r4, r7]
  2c595e:	58e9      	ldr	r1, [r5, r3]
  2c5960:	2324      	movs	r3, #36
  2c5962:	6810      	ldr	r0, [r2, #0]
  2c5964:	4a0c      	ldr	r2, [pc, #48]	(2c5998 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0xcc>)
  2c5966:	5ccb      	ldrb	r3, [r1, r3]
  2c5968:	58a2      	ldr	r2, [r4, r2]
  2c596a:	56d1      	ldrsb	r1, [r2, r3]
  2c596c:	f7d7 ff9c 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  2c5970:	e7b6      	b.n	2c58e0 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0x14>
  2c5972:	2e00      	cmp	r6, #0
  2c5974:	d0ba      	beq.n	2c58ec <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0x20>
  2c5976:	4b09      	ldr	r3, [pc, #36]	(2c599c <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0xd0>)
  2c5978:	1c31      	adds	r1, r6, #0
  2c597a:	58e3      	ldr	r3, [r4, r3]
  2c597c:	6818      	ldr	r0, [r3, #0]
  2c597e:	f001 ffc5 	bl	2c790c <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  2c5982:	2800      	cmp	r0, #0
  2c5984:	d0ac      	beq.n	2c58e0 <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0x14>
  2c5986:	e7b1      	b.n	2c58ec <_ZN6Weapon13reloadGrenadeEP11WeaponInfos+0x20>
  2c5988:	003ae2ae 	.word	0x003ae2ae
  2c598c:	000021ac 	.word	0x000021ac
  2c5990:	fff46a0c 	.word	0xfff46a0c
  2c5994:	3c23d70a 	.word	0x3c23d70a
  2c5998:	000005a4 	.word	0x000005a4
  2c599c:	00001224 	.word	0x00001224
