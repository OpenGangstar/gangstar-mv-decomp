/* _ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68972
 * Address: 0x002c2d1d  Size: 0x2d8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68972
 * Status: analysis listing
 */

002c2d1c <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  2c2d1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c2d1e:	4647      	mov	r7, r8
  2c2d20:	b480      	push	{r7}
  2c2d22:	1c04      	adds	r4, r0, #0
  2c2d24:	6840      	ldr	r0, [r0, #4]
  2c2d26:	4ead      	ldr	r6, [pc, #692]	(2c2fdc <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2c0>)
  2c2d28:	259e      	movs	r5, #158
  2c2d2a:	6803      	ldr	r3, [r0, #0]
  2c2d2c:	006d      	lsls	r5, r5, #1
  2c2d2e:	b082      	sub	sp, #8
  2c2d30:	595b      	ldr	r3, [r3, r5]
  2c2d32:	447e      	add	r6, pc
  2c2d34:	1c0f      	adds	r7, r1, #0
  2c2d36:	4798      	blx	r3
  2c2d38:	f002 fc62 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  2c2d3c:	2800      	cmp	r0, #0
  2c2d3e:	d000      	beq.n	2c2d42 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x26>
  2c2d40:	e08e      	b.n	2c2e60 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x144>
  2c2d42:	68bb      	ldr	r3, [r7, #8]
  2c2d44:	2b02      	cmp	r3, #2
  2c2d46:	d055      	beq.n	2c2df4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xd8>
  2c2d48:	2b03      	cmp	r3, #3
  2c2d4a:	d053      	beq.n	2c2df4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xd8>
  2c2d4c:	2b01      	cmp	r3, #1
  2c2d4e:	d037      	beq.n	2c2dc0 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xa4>
  2c2d50:	6860      	ldr	r0, [r4, #4]
  2c2d52:	259e      	movs	r5, #158
  2c2d54:	006d      	lsls	r5, r5, #1
  2c2d56:	6803      	ldr	r3, [r0, #0]
  2c2d58:	595b      	ldr	r3, [r3, r5]
  2c2d5a:	4798      	blx	r3
  2c2d5c:	f002 fc48 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  2c2d60:	2800      	cmp	r0, #0
  2c2d62:	d100      	bne.n	2c2d66 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x4a>
  2c2d64:	e09e      	b.n	2c2ea4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x188>
  2c2d66:	6860      	ldr	r0, [r4, #4]
  2c2d68:	239e      	movs	r3, #158
  2c2d6a:	005b      	lsls	r3, r3, #1
  2c2d6c:	6802      	ldr	r2, [r0, #0]
  2c2d6e:	58d3      	ldr	r3, [r2, r3]
  2c2d70:	4798      	blx	r3
  2c2d72:	2201      	movs	r2, #1
  2c2d74:	23a3      	movs	r3, #163
  2c2d76:	54c2      	strb	r2, [r0, r3]
  2c2d78:	6860      	ldr	r0, [r4, #4]
  2c2d7a:	4d99      	ldr	r5, [pc, #612]	(2c2fe0 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2c4>)
  2c2d7c:	5d43      	ldrb	r3, [r0, r5]
  2c2d7e:	2b00      	cmp	r3, #0
  2c2d80:	d000      	beq.n	2c2d84 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x68>
  2c2d82:	e0d7      	b.n	2c2f34 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x218>
  2c2d84:	6803      	ldr	r3, [r0, #0]
  2c2d86:	259e      	movs	r5, #158
  2c2d88:	006d      	lsls	r5, r5, #1
  2c2d8a:	595b      	ldr	r3, [r3, r5]
  2c2d8c:	4798      	blx	r3
  2c2d8e:	f002 fc37 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  2c2d92:	2800      	cmp	r0, #0
  2c2d94:	d000      	beq.n	2c2d98 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x7c>
  2c2d96:	e0ad      	b.n	2c2ef4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x1d8>
  2c2d98:	6860      	ldr	r0, [r4, #4]
  2c2d9a:	259e      	movs	r5, #158
  2c2d9c:	006d      	lsls	r5, r5, #1
  2c2d9e:	6803      	ldr	r3, [r0, #0]
  2c2da0:	595b      	ldr	r3, [r3, r5]
  2c2da2:	4798      	blx	r3
  2c2da4:	f002 fc24 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  2c2da8:	2800      	cmp	r0, #0
  2c2daa:	d000      	beq.n	2c2dae <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x92>
  2c2dac:	e076      	b.n	2c2e9c <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x180>
  2c2dae:	6860      	ldr	r0, [r4, #4]
  2c2db0:	6803      	ldr	r3, [r0, #0]
  2c2db2:	595b      	ldr	r3, [r3, r5]
  2c2db4:	4798      	blx	r3
  2c2db6:	f002 fbb5 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c2dba:	280a      	cmp	r0, #10
  2c2dbc:	d100      	bne.n	2c2dc0 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xa4>
  2c2dbe:	e094      	b.n	2c2eea <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x1ce>
  2c2dc0:	6860      	ldr	r0, [r4, #4]
  2c2dc2:	259e      	movs	r5, #158
  2c2dc4:	006d      	lsls	r5, r5, #1
  2c2dc6:	6803      	ldr	r3, [r0, #0]
  2c2dc8:	595b      	ldr	r3, [r3, r5]
  2c2dca:	4798      	blx	r3
  2c2dcc:	f002 fc18 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  2c2dd0:	2800      	cmp	r0, #0
  2c2dd2:	d154      	bne.n	2c2e7e <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x162>
  2c2dd4:	6860      	ldr	r0, [r4, #4]
  2c2dd6:	239e      	movs	r3, #158
  2c2dd8:	005b      	lsls	r3, r3, #1
  2c2dda:	6802      	ldr	r2, [r0, #0]
  2c2ddc:	58d3      	ldr	r3, [r2, r3]
  2c2dde:	4798      	blx	r3
  2c2de0:	f002 fc06 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  2c2de4:	2800      	cmp	r0, #0
  2c2de6:	d045      	beq.n	2c2e74 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x158>
  2c2de8:	6862      	ldr	r2, [r4, #4]
  2c2dea:	23de      	movs	r3, #222
  2c2dec:	00db      	lsls	r3, r3, #3
  2c2dee:	2101      	movs	r1, #1
  2c2df0:	54d1      	strb	r1, [r2, r3]
  2c2df2:	e031      	b.n	2c2e58 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x13c>
  2c2df4:	6860      	ldr	r0, [r4, #4]
  2c2df6:	239e      	movs	r3, #158
  2c2df8:	005b      	lsls	r3, r3, #1
  2c2dfa:	6802      	ldr	r2, [r0, #0]
  2c2dfc:	58d3      	ldr	r3, [r2, r3]
  2c2dfe:	4798      	blx	r3
  2c2e00:	f002 fb90 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c2e04:	280a      	cmp	r0, #10
  2c2e06:	d100      	bne.n	2c2e0a <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xee>
  2c2e08:	e0a1      	b.n	2c2f4e <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x232>
  2c2e0a:	6860      	ldr	r0, [r4, #4]
  2c2e0c:	239e      	movs	r3, #158
  2c2e0e:	005b      	lsls	r3, r3, #1
  2c2e10:	6802      	ldr	r2, [r0, #0]
  2c2e12:	58d3      	ldr	r3, [r2, r3]
  2c2e14:	4798      	blx	r3
  2c2e16:	f002 fbf3 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  2c2e1a:	2800      	cmp	r0, #0
  2c2e1c:	d017      	beq.n	2c2e4e <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x132>
  2c2e1e:	f7bf faf3 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c2e22:	4b70      	ldr	r3, [pc, #448]	(2c2fe4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2c8>)
  2c2e24:	58c3      	ldr	r3, [r0, r3]
  2c2e26:	6a18      	ldr	r0, [r3, #32]
  2c2e28:	6803      	ldr	r3, [r0, #0]
  2c2e2a:	691b      	ldr	r3, [r3, #16]
  2c2e2c:	4798      	blx	r3
  2c2e2e:	68a3      	ldr	r3, [r4, #8]
  2c2e30:	6862      	ldr	r2, [r4, #4]
  2c2e32:	2101      	movs	r1, #1
  2c2e34:	1ac0      	subs	r0, r0, r3
  2c2e36:	4b6c      	ldr	r3, [pc, #432]	(2c2fe8 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2cc>)
  2c2e38:	60a0      	str	r0, [r4, #8]
  2c2e3a:	50d0      	str	r0, [r2, r3]
  2c2e3c:	6860      	ldr	r0, [r4, #4]
  2c2e3e:	f055 f8cf 	bl	317fe0 <_ZN9Character9useWeaponEb>
  2c2e42:	4b6a      	ldr	r3, [pc, #424]	(2c2fec <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2d0>)
  2c2e44:	2100      	movs	r1, #0
  2c2e46:	58f3      	ldr	r3, [r6, r3]
  2c2e48:	6818      	ldr	r0, [r3, #0]
  2c2e4a:	f7f2 fe7b 	bl	2b5b44 <_ZN11CHudManager12pokeThrowBarEb>
  2c2e4e:	6862      	ldr	r2, [r4, #4]
  2c2e50:	23de      	movs	r3, #222
  2c2e52:	00db      	lsls	r3, r3, #3
  2c2e54:	2100      	movs	r1, #0
  2c2e56:	54d1      	strb	r1, [r2, r3]
  2c2e58:	b002      	add	sp, #8
  2c2e5a:	bc04      	pop	{r2}
  2c2e5c:	4690      	mov	r8, r2
  2c2e5e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c2e60:	6860      	ldr	r0, [r4, #4]
  2c2e62:	6803      	ldr	r3, [r0, #0]
  2c2e64:	595b      	ldr	r3, [r3, r5]
  2c2e66:	4798      	blx	r3
  2c2e68:	f002 fb64 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c2e6c:	2800      	cmp	r0, #0
  2c2e6e:	dd00      	ble.n	2c2e72 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x156>
  2c2e70:	e767      	b.n	2c2d42 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x26>
  2c2e72:	e7f1      	b.n	2c2e58 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x13c>
  2c2e74:	6860      	ldr	r0, [r4, #4]
  2c2e76:	2100      	movs	r1, #0
  2c2e78:	f055 f8b2 	bl	317fe0 <_ZN9Character9useWeaponEb>
  2c2e7c:	e7b4      	b.n	2c2de8 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xcc>
  2c2e7e:	6860      	ldr	r0, [r4, #4]
  2c2e80:	6803      	ldr	r3, [r0, #0]
  2c2e82:	595b      	ldr	r3, [r3, r5]
  2c2e84:	4798      	blx	r3
  2c2e86:	f002 fb4d 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c2e8a:	280c      	cmp	r0, #12
  2c2e8c:	d067      	beq.n	2c2f5e <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x242>
  2c2e8e:	4b57      	ldr	r3, [pc, #348]	(2c2fec <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2d0>)
  2c2e90:	2100      	movs	r1, #0
  2c2e92:	58f3      	ldr	r3, [r6, r3]
  2c2e94:	6818      	ldr	r0, [r3, #0]
  2c2e96:	f7f2 fe55 	bl	2b5b44 <_ZN11CHudManager12pokeThrowBarEb>
  2c2e9a:	e79b      	b.n	2c2dd4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xb8>
  2c2e9c:	6860      	ldr	r0, [r4, #4]
  2c2e9e:	f04b f87f 	bl	30dfa0 <_ZN9Character11meleeAttackEv>
  2c2ea2:	e7d9      	b.n	2c2e58 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x13c>
  2c2ea4:	6860      	ldr	r0, [r4, #4]
  2c2ea6:	6803      	ldr	r3, [r0, #0]
  2c2ea8:	595b      	ldr	r3, [r3, r5]
  2c2eaa:	4798      	blx	r3
  2c2eac:	f002 fb42 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c2eb0:	2800      	cmp	r0, #0
  2c2eb2:	dd00      	ble.n	2c2eb6 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x19a>
  2c2eb4:	e757      	b.n	2c2d66 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x4a>
  2c2eb6:	6860      	ldr	r0, [r4, #4]
  2c2eb8:	6803      	ldr	r3, [r0, #0]
  2c2eba:	595b      	ldr	r3, [r3, r5]
  2c2ebc:	4798      	blx	r3
  2c2ebe:	1c07      	adds	r7, r0, #0
  2c2ec0:	6860      	ldr	r0, [r4, #4]
  2c2ec2:	23a0      	movs	r3, #160
  2c2ec4:	005b      	lsls	r3, r3, #1
  2c2ec6:	6802      	ldr	r2, [r0, #0]
  2c2ec8:	58d3      	ldr	r3, [r2, r3]
  2c2eca:	4798      	blx	r3
  2c2ecc:	1c01      	adds	r1, r0, #0
  2c2ece:	1c38      	adds	r0, r7, #0
  2c2ed0:	f002 fdb8 	bl	2c5a44 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  2c2ed4:	2800      	cmp	r0, #0
  2c2ed6:	d000      	beq.n	2c2eda <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x1be>
  2c2ed8:	e745      	b.n	2c2d66 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x4a>
  2c2eda:	6860      	ldr	r0, [r4, #4]
  2c2edc:	6803      	ldr	r3, [r0, #0]
  2c2ede:	595b      	ldr	r3, [r3, r5]
  2c2ee0:	4798      	blx	r3
  2c2ee2:	6861      	ldr	r1, [r4, #4]
  2c2ee4:	f003 ff4c 	bl	2c6d80 <_ZN6Weapon12playDrySoundEP9Character>
  2c2ee8:	e746      	b.n	2c2d78 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x5c>
  2c2eea:	6862      	ldr	r2, [r4, #4]
  2c2eec:	4b40      	ldr	r3, [pc, #256]	(2c2ff0 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2d4>)
  2c2eee:	2101      	movs	r1, #1
  2c2ef0:	54d1      	strb	r1, [r2, r3]
  2c2ef2:	e765      	b.n	2c2dc0 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xa4>
  2c2ef4:	f7bf fa88 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c2ef8:	4b3a      	ldr	r3, [pc, #232]	(2c2fe4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2c8>)
  2c2efa:	58c3      	ldr	r3, [r0, r3]
  2c2efc:	6a18      	ldr	r0, [r3, #32]
  2c2efe:	6803      	ldr	r3, [r0, #0]
  2c2f00:	691b      	ldr	r3, [r3, #16]
  2c2f02:	4798      	blx	r3
  2c2f04:	60a0      	str	r0, [r4, #8]
  2c2f06:	6860      	ldr	r0, [r4, #4]
  2c2f08:	6803      	ldr	r3, [r0, #0]
  2c2f0a:	595b      	ldr	r3, [r3, r5]
  2c2f0c:	4798      	blx	r3
  2c2f0e:	f002 fb09 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c2f12:	280c      	cmp	r0, #12
  2c2f14:	d042      	beq.n	2c2f9c <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x280>
  2c2f16:	f7c2 f841 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c2f1a:	2300      	movs	r3, #0
  2c2f1c:	21f6      	movs	r1, #246
  2c2f1e:	2200      	movs	r2, #0
  2c2f20:	9300      	str	r3, [sp, #0]
  2c2f22:	f0ab fd03 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c2f26:	4b31      	ldr	r3, [pc, #196]	(2c2fec <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2d0>)
  2c2f28:	2100      	movs	r1, #0
  2c2f2a:	58f3      	ldr	r3, [r6, r3]
  2c2f2c:	6818      	ldr	r0, [r3, #0]
  2c2f2e:	f7f2 fe09 	bl	2b5b44 <_ZN11CHudManager12pokeThrowBarEb>
  2c2f32:	e731      	b.n	2c2d98 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x7c>
  2c2f34:	f04c f828 	bl	30ef88 <_ZN9Character13stopSprintingEv>
  2c2f38:	6863      	ldr	r3, [r4, #4]
  2c2f3a:	2200      	movs	r2, #0
  2c2f3c:	2101      	movs	r1, #1
  2c2f3e:	555a      	strb	r2, [r3, r5]
  2c2f40:	4b2a      	ldr	r3, [pc, #168]	(2c2fec <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2d0>)
  2c2f42:	58f3      	ldr	r3, [r6, r3]
  2c2f44:	6818      	ldr	r0, [r3, #0]
  2c2f46:	f7f3 fbb7 	bl	2b66b8 <_ZN11CHudManager10hideSprintEb>
  2c2f4a:	6860      	ldr	r0, [r4, #4]
  2c2f4c:	e71a      	b.n	2c2d84 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x68>
  2c2f4e:	6860      	ldr	r0, [r4, #4]
  2c2f50:	f04c f922 	bl	30f198 <_ZN9Character12stopShootingEv>
  2c2f54:	6862      	ldr	r2, [r4, #4]
  2c2f56:	4b26      	ldr	r3, [pc, #152]	(2c2ff0 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2d4>)
  2c2f58:	2100      	movs	r1, #0
  2c2f5a:	54d1      	strb	r1, [r2, r3]
  2c2f5c:	e755      	b.n	2c2e0a <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xee>
  2c2f5e:	f7bf fa53 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c2f62:	4f20      	ldr	r7, [pc, #128]	(2c2fe4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2c8>)
  2c2f64:	59c3      	ldr	r3, [r0, r7]
  2c2f66:	6a18      	ldr	r0, [r3, #32]
  2c2f68:	6803      	ldr	r3, [r0, #0]
  2c2f6a:	691b      	ldr	r3, [r3, #16]
  2c2f6c:	4798      	blx	r3
  2c2f6e:	68a3      	ldr	r3, [r4, #8]
  2c2f70:	1ac3      	subs	r3, r0, r3
  2c2f72:	6860      	ldr	r0, [r4, #4]
  2c2f74:	4698      	mov	r8, r3
  2c2f76:	6803      	ldr	r3, [r0, #0]
  2c2f78:	595b      	ldr	r3, [r3, r5]
  2c2f7a:	4798      	blx	r3
  2c2f7c:	6f03      	ldr	r3, [r0, #112]
  2c2f7e:	4598      	cmp	r8, r3
  2c2f80:	d91b      	bls.n	2c2fba <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x29e>
  2c2f82:	2101      	movs	r1, #1
  2c2f84:	6860      	ldr	r0, [r4, #4]
  2c2f86:	f054 ff2b 	bl	317de0 <_ZN9Character5shootEb>
  2c2f8a:	f7bf fa3d 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c2f8e:	59c3      	ldr	r3, [r0, r7]
  2c2f90:	6a18      	ldr	r0, [r3, #32]
  2c2f92:	6803      	ldr	r3, [r0, #0]
  2c2f94:	691b      	ldr	r3, [r3, #16]
  2c2f96:	4798      	blx	r3
  2c2f98:	60a0      	str	r0, [r4, #8]
  2c2f9a:	e71b      	b.n	2c2dd4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xb8>
  2c2f9c:	f7c1 fffe 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c2fa0:	2300      	movs	r3, #0
  2c2fa2:	21e6      	movs	r1, #230
  2c2fa4:	2200      	movs	r2, #0
  2c2fa6:	9300      	str	r3, [sp, #0]
  2c2fa8:	f0ab fcc0 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c2fac:	6860      	ldr	r0, [r4, #4]
  2c2fae:	6803      	ldr	r3, [r0, #0]
  2c2fb0:	595b      	ldr	r3, [r3, r5]
  2c2fb2:	4798      	blx	r3
  2c2fb4:	f003 f858 	bl	2c6068 <_ZN6Weapon17startGrenadeTimerEv>
  2c2fb8:	e7b5      	b.n	2c2f26 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x20a>
  2c2fba:	6860      	ldr	r0, [r4, #4]
  2c2fbc:	6803      	ldr	r3, [r0, #0]
  2c2fbe:	595b      	ldr	r3, [r3, r5]
  2c2fc0:	4798      	blx	r3
  2c2fc2:	6f03      	ldr	r3, [r0, #112]
  2c2fc4:	085b      	lsrs	r3, r3, #1
  2c2fc6:	4598      	cmp	r8, r3
  2c2fc8:	d800      	bhi.n	2c2fcc <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2b0>
  2c2fca:	e760      	b.n	2c2e8e <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x172>
  2c2fcc:	4b07      	ldr	r3, [pc, #28]	(2c2fec <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x2d0>)
  2c2fce:	2101      	movs	r1, #1
  2c2fd0:	58f3      	ldr	r3, [r6, r3]
  2c2fd2:	6818      	ldr	r0, [r3, #0]
  2c2fd4:	f7f2 fdb6 	bl	2b5b44 <_ZN11CHudManager12pokeThrowBarEb>
  2c2fd8:	e6fc      	b.n	2c2dd4 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0xb8>
  2c2fda:	46c0      	nop			(mov r8, r8)
  2c2fdc:	003b0e52 	.word	0x003b0e52
  2c2fe0:	00000666 	.word	0x00000666
  2c2fe4:	000179bc 	.word	0x000179bc
  2c2fe8:	000005b4 	.word	0x000005b4
  2c2fec:	000034a4 	.word	0x000034a4
  2c2ff0:	00000445 	.word	0x00000445
