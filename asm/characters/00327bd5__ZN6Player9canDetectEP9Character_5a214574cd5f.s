/* _ZN6Player9canDetectEP9Character
 * Player::canDetect(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72296
 * Address: 0x00327bd5  Size: 0x230
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72296
 * Status: analysis listing
 */

00327bd4 <_ZN6Player9canDetectEP9Character>:
  327bd4:	b5f0      	push	{r4, r5, r6, r7, lr}
  327bd6:	465f      	mov	r7, fp
  327bd8:	4656      	mov	r6, sl
  327bda:	464d      	mov	r5, r9
  327bdc:	4644      	mov	r4, r8
  327bde:	b4f0      	push	{r4, r5, r6, r7}
  327be0:	4d84      	ldr	r5, [pc, #528]	(327df4 <_ZN6Player9canDetectEP9Character+0x220>)
  327be2:	1d07      	adds	r7, r0, #4
  327be4:	1c04      	adds	r4, r0, #0
  327be6:	b08f      	sub	sp, #60
  327be8:	1c38      	adds	r0, r7, #0
  327bea:	447d      	add	r5, pc
  327bec:	1c0e      	adds	r6, r1, #0
  327bee:	f7e4 fc3f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  327bf2:	2800      	cmp	r0, #0
  327bf4:	d160      	bne.n	327cb8 <_ZN6Player9canDetectEP9Character+0xe4>
  327bf6:	4d80      	ldr	r5, [pc, #512]	(327df8 <_ZN6Player9canDetectEP9Character+0x224>)
  327bf8:	5960      	ldr	r0, [r4, r5]
  327bfa:	2800      	cmp	r0, #0
  327bfc:	d051      	beq.n	327ca2 <_ZN6Player9canDetectEP9Character+0xce>
  327bfe:	f775 fe1f 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  327c02:	2800      	cmp	r0, #0
  327c04:	d04d      	beq.n	327ca2 <_ZN6Player9canDetectEP9Character+0xce>
  327c06:	5963      	ldr	r3, [r4, r5]
  327c08:	4a7c      	ldr	r2, [pc, #496]	(327dfc <_ZN6Player9canDetectEP9Character+0x228>)
  327c0a:	5899      	ldr	r1, [r3, r2]
  327c0c:	428e      	cmp	r6, r1
  327c0e:	d100      	bne.n	327c12 <_ZN6Player9canDetectEP9Character+0x3e>
  327c10:	e0bd      	b.n	327d8e <_ZN6Player9canDetectEP9Character+0x1ba>
  327c12:	58b2      	ldr	r2, [r6, r2]
  327c14:	4293      	cmp	r3, r2
  327c16:	d100      	bne.n	327c1a <_ZN6Player9canDetectEP9Character+0x46>
  327c18:	e0b9      	b.n	327d8e <_ZN6Player9canDetectEP9Character+0x1ba>
  327c1a:	6863      	ldr	r3, [r4, #4]
  327c1c:	ad05      	add	r5, sp, #20
  327c1e:	1c28      	adds	r0, r5, #0
  327c20:	6ddb      	ldr	r3, [r3, #92]
  327c22:	1c39      	adds	r1, r7, #0
  327c24:	4798      	blx	r3
  327c26:	ab02      	add	r3, sp, #8
  327c28:	4698      	mov	r8, r3
  327c2a:	6833      	ldr	r3, [r6, #0]
  327c2c:	4640      	mov	r0, r8
  327c2e:	1c31      	adds	r1, r6, #0
  327c30:	6ddb      	ldr	r3, [r3, #92]
  327c32:	4798      	blx	r3
  327c34:	9902      	ldr	r1, [sp, #8]
  327c36:	9805      	ldr	r0, [sp, #20]
  327c38:	f756 ee34 	blx	27e8a4 <_stack+0x1fe8a4>
  327c3c:	4643      	mov	r3, r8
  327c3e:	6859      	ldr	r1, [r3, #4]
  327c40:	4682      	mov	sl, r0
  327c42:	6868      	ldr	r0, [r5, #4]
  327c44:	f756 ee2e 	blx	27e8a4 <_stack+0x1fe8a4>
  327c48:	4643      	mov	r3, r8
  327c4a:	6899      	ldr	r1, [r3, #8]
  327c4c:	4681      	mov	r9, r0
  327c4e:	68a8      	ldr	r0, [r5, #8]
  327c50:	f756 ee28 	blx	27e8a4 <_stack+0x1fe8a4>
  327c54:	6823      	ldr	r3, [r4, #0]
  327c56:	1c05      	adds	r5, r0, #0
  327c58:	1c20      	adds	r0, r4, #0
  327c5a:	6c9b      	ldr	r3, [r3, #72]
  327c5c:	4798      	blx	r3
  327c5e:	f79d fc6d 	bl	2c553c <_ZNK6Weapon10getRangeSQEv>
  327c62:	0040      	lsls	r0, r0, #1
  327c64:	f757 e894 	blx	27ed90 <_stack+0x1fed90>
  327c68:	4651      	mov	r1, sl
  327c6a:	4680      	mov	r8, r0
  327c6c:	4650      	mov	r0, sl
  327c6e:	f757 ea8e 	blx	27f18c <_stack+0x1ff18c>
  327c72:	4649      	mov	r1, r9
  327c74:	1c04      	adds	r4, r0, #0
  327c76:	4648      	mov	r0, r9
  327c78:	f757 ea88 	blx	27f18c <_stack+0x1ff18c>
  327c7c:	1c01      	adds	r1, r0, #0
  327c7e:	1c20      	adds	r0, r4, #0
  327c80:	f757 e9ac 	blx	27efdc <_stack+0x1fefdc>
  327c84:	1c29      	adds	r1, r5, #0
  327c86:	1c04      	adds	r4, r0, #0
  327c88:	1c28      	adds	r0, r5, #0
  327c8a:	f757 ea80 	blx	27f18c <_stack+0x1ff18c>
  327c8e:	1c01      	adds	r1, r0, #0
  327c90:	1c20      	adds	r0, r4, #0
  327c92:	f757 e9a4 	blx	27efdc <_stack+0x1fefdc>
  327c96:	1c01      	adds	r1, r0, #0
  327c98:	4640      	mov	r0, r8
  327c9a:	f756 efa2 	blx	27ebe0 <_stack+0x1febe0>
  327c9e:	2800      	cmp	r0, #0
  327ca0:	d119      	bne.n	327cd6 <_ZN6Player9canDetectEP9Character+0x102>
  327ca2:	1c38      	adds	r0, r7, #0
  327ca4:	1c31      	adds	r1, r6, #0
  327ca6:	f7e5 fead 	bl	30da04 <_ZN9Character9canDetectEPS_>
  327caa:	b00f      	add	sp, #60
  327cac:	bc3c      	pop	{r2, r3, r4, r5}
  327cae:	4690      	mov	r8, r2
  327cb0:	4699      	mov	r9, r3
  327cb2:	46a2      	mov	sl, r4
  327cb4:	46ab      	mov	fp, r5
  327cb6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  327cb8:	1c30      	adds	r0, r6, #0
  327cba:	f766 fd49 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  327cbe:	2800      	cmp	r0, #0
  327cc0:	d00b      	beq.n	327cda <_ZN6Player9canDetectEP9Character+0x106>
  327cc2:	6832      	ldr	r2, [r6, #0]
  327cc4:	2386      	movs	r3, #134
  327cc6:	005b      	lsls	r3, r3, #1
  327cc8:	58d3      	ldr	r3, [r2, r3]
  327cca:	1c30      	adds	r0, r6, #0
  327ccc:	4798      	blx	r3
  327cce:	f777 ff27 	bl	29fb20 <_ZN11LevelObject17isVisibleOnScreenEv>
  327cd2:	2800      	cmp	r0, #0
  327cd4:	d101      	bne.n	327cda <_ZN6Player9canDetectEP9Character+0x106>
  327cd6:	2000      	movs	r0, #0
  327cd8:	e7e7      	b.n	327caa <_ZN6Player9canDetectEP9Character+0xd6>
  327cda:	1c30      	adds	r0, r6, #0
  327cdc:	f777 ff20 	bl	29fb20 <_ZN11LevelObject17isVisibleOnScreenEv>
  327ce0:	2800      	cmp	r0, #0
  327ce2:	d0f8      	beq.n	327cd6 <_ZN6Player9canDetectEP9Character+0x102>
  327ce4:	ab0b      	add	r3, sp, #44
  327ce6:	4698      	mov	r8, r3
  327ce8:	6863      	ldr	r3, [r4, #4]
  327cea:	4640      	mov	r0, r8
  327cec:	1c39      	adds	r1, r7, #0
  327cee:	6ddb      	ldr	r3, [r3, #92]
  327cf0:	4798      	blx	r3
  327cf2:	ab08      	add	r3, sp, #32
  327cf4:	469a      	mov	sl, r3
  327cf6:	6833      	ldr	r3, [r6, #0]
  327cf8:	4650      	mov	r0, sl
  327cfa:	1c31      	adds	r1, r6, #0
  327cfc:	6ddb      	ldr	r3, [r3, #92]
  327cfe:	4798      	blx	r3
  327d00:	9908      	ldr	r1, [sp, #32]
  327d02:	980b      	ldr	r0, [sp, #44]
  327d04:	f756 edce 	blx	27e8a4 <_stack+0x1fe8a4>
  327d08:	4643      	mov	r3, r8
  327d0a:	4681      	mov	r9, r0
  327d0c:	6858      	ldr	r0, [r3, #4]
  327d0e:	4653      	mov	r3, sl
  327d10:	6859      	ldr	r1, [r3, #4]
  327d12:	f756 edc8 	blx	27e8a4 <_stack+0x1fe8a4>
  327d16:	4643      	mov	r3, r8
  327d18:	4683      	mov	fp, r0
  327d1a:	6898      	ldr	r0, [r3, #8]
  327d1c:	4653      	mov	r3, sl
  327d1e:	6899      	ldr	r1, [r3, #8]
  327d20:	f756 edc0 	blx	27e8a4 <_stack+0x1fe8a4>
  327d24:	6823      	ldr	r3, [r4, #0]
  327d26:	4680      	mov	r8, r0
  327d28:	1c20      	adds	r0, r4, #0
  327d2a:	6c9b      	ldr	r3, [r3, #72]
  327d2c:	4798      	blx	r3
  327d2e:	f79d fc05 	bl	2c553c <_ZNK6Weapon10getRangeSQEv>
  327d32:	f757 e82e 	blx	27ed90 <_stack+0x1fed90>
  327d36:	4649      	mov	r1, r9
  327d38:	9001      	str	r0, [sp, #4]
  327d3a:	4648      	mov	r0, r9
  327d3c:	f757 ea26 	blx	27f18c <_stack+0x1ff18c>
  327d40:	4659      	mov	r1, fp
  327d42:	4682      	mov	sl, r0
  327d44:	4658      	mov	r0, fp
  327d46:	f757 ea22 	blx	27f18c <_stack+0x1ff18c>
  327d4a:	1c01      	adds	r1, r0, #0
  327d4c:	4650      	mov	r0, sl
  327d4e:	f757 e946 	blx	27efdc <_stack+0x1fefdc>
  327d52:	4641      	mov	r1, r8
  327d54:	4682      	mov	sl, r0
  327d56:	4640      	mov	r0, r8
  327d58:	f757 ea18 	blx	27f18c <_stack+0x1ff18c>
  327d5c:	1c01      	adds	r1, r0, #0
  327d5e:	4650      	mov	r0, sl
  327d60:	f757 e93c 	blx	27efdc <_stack+0x1fefdc>
  327d64:	1c01      	adds	r1, r0, #0
  327d66:	9801      	ldr	r0, [sp, #4]
  327d68:	f756 ef3a 	blx	27ebe0 <_stack+0x1febe0>
  327d6c:	2800      	cmp	r0, #0
  327d6e:	d1b2      	bne.n	327cd6 <_ZN6Player9canDetectEP9Character+0x102>
  327d70:	23ca      	movs	r3, #202
  327d72:	00db      	lsls	r3, r3, #3
  327d74:	58e3      	ldr	r3, [r4, r3]
  327d76:	429e      	cmp	r6, r3
  327d78:	d02f      	beq.n	327dda <_ZN6Player9canDetectEP9Character+0x206>
  327d7a:	4b21      	ldr	r3, [pc, #132]	(327e00 <_ZN6Player9canDetectEP9Character+0x22c>)
  327d7c:	58eb      	ldr	r3, [r5, r3]
  327d7e:	681d      	ldr	r5, [r3, #0]
  327d80:	2390      	movs	r3, #144
  327d82:	58e8      	ldr	r0, [r5, r3]
  327d84:	1c31      	adds	r1, r6, #0
  327d86:	f795 fd0b 	bl	2bd7a0 <_ZNK9HudScreen23isInsideScreenInnerZoneEP11LevelObject>
  327d8a:	2800      	cmp	r0, #0
  327d8c:	d001      	beq.n	327d92 <_ZN6Player9canDetectEP9Character+0x1be>
  327d8e:	2001      	movs	r0, #1
  327d90:	e78b      	b.n	327caa <_ZN6Player9canDetectEP9Character+0xd6>
  327d92:	6823      	ldr	r3, [r4, #0]
  327d94:	1c20      	adds	r0, r4, #0
  327d96:	6c9b      	ldr	r3, [r3, #72]
  327d98:	4798      	blx	r3
  327d9a:	f79d fc29 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  327d9e:	2800      	cmp	r0, #0
  327da0:	d1f5      	bne.n	327d8e <_ZN6Player9canDetectEP9Character+0x1ba>
  327da2:	23ca      	movs	r3, #202
  327da4:	00db      	lsls	r3, r3, #3
  327da6:	58e3      	ldr	r3, [r4, r3]
  327da8:	2b00      	cmp	r3, #0
  327daa:	d001      	beq.n	327db0 <_ZN6Player9canDetectEP9Character+0x1dc>
  327dac:	429e      	cmp	r6, r3
  327dae:	d192      	bne.n	327cd6 <_ZN6Player9canDetectEP9Character+0x102>
  327db0:	23d1      	movs	r3, #209
  327db2:	00db      	lsls	r3, r3, #3
  327db4:	58f3      	ldr	r3, [r6, r3]
  327db6:	2b00      	cmp	r3, #0
  327db8:	d08d      	beq.n	327cd6 <_ZN6Player9canDetectEP9Character+0x102>
  327dba:	6832      	ldr	r2, [r6, #0]
  327dbc:	239e      	movs	r3, #158
  327dbe:	005b      	lsls	r3, r3, #1
  327dc0:	58d3      	ldr	r3, [r2, r3]
  327dc2:	1c30      	adds	r0, r6, #0
  327dc4:	4798      	blx	r3
  327dc6:	f79d fc13 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  327dca:	2800      	cmp	r0, #0
  327dcc:	d083      	beq.n	327cd6 <_ZN6Player9canDetectEP9Character+0x102>
  327dce:	4b0b      	ldr	r3, [pc, #44]	(327dfc <_ZN6Player9canDetectEP9Character+0x228>)
  327dd0:	58f0      	ldr	r0, [r6, r3]
  327dd2:	1bc0      	subs	r0, r0, r7
  327dd4:	4247      	negs	r7, r0
  327dd6:	4178      	adcs	r0, r7
  327dd8:	e767      	b.n	327caa <_ZN6Player9canDetectEP9Character+0xd6>
  327dda:	4b09      	ldr	r3, [pc, #36]	(327e00 <_ZN6Player9canDetectEP9Character+0x22c>)
  327ddc:	1c31      	adds	r1, r6, #0
  327dde:	58eb      	ldr	r3, [r5, r3]
  327de0:	681d      	ldr	r5, [r3, #0]
  327de2:	2390      	movs	r3, #144
  327de4:	58e8      	ldr	r0, [r5, r3]
  327de6:	f795 fcc7 	bl	2bd778 <_ZNK9HudScreen23isInsideScreenOuterZoneEP11LevelObject>
  327dea:	2800      	cmp	r0, #0
  327dec:	d0c8      	beq.n	327d80 <_ZN6Player9canDetectEP9Character+0x1ac>
  327dee:	2001      	movs	r0, #1
  327df0:	e75b      	b.n	327caa <_ZN6Player9canDetectEP9Character+0xd6>
  327df2:	46c0      	nop			(mov r8, r8)
  327df4:	0034bf9a 	.word	0x0034bf9a
  327df8:	000004f4 	.word	0x000004f4
  327dfc:	0000064c 	.word	0x0000064c
  327e00:	000034a4 	.word	0x000034a4
