/* _ZN9Character19getAttackableTargetEv
 * Character::getAttackableTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46009
 * Address: 0x00313c79  Size: 0x324
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46009
 * Status: analysis listing
 */

00313c78 <_ZN9Character19getAttackableTargetEv>:
  313c78:	b5f0      	push	{r4, r5, r6, r7, lr}
  313c7a:	465f      	mov	r7, fp
  313c7c:	4656      	mov	r6, sl
  313c7e:	464d      	mov	r5, r9
  313c80:	4644      	mov	r4, r8
  313c82:	b4f0      	push	{r4, r5, r6, r7}
  313c84:	b0a7      	sub	sp, #156
  313c86:	2300      	movs	r3, #0
  313c88:	ad21      	add	r5, sp, #132
  313c8a:	4fbf      	ldr	r7, [pc, #764]	(313f88 <_ZN9Character19getAttackableTargetEv+0x310>)
  313c8c:	9321      	str	r3, [sp, #132]
  313c8e:	606b      	str	r3, [r5, #4]
  313c90:	60ab      	str	r3, [r5, #8]
  313c92:	4bbe      	ldr	r3, [pc, #760]	(313f8c <_ZN9Character19getAttackableTargetEv+0x314>)
  313c94:	447f      	add	r7, pc
  313c96:	1c04      	adds	r4, r0, #0
  313c98:	58fb      	ldr	r3, [r7, r3]
  313c9a:	2100      	movs	r1, #0
  313c9c:	6818      	ldr	r0, [r3, #0]
  313c9e:	f789 fedf 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  313ca2:	1e06      	subs	r6, r0, #0
  313ca4:	d03c      	beq.n	313d20 <_ZN9Character19getAttackableTargetEv+0xa8>
  313ca6:	20c6      	movs	r0, #198
  313ca8:	0042      	lsls	r2, r0, #1
  313caa:	23b3      	movs	r3, #179
  313cac:	00d8      	lsls	r0, r3, #3
  313cae:	4690      	mov	r8, r2
  313cb0:	22c8      	movs	r2, #200
  313cb2:	4682      	mov	sl, r0
  313cb4:	0053      	lsls	r3, r2, #1
  313cb6:	a825      	add	r0, sp, #148
  313cb8:	4699      	mov	r9, r3
  313cba:	4683      	mov	fp, r0
  313cbc:	e002      	b.n	313cc4 <_ZN9Character19getAttackableTargetEv+0x4c>
  313cbe:	68f6      	ldr	r6, [r6, #12]
  313cc0:	2e00      	cmp	r6, #0
  313cc2:	d02d      	beq.n	313d20 <_ZN9Character19getAttackableTargetEv+0xa8>
  313cc4:	42b4      	cmp	r4, r6
  313cc6:	d0fa      	beq.n	313cbe <_ZN9Character19getAttackableTargetEv+0x46>
  313cc8:	1c30      	adds	r0, r6, #0
  313cca:	f789 fdb9 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  313cce:	2800      	cmp	r0, #0
  313cd0:	d0f5      	beq.n	313cbe <_ZN9Character19getAttackableTargetEv+0x46>
  313cd2:	9625      	str	r6, [sp, #148]
  313cd4:	6833      	ldr	r3, [r6, #0]
  313cd6:	4642      	mov	r2, r8
  313cd8:	1c30      	adds	r0, r6, #0
  313cda:	589b      	ldr	r3, [r3, r2]
  313cdc:	4798      	blx	r3
  313cde:	2800      	cmp	r0, #0
  313ce0:	d0ed      	beq.n	313cbe <_ZN9Character19getAttackableTargetEv+0x46>
  313ce2:	f7af fd0b 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  313ce6:	9a25      	ldr	r2, [sp, #148]
  313ce8:	4653      	mov	r3, sl
  313cea:	58e1      	ldr	r1, [r4, r3]
  313cec:	58d2      	ldr	r2, [r2, r3]
  313cee:	f00e f84b 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  313cf2:	2800      	cmp	r0, #0
  313cf4:	d1e3      	bne.n	313cbe <_ZN9Character19getAttackableTargetEv+0x46>
  313cf6:	6823      	ldr	r3, [r4, #0]
  313cf8:	4648      	mov	r0, r9
  313cfa:	9925      	ldr	r1, [sp, #148]
  313cfc:	581b      	ldr	r3, [r3, r0]
  313cfe:	1c20      	adds	r0, r4, #0
  313d00:	4798      	blx	r3
  313d02:	2800      	cmp	r0, #0
  313d04:	d0db      	beq.n	313cbe <_ZN9Character19getAttackableTargetEv+0x46>
  313d06:	6869      	ldr	r1, [r5, #4]
  313d08:	68ab      	ldr	r3, [r5, #8]
  313d0a:	4299      	cmp	r1, r3
  313d0c:	d100      	bne.n	313d10 <_ZN9Character19getAttackableTargetEv+0x98>
  313d0e:	e12f      	b.n	313f70 <_ZN9Character19getAttackableTargetEv+0x2f8>
  313d10:	9b25      	ldr	r3, [sp, #148]
  313d12:	600b      	str	r3, [r1, #0]
  313d14:	686b      	ldr	r3, [r5, #4]
  313d16:	3304      	adds	r3, #4
  313d18:	606b      	str	r3, [r5, #4]
  313d1a:	68f6      	ldr	r6, [r6, #12]
  313d1c:	2e00      	cmp	r6, #0
  313d1e:	d1d1      	bne.n	313cc4 <_ZN9Character19getAttackableTargetEv+0x4c>
  313d20:	1c20      	adds	r0, r4, #0
  313d22:	f7f8 fb95 	bl	30c450 <_ZNK9Character8isPlayerEv>
  313d26:	2800      	cmp	r0, #0
  313d28:	d110      	bne.n	313d4c <_ZN9Character19getAttackableTargetEv+0xd4>
  313d2a:	6822      	ldr	r2, [r4, #0]
  313d2c:	23c8      	movs	r3, #200
  313d2e:	005b      	lsls	r3, r3, #1
  313d30:	58d3      	ldr	r3, [r2, r3]
  313d32:	4a97      	ldr	r2, [pc, #604]	(313f90 <_ZN9Character19getAttackableTargetEv+0x318>)
  313d34:	58be      	ldr	r6, [r7, r2]
  313d36:	6832      	ldr	r2, [r6, #0]
  313d38:	1d11      	adds	r1, r2, #4
  313d3a:	1e50      	subs	r0, r2, #1
  313d3c:	4182      	sbcs	r2, r0
  313d3e:	4252      	negs	r2, r2
  313d40:	4011      	ands	r1, r2
  313d42:	1c20      	adds	r0, r4, #0
  313d44:	4798      	blx	r3
  313d46:	2800      	cmp	r0, #0
  313d48:	d000      	beq.n	313d4c <_ZN9Character19getAttackableTargetEv+0xd4>
  313d4a:	e101      	b.n	313f50 <_ZN9Character19getAttackableTargetEv+0x2d8>
  313d4c:	686b      	ldr	r3, [r5, #4]
  313d4e:	9821      	ldr	r0, [sp, #132]
  313d50:	2200      	movs	r2, #0
  313d52:	920a      	str	r2, [sp, #40]
  313d54:	1a1b      	subs	r3, r3, r0
  313d56:	109b      	asrs	r3, r3, #2
  313d58:	2b00      	cmp	r3, #0
  313d5a:	d100      	bne.n	313d5e <_ZN9Character19getAttackableTargetEv+0xe6>
  313d5c:	e0eb      	b.n	313f36 <_ZN9Character19getAttackableTargetEv+0x2be>
  313d5e:	aa1b      	add	r2, sp, #108
  313d60:	2300      	movs	r3, #0
  313d62:	a81e      	add	r0, sp, #120
  313d64:	4692      	mov	sl, r2
  313d66:	466a      	mov	r2, sp
  313d68:	3248      	adds	r2, #72
  313d6a:	930b      	str	r3, [sp, #44]
  313d6c:	4680      	mov	r8, r0
  313d6e:	ab18      	add	r3, sp, #96
  313d70:	a815      	add	r0, sp, #84
  313d72:	4699      	mov	r9, r3
  313d74:	4683      	mov	fp, r0
  313d76:	9206      	str	r2, [sp, #24]
  313d78:	466b      	mov	r3, sp
  313d7a:	209e      	movs	r0, #158
  313d7c:	22ca      	movs	r2, #202
  313d7e:	2600      	movs	r6, #0
  313d80:	333c      	adds	r3, #60
  313d82:	0040      	lsls	r0, r0, #1
  313d84:	0052      	lsls	r2, r2, #1
  313d86:	960a      	str	r6, [sp, #40]
  313d88:	2700      	movs	r7, #0
  313d8a:	9305      	str	r3, [sp, #20]
  313d8c:	900c      	str	r0, [sp, #48]
  313d8e:	920d      	str	r2, [sp, #52]
  313d90:	e008      	b.n	313da4 <_ZN9Character19getAttackableTargetEv+0x12c>
  313d92:	6828      	ldr	r0, [r5, #0]
  313d94:	686b      	ldr	r3, [r5, #4]
  313d96:	3701      	adds	r7, #1
  313d98:	1c3e      	adds	r6, r7, #0
  313d9a:	1a1b      	subs	r3, r3, r0
  313d9c:	109b      	asrs	r3, r3, #2
  313d9e:	429f      	cmp	r7, r3
  313da0:	d300      	bcc.n	313da4 <_ZN9Character19getAttackableTargetEv+0x12c>
  313da2:	e0c8      	b.n	313f36 <_ZN9Character19getAttackableTargetEv+0x2be>
  313da4:	980c      	ldr	r0, [sp, #48]
  313da6:	6823      	ldr	r3, [r4, #0]
  313da8:	00b6      	lsls	r6, r6, #2
  313daa:	581b      	ldr	r3, [r3, r0]
  313dac:	1c20      	adds	r0, r4, #0
  313dae:	4798      	blx	r3
  313db0:	f7b1 fbc4 	bl	2c553c <_ZNK6Weapon10getRangeSQEv>
  313db4:	f76a efec 	blx	27ed90 <_stack+0x1fed90>
  313db8:	6823      	ldr	r3, [r4, #0]
  313dba:	9009      	str	r0, [sp, #36]
  313dbc:	1c21      	adds	r1, r4, #0
  313dbe:	6ddb      	ldr	r3, [r3, #92]
  313dc0:	4640      	mov	r0, r8
  313dc2:	4798      	blx	r3
  313dc4:	682b      	ldr	r3, [r5, #0]
  313dc6:	4650      	mov	r0, sl
  313dc8:	5999      	ldr	r1, [r3, r6]
  313dca:	680b      	ldr	r3, [r1, #0]
  313dcc:	6ddb      	ldr	r3, [r3, #92]
  313dce:	4798      	blx	r3
  313dd0:	4642      	mov	r2, r8
  313dd2:	4653      	mov	r3, sl
  313dd4:	6819      	ldr	r1, [r3, #0]
  313dd6:	6810      	ldr	r0, [r2, #0]
  313dd8:	f76a ed64 	blx	27e8a4 <_stack+0x1fe8a4>
  313ddc:	4642      	mov	r2, r8
  313dde:	9003      	str	r0, [sp, #12]
  313de0:	4653      	mov	r3, sl
  313de2:	6859      	ldr	r1, [r3, #4]
  313de4:	6850      	ldr	r0, [r2, #4]
  313de6:	f76a ed5e 	blx	27e8a4 <_stack+0x1fe8a4>
  313dea:	4642      	mov	r2, r8
  313dec:	9007      	str	r0, [sp, #28]
  313dee:	4653      	mov	r3, sl
  313df0:	6890      	ldr	r0, [r2, #8]
  313df2:	6899      	ldr	r1, [r3, #8]
  313df4:	f76a ed56 	blx	27e8a4 <_stack+0x1fe8a4>
  313df8:	6823      	ldr	r3, [r4, #0]
  313dfa:	9008      	str	r0, [sp, #32]
  313dfc:	1c21      	adds	r1, r4, #0
  313dfe:	6e9b      	ldr	r3, [r3, #104]
  313e00:	4648      	mov	r0, r9
  313e02:	4798      	blx	r3
  313e04:	682b      	ldr	r3, [r5, #0]
  313e06:	4658      	mov	r0, fp
  313e08:	5999      	ldr	r1, [r3, r6]
  313e0a:	680b      	ldr	r3, [r1, #0]
  313e0c:	6ddb      	ldr	r3, [r3, #92]
  313e0e:	4798      	blx	r3
  313e10:	6823      	ldr	r3, [r4, #0]
  313e12:	9806      	ldr	r0, [sp, #24]
  313e14:	1c21      	adds	r1, r4, #0
  313e16:	6ddb      	ldr	r3, [r3, #92]
  313e18:	4798      	blx	r3
  313e1a:	9b06      	ldr	r3, [sp, #24]
  313e1c:	465a      	mov	r2, fp
  313e1e:	6850      	ldr	r0, [r2, #4]
  313e20:	6859      	ldr	r1, [r3, #4]
  313e22:	f76a ed40 	blx	27e8a4 <_stack+0x1fe8a4>
  313e26:	9b06      	ldr	r3, [sp, #24]
  313e28:	9001      	str	r0, [sp, #4]
  313e2a:	465a      	mov	r2, fp
  313e2c:	6899      	ldr	r1, [r3, #8]
  313e2e:	6890      	ldr	r0, [r2, #8]
  313e30:	f76a ed38 	blx	27e8a4 <_stack+0x1fe8a4>
  313e34:	9b06      	ldr	r3, [sp, #24]
  313e36:	9000      	str	r0, [sp, #0]
  313e38:	465a      	mov	r2, fp
  313e3a:	6819      	ldr	r1, [r3, #0]
  313e3c:	6810      	ldr	r0, [r2, #0]
  313e3e:	f76a ed32 	blx	27e8a4 <_stack+0x1fe8a4>
  313e42:	9a05      	ldr	r2, [sp, #20]
  313e44:	6010      	str	r0, [r2, #0]
  313e46:	9b01      	ldr	r3, [sp, #4]
  313e48:	6053      	str	r3, [r2, #4]
  313e4a:	9800      	ldr	r0, [sp, #0]
  313e4c:	6090      	str	r0, [r2, #8]
  313e4e:	9805      	ldr	r0, [sp, #20]
  313e50:	f77c f812 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  313e54:	9002      	str	r0, [sp, #8]
  313e56:	9b02      	ldr	r3, [sp, #8]
  313e58:	464a      	mov	r2, r9
  313e5a:	6810      	ldr	r0, [r2, #0]
  313e5c:	6819      	ldr	r1, [r3, #0]
  313e5e:	f76b e996 	blx	27f18c <_stack+0x1ff18c>
  313e62:	9b02      	ldr	r3, [sp, #8]
  313e64:	464a      	mov	r2, r9
  313e66:	9004      	str	r0, [sp, #16]
  313e68:	6859      	ldr	r1, [r3, #4]
  313e6a:	6850      	ldr	r0, [r2, #4]
  313e6c:	f76b e98e 	blx	27f18c <_stack+0x1ff18c>
  313e70:	1c01      	adds	r1, r0, #0
  313e72:	9804      	ldr	r0, [sp, #16]
  313e74:	f76b e8b2 	blx	27efdc <_stack+0x1fefdc>
  313e78:	9b02      	ldr	r3, [sp, #8]
  313e7a:	464a      	mov	r2, r9
  313e7c:	9004      	str	r0, [sp, #16]
  313e7e:	6899      	ldr	r1, [r3, #8]
  313e80:	6890      	ldr	r0, [r2, #8]
  313e82:	f76b e984 	blx	27f18c <_stack+0x1ff18c>
  313e86:	1c01      	adds	r1, r0, #0
  313e88:	9804      	ldr	r0, [sp, #16]
  313e8a:	f76b e8a8 	blx	27efdc <_stack+0x1fefdc>
  313e8e:	21fe      	movs	r1, #254
  313e90:	0589      	lsls	r1, r1, #22
  313e92:	f76b e8a4 	blx	27efdc <_stack+0x1fefdc>
  313e96:	6822      	ldr	r2, [r4, #0]
  313e98:	9004      	str	r0, [sp, #16]
  313e9a:	682b      	ldr	r3, [r5, #0]
  313e9c:	980d      	ldr	r0, [sp, #52]
  313e9e:	5999      	ldr	r1, [r3, r6]
  313ea0:	5813      	ldr	r3, [r2, r0]
  313ea2:	1c20      	adds	r0, r4, #0
  313ea4:	4798      	blx	r3
  313ea6:	9002      	str	r0, [sp, #8]
  313ea8:	9803      	ldr	r0, [sp, #12]
  313eaa:	1c01      	adds	r1, r0, #0
  313eac:	f76b e96e 	blx	27f18c <_stack+0x1ff18c>
  313eb0:	9003      	str	r0, [sp, #12]
  313eb2:	9807      	ldr	r0, [sp, #28]
  313eb4:	1c01      	adds	r1, r0, #0
  313eb6:	f76b e96a 	blx	27f18c <_stack+0x1ff18c>
  313eba:	1c01      	adds	r1, r0, #0
  313ebc:	9803      	ldr	r0, [sp, #12]
  313ebe:	f76b e88e 	blx	27efdc <_stack+0x1fefdc>
  313ec2:	9003      	str	r0, [sp, #12]
  313ec4:	9808      	ldr	r0, [sp, #32]
  313ec6:	1c01      	adds	r1, r0, #0
  313ec8:	f76b e960 	blx	27f18c <_stack+0x1ff18c>
  313ecc:	1c01      	adds	r1, r0, #0
  313ece:	9803      	ldr	r0, [sp, #12]
  313ed0:	f76b e884 	blx	27efdc <_stack+0x1fefdc>
  313ed4:	1c01      	adds	r1, r0, #0
  313ed6:	9809      	ldr	r0, [sp, #36]
  313ed8:	f76b e8ec 	blx	27f0b4 <_stack+0x1ff0b4>
  313edc:	492d      	ldr	r1, [pc, #180]	(313f94 <_ZN9Character19getAttackableTargetEv+0x31c>)
  313ede:	f76b e956 	blx	27f18c <_stack+0x1ff18c>
  313ee2:	492d      	ldr	r1, [pc, #180]	(313f98 <_ZN9Character19getAttackableTargetEv+0x320>)
  313ee4:	f76b e952 	blx	27f18c <_stack+0x1ff18c>
  313ee8:	492a      	ldr	r1, [pc, #168]	(313f94 <_ZN9Character19getAttackableTargetEv+0x31c>)
  313eea:	9003      	str	r0, [sp, #12]
  313eec:	9804      	ldr	r0, [sp, #16]
  313eee:	f76b e94e 	blx	27f18c <_stack+0x1ff18c>
  313ef2:	4929      	ldr	r1, [pc, #164]	(313f98 <_ZN9Character19getAttackableTargetEv+0x320>)
  313ef4:	f76b e94a 	blx	27f18c <_stack+0x1ff18c>
  313ef8:	1c01      	adds	r1, r0, #0
  313efa:	9803      	ldr	r0, [sp, #12]
  313efc:	f76b e946 	blx	27f18c <_stack+0x1ff18c>
  313f00:	1c01      	adds	r1, r0, #0
  313f02:	9802      	ldr	r0, [sp, #8]
  313f04:	f76b e942 	blx	27f18c <_stack+0x1ff18c>
  313f08:	9a0a      	ldr	r2, [sp, #40]
  313f0a:	9002      	str	r0, [sp, #8]
  313f0c:	2a00      	cmp	r2, #0
  313f0e:	d005      	beq.n	313f1c <_ZN9Character19getAttackableTargetEv+0x2a4>
  313f10:	990b      	ldr	r1, [sp, #44]
  313f12:	f76a ec92 	blx	27e838 <_stack+0x1fe838>
  313f16:	2800      	cmp	r0, #0
  313f18:	d100      	bne.n	313f1c <_ZN9Character19getAttackableTargetEv+0x2a4>
  313f1a:	e73a      	b.n	313d92 <_ZN9Character19getAttackableTargetEv+0x11a>
  313f1c:	6828      	ldr	r0, [r5, #0]
  313f1e:	9b02      	ldr	r3, [sp, #8]
  313f20:	3701      	adds	r7, #1
  313f22:	5986      	ldr	r6, [r0, r6]
  313f24:	930b      	str	r3, [sp, #44]
  313f26:	686b      	ldr	r3, [r5, #4]
  313f28:	960a      	str	r6, [sp, #40]
  313f2a:	1c3e      	adds	r6, r7, #0
  313f2c:	1a1b      	subs	r3, r3, r0
  313f2e:	109b      	asrs	r3, r3, #2
  313f30:	429f      	cmp	r7, r3
  313f32:	d200      	bcs.n	313f36 <_ZN9Character19getAttackableTargetEv+0x2be>
  313f34:	e736      	b.n	313da4 <_ZN9Character19getAttackableTargetEv+0x12c>
  313f36:	2800      	cmp	r0, #0
  313f38:	d002      	beq.n	313f40 <_ZN9Character19getAttackableTargetEv+0x2c8>
  313f3a:	2100      	movs	r1, #0
  313f3c:	f76d fa3c 	bl	2813b8 <_Z10CustomFreePvi>
  313f40:	980a      	ldr	r0, [sp, #40]
  313f42:	b027      	add	sp, #156
  313f44:	bc3c      	pop	{r2, r3, r4, r5}
  313f46:	4690      	mov	r8, r2
  313f48:	4699      	mov	r9, r3
  313f4a:	46a2      	mov	sl, r4
  313f4c:	46ab      	mov	fp, r5
  313f4e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  313f50:	6832      	ldr	r2, [r6, #0]
  313f52:	1d13      	adds	r3, r2, #4
  313f54:	1e51      	subs	r1, r2, #1
  313f56:	418a      	sbcs	r2, r1
  313f58:	4252      	negs	r2, r2
  313f5a:	4013      	ands	r3, r2
  313f5c:	9324      	str	r3, [sp, #144]
  313f5e:	6869      	ldr	r1, [r5, #4]
  313f60:	68aa      	ldr	r2, [r5, #8]
  313f62:	4291      	cmp	r1, r2
  313f64:	d009      	beq.n	313f7a <_ZN9Character19getAttackableTargetEv+0x302>
  313f66:	600b      	str	r3, [r1, #0]
  313f68:	686b      	ldr	r3, [r5, #4]
  313f6a:	3304      	adds	r3, #4
  313f6c:	606b      	str	r3, [r5, #4]
  313f6e:	e6ee      	b.n	313d4e <_ZN9Character19getAttackableTargetEv+0xd6>
  313f70:	1c28      	adds	r0, r5, #0
  313f72:	465a      	mov	r2, fp
  313f74:	f7ff fe54 	bl	313c20 <_ZNSt6vectorIP9Character13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.6>
  313f78:	e6a1      	b.n	313cbe <_ZN9Character19getAttackableTargetEv+0x46>
  313f7a:	1c28      	adds	r0, r5, #0
  313f7c:	aa24      	add	r2, sp, #144
  313f7e:	f7ff fe4f 	bl	313c20 <_ZNSt6vectorIP9Character13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.6>
  313f82:	686b      	ldr	r3, [r5, #4]
  313f84:	e6e3      	b.n	313d4e <_ZN9Character19getAttackableTargetEv+0xd6>
  313f86:	46c0      	nop			(mov r8, r8)
  313f88:	0035fef0 	.word	0x0035fef0
  313f8c:	000021ac 	.word	0x000021ac
  313f90:	00002844 	.word	0x00002844
  313f94:	42c80000 	.word	0x42c80000
  313f98:	3c23d70a 	.word	0x3c23d70a
