/* _ZN9Character8onCombatEv
 * Character::onCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49465
 * Address: 0x0030d7ed  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49465
 * Status: analysis listing
 */

0030d7ec <_ZN9Character8onCombatEv>:
  30d7ec:	b570      	push	{r4, r5, r6, lr}
  30d7ee:	4d1d      	ldr	r5, [pc, #116]	(30d864 <_ZN9Character8onCombatEv+0x78>)
  30d7f0:	1c04      	adds	r4, r0, #0
  30d7f2:	5943      	ldr	r3, [r0, r5]
  30d7f4:	2b00      	cmp	r3, #0
  30d7f6:	d018      	beq.n	30d82a <_ZN9Character8onCombatEv+0x3e>
  30d7f8:	6802      	ldr	r2, [r0, #0]
  30d7fa:	239e      	movs	r3, #158
  30d7fc:	005b      	lsls	r3, r3, #1
  30d7fe:	58d3      	ldr	r3, [r2, r3]
  30d800:	4798      	blx	r3
  30d802:	f7b7 fe8f 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  30d806:	280f      	cmp	r0, #15
  30d808:	d00f      	beq.n	30d82a <_ZN9Character8onCombatEv+0x3e>
  30d80a:	f774 fdfd 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d80e:	4b16      	ldr	r3, [pc, #88]	(30d868 <_ZN9Character8onCombatEv+0x7c>)
  30d810:	58c3      	ldr	r3, [r0, r3]
  30d812:	6a18      	ldr	r0, [r3, #32]
  30d814:	6803      	ldr	r3, [r0, #0]
  30d816:	691b      	ldr	r3, [r3, #16]
  30d818:	4798      	blx	r3
  30d81a:	23d4      	movs	r3, #212
  30d81c:	00db      	lsls	r3, r3, #3
  30d81e:	58e3      	ldr	r3, [r4, r3]
  30d820:	4a12      	ldr	r2, [pc, #72]	(30d86c <_ZN9Character8onCombatEv+0x80>)
  30d822:	1c06      	adds	r6, r0, #0
  30d824:	189b      	adds	r3, r3, r2
  30d826:	4298      	cmp	r0, r3
  30d828:	d200      	bcs.n	30d82c <_ZN9Character8onCombatEv+0x40>
  30d82a:	bd70      	pop	{r4, r5, r6, pc}
  30d82c:	5960      	ldr	r0, [r4, r5]
  30d82e:	f790 fea7 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  30d832:	2800      	cmp	r0, #0
  30d834:	d007      	beq.n	30d846 <_ZN9Character8onCombatEv+0x5a>
  30d836:	1c20      	adds	r0, r4, #0
  30d838:	2112      	movs	r1, #18
  30d83a:	f7ff feb9 	bl	30d5b0 <_ZN9Character5shoutEi>
  30d83e:	23d4      	movs	r3, #212
  30d840:	00db      	lsls	r3, r3, #3
  30d842:	50e6      	str	r6, [r4, r3]
  30d844:	e7f1      	b.n	30d82a <_ZN9Character8onCombatEv+0x3e>
  30d846:	5960      	ldr	r0, [r4, r5]
  30d848:	f790 fe8e 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  30d84c:	2800      	cmp	r0, #0
  30d84e:	d004      	beq.n	30d85a <_ZN9Character8onCombatEv+0x6e>
  30d850:	1c20      	adds	r0, r4, #0
  30d852:	2113      	movs	r1, #19
  30d854:	f7ff feac 	bl	30d5b0 <_ZN9Character5shoutEi>
  30d858:	e7f1      	b.n	30d83e <_ZN9Character8onCombatEv+0x52>
  30d85a:	1c20      	adds	r0, r4, #0
  30d85c:	2107      	movs	r1, #7
  30d85e:	f7ff fea7 	bl	30d5b0 <_ZN9Character5shoutEi>
  30d862:	e7ec      	b.n	30d83e <_ZN9Character8onCombatEv+0x52>
  30d864:	0000064c 	.word	0x0000064c
  30d868:	000179bc 	.word	0x000179bc
  30d86c:	00002710 	.word	0x00002710
