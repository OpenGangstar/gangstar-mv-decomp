/* _ZN6Player12switchPlayerEPS_
 * Player::switchPlayer(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65730
 * Address: 0x00328c05  Size: 0x248
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65730
 * Status: analysis listing
 */

00328c04 <_ZN6Player12switchPlayerEPS_>:
  328c04:	b5f0      	push	{r4, r5, r6, r7, lr}
  328c06:	465f      	mov	r7, fp
  328c08:	4656      	mov	r6, sl
  328c0a:	464d      	mov	r5, r9
  328c0c:	4644      	mov	r4, r8
  328c0e:	b4f0      	push	{r4, r5, r6, r7}
  328c10:	4d83      	ldr	r5, [pc, #524]	(328e20 <_ZN6Player12switchPlayerEPS_+0x21c>)
  328c12:	4f84      	ldr	r7, [pc, #528]	(328e24 <_ZN6Player12switchPlayerEPS_+0x220>)
  328c14:	1c04      	adds	r4, r0, #0
  328c16:	447d      	add	r5, pc
  328c18:	59ee      	ldr	r6, [r5, r7]
  328c1a:	b08b      	sub	sp, #44
  328c1c:	6830      	ldr	r0, [r6, #0]
  328c1e:	42a0      	cmp	r0, r4
  328c20:	d100      	bne.n	328c24 <_ZN6Player12switchPlayerEPS_+0x20>
  328c22:	e0f0      	b.n	328e06 <_ZN6Player12switchPlayerEPS_+0x202>
  328c24:	2800      	cmp	r0, #0
  328c26:	d100      	bne.n	328c2a <_ZN6Player12switchPlayerEPS_+0x26>
  328c28:	e0bd      	b.n	328da6 <_ZN6Player12switchPlayerEPS_+0x1a2>
  328c2a:	6803      	ldr	r3, [r0, #0]
  328c2c:	6a1b      	ldr	r3, [r3, #32]
  328c2e:	4798      	blx	r3
  328c30:	4a7d      	ldr	r2, [pc, #500]	(328e28 <_ZN6Player12switchPlayerEPS_+0x224>)
  328c32:	58ab      	ldr	r3, [r5, r2]
  328c34:	4690      	mov	r8, r2
  328c36:	6818      	ldr	r0, [r3, #0]
  328c38:	6833      	ldr	r3, [r6, #0]
  328c3a:	1d19      	adds	r1, r3, #4
  328c3c:	1e5a      	subs	r2, r3, #1
  328c3e:	4193      	sbcs	r3, r2
  328c40:	425b      	negs	r3, r3
  328c42:	4019      	ands	r1, r3
  328c44:	2200      	movs	r2, #0
  328c46:	f774 ff23 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  328c4a:	6830      	ldr	r0, [r6, #0]
  328c4c:	6803      	ldr	r3, [r0, #0]
  328c4e:	6c5b      	ldr	r3, [r3, #68]
  328c50:	4798      	blx	r3
  328c52:	2800      	cmp	r0, #0
  328c54:	d015      	beq.n	328c82 <_ZN6Player12switchPlayerEPS_+0x7e>
  328c56:	6830      	ldr	r0, [r6, #0]
  328c58:	6803      	ldr	r3, [r0, #0]
  328c5a:	6c5b      	ldr	r3, [r3, #68]
  328c5c:	4798      	blx	r3
  328c5e:	ab07      	add	r3, sp, #28
  328c60:	469a      	mov	sl, r3
  328c62:	6803      	ldr	r3, [r0, #0]
  328c64:	1c01      	adds	r1, r0, #0
  328c66:	4650      	mov	r0, sl
  328c68:	6ddb      	ldr	r3, [r3, #92]
  328c6a:	4798      	blx	r3
  328c6c:	6830      	ldr	r0, [r6, #0]
  328c6e:	2101      	movs	r1, #1
  328c70:	6803      	ldr	r3, [r0, #0]
  328c72:	6e1b      	ldr	r3, [r3, #96]
  328c74:	4798      	blx	r3
  328c76:	6833      	ldr	r3, [r6, #0]
  328c78:	4651      	mov	r1, sl
  328c7a:	1d18      	adds	r0, r3, #4
  328c7c:	685b      	ldr	r3, [r3, #4]
  328c7e:	6edb      	ldr	r3, [r3, #108]
  328c80:	4798      	blx	r3
  328c82:	59ee      	ldr	r6, [r5, r7]
  328c84:	4a69      	ldr	r2, [pc, #420]	(328e2c <_ZN6Player12switchPlayerEPS_+0x228>)
  328c86:	2300      	movs	r3, #0
  328c88:	6831      	ldr	r1, [r6, #0]
  328c8a:	548b      	strb	r3, [r1, r2]
  328c8c:	6830      	ldr	r0, [r6, #0]
  328c8e:	3a1d      	subs	r2, #29
  328c90:	5881      	ldr	r1, [r0, r2]
  328c92:	4681      	mov	r9, r0
  328c94:	2040      	movs	r0, #64
  328c96:	4381      	bics	r1, r0
  328c98:	4648      	mov	r0, r9
  328c9a:	5081      	str	r1, [r0, r2]
  328c9c:	6831      	ldr	r1, [r6, #0]
  328c9e:	3a0f      	subs	r2, #15
  328ca0:	548b      	strb	r3, [r1, r2]
  328ca2:	6831      	ldr	r1, [r6, #0]
  328ca4:	3256      	adds	r2, #86
  328ca6:	32ff      	adds	r2, #255
  328ca8:	548b      	strb	r3, [r1, r2]
  328caa:	6831      	ldr	r1, [r6, #0]
  328cac:	2388      	movs	r3, #136
  328cae:	2201      	movs	r2, #1
  328cb0:	00db      	lsls	r3, r3, #3
  328cb2:	4252      	negs	r2, r2
  328cb4:	50ca      	str	r2, [r1, r3]
  328cb6:	6833      	ldr	r3, [r6, #0]
  328cb8:	685a      	ldr	r2, [r3, #4]
  328cba:	1d18      	adds	r0, r3, #4
  328cbc:	23b6      	movs	r3, #182
  328cbe:	005b      	lsls	r3, r3, #1
  328cc0:	58d3      	ldr	r3, [r2, r3]
  328cc2:	4798      	blx	r3
  328cc4:	4b5a      	ldr	r3, [pc, #360]	(328e30 <_ZN6Player12switchPlayerEPS_+0x22c>)
  328cc6:	58eb      	ldr	r3, [r5, r3]
  328cc8:	6819      	ldr	r1, [r3, #0]
  328cca:	f79f fa4f 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  328cce:	4959      	ldr	r1, [pc, #356]	(328e34 <_ZN6Player12switchPlayerEPS_+0x230>)
  328cd0:	6830      	ldr	r0, [r6, #0]
  328cd2:	586b      	ldr	r3, [r5, r1]
  328cd4:	468a      	mov	sl, r1
  328cd6:	681b      	ldr	r3, [r3, #0]
  328cd8:	9305      	str	r3, [sp, #20]
  328cda:	6802      	ldr	r2, [r0, #0]
  328cdc:	2390      	movs	r3, #144
  328cde:	58d3      	ldr	r3, [r2, r3]
  328ce0:	4798      	blx	r3
  328ce2:	2201      	movs	r2, #1
  328ce4:	1c01      	adds	r1, r0, #0
  328ce6:	9805      	ldr	r0, [sp, #20]
  328ce8:	f79e fe0c 	bl	2c7904 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  328cec:	59eb      	ldr	r3, [r5, r7]
  328cee:	1d26      	adds	r6, r4, #4
  328cf0:	1c30      	adds	r0, r6, #0
  328cf2:	601c      	str	r4, [r3, #0]
  328cf4:	6862      	ldr	r2, [r4, #4]
  328cf6:	23b0      	movs	r3, #176
  328cf8:	58d3      	ldr	r3, [r2, r3]
  328cfa:	4798      	blx	r3
  328cfc:	6862      	ldr	r2, [r4, #4]
  328cfe:	23b6      	movs	r3, #182
  328d00:	005b      	lsls	r3, r3, #1
  328d02:	58d3      	ldr	r3, [r2, r3]
  328d04:	1c30      	adds	r0, r6, #0
  328d06:	4798      	blx	r3
  328d08:	4b4b      	ldr	r3, [pc, #300]	(328e38 <_ZN6Player12switchPlayerEPS_+0x234>)
  328d0a:	58eb      	ldr	r3, [r5, r3]
  328d0c:	6819      	ldr	r1, [r3, #0]
  328d0e:	f79f fa2d 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  328d12:	4a4a      	ldr	r2, [pc, #296]	(328e3c <_ZN6Player12switchPlayerEPS_+0x238>)
  328d14:	2301      	movs	r3, #1
  328d16:	425b      	negs	r3, r3
  328d18:	50a3      	str	r3, [r4, r2]
  328d1a:	1c20      	adds	r0, r4, #0
  328d1c:	2100      	movs	r1, #0
  328d1e:	2200      	movs	r2, #0
  328d20:	f7ff fe4e 	bl	3289c0 <_ZN6Player13switchContextENS_8eContextEb>
  328d24:	4b46      	ldr	r3, [pc, #280]	(328e40 <_ZN6Player12switchPlayerEPS_+0x23c>)
  328d26:	58e7      	ldr	r7, [r4, r3]
  328d28:	2f00      	cmp	r7, #0
  328d2a:	d041      	beq.n	328db0 <_ZN6Player12switchPlayerEPS_+0x1ac>
  328d2c:	6823      	ldr	r3, [r4, #0]
  328d2e:	1c20      	adds	r0, r4, #0
  328d30:	1c39      	adds	r1, r7, #0
  328d32:	6e5b      	ldr	r3, [r3, #100]
  328d34:	4798      	blx	r3
  328d36:	4b3d      	ldr	r3, [pc, #244]	(328e2c <_ZN6Player12switchPlayerEPS_+0x228>)
  328d38:	2201      	movs	r2, #1
  328d3a:	4640      	mov	r0, r8
  328d3c:	54e2      	strb	r2, [r4, r3]
  328d3e:	582b      	ldr	r3, [r5, r0]
  328d40:	1c31      	adds	r1, r6, #0
  328d42:	6818      	ldr	r0, [r3, #0]
  328d44:	6803      	ldr	r3, [r0, #0]
  328d46:	689b      	ldr	r3, [r3, #8]
  328d48:	4798      	blx	r3
  328d4a:	f759 fb5d 	bl	282408 <_ZN11Application11GetInstanceEv>
  328d4e:	4b3d      	ldr	r3, [pc, #244]	(328e44 <_ZN6Player12switchPlayerEPS_+0x240>)
  328d50:	58c0      	ldr	r0, [r0, r3]
  328d52:	f798 fa15 	bl	2c1180 <_ZN15CControlManager13resetToPlayerEv>
  328d56:	4b3c      	ldr	r3, [pc, #240]	(328e48 <_ZN6Player12switchPlayerEPS_+0x244>)
  328d58:	58eb      	ldr	r3, [r5, r3]
  328d5a:	681a      	ldr	r2, [r3, #0]
  328d5c:	239c      	movs	r3, #156
  328d5e:	58d3      	ldr	r3, [r2, r3]
  328d60:	2b00      	cmp	r3, #0
  328d62:	d000      	beq.n	328d66 <_ZN6Player12switchPlayerEPS_+0x162>
  328d64:	665e      	str	r6, [r3, #100]
  328d66:	f776 fa71 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  328d6a:	6823      	ldr	r3, [r4, #0]
  328d6c:	1c07      	adds	r7, r0, #0
  328d6e:	1c20      	adds	r0, r4, #0
  328d70:	6c9b      	ldr	r3, [r3, #72]
  328d72:	4798      	blx	r3
  328d74:	1c31      	adds	r1, r6, #0
  328d76:	1c02      	adds	r2, r0, #0
  328d78:	1c38      	adds	r0, r7, #0
  328d7a:	f007 f8af 	bl	32fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  328d7e:	4651      	mov	r1, sl
  328d80:	586b      	ldr	r3, [r5, r1]
  328d82:	6822      	ldr	r2, [r4, #0]
  328d84:	1c20      	adds	r0, r4, #0
  328d86:	681d      	ldr	r5, [r3, #0]
  328d88:	2390      	movs	r3, #144
  328d8a:	58d3      	ldr	r3, [r2, r3]
  328d8c:	4798      	blx	r3
  328d8e:	2200      	movs	r2, #0
  328d90:	1c01      	adds	r1, r0, #0
  328d92:	1c28      	adds	r0, r5, #0
  328d94:	f79e fdb6 	bl	2c7904 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  328d98:	b00b      	add	sp, #44
  328d9a:	bc3c      	pop	{r2, r3, r4, r5}
  328d9c:	4690      	mov	r8, r2
  328d9e:	4699      	mov	r9, r3
  328da0:	46a2      	mov	sl, r4
  328da2:	46ab      	mov	fp, r5
  328da4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  328da6:	4820      	ldr	r0, [pc, #128]	(328e28 <_ZN6Player12switchPlayerEPS_+0x224>)
  328da8:	4922      	ldr	r1, [pc, #136]	(328e34 <_ZN6Player12switchPlayerEPS_+0x230>)
  328daa:	4680      	mov	r8, r0
  328dac:	468a      	mov	sl, r1
  328dae:	e79d      	b.n	328cec <_ZN6Player12switchPlayerEPS_+0xe8>
  328db0:	1c30      	adds	r0, r6, #0
  328db2:	f7ec fa37 	bl	315224 <_ZN9Character15reparentToWorldEv>
  328db6:	f759 fb27 	bl	282408 <_ZN11Application11GetInstanceEv>
  328dba:	4b22      	ldr	r3, [pc, #136]	(328e44 <_ZN6Player12switchPlayerEPS_+0x240>)
  328dbc:	2101      	movs	r1, #1
  328dbe:	58c0      	ldr	r0, [r0, r3]
  328dc0:	f798 fa8e 	bl	2c12e0 <_ZN15CControlManager11exitVehicleEb>
  328dc4:	6863      	ldr	r3, [r4, #4]
  328dc6:	22c4      	movs	r2, #196
  328dc8:	0050      	lsls	r0, r2, #1
  328dca:	2106      	movs	r1, #6
  328dcc:	227d      	movs	r2, #125
  328dce:	9100      	str	r1, [sp, #0]
  328dd0:	9201      	str	r2, [sp, #4]
  328dd2:	9702      	str	r7, [sp, #8]
  328dd4:	581b      	ldr	r3, [r3, r0]
  328dd6:	22fe      	movs	r2, #254
  328dd8:	4681      	mov	r9, r0
  328dda:	468b      	mov	fp, r1
  328ddc:	469c      	mov	ip, r3
  328dde:	1c30      	adds	r0, r6, #0
  328de0:	2153      	movs	r1, #83
  328de2:	0592      	lsls	r2, r2, #22
  328de4:	2300      	movs	r3, #0
  328de6:	47e0      	blx	ip
  328de8:	6863      	ldr	r3, [r4, #4]
  328dea:	4658      	mov	r0, fp
  328dec:	217d      	movs	r1, #125
  328dee:	9000      	str	r0, [sp, #0]
  328df0:	9101      	str	r1, [sp, #4]
  328df2:	464a      	mov	r2, r9
  328df4:	9702      	str	r7, [sp, #8]
  328df6:	589f      	ldr	r7, [r3, r2]
  328df8:	22fe      	movs	r2, #254
  328dfa:	1c30      	adds	r0, r6, #0
  328dfc:	215b      	movs	r1, #91
  328dfe:	0592      	lsls	r2, r2, #22
  328e00:	2300      	movs	r3, #0
  328e02:	47b8      	blx	r7
  328e04:	e797      	b.n	328d36 <_ZN6Player12switchPlayerEPS_+0x132>
  328e06:	6841      	ldr	r1, [r0, #4]
  328e08:	23b6      	movs	r3, #182
  328e0a:	1d02      	adds	r2, r0, #4
  328e0c:	005b      	lsls	r3, r3, #1
  328e0e:	58cb      	ldr	r3, [r1, r3]
  328e10:	1c10      	adds	r0, r2, #0
  328e12:	4798      	blx	r3
  328e14:	4b08      	ldr	r3, [pc, #32]	(328e38 <_ZN6Player12switchPlayerEPS_+0x234>)
  328e16:	58eb      	ldr	r3, [r5, r3]
  328e18:	6819      	ldr	r1, [r3, #0]
  328e1a:	f79f f9a7 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  328e1e:	e7bb      	b.n	328d98 <_ZN6Player12switchPlayerEPS_+0x194>
  328e20:	0034af6e 	.word	0x0034af6e
  328e24:	00002844 	.word	0x00002844
  328e28:	000021ac 	.word	0x000021ac
  328e2c:	00000481 	.word	0x00000481
  328e30:	000021e4 	.word	0x000021e4
  328e34:	00001224 	.word	0x00001224
  328e38:	000020c8 	.word	0x000020c8
  328e3c:	00000754 	.word	0x00000754
  328e40:	0000055c 	.word	0x0000055c
  328e44:	000179e4 	.word	0x000179e4
  328e48:	000034a4 	.word	0x000034a4
