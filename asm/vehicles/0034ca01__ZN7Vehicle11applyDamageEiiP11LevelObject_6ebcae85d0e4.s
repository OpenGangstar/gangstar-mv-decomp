/* _ZN7Vehicle11applyDamageEiiP11LevelObject
 * Vehicle::applyDamage(int, int, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55441
 * Address: 0x0034ca01  Size: 0x1a0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55441
 * Status: analysis listing
 */

0034ca00 <_ZN7Vehicle11applyDamageEiiP11LevelObject>:
  34ca00:	b5f0      	push	{r4, r5, r6, r7, lr}
  34ca02:	465f      	mov	r7, fp
  34ca04:	4656      	mov	r6, sl
  34ca06:	464d      	mov	r5, r9
  34ca08:	4644      	mov	r4, r8
  34ca0a:	b4f0      	push	{r4, r5, r6, r7}
  34ca0c:	b083      	sub	sp, #12
  34ca0e:	9100      	str	r1, [sp, #0]
  34ca10:	4692      	mov	sl, r2
  34ca12:	6802      	ldr	r2, [r0, #0]
  34ca14:	4f5d      	ldr	r7, [pc, #372]	(34cb8c <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x18c>)
  34ca16:	4698      	mov	r8, r3
  34ca18:	2388      	movs	r3, #136
  34ca1a:	58d3      	ldr	r3, [r2, r3]
  34ca1c:	447f      	add	r7, pc
  34ca1e:	1c05      	adds	r5, r0, #0
  34ca20:	4798      	blx	r3
  34ca22:	2800      	cmp	r0, #0
  34ca24:	d117      	bne.n	34ca56 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x56>
  34ca26:	4640      	mov	r0, r8
  34ca28:	2800      	cmp	r0, #0
  34ca2a:	d01c      	beq.n	34ca66 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x66>
  34ca2c:	f750 ff08 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  34ca30:	2800      	cmp	r0, #0
  34ca32:	d018      	beq.n	34ca66 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x66>
  34ca34:	24a0      	movs	r4, #160
  34ca36:	00a4      	lsls	r4, r4, #2
  34ca38:	592b      	ldr	r3, [r5, r4]
  34ca3a:	2b00      	cmp	r3, #0
  34ca3c:	d024      	beq.n	34ca88 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x88>
  34ca3e:	f776 fe5d 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  34ca42:	592a      	ldr	r2, [r5, r4]
  34ca44:	23b3      	movs	r3, #179
  34ca46:	00db      	lsls	r3, r3, #3
  34ca48:	4644      	mov	r4, r8
  34ca4a:	58d1      	ldr	r1, [r2, r3]
  34ca4c:	58e2      	ldr	r2, [r4, r3]
  34ca4e:	f7d5 f99b 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  34ca52:	2800      	cmp	r0, #0
  34ca54:	d007      	beq.n	34ca66 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x66>
  34ca56:	2000      	movs	r0, #0
  34ca58:	b003      	add	sp, #12
  34ca5a:	bc3c      	pop	{r2, r3, r4, r5}
  34ca5c:	4690      	mov	r8, r2
  34ca5e:	4699      	mov	r9, r3
  34ca60:	46a2      	mov	sl, r4
  34ca62:	46ab      	mov	fp, r5
  34ca64:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34ca66:	26a0      	movs	r6, #160
  34ca68:	00b6      	lsls	r6, r6, #2
  34ca6a:	59a8      	ldr	r0, [r5, r6]
  34ca6c:	2800      	cmp	r0, #0
  34ca6e:	d00b      	beq.n	34ca88 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x88>
  34ca70:	6802      	ldr	r2, [r0, #0]
  34ca72:	23b8      	movs	r3, #184
  34ca74:	2100      	movs	r1, #0
  34ca76:	58d4      	ldr	r4, [r2, r3]
  34ca78:	4652      	mov	r2, sl
  34ca7a:	4643      	mov	r3, r8
  34ca7c:	47a0      	blx	r4
  34ca7e:	59a8      	ldr	r0, [r5, r6]
  34ca80:	f7bf fcf6 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  34ca84:	2800      	cmp	r0, #0
  34ca86:	d16c      	bne.n	34cb62 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x162>
  34ca88:	4e41      	ldr	r6, [pc, #260]	(34cb90 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x190>)
  34ca8a:	2182      	movs	r1, #130
  34ca8c:	00c9      	lsls	r1, r1, #3
  34ca8e:	586b      	ldr	r3, [r5, r1]
  34ca90:	59aa      	ldr	r2, [r5, r6]
  34ca92:	4293      	cmp	r3, r2
  34ca94:	d020      	beq.n	34cad8 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0xd8>
  34ca96:	1ad2      	subs	r2, r2, r3
  34ca98:	1092      	asrs	r2, r2, #2
  34ca9a:	2a00      	cmp	r2, #0
  34ca9c:	d01c      	beq.n	34cad8 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0xd8>
  34ca9e:	20b8      	movs	r0, #184
  34caa0:	9701      	str	r7, [sp, #4]
  34caa2:	2200      	movs	r2, #0
  34caa4:	2400      	movs	r4, #0
  34caa6:	4683      	mov	fp, r0
  34caa8:	4689      	mov	r9, r1
  34caaa:	1c2f      	adds	r7, r5, #0
  34caac:	0092      	lsls	r2, r2, #2
  34caae:	58d0      	ldr	r0, [r2, r3]
  34cab0:	2800      	cmp	r0, #0
  34cab2:	d006      	beq.n	34cac2 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0xc2>
  34cab4:	6803      	ldr	r3, [r0, #0]
  34cab6:	4659      	mov	r1, fp
  34cab8:	4652      	mov	r2, sl
  34caba:	585d      	ldr	r5, [r3, r1]
  34cabc:	2100      	movs	r1, #0
  34cabe:	4643      	mov	r3, r8
  34cac0:	47a8      	blx	r5
  34cac2:	4648      	mov	r0, r9
  34cac4:	583b      	ldr	r3, [r7, r0]
  34cac6:	59b9      	ldr	r1, [r7, r6]
  34cac8:	3401      	adds	r4, #1
  34caca:	1c22      	adds	r2, r4, #0
  34cacc:	1ac9      	subs	r1, r1, r3
  34cace:	1089      	asrs	r1, r1, #2
  34cad0:	42a1      	cmp	r1, r4
  34cad2:	d8eb      	bhi.n	34caac <_ZN7Vehicle11applyDamageEiiP11LevelObject+0xac>
  34cad4:	1c3d      	adds	r5, r7, #0
  34cad6:	9f01      	ldr	r7, [sp, #4]
  34cad8:	23a0      	movs	r3, #160
  34cada:	009b      	lsls	r3, r3, #2
  34cadc:	58eb      	ldr	r3, [r5, r3]
  34cade:	2b00      	cmp	r3, #0
  34cae0:	d012      	beq.n	34cb08 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x108>
  34cae2:	889a      	ldrh	r2, [r3, #4]
  34cae4:	0751      	lsls	r1, r2, #29
  34cae6:	d512      	bpl.n	34cb0e <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x10e>
  34cae8:	23e7      	movs	r3, #231
  34caea:	009b      	lsls	r3, r3, #2
  34caec:	58ea      	ldr	r2, [r5, r3]
  34caee:	9800      	ldr	r0, [sp, #0]
  34caf0:	1a12      	subs	r2, r2, r0
  34caf2:	50ea      	str	r2, [r5, r3]
  34caf4:	f7d6 fd86 	bl	323604 <_ZN4Lock11getInstanceEv>
  34caf8:	6843      	ldr	r3, [r0, #4]
  34cafa:	429d      	cmp	r5, r3
  34cafc:	d111      	bne.n	34cb22 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x122>
  34cafe:	f7d6 fd81 	bl	323604 <_ZN4Lock11getInstanceEv>
  34cb02:	f7c1 fcc7 	bl	30e494 <_ZN4Lock7animateEv>
  34cb06:	e00c      	b.n	34cb22 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x122>
  34cb08:	88aa      	ldrh	r2, [r5, #4]
  34cb0a:	0754      	lsls	r4, r2, #29
  34cb0c:	d4ec      	bmi.n	34cae8 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0xe8>
  34cb0e:	4a21      	ldr	r2, [pc, #132]	(34cb94 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x194>)
  34cb10:	58ba      	ldr	r2, [r7, r2]
  34cb12:	6811      	ldr	r1, [r2, #0]
  34cb14:	1d0a      	adds	r2, r1, #4
  34cb16:	1e48      	subs	r0, r1, #1
  34cb18:	4181      	sbcs	r1, r0
  34cb1a:	4249      	negs	r1, r1
  34cb1c:	400a      	ands	r2, r1
  34cb1e:	429a      	cmp	r2, r3
  34cb20:	d0e2      	beq.n	34cae8 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0xe8>
  34cb22:	23e7      	movs	r3, #231
  34cb24:	009b      	lsls	r3, r3, #2
  34cb26:	58eb      	ldr	r3, [r5, r3]
  34cb28:	2b00      	cmp	r3, #0
  34cb2a:	dd01      	ble.n	34cb30 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x130>
  34cb2c:	2001      	movs	r0, #1
  34cb2e:	e793      	b.n	34ca58 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x58>
  34cb30:	4b18      	ldr	r3, [pc, #96]	(34cb94 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x194>)
  34cb32:	58fb      	ldr	r3, [r7, r3]
  34cb34:	681a      	ldr	r2, [r3, #0]
  34cb36:	1d13      	adds	r3, r2, #4
  34cb38:	1e51      	subs	r1, r2, #1
  34cb3a:	418a      	sbcs	r2, r1
  34cb3c:	4252      	negs	r2, r2
  34cb3e:	4013      	ands	r3, r2
  34cb40:	4543      	cmp	r3, r8
  34cb42:	d1f3      	bne.n	34cb2c <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x12c>
  34cb44:	69eb      	ldr	r3, [r5, #28]
  34cb46:	2b00      	cmp	r3, #0
  34cb48:	d1f0      	bne.n	34cb2c <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x12c>
  34cb4a:	1c28      	adds	r0, r5, #0
  34cb4c:	f751 fd18 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  34cb50:	2800      	cmp	r0, #0
  34cb52:	d113      	bne.n	34cb7c <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x17c>
  34cb54:	f73b fd62 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  34cb58:	2101      	movs	r1, #1
  34cb5a:	f77d fa21 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  34cb5e:	2001      	movs	r0, #1
  34cb60:	e77a      	b.n	34ca58 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x58>
  34cb62:	4b0d      	ldr	r3, [pc, #52]	(34cb98 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x198>)
  34cb64:	2100      	movs	r1, #0
  34cb66:	58fb      	ldr	r3, [r7, r3]
  34cb68:	6818      	ldr	r0, [r3, #0]
  34cb6a:	f769 f801 	bl	2b5b70 <_ZN11CHudManager10pokeCarBarEb>
  34cb6e:	4b0b      	ldr	r3, [pc, #44]	(34cb9c <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x19c>)
  34cb70:	9900      	ldr	r1, [sp, #0]
  34cb72:	58fb      	ldr	r3, [r7, r3]
  34cb74:	6818      	ldr	r0, [r3, #0]
  34cb76:	f780 fb6d 	bl	2cd254 <_ZN18AchievementManager12recordDamageEi>
  34cb7a:	e785      	b.n	34ca88 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x88>
  34cb7c:	f73b fd4e 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  34cb80:	2102      	movs	r1, #2
  34cb82:	f77d fa0d 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  34cb86:	2001      	movs	r0, #1
  34cb88:	e766      	b.n	34ca58 <_ZN7Vehicle11applyDamageEiiP11LevelObject+0x58>
  34cb8a:	46c0      	nop			(mov r8, r8)
  34cb8c:	00327168 	.word	0x00327168
  34cb90:	00000414 	.word	0x00000414
  34cb94:	00002844 	.word	0x00002844
  34cb98:	000034a4 	.word	0x000034a4
  34cb9c:	00000950 	.word	0x00000950
