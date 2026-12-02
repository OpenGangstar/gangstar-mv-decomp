/* _ZN9Character12reloadWeaponEv
 * Character::reloadWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48256
 * Address: 0x00316b31  Size: 0x240
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48256
 * Status: analysis listing
 */

00316b30 <_ZN9Character12reloadWeaponEv>:
  316b30:	b5f0      	push	{r4, r5, r6, r7, lr}
  316b32:	4647      	mov	r7, r8
  316b34:	b480      	push	{r7}
  316b36:	6902      	ldr	r2, [r0, #16]
  316b38:	b084      	sub	sp, #16
  316b3a:	1c04      	adds	r4, r0, #0
  316b3c:	2a00      	cmp	r2, #0
  316b3e:	d004      	beq.n	316b4a <_ZN9Character12reloadWeaponEv+0x1a>
  316b40:	238e      	movs	r3, #142
  316b42:	005b      	lsls	r3, r3, #1
  316b44:	58d3      	ldr	r3, [r2, r3]
  316b46:	07da      	lsls	r2, r3, #31
  316b48:	d41b      	bmi.n	316b82 <_ZN9Character12reloadWeaponEv+0x52>
  316b4a:	6823      	ldr	r3, [r4, #0]
  316b4c:	259e      	movs	r5, #158
  316b4e:	006d      	lsls	r5, r5, #1
  316b50:	595b      	ldr	r3, [r3, r5]
  316b52:	1c20      	adds	r0, r4, #0
  316b54:	4798      	blx	r3
  316b56:	6822      	ldr	r2, [r4, #0]
  316b58:	23a0      	movs	r3, #160
  316b5a:	005b      	lsls	r3, r3, #1
  316b5c:	58d3      	ldr	r3, [r2, r3]
  316b5e:	1c06      	adds	r6, r0, #0
  316b60:	1c20      	adds	r0, r4, #0
  316b62:	4798      	blx	r3
  316b64:	1c01      	adds	r1, r0, #0
  316b66:	1c30      	adds	r0, r6, #0
  316b68:	f7ae ff8e 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  316b6c:	6823      	ldr	r3, [r4, #0]
  316b6e:	1c20      	adds	r0, r4, #0
  316b70:	595b      	ldr	r3, [r3, r5]
  316b72:	4798      	blx	r3
  316b74:	1c21      	adds	r1, r4, #0
  316b76:	f7b0 f94f 	bl	2c6e18 <_ZN6Weapon15playReloadSoundEP9Character>
  316b7a:	b004      	add	sp, #16
  316b7c:	bc04      	pop	{r2}
  316b7e:	4690      	mov	r8, r2
  316b80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  316b82:	1c06      	adds	r6, r0, #0
  316b84:	362c      	adds	r6, #44
  316b86:	1c30      	adds	r0, r6, #0
  316b88:	2179      	movs	r1, #121
  316b8a:	f01e fd45 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  316b8e:	2800      	cmp	r0, #0
  316b90:	d1f3      	bne.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316b92:	1c20      	adds	r0, r4, #0
  316b94:	f777 fddc 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  316b98:	2800      	cmp	r0, #0
  316b9a:	d000      	beq.n	316b9e <_ZN9Character12reloadWeaponEv+0x6e>
  316b9c:	e087      	b.n	316cae <_ZN9Character12reloadWeaponEv+0x17e>
  316b9e:	6823      	ldr	r3, [r4, #0]
  316ba0:	259e      	movs	r5, #158
  316ba2:	006d      	lsls	r5, r5, #1
  316ba4:	595b      	ldr	r3, [r3, r5]
  316ba6:	1c20      	adds	r0, r4, #0
  316ba8:	4798      	blx	r3
  316baa:	2800      	cmp	r0, #0
  316bac:	d036      	beq.n	316c1c <_ZN9Character12reloadWeaponEv+0xec>
  316bae:	6823      	ldr	r3, [r4, #0]
  316bb0:	1c20      	adds	r0, r4, #0
  316bb2:	595b      	ldr	r3, [r3, r5]
  316bb4:	4798      	blx	r3
  316bb6:	f7ae fd23 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  316bba:	2800      	cmp	r0, #0
  316bbc:	d02e      	beq.n	316c1c <_ZN9Character12reloadWeaponEv+0xec>
  316bbe:	6823      	ldr	r3, [r4, #0]
  316bc0:	1c20      	adds	r0, r4, #0
  316bc2:	27a0      	movs	r7, #160
  316bc4:	595b      	ldr	r3, [r3, r5]
  316bc6:	4798      	blx	r3
  316bc8:	6823      	ldr	r3, [r4, #0]
  316bca:	007f      	lsls	r7, r7, #1
  316bcc:	4680      	mov	r8, r0
  316bce:	59db      	ldr	r3, [r3, r7]
  316bd0:	1c20      	adds	r0, r4, #0
  316bd2:	4798      	blx	r3
  316bd4:	1c01      	adds	r1, r0, #0
  316bd6:	4640      	mov	r0, r8
  316bd8:	f7ae ff56 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  316bdc:	6823      	ldr	r3, [r4, #0]
  316bde:	1c20      	adds	r0, r4, #0
  316be0:	595b      	ldr	r3, [r3, r5]
  316be2:	4798      	blx	r3
  316be4:	f7ae fc9e 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  316be8:	280c      	cmp	r0, #12
  316bea:	d100      	bne.n	316bee <_ZN9Character12reloadWeaponEv+0xbe>
  316bec:	e081      	b.n	316cf2 <_ZN9Character12reloadWeaponEv+0x1c2>
  316bee:	6823      	ldr	r3, [r4, #0]
  316bf0:	1c20      	adds	r0, r4, #0
  316bf2:	595b      	ldr	r3, [r3, r5]
  316bf4:	4798      	blx	r3
  316bf6:	6823      	ldr	r3, [r4, #0]
  316bf8:	1c05      	adds	r5, r0, #0
  316bfa:	1c20      	adds	r0, r4, #0
  316bfc:	59db      	ldr	r3, [r3, r7]
  316bfe:	4798      	blx	r3
  316c00:	1c01      	adds	r1, r0, #0
  316c02:	1c28      	adds	r0, r5, #0
  316c04:	f7ae fdf8 	bl	2c57f8 <_ZN6Weapon13reloadMolotovEP11WeaponInfos>
  316c08:	f76b fbfe 	bl	282408 <_ZN11Application11GetInstanceEv>
  316c0c:	4b53      	ldr	r3, [pc, #332]	(316d5c <_ZN9Character12reloadWeaponEv+0x22c>)
  316c0e:	58c3      	ldr	r3, [r0, r3]
  316c10:	6a18      	ldr	r0, [r3, #32]
  316c12:	6803      	ldr	r3, [r0, #0]
  316c14:	691b      	ldr	r3, [r3, #16]
  316c16:	4798      	blx	r3
  316c18:	4b51      	ldr	r3, [pc, #324]	(316d60 <_ZN9Character12reloadWeaponEv+0x230>)
  316c1a:	50e0      	str	r0, [r4, r3]
  316c1c:	6822      	ldr	r2, [r4, #0]
  316c1e:	2388      	movs	r3, #136
  316c20:	005b      	lsls	r3, r3, #1
  316c22:	58d3      	ldr	r3, [r2, r3]
  316c24:	1c20      	adds	r0, r4, #0
  316c26:	4798      	blx	r3
  316c28:	2800      	cmp	r0, #0
  316c2a:	d170      	bne.n	316d0e <_ZN9Character12reloadWeaponEv+0x1de>
  316c2c:	6822      	ldr	r2, [r4, #0]
  316c2e:	2388      	movs	r3, #136
  316c30:	005b      	lsls	r3, r3, #1
  316c32:	58d3      	ldr	r3, [r2, r3]
  316c34:	1c20      	adds	r0, r4, #0
  316c36:	4798      	blx	r3
  316c38:	2800      	cmp	r0, #0
  316c3a:	d100      	bne.n	316c3e <_ZN9Character12reloadWeaponEv+0x10e>
  316c3c:	e086      	b.n	316d4c <_ZN9Character12reloadWeaponEv+0x21c>
  316c3e:	6822      	ldr	r2, [r4, #0]
  316c40:	23ba      	movs	r3, #186
  316c42:	005b      	lsls	r3, r3, #1
  316c44:	58d3      	ldr	r3, [r2, r3]
  316c46:	1c20      	adds	r0, r4, #0
  316c48:	4798      	blx	r3
  316c4a:	1e05      	subs	r5, r0, #0
  316c4c:	d148      	bne.n	316ce0 <_ZN9Character12reloadWeaponEv+0x1b0>
  316c4e:	f788 fafd 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  316c52:	1c31      	adds	r1, r6, #0
  316c54:	2279      	movs	r2, #121
  316c56:	f019 f8d3 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  316c5a:	2800      	cmp	r0, #0
  316c5c:	dc00      	bgt.n	316c60 <_ZN9Character12reloadWeaponEv+0x130>
  316c5e:	e78c      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316c60:	4b40      	ldr	r3, [pc, #256]	(316d64 <_ZN9Character12reloadWeaponEv+0x234>)
  316c62:	6822      	ldr	r2, [r4, #0]
  316c64:	2106      	movs	r1, #6
  316c66:	2601      	movs	r6, #1
  316c68:	54e6      	strb	r6, [r4, r3]
  316c6a:	9100      	str	r1, [sp, #0]
  316c6c:	23c4      	movs	r3, #196
  316c6e:	217d      	movs	r1, #125
  316c70:	9101      	str	r1, [sp, #4]
  316c72:	005b      	lsls	r3, r3, #1
  316c74:	9502      	str	r5, [sp, #8]
  316c76:	58d5      	ldr	r5, [r2, r3]
  316c78:	22fe      	movs	r2, #254
  316c7a:	2179      	movs	r1, #121
  316c7c:	0592      	lsls	r2, r2, #22
  316c7e:	2300      	movs	r3, #0
  316c80:	1c20      	adds	r0, r4, #0
  316c82:	47a8      	blx	r5
  316c84:	6822      	ldr	r2, [r4, #0]
  316c86:	239e      	movs	r3, #158
  316c88:	005b      	lsls	r3, r3, #1
  316c8a:	58d3      	ldr	r3, [r2, r3]
  316c8c:	1c20      	adds	r0, r4, #0
  316c8e:	4798      	blx	r3
  316c90:	1c21      	adds	r1, r4, #0
  316c92:	f7b0 f8c1 	bl	2c6e18 <_ZN6Weapon15playReloadSoundEP9Character>
  316c96:	6822      	ldr	r2, [r4, #0]
  316c98:	2388      	movs	r3, #136
  316c9a:	005b      	lsls	r3, r3, #1
  316c9c:	58d3      	ldr	r3, [r2, r3]
  316c9e:	1c20      	adds	r0, r4, #0
  316ca0:	4798      	blx	r3
  316ca2:	2800      	cmp	r0, #0
  316ca4:	d100      	bne.n	316ca8 <_ZN9Character12reloadWeaponEv+0x178>
  316ca6:	e768      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316ca8:	4b2f      	ldr	r3, [pc, #188]	(316d68 <_ZN9Character12reloadWeaponEv+0x238>)
  316caa:	54e6      	strb	r6, [r4, r3]
  316cac:	e765      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316cae:	6823      	ldr	r3, [r4, #0]
  316cb0:	259e      	movs	r5, #158
  316cb2:	006d      	lsls	r5, r5, #1
  316cb4:	595b      	ldr	r3, [r3, r5]
  316cb6:	1c20      	adds	r0, r4, #0
  316cb8:	4798      	blx	r3
  316cba:	2800      	cmp	r0, #0
  316cbc:	d100      	bne.n	316cc0 <_ZN9Character12reloadWeaponEv+0x190>
  316cbe:	e76e      	b.n	316b9e <_ZN9Character12reloadWeaponEv+0x6e>
  316cc0:	6823      	ldr	r3, [r4, #0]
  316cc2:	1c20      	adds	r0, r4, #0
  316cc4:	595b      	ldr	r3, [r3, r5]
  316cc6:	4798      	blx	r3
  316cc8:	6822      	ldr	r2, [r4, #0]
  316cca:	23a0      	movs	r3, #160
  316ccc:	005b      	lsls	r3, r3, #1
  316cce:	1c05      	adds	r5, r0, #0
  316cd0:	58d3      	ldr	r3, [r2, r3]
  316cd2:	1c20      	adds	r0, r4, #0
  316cd4:	4798      	blx	r3
  316cd6:	1c01      	adds	r1, r0, #0
  316cd8:	1c28      	adds	r0, r5, #0
  316cda:	f7ae fed5 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  316cde:	e74c      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316ce0:	f76b fb92 	bl	282408 <_ZN11Application11GetInstanceEv>
  316ce4:	4b21      	ldr	r3, [pc, #132]	(316d6c <_ZN9Character12reloadWeaponEv+0x23c>)
  316ce6:	2101      	movs	r1, #1
  316ce8:	2200      	movs	r2, #0
  316cea:	58c0      	ldr	r0, [r0, r3]
  316cec:	f7aa fac2 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  316cf0:	e743      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316cf2:	6823      	ldr	r3, [r4, #0]
  316cf4:	1c20      	adds	r0, r4, #0
  316cf6:	595b      	ldr	r3, [r3, r5]
  316cf8:	4798      	blx	r3
  316cfa:	6823      	ldr	r3, [r4, #0]
  316cfc:	1c05      	adds	r5, r0, #0
  316cfe:	1c20      	adds	r0, r4, #0
  316d00:	59db      	ldr	r3, [r3, r7]
  316d02:	4798      	blx	r3
  316d04:	1c01      	adds	r1, r0, #0
  316d06:	1c28      	adds	r0, r5, #0
  316d08:	f7ae fde0 	bl	2c58cc <_ZN6Weapon13reloadGrenadeEP11WeaponInfos>
  316d0c:	e77c      	b.n	316c08 <_ZN9Character12reloadWeaponEv+0xd8>
  316d0e:	1c20      	adds	r0, r4, #0
  316d10:	f7f6 fe56 	bl	30d9c0 <_ZNK9Character13isBehindCoverEv>
  316d14:	2800      	cmp	r0, #0
  316d16:	d189      	bne.n	316c2c <_ZN9Character12reloadWeaponEv+0xfc>
  316d18:	1c30      	adds	r0, r6, #0
  316d1a:	f01d ff55 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  316d1e:	2800      	cmp	r0, #0
  316d20:	d184      	bne.n	316c2c <_ZN9Character12reloadWeaponEv+0xfc>
  316d22:	6823      	ldr	r3, [r4, #0]
  316d24:	259e      	movs	r5, #158
  316d26:	006d      	lsls	r5, r5, #1
  316d28:	595b      	ldr	r3, [r3, r5]
  316d2a:	1c20      	adds	r0, r4, #0
  316d2c:	4798      	blx	r3
  316d2e:	f7ae fbf9 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  316d32:	280e      	cmp	r0, #14
  316d34:	d000      	beq.n	316d38 <_ZN9Character12reloadWeaponEv+0x208>
  316d36:	e720      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316d38:	6823      	ldr	r3, [r4, #0]
  316d3a:	1c20      	adds	r0, r4, #0
  316d3c:	595b      	ldr	r3, [r3, r5]
  316d3e:	4798      	blx	r3
  316d40:	f7ae fbf0 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  316d44:	280f      	cmp	r0, #15
  316d46:	d000      	beq.n	316d4a <_ZN9Character12reloadWeaponEv+0x21a>
  316d48:	e717      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316d4a:	e76f      	b.n	316c2c <_ZN9Character12reloadWeaponEv+0xfc>
  316d4c:	1c30      	adds	r0, r6, #0
  316d4e:	f01d ff41 	bl	334bd4 <_ZNK17CharacterAnimator19isSubAnimationEndedEv>
  316d52:	2800      	cmp	r0, #0
  316d54:	d100      	bne.n	316d58 <_ZN9Character12reloadWeaponEv+0x228>
  316d56:	e710      	b.n	316b7a <_ZN9Character12reloadWeaponEv+0x4a>
  316d58:	e771      	b.n	316c3e <_ZN9Character12reloadWeaponEv+0x10e>
  316d5a:	46c0      	nop			(mov r8, r8)
  316d5c:	000179bc 	.word	0x000179bc
  316d60:	00000684 	.word	0x00000684
  316d64:	000003d5 	.word	0x000003d5
  316d68:	000006ad 	.word	0x000006ad
  316d6c:	000179e4 	.word	0x000179e4
