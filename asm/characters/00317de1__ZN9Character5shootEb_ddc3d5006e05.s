/* _ZN9Character5shootEb
 * Character::shoot(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67265
 * Address: 0x00317de1  Size: 0x200
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67265
 * Status: analysis listing
 */

00317de0 <_ZN9Character5shootEb>:
  317de0:	b5f0      	push	{r4, r5, r6, r7, lr}
  317de2:	4657      	mov	r7, sl
  317de4:	4646      	mov	r6, r8
  317de6:	b4c0      	push	{r6, r7}
  317de8:	6803      	ldr	r3, [r0, #0]
  317dea:	269e      	movs	r6, #158
  317dec:	0076      	lsls	r6, r6, #1
  317dee:	b08b      	sub	sp, #44
  317df0:	599b      	ldr	r3, [r3, r6]
  317df2:	1c04      	adds	r4, r0, #0
  317df4:	1c0d      	adds	r5, r1, #0
  317df6:	4798      	blx	r3
  317df8:	2800      	cmp	r0, #0
  317dfa:	d007      	beq.n	317e0c <_ZN9Character5shootEb+0x2c>
  317dfc:	6823      	ldr	r3, [r4, #0]
  317dfe:	1c20      	adds	r0, r4, #0
  317e00:	599b      	ldr	r3, [r3, r6]
  317e02:	4798      	blx	r3
  317e04:	f7ad fb8e 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  317e08:	2801      	cmp	r0, #1
  317e0a:	d07b      	beq.n	317f04 <_ZN9Character5shootEb+0x124>
  317e0c:	6822      	ldr	r2, [r4, #0]
  317e0e:	239e      	movs	r3, #158
  317e10:	005b      	lsls	r3, r3, #1
  317e12:	58d3      	ldr	r3, [r2, r3]
  317e14:	1c20      	adds	r0, r4, #0
  317e16:	4798      	blx	r3
  317e18:	2800      	cmp	r0, #0
  317e1a:	d073      	beq.n	317f04 <_ZN9Character5shootEb+0x124>
  317e1c:	1c20      	adds	r0, r4, #0
  317e1e:	f7f4 fb27 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  317e22:	2800      	cmp	r0, #0
  317e24:	d13e      	bne.n	317ea4 <_ZN9Character5shootEb+0xc4>
  317e26:	4e69      	ldr	r6, [pc, #420]	(317fcc <_ZN9Character5shootEb+0x1ec>)
  317e28:	59a3      	ldr	r3, [r4, r6]
  317e2a:	2b00      	cmp	r3, #0
  317e2c:	d03a      	beq.n	317ea4 <_ZN9Character5shootEb+0xc4>
  317e2e:	6823      	ldr	r3, [r4, #0]
  317e30:	af07      	add	r7, sp, #28
  317e32:	1c38      	adds	r0, r7, #0
  317e34:	6ddb      	ldr	r3, [r3, #92]
  317e36:	1c21      	adds	r1, r4, #0
  317e38:	4798      	blx	r3
  317e3a:	59a1      	ldr	r1, [r4, r6]
  317e3c:	ae04      	add	r6, sp, #16
  317e3e:	1c30      	adds	r0, r6, #0
  317e40:	680b      	ldr	r3, [r1, #0]
  317e42:	6ddb      	ldr	r3, [r3, #92]
  317e44:	4798      	blx	r3
  317e46:	9904      	ldr	r1, [sp, #16]
  317e48:	9807      	ldr	r0, [sp, #28]
  317e4a:	f766 ed2c 	blx	27e8a4 <_stack+0x1fe8a4>
  317e4e:	6871      	ldr	r1, [r6, #4]
  317e50:	4680      	mov	r8, r0
  317e52:	6878      	ldr	r0, [r7, #4]
  317e54:	f766 ed26 	blx	27e8a4 <_stack+0x1fe8a4>
  317e58:	68b1      	ldr	r1, [r6, #8]
  317e5a:	4682      	mov	sl, r0
  317e5c:	68b8      	ldr	r0, [r7, #8]
  317e5e:	f766 ed22 	blx	27e8a4 <_stack+0x1fe8a4>
  317e62:	4641      	mov	r1, r8
  317e64:	1c06      	adds	r6, r0, #0
  317e66:	4640      	mov	r0, r8
  317e68:	f767 e990 	blx	27f18c <_stack+0x1ff18c>
  317e6c:	4651      	mov	r1, sl
  317e6e:	1c07      	adds	r7, r0, #0
  317e70:	4650      	mov	r0, sl
  317e72:	f767 e98c 	blx	27f18c <_stack+0x1ff18c>
  317e76:	1c01      	adds	r1, r0, #0
  317e78:	1c38      	adds	r0, r7, #0
  317e7a:	f767 e8b0 	blx	27efdc <_stack+0x1fefdc>
  317e7e:	1c31      	adds	r1, r6, #0
  317e80:	1c07      	adds	r7, r0, #0
  317e82:	1c30      	adds	r0, r6, #0
  317e84:	f767 e982 	blx	27f18c <_stack+0x1ff18c>
  317e88:	1c01      	adds	r1, r0, #0
  317e8a:	1c38      	adds	r0, r7, #0
  317e8c:	f767 e8a6 	blx	27efdc <_stack+0x1fefdc>
  317e90:	f766 ef24 	blx	27ecdc <_stack+0x1fecdc>
  317e94:	f766 ec4c 	blx	27e730 <_stack+0x1fe730>
  317e98:	f766 ee84 	blx	27eba4 <_stack+0x1feba4>
  317e9c:	f05e efc6 	blx	376e2c <__aeabi_f2uiz>
  317ea0:	4b4b      	ldr	r3, [pc, #300]	(317fd0 <_ZN9Character5shootEb+0x1f0>)
  317ea2:	50e0      	str	r0, [r4, r3]
  317ea4:	6823      	ldr	r3, [r4, #0]
  317ea6:	269e      	movs	r6, #158
  317ea8:	0076      	lsls	r6, r6, #1
  317eaa:	599b      	ldr	r3, [r3, r6]
  317eac:	1c20      	adds	r0, r4, #0
  317eae:	4798      	blx	r3
  317eb0:	4b47      	ldr	r3, [pc, #284]	(317fd0 <_ZN9Character5shootEb+0x1f0>)
  317eb2:	58e3      	ldr	r3, [r4, r3]
  317eb4:	66c3      	str	r3, [r0, #108]
  317eb6:	6823      	ldr	r3, [r4, #0]
  317eb8:	1c20      	adds	r0, r4, #0
  317eba:	599b      	ldr	r3, [r3, r6]
  317ebc:	4798      	blx	r3
  317ebe:	2800      	cmp	r0, #0
  317ec0:	d004      	beq.n	317ecc <_ZN9Character5shootEb+0xec>
  317ec2:	1c20      	adds	r0, r4, #0
  317ec4:	f7f4 fad4 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  317ec8:	2800      	cmp	r0, #0
  317eca:	d020      	beq.n	317f0e <_ZN9Character5shootEb+0x12e>
  317ecc:	6823      	ldr	r3, [r4, #0]
  317ece:	269e      	movs	r6, #158
  317ed0:	0076      	lsls	r6, r6, #1
  317ed2:	599b      	ldr	r3, [r3, r6]
  317ed4:	1c20      	adds	r0, r4, #0
  317ed6:	4798      	blx	r3
  317ed8:	1c21      	adds	r1, r4, #0
  317eda:	1c2a      	adds	r2, r5, #0
  317edc:	f7af f8ce 	bl	2c707c <_ZN6Weapon5shootEP9Characterb>
  317ee0:	2800      	cmp	r0, #0
  317ee2:	d11b      	bne.n	317f1c <_ZN9Character5shootEb+0x13c>
  317ee4:	f76a fa90 	bl	282408 <_ZN11Application11GetInstanceEv>
  317ee8:	4b3a      	ldr	r3, [pc, #232]	(317fd4 <_ZN9Character5shootEb+0x1f4>)
  317eea:	58c3      	ldr	r3, [r0, r3]
  317eec:	6a18      	ldr	r0, [r3, #32]
  317eee:	6803      	ldr	r3, [r0, #0]
  317ef0:	691b      	ldr	r3, [r3, #16]
  317ef2:	4798      	blx	r3
  317ef4:	23d1      	movs	r3, #209
  317ef6:	00db      	lsls	r3, r3, #3
  317ef8:	50e0      	str	r0, [r4, r3]
  317efa:	4b37      	ldr	r3, [pc, #220]	(317fd8 <_ZN9Character5shootEb+0x1f8>)
  317efc:	50e0      	str	r0, [r4, r3]
  317efe:	1c20      	adds	r0, r4, #0
  317f00:	f7f5 fc74 	bl	30d7ec <_ZN9Character8onCombatEv>
  317f04:	b00b      	add	sp, #44
  317f06:	bc0c      	pop	{r2, r3}
  317f08:	4690      	mov	r8, r2
  317f0a:	469a      	mov	sl, r3
  317f0c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  317f0e:	6823      	ldr	r3, [r4, #0]
  317f10:	1c20      	adds	r0, r4, #0
  317f12:	599b      	ldr	r3, [r3, r6]
  317f14:	4798      	blx	r3
  317f16:	f7ae f8a7 	bl	2c6068 <_ZN6Weapon17startGrenadeTimerEv>
  317f1a:	e7d7      	b.n	317ecc <_ZN9Character5shootEb+0xec>
  317f1c:	6823      	ldr	r3, [r4, #0]
  317f1e:	1c20      	adds	r0, r4, #0
  317f20:	599b      	ldr	r3, [r3, r6]
  317f22:	4798      	blx	r3
  317f24:	f7ad fafe 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  317f28:	280f      	cmp	r0, #15
  317f2a:	d001      	beq.n	317f30 <_ZN9Character5shootEb+0x150>
  317f2c:	f7f4 ff22 	bl	30cd74 <_ZN9Character11hearGunshotEv>
  317f30:	6822      	ldr	r2, [r4, #0]
  317f32:	239e      	movs	r3, #158
  317f34:	005b      	lsls	r3, r3, #1
  317f36:	58d3      	ldr	r3, [r2, r3]
  317f38:	1c20      	adds	r0, r4, #0
  317f3a:	4798      	blx	r3
  317f3c:	f7ad fb60 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  317f40:	2800      	cmp	r0, #0
  317f42:	d00b      	beq.n	317f5c <_ZN9Character5shootEb+0x17c>
  317f44:	6822      	ldr	r2, [r4, #0]
  317f46:	2388      	movs	r3, #136
  317f48:	005b      	lsls	r3, r3, #1
  317f4a:	58d3      	ldr	r3, [r2, r3]
  317f4c:	1c20      	adds	r0, r4, #0
  317f4e:	4798      	blx	r3
  317f50:	2800      	cmp	r0, #0
  317f52:	d0c7      	beq.n	317ee4 <_ZN9Character5shootEb+0x104>
  317f54:	4b21      	ldr	r3, [pc, #132]	(317fdc <_ZN9Character5shootEb+0x1fc>)
  317f56:	2200      	movs	r2, #0
  317f58:	54e2      	strb	r2, [r4, r3]
  317f5a:	e7c3      	b.n	317ee4 <_ZN9Character5shootEb+0x104>
  317f5c:	1c20      	adds	r0, r4, #0
  317f5e:	f776 fbf7 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  317f62:	2800      	cmp	r0, #0
  317f64:	d119      	bne.n	317f9a <_ZN9Character5shootEb+0x1ba>
  317f66:	6822      	ldr	r2, [r4, #0]
  317f68:	2106      	movs	r1, #6
  317f6a:	9100      	str	r1, [sp, #0]
  317f6c:	257d      	movs	r5, #125
  317f6e:	2100      	movs	r1, #0
  317f70:	23c4      	movs	r3, #196
  317f72:	9102      	str	r1, [sp, #8]
  317f74:	9501      	str	r5, [sp, #4]
  317f76:	005b      	lsls	r3, r3, #1
  317f78:	58d6      	ldr	r6, [r2, r3]
  317f7a:	22fe      	movs	r2, #254
  317f7c:	1c20      	adds	r0, r4, #0
  317f7e:	217f      	movs	r1, #127
  317f80:	0592      	lsls	r2, r2, #22
  317f82:	2300      	movs	r3, #0
  317f84:	47b0      	blx	r6
  317f86:	22fe      	movs	r2, #254
  317f88:	2301      	movs	r3, #1
  317f8a:	1c20      	adds	r0, r4, #0
  317f8c:	2101      	movs	r1, #1
  317f8e:	0592      	lsls	r2, r2, #22
  317f90:	9300      	str	r3, [sp, #0]
  317f92:	9501      	str	r5, [sp, #4]
  317f94:	f7f7 fa4e 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  317f98:	e7d4      	b.n	317f44 <_ZN9Character5shootEb+0x164>
  317f9a:	25ab      	movs	r5, #171
  317f9c:	00ed      	lsls	r5, r5, #3
  317f9e:	5960      	ldr	r0, [r4, r5]
  317fa0:	f786 fabc 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  317fa4:	2800      	cmp	r0, #0
  317fa6:	d00b      	beq.n	317fc0 <_ZN9Character5shootEb+0x1e0>
  317fa8:	2301      	movs	r3, #1
  317faa:	9300      	str	r3, [sp, #0]
  317fac:	22fe      	movs	r2, #254
  317fae:	237d      	movs	r3, #125
  317fb0:	9301      	str	r3, [sp, #4]
  317fb2:	1c20      	adds	r0, r4, #0
  317fb4:	2102      	movs	r1, #2
  317fb6:	0592      	lsls	r2, r2, #22
  317fb8:	2301      	movs	r3, #1
  317fba:	f7f7 fa3b 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  317fbe:	e7c1      	b.n	317f44 <_ZN9Character5shootEb+0x164>
  317fc0:	5960      	ldr	r0, [r4, r5]
  317fc2:	f786 fa9f 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  317fc6:	2800      	cmp	r0, #0
  317fc8:	d0cd      	beq.n	317f66 <_ZN9Character5shootEb+0x186>
  317fca:	e7ed      	b.n	317fa8 <_ZN9Character5shootEb+0x1c8>
  317fcc:	0000064c 	.word	0x0000064c
  317fd0:	000005b4 	.word	0x000005b4
  317fd4:	000179bc 	.word	0x000179bc
  317fd8:	0000068c 	.word	0x0000068c
  317fdc:	000006ad 	.word	0x000006ad
