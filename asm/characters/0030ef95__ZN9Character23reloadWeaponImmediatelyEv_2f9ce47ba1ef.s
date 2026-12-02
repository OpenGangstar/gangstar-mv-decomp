/* _ZN9Character23reloadWeaponImmediatelyEv
 * Character::reloadWeaponImmediately()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47197
 * Address: 0x0030ef95  Size: 0x188
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47197
 * Status: analysis listing
 */

0030ef94 <_ZN9Character23reloadWeaponImmediatelyEv>:
  30ef94:	b5f0      	push	{r4, r5, r6, r7, lr}
  30ef96:	4647      	mov	r7, r8
  30ef98:	b480      	push	{r7}
  30ef9a:	6803      	ldr	r3, [r0, #0]
  30ef9c:	259e      	movs	r5, #158
  30ef9e:	006d      	lsls	r5, r5, #1
  30efa0:	b084      	sub	sp, #16
  30efa2:	595b      	ldr	r3, [r3, r5]
  30efa4:	1c04      	adds	r4, r0, #0
  30efa6:	4798      	blx	r3
  30efa8:	6823      	ldr	r3, [r4, #0]
  30efaa:	26a0      	movs	r6, #160
  30efac:	0076      	lsls	r6, r6, #1
  30efae:	1c07      	adds	r7, r0, #0
  30efb0:	599b      	ldr	r3, [r3, r6]
  30efb2:	1c20      	adds	r0, r4, #0
  30efb4:	4798      	blx	r3
  30efb6:	1c01      	adds	r1, r0, #0
  30efb8:	1c38      	adds	r0, r7, #0
  30efba:	f7b6 fd43 	bl	2c5a44 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  30efbe:	2800      	cmp	r0, #0
  30efc0:	d00f      	beq.n	30efe2 <_ZN9Character23reloadWeaponImmediatelyEv+0x4e>
  30efc2:	6922      	ldr	r2, [r4, #16]
  30efc4:	2a00      	cmp	r2, #0
  30efc6:	d010      	beq.n	30efea <_ZN9Character23reloadWeaponImmediatelyEv+0x56>
  30efc8:	238e      	movs	r3, #142
  30efca:	005b      	lsls	r3, r3, #1
  30efcc:	58d3      	ldr	r3, [r2, r3]
  30efce:	07da      	lsls	r2, r3, #31
  30efd0:	d50b      	bpl.n	30efea <_ZN9Character23reloadWeaponImmediatelyEv+0x56>
  30efd2:	1c27      	adds	r7, r4, #0
  30efd4:	372c      	adds	r7, #44
  30efd6:	1c38      	adds	r0, r7, #0
  30efd8:	2179      	movs	r1, #121
  30efda:	f026 fb1d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30efde:	2800      	cmp	r0, #0
  30efe0:	d01c      	beq.n	30f01c <_ZN9Character23reloadWeaponImmediatelyEv+0x88>
  30efe2:	b004      	add	sp, #16
  30efe4:	bc04      	pop	{r2}
  30efe6:	4690      	mov	r8, r2
  30efe8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30efea:	6823      	ldr	r3, [r4, #0]
  30efec:	259e      	movs	r5, #158
  30efee:	006d      	lsls	r5, r5, #1
  30eff0:	595b      	ldr	r3, [r3, r5]
  30eff2:	1c20      	adds	r0, r4, #0
  30eff4:	4798      	blx	r3
  30eff6:	6822      	ldr	r2, [r4, #0]
  30eff8:	23a0      	movs	r3, #160
  30effa:	005b      	lsls	r3, r3, #1
  30effc:	58d3      	ldr	r3, [r2, r3]
  30effe:	1c06      	adds	r6, r0, #0
  30f000:	1c20      	adds	r0, r4, #0
  30f002:	4798      	blx	r3
  30f004:	1c01      	adds	r1, r0, #0
  30f006:	1c30      	adds	r0, r6, #0
  30f008:	f7b6 fd3e 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  30f00c:	6823      	ldr	r3, [r4, #0]
  30f00e:	1c20      	adds	r0, r4, #0
  30f010:	595b      	ldr	r3, [r3, r5]
  30f012:	4798      	blx	r3
  30f014:	1c21      	adds	r1, r4, #0
  30f016:	f7b7 feff 	bl	2c6e18 <_ZN6Weapon15playReloadSoundEP9Character>
  30f01a:	e7e2      	b.n	30efe2 <_ZN9Character23reloadWeaponImmediatelyEv+0x4e>
  30f01c:	6823      	ldr	r3, [r4, #0]
  30f01e:	1c20      	adds	r0, r4, #0
  30f020:	595b      	ldr	r3, [r3, r5]
  30f022:	4798      	blx	r3
  30f024:	2800      	cmp	r0, #0
  30f026:	d033      	beq.n	30f090 <_ZN9Character23reloadWeaponImmediatelyEv+0xfc>
  30f028:	6823      	ldr	r3, [r4, #0]
  30f02a:	1c20      	adds	r0, r4, #0
  30f02c:	595b      	ldr	r3, [r3, r5]
  30f02e:	4798      	blx	r3
  30f030:	f7b6 fae6 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  30f034:	2800      	cmp	r0, #0
  30f036:	d02b      	beq.n	30f090 <_ZN9Character23reloadWeaponImmediatelyEv+0xfc>
  30f038:	6823      	ldr	r3, [r4, #0]
  30f03a:	1c20      	adds	r0, r4, #0
  30f03c:	595b      	ldr	r3, [r3, r5]
  30f03e:	4798      	blx	r3
  30f040:	6823      	ldr	r3, [r4, #0]
  30f042:	4680      	mov	r8, r0
  30f044:	1c20      	adds	r0, r4, #0
  30f046:	599b      	ldr	r3, [r3, r6]
  30f048:	4798      	blx	r3
  30f04a:	1c01      	adds	r1, r0, #0
  30f04c:	4640      	mov	r0, r8
  30f04e:	f7b6 fd1b 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  30f052:	6823      	ldr	r3, [r4, #0]
  30f054:	1c20      	adds	r0, r4, #0
  30f056:	595b      	ldr	r3, [r3, r5]
  30f058:	4798      	blx	r3
  30f05a:	f7b6 fa63 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  30f05e:	280c      	cmp	r0, #12
  30f060:	d046      	beq.n	30f0f0 <_ZN9Character23reloadWeaponImmediatelyEv+0x15c>
  30f062:	6823      	ldr	r3, [r4, #0]
  30f064:	1c20      	adds	r0, r4, #0
  30f066:	595b      	ldr	r3, [r3, r5]
  30f068:	4798      	blx	r3
  30f06a:	6823      	ldr	r3, [r4, #0]
  30f06c:	1c05      	adds	r5, r0, #0
  30f06e:	1c20      	adds	r0, r4, #0
  30f070:	599b      	ldr	r3, [r3, r6]
  30f072:	4798      	blx	r3
  30f074:	1c01      	adds	r1, r0, #0
  30f076:	1c28      	adds	r0, r5, #0
  30f078:	f7b6 fbbe 	bl	2c57f8 <_ZN6Weapon13reloadMolotovEP11WeaponInfos>
  30f07c:	f773 f9c4 	bl	282408 <_ZN11Application11GetInstanceEv>
  30f080:	4b22      	ldr	r3, [pc, #136]	(30f10c <_ZN9Character23reloadWeaponImmediatelyEv+0x178>)
  30f082:	58c3      	ldr	r3, [r0, r3]
  30f084:	6a18      	ldr	r0, [r3, #32]
  30f086:	6803      	ldr	r3, [r0, #0]
  30f088:	691b      	ldr	r3, [r3, #16]
  30f08a:	4798      	blx	r3
  30f08c:	4b20      	ldr	r3, [pc, #128]	(30f110 <_ZN9Character23reloadWeaponImmediatelyEv+0x17c>)
  30f08e:	50e0      	str	r0, [r4, r3]
  30f090:	f790 f8dc 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f094:	1c39      	adds	r1, r7, #0
  30f096:	2279      	movs	r2, #121
  30f098:	f020 feb2 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30f09c:	2800      	cmp	r0, #0
  30f09e:	dda0      	ble.n	30efe2 <_ZN9Character23reloadWeaponImmediatelyEv+0x4e>
  30f0a0:	4b1c      	ldr	r3, [pc, #112]	(30f114 <_ZN9Character23reloadWeaponImmediatelyEv+0x180>)
  30f0a2:	2106      	movs	r1, #6
  30f0a4:	6822      	ldr	r2, [r4, #0]
  30f0a6:	9100      	str	r1, [sp, #0]
  30f0a8:	2501      	movs	r5, #1
  30f0aa:	217d      	movs	r1, #125
  30f0ac:	54e5      	strb	r5, [r4, r3]
  30f0ae:	9101      	str	r1, [sp, #4]
  30f0b0:	23c4      	movs	r3, #196
  30f0b2:	2100      	movs	r1, #0
  30f0b4:	9102      	str	r1, [sp, #8]
  30f0b6:	005b      	lsls	r3, r3, #1
  30f0b8:	58d6      	ldr	r6, [r2, r3]
  30f0ba:	22fe      	movs	r2, #254
  30f0bc:	2179      	movs	r1, #121
  30f0be:	0592      	lsls	r2, r2, #22
  30f0c0:	2300      	movs	r3, #0
  30f0c2:	1c20      	adds	r0, r4, #0
  30f0c4:	47b0      	blx	r6
  30f0c6:	6822      	ldr	r2, [r4, #0]
  30f0c8:	239e      	movs	r3, #158
  30f0ca:	005b      	lsls	r3, r3, #1
  30f0cc:	58d3      	ldr	r3, [r2, r3]
  30f0ce:	1c20      	adds	r0, r4, #0
  30f0d0:	4798      	blx	r3
  30f0d2:	1c21      	adds	r1, r4, #0
  30f0d4:	f7b7 fea0 	bl	2c6e18 <_ZN6Weapon15playReloadSoundEP9Character>
  30f0d8:	6822      	ldr	r2, [r4, #0]
  30f0da:	2388      	movs	r3, #136
  30f0dc:	005b      	lsls	r3, r3, #1
  30f0de:	58d3      	ldr	r3, [r2, r3]
  30f0e0:	1c20      	adds	r0, r4, #0
  30f0e2:	4798      	blx	r3
  30f0e4:	2800      	cmp	r0, #0
  30f0e6:	d100      	bne.n	30f0ea <_ZN9Character23reloadWeaponImmediatelyEv+0x156>
  30f0e8:	e77b      	b.n	30efe2 <_ZN9Character23reloadWeaponImmediatelyEv+0x4e>
  30f0ea:	4b0b      	ldr	r3, [pc, #44]	(30f118 <_ZN9Character23reloadWeaponImmediatelyEv+0x184>)
  30f0ec:	54e5      	strb	r5, [r4, r3]
  30f0ee:	e778      	b.n	30efe2 <_ZN9Character23reloadWeaponImmediatelyEv+0x4e>
  30f0f0:	6823      	ldr	r3, [r4, #0]
  30f0f2:	1c20      	adds	r0, r4, #0
  30f0f4:	595b      	ldr	r3, [r3, r5]
  30f0f6:	4798      	blx	r3
  30f0f8:	6823      	ldr	r3, [r4, #0]
  30f0fa:	1c05      	adds	r5, r0, #0
  30f0fc:	1c20      	adds	r0, r4, #0
  30f0fe:	599b      	ldr	r3, [r3, r6]
  30f100:	4798      	blx	r3
  30f102:	1c01      	adds	r1, r0, #0
  30f104:	1c28      	adds	r0, r5, #0
  30f106:	f7b6 fbe1 	bl	2c58cc <_ZN6Weapon13reloadGrenadeEP11WeaponInfos>
  30f10a:	e7b7      	b.n	30f07c <_ZN9Character23reloadWeaponImmediatelyEv+0xe8>
  30f10c:	000179bc 	.word	0x000179bc
  30f110:	00000684 	.word	0x00000684
  30f114:	000003d5 	.word	0x000003d5
  30f118:	000006ad 	.word	0x000006ad
