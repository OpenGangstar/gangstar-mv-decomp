/* _ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi
 * Weapon::AOEDamage(LevelObject*, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71248
 * Address: 0x002c5c41  Size: 0x300
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71248
 * Status: analysis listing
 */

002c5c40 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi>:
  2c5c40:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c5c42:	465f      	mov	r7, fp
  2c5c44:	4656      	mov	r6, sl
  2c5c46:	464d      	mov	r5, r9
  2c5c48:	4644      	mov	r4, r8
  2c5c4a:	b4f0      	push	{r4, r5, r6, r7}
  2c5c4c:	4cb6      	ldr	r4, [pc, #728]	(2c5f28 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2e8>)
  2c5c4e:	48b7      	ldr	r0, [pc, #732]	(2c5f2c <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2ec>)
  2c5c50:	1c0f      	adds	r7, r1, #0
  2c5c52:	44a5      	add	sp, r4
  2c5c54:	4681      	mov	r9, r0
  2c5c56:	9308      	str	r3, [sp, #32]
  2c5c58:	4bb5      	ldr	r3, [pc, #724]	(2c5f30 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2f0>)
  2c5c5a:	44f9      	add	r9, pc
  2c5c5c:	4649      	mov	r1, r9
  2c5c5e:	58cb      	ldr	r3, [r1, r3]
  2c5c60:	1c14      	adds	r4, r2, #0
  2c5c62:	ad0b      	add	r5, sp, #44
  2c5c64:	22c8      	movs	r2, #200
  2c5c66:	2100      	movs	r1, #0
  2c5c68:	0052      	lsls	r2, r2, #1
  2c5c6a:	1c28      	adds	r0, r5, #0
  2c5c6c:	681e      	ldr	r6, [r3, #0]
  2c5c6e:	f7b8 ee74 	blx	27e958 <_stack+0x1fe958>
  2c5c72:	22de      	movs	r2, #222
  2c5c74:	0052      	lsls	r2, r2, #1
  2c5c76:	446a      	add	r2, sp
  2c5c78:	6820      	ldr	r0, [r4, #0]
  2c5c7a:	998c      	ldr	r1, [sp, #560]
  2c5c7c:	4690      	mov	r8, r2
  2c5c7e:	f7b8 ee12 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5c82:	49ac      	ldr	r1, [pc, #688]	(2c5f34 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2f4>)
  2c5c84:	f7b9 ea16 	blx	27f0b4 <_stack+0x1ff0b4>
  2c5c88:	906f      	str	r0, [sp, #444]
  2c5c8a:	6860      	ldr	r0, [r4, #4]
  2c5c8c:	998c      	ldr	r1, [sp, #560]
  2c5c8e:	f7b8 ee0a 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5c92:	49a8      	ldr	r1, [pc, #672]	(2c5f34 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2f4>)
  2c5c94:	f7b9 ea0e 	blx	27f0b4 <_stack+0x1ff0b4>
  2c5c98:	4643      	mov	r3, r8
  2c5c9a:	6058      	str	r0, [r3, #4]
  2c5c9c:	6821      	ldr	r1, [r4, #0]
  2c5c9e:	988c      	ldr	r0, [sp, #560]
  2c5ca0:	f7b9 e99c 	blx	27efdc <_stack+0x1fefdc>
  2c5ca4:	49a3      	ldr	r1, [pc, #652]	(2c5f34 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2f4>)
  2c5ca6:	f7b9 ea06 	blx	27f0b4 <_stack+0x1ff0b4>
  2c5caa:	4641      	mov	r1, r8
  2c5cac:	6088      	str	r0, [r1, #8]
  2c5cae:	6861      	ldr	r1, [r4, #4]
  2c5cb0:	988c      	ldr	r0, [sp, #560]
  2c5cb2:	f7b9 e994 	blx	27efdc <_stack+0x1fefdc>
  2c5cb6:	499f      	ldr	r1, [pc, #636]	(2c5f34 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2f4>)
  2c5cb8:	f7b9 e9fc 	blx	27f0b4 <_stack+0x1ff0b4>
  2c5cbc:	4642      	mov	r2, r8
  2c5cbe:	60d0      	str	r0, [r2, #12]
  2c5cc0:	4641      	mov	r1, r8
  2c5cc2:	1c2a      	adds	r2, r5, #0
  2c5cc4:	2364      	movs	r3, #100
  2c5cc6:	1c30      	adds	r0, r6, #0
  2c5cc8:	f2a6 fce2 	bl	56c690 <_ZN7b2World5QueryERK6b2AABBPP7b2Shapei>
  2c5ccc:	20fe      	movs	r0, #254
  2c5cce:	4669      	mov	r1, sp
  2c5cd0:	466a      	mov	r2, sp
  2c5cd2:	0040      	lsls	r0, r0, #1
  2c5cd4:	31f1      	adds	r1, #241
  2c5cd6:	32e5      	adds	r2, #229
  2c5cd8:	2390      	movs	r3, #144
  2c5cda:	4468      	add	r0, sp
  2c5cdc:	31ff      	adds	r1, #255
  2c5cde:	32ff      	adds	r2, #255
  2c5ce0:	1c2c      	adds	r4, r5, #0
  2c5ce2:	469a      	mov	sl, r3
  2c5ce4:	4683      	mov	fp, r0
  2c5ce6:	9106      	str	r1, [sp, #24]
  2c5ce8:	9207      	str	r2, [sp, #28]
  2c5cea:	6823      	ldr	r3, [r4, #0]
  2c5cec:	2b00      	cmp	r3, #0
  2c5cee:	d019      	beq.n	2c5d24 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xe4>
  2c5cf0:	68db      	ldr	r3, [r3, #12]
  2c5cf2:	4650      	mov	r0, sl
  2c5cf4:	581d      	ldr	r5, [r3, r0]
  2c5cf6:	2d00      	cmp	r5, #0
  2c5cf8:	d011      	beq.n	2c5d1e <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xde>
  2c5cfa:	682e      	ldr	r6, [r5, #0]
  2c5cfc:	2e00      	cmp	r6, #0
  2c5cfe:	d00e      	beq.n	2c5d1e <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xde>
  2c5d00:	42be      	cmp	r6, r7
  2c5d02:	d00c      	beq.n	2c5d1e <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xde>
  2c5d04:	2f00      	cmp	r7, #0
  2c5d06:	d005      	beq.n	2c5d14 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xd4>
  2c5d08:	1c38      	adds	r0, r7, #0
  2c5d0a:	f7d7 fd99 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2c5d0e:	2800      	cmp	r0, #0
  2c5d10:	d111      	bne.n	2c5d36 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xf6>
  2c5d12:	682e      	ldr	r6, [r5, #0]
  2c5d14:	1c30      	adds	r0, r6, #0
  2c5d16:	f7d9 fd03 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2c5d1a:	2800      	cmp	r0, #0
  2c5d1c:	d11c      	bne.n	2c5d58 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x118>
  2c5d1e:	3404      	adds	r4, #4
  2c5d20:	45a0      	cmp	r8, r4
  2c5d22:	d1e2      	bne.n	2c5cea <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xaa>
  2c5d24:	2383      	movs	r3, #131
  2c5d26:	009b      	lsls	r3, r3, #2
  2c5d28:	449d      	add	sp, r3
  2c5d2a:	bc3c      	pop	{r2, r3, r4, r5}
  2c5d2c:	4690      	mov	r8, r2
  2c5d2e:	4699      	mov	r9, r3
  2c5d30:	46a2      	mov	sl, r4
  2c5d32:	46ab      	mov	fp, r5
  2c5d34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c5d36:	6828      	ldr	r0, [r5, #0]
  2c5d38:	f7d7 fd82 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2c5d3c:	2800      	cmp	r0, #0
  2c5d3e:	d0e8      	beq.n	2c5d12 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xd2>
  2c5d40:	f7fd fcdc 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  2c5d44:	682a      	ldr	r2, [r5, #0]
  2c5d46:	23b3      	movs	r3, #179
  2c5d48:	00db      	lsls	r3, r3, #3
  2c5d4a:	58d1      	ldr	r1, [r2, r3]
  2c5d4c:	58fa      	ldr	r2, [r7, r3]
  2c5d4e:	f05c f81b 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  2c5d52:	2800      	cmp	r0, #0
  2c5d54:	d1e3      	bne.n	2c5d1e <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xde>
  2c5d56:	e7dc      	b.n	2c5d12 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xd2>
  2c5d58:	6833      	ldr	r3, [r6, #0]
  2c5d5a:	4658      	mov	r0, fp
  2c5d5c:	1c31      	adds	r1, r6, #0
  2c5d5e:	6ddb      	ldr	r3, [r3, #92]
  2c5d60:	4798      	blx	r3
  2c5d62:	683b      	ldr	r3, [r7, #0]
  2c5d64:	9806      	ldr	r0, [sp, #24]
  2c5d66:	1c39      	adds	r1, r7, #0
  2c5d68:	6ddb      	ldr	r3, [r3, #92]
  2c5d6a:	4798      	blx	r3
  2c5d6c:	9a06      	ldr	r2, [sp, #24]
  2c5d6e:	4659      	mov	r1, fp
  2c5d70:	6848      	ldr	r0, [r1, #4]
  2c5d72:	6851      	ldr	r1, [r2, #4]
  2c5d74:	f7b8 ed96 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5d78:	9a06      	ldr	r2, [sp, #24]
  2c5d7a:	465b      	mov	r3, fp
  2c5d7c:	1c05      	adds	r5, r0, #0
  2c5d7e:	6891      	ldr	r1, [r2, #8]
  2c5d80:	6898      	ldr	r0, [r3, #8]
  2c5d82:	f7b8 ed90 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5d86:	9a06      	ldr	r2, [sp, #24]
  2c5d88:	9001      	str	r0, [sp, #4]
  2c5d8a:	465b      	mov	r3, fp
  2c5d8c:	6811      	ldr	r1, [r2, #0]
  2c5d8e:	6818      	ldr	r0, [r3, #0]
  2c5d90:	f7b8 ed88 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5d94:	9b07      	ldr	r3, [sp, #28]
  2c5d96:	605d      	str	r5, [r3, #4]
  2c5d98:	6018      	str	r0, [r3, #0]
  2c5d9a:	9801      	ldr	r0, [sp, #4]
  2c5d9c:	6098      	str	r0, [r3, #8]
  2c5d9e:	9807      	ldr	r0, [sp, #28]
  2c5da0:	f7ca f86a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c5da4:	1c05      	adds	r5, r0, #0
  2c5da6:	988d      	ldr	r0, [sp, #564]
  2c5da8:	f7b8 ef98 	blx	27ecdc <_stack+0x1fecdc>
  2c5dac:	4b5b      	ldr	r3, [pc, #364]	(2c5f1c <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2dc>)
  2c5dae:	4a5a      	ldr	r2, [pc, #360]	(2c5f18 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2d8>)
  2c5db0:	f7b9 e87e 	blx	27eeb0 <_stack+0x1feeb0>
  2c5db4:	4a5a      	ldr	r2, [pc, #360]	(2c5f20 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2e0>)
  2c5db6:	4b5b      	ldr	r3, [pc, #364]	(2c5f24 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2e4>)
  2c5db8:	f7b8 ed56 	blx	27e868 <_stack+0x1fe868>
  2c5dbc:	f7b8 ec88 	blx	27e6d0 <_stack+0x1fe6d0>
  2c5dc0:	9a08      	ldr	r2, [sp, #32]
  2c5dc2:	9002      	str	r0, [sp, #8]
  2c5dc4:	9103      	str	r1, [sp, #12]
  2c5dc6:	6811      	ldr	r1, [r2, #0]
  2c5dc8:	6828      	ldr	r0, [r5, #0]
  2c5dca:	f7b9 e9e0 	blx	27f18c <_stack+0x1ff18c>
  2c5dce:	9b08      	ldr	r3, [sp, #32]
  2c5dd0:	9005      	str	r0, [sp, #20]
  2c5dd2:	6868      	ldr	r0, [r5, #4]
  2c5dd4:	6859      	ldr	r1, [r3, #4]
  2c5dd6:	f7b9 e9da 	blx	27f18c <_stack+0x1ff18c>
  2c5dda:	1c01      	adds	r1, r0, #0
  2c5ddc:	9805      	ldr	r0, [sp, #20]
  2c5dde:	f7b9 e8fe 	blx	27efdc <_stack+0x1fefdc>
  2c5de2:	9a08      	ldr	r2, [sp, #32]
  2c5de4:	9005      	str	r0, [sp, #20]
  2c5de6:	68a8      	ldr	r0, [r5, #8]
  2c5de8:	6891      	ldr	r1, [r2, #8]
  2c5dea:	f7b9 e9d0 	blx	27f18c <_stack+0x1ff18c>
  2c5dee:	1c01      	adds	r1, r0, #0
  2c5df0:	9805      	ldr	r0, [sp, #20]
  2c5df2:	f7b9 e8f4 	blx	27efdc <_stack+0x1fefdc>
  2c5df6:	f7b8 ef72 	blx	27ecdc <_stack+0x1fecdc>
  2c5dfa:	9a02      	ldr	r2, [sp, #8]
  2c5dfc:	9b03      	ldr	r3, [sp, #12]
  2c5dfe:	f7b8 eb4e 	blx	27e49c <_stack+0x1fe49c>
  2c5e02:	2800      	cmp	r0, #0
  2c5e04:	d100      	bne.n	2c5e08 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x1c8>
  2c5e06:	e78a      	b.n	2c5d1e <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xde>
  2c5e08:	6833      	ldr	r3, [r6, #0]
  2c5e0a:	ad76      	add	r5, sp, #472
  2c5e0c:	1c28      	adds	r0, r5, #0
  2c5e0e:	6ddb      	ldr	r3, [r3, #92]
  2c5e10:	1c31      	adds	r1, r6, #0
  2c5e12:	4798      	blx	r3
  2c5e14:	466b      	mov	r3, sp
  2c5e16:	33cd      	adds	r3, #205
  2c5e18:	33ff      	adds	r3, #255
  2c5e1a:	9302      	str	r3, [sp, #8]
  2c5e1c:	683b      	ldr	r3, [r7, #0]
  2c5e1e:	9802      	ldr	r0, [sp, #8]
  2c5e20:	1c39      	adds	r1, r7, #0
  2c5e22:	6ddb      	ldr	r3, [r3, #92]
  2c5e24:	4798      	blx	r3
  2c5e26:	9973      	ldr	r1, [sp, #460]
  2c5e28:	9876      	ldr	r0, [sp, #472]
  2c5e2a:	f7b8 ed3c 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5e2e:	9a02      	ldr	r2, [sp, #8]
  2c5e30:	9005      	str	r0, [sp, #20]
  2c5e32:	6868      	ldr	r0, [r5, #4]
  2c5e34:	6851      	ldr	r1, [r2, #4]
  2c5e36:	f7b8 ed36 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5e3a:	9b02      	ldr	r3, [sp, #8]
  2c5e3c:	9009      	str	r0, [sp, #36]
  2c5e3e:	68a8      	ldr	r0, [r5, #8]
  2c5e40:	6899      	ldr	r1, [r3, #8]
  2c5e42:	f7b8 ed30 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5e46:	1c05      	adds	r5, r0, #0
  2c5e48:	9805      	ldr	r0, [sp, #20]
  2c5e4a:	1c01      	adds	r1, r0, #0
  2c5e4c:	f7b9 e99e 	blx	27f18c <_stack+0x1ff18c>
  2c5e50:	9002      	str	r0, [sp, #8]
  2c5e52:	9809      	ldr	r0, [sp, #36]
  2c5e54:	1c01      	adds	r1, r0, #0
  2c5e56:	f7b9 e99a 	blx	27f18c <_stack+0x1ff18c>
  2c5e5a:	1c01      	adds	r1, r0, #0
  2c5e5c:	9802      	ldr	r0, [sp, #8]
  2c5e5e:	f7b9 e8be 	blx	27efdc <_stack+0x1fefdc>
  2c5e62:	1c29      	adds	r1, r5, #0
  2c5e64:	9002      	str	r0, [sp, #8]
  2c5e66:	1c28      	adds	r0, r5, #0
  2c5e68:	f7b9 e990 	blx	27f18c <_stack+0x1ff18c>
  2c5e6c:	1c01      	adds	r1, r0, #0
  2c5e6e:	9802      	ldr	r0, [sp, #8]
  2c5e70:	f7b9 e8b4 	blx	27efdc <_stack+0x1fefdc>
  2c5e74:	f7b8 ef32 	blx	27ecdc <_stack+0x1fecdc>
  2c5e78:	f7b8 ec5a 	blx	27e730 <_stack+0x1fe730>
  2c5e7c:	f7b8 ee92 	blx	27eba4 <_stack+0x1feba4>
  2c5e80:	1c01      	adds	r1, r0, #0
  2c5e82:	988c      	ldr	r0, [sp, #560]
  2c5e84:	f7b8 ed0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5e88:	998c      	ldr	r1, [sp, #560]
  2c5e8a:	f7b9 e914 	blx	27f0b4 <_stack+0x1ff0b4>
  2c5e8e:	2100      	movs	r1, #0
  2c5e90:	1c05      	adds	r5, r0, #0
  2c5e92:	f7b8 eea6 	blx	27ebe0 <_stack+0x1febe0>
  2c5e96:	2800      	cmp	r0, #0
  2c5e98:	d032      	beq.n	2c5f00 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2c0>
  2c5e9a:	2500      	movs	r5, #0
  2c5e9c:	988e      	ldr	r0, [sp, #568]
  2c5e9e:	f7b8 ef78 	blx	27ed90 <_stack+0x1fed90>
  2c5ea2:	1c29      	adds	r1, r5, #0
  2c5ea4:	f7b9 e972 	blx	27f18c <_stack+0x1ff18c>
  2c5ea8:	f7b8 ed74 	blx	27e994 <_stack+0x1fe994>
  2c5eac:	1c01      	adds	r1, r0, #0
  2c5eae:	6830      	ldr	r0, [r6, #0]
  2c5eb0:	23b8      	movs	r3, #184
  2c5eb2:	2204      	movs	r2, #4
  2c5eb4:	58c5      	ldr	r5, [r0, r3]
  2c5eb6:	1c30      	adds	r0, r6, #0
  2c5eb8:	1c3b      	adds	r3, r7, #0
  2c5eba:	47a8      	blx	r5
  2c5ebc:	1c30      	adds	r0, r6, #0
  2c5ebe:	f7d7 fcbf 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2c5ec2:	2800      	cmp	r0, #0
  2c5ec4:	d006      	beq.n	2c5ed4 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x294>
  2c5ec6:	4b1c      	ldr	r3, [pc, #112]	(2c5f38 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2f8>)
  2c5ec8:	5cf3      	ldrb	r3, [r6, r3]
  2c5eca:	2b00      	cmp	r3, #0
  2c5ecc:	d102      	bne.n	2c5ed4 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x294>
  2c5ece:	1c30      	adds	r0, r6, #0
  2c5ed0:	f04a f982 	bl	3101d8 <_ZN9Character9setOnFireEv>
  2c5ed4:	4b19      	ldr	r3, [pc, #100]	(2c5f3c <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2fc>)
  2c5ed6:	4649      	mov	r1, r9
  2c5ed8:	58ca      	ldr	r2, [r1, r3]
  2c5eda:	2324      	movs	r3, #36
  2c5edc:	5cf3      	ldrb	r3, [r6, r3]
  2c5ede:	5cd3      	ldrb	r3, [r2, r3]
  2c5ee0:	061b      	lsls	r3, r3, #24
  2c5ee2:	161b      	asrs	r3, r3, #24
  2c5ee4:	2b05      	cmp	r3, #5
  2c5ee6:	d006      	beq.n	2c5ef6 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2b6>
  2c5ee8:	2b03      	cmp	r3, #3
  2c5eea:	d004      	beq.n	2c5ef6 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2b6>
  2c5eec:	2b04      	cmp	r3, #4
  2c5eee:	d002      	beq.n	2c5ef6 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2b6>
  2c5ef0:	2b06      	cmp	r3, #6
  2c5ef2:	d000      	beq.n	2c5ef6 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2b6>
  2c5ef4:	e713      	b.n	2c5d1e <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xde>
  2c5ef6:	1c30      	adds	r0, r6, #0
  2c5ef8:	2101      	movs	r1, #1
  2c5efa:	f081 fffb 	bl	347ef4 <_ZN7Vehicle13setFireSwitchEb>
  2c5efe:	e70e      	b.n	2c5d1e <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xde>
  2c5f00:	21fe      	movs	r1, #254
  2c5f02:	1c28      	adds	r0, r5, #0
  2c5f04:	0589      	lsls	r1, r1, #22
  2c5f06:	f7b8 ee6c 	blx	27ebe0 <_stack+0x1febe0>
  2c5f0a:	2800      	cmp	r0, #0
  2c5f0c:	d1c6      	bne.n	2c5e9c <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x25c>
  2c5f0e:	25fe      	movs	r5, #254
  2c5f10:	05ad      	lsls	r5, r5, #22
  2c5f12:	e7c3      	b.n	2c5e9c <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x25c>
  2c5f14:	46c0      	nop			(mov r8, r8)
  2c5f16:	46c0      	nop			(mov r8, r8)
  2c5f18:	53c8d4f1 	.word	0x53c8d4f1
  2c5f1c:	400921fb 	.word	0x400921fb
  2c5f20:	00000000 	.word	0x00000000
  2c5f24:	40668000 	.word	0x40668000
  2c5f28:	fffffdf4 	.word	0xfffffdf4
  2c5f2c:	003adf2a 	.word	0x003adf2a
  2c5f30:	000012ac 	.word	0x000012ac
  2c5f34:	42c80000 	.word	0x42c80000
  2c5f38:	000006e4 	.word	0x000006e4
  2c5f3c:	000005a4 	.word	0x000005a4
