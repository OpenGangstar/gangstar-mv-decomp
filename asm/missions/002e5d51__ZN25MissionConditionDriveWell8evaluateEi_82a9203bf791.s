/* _ZN25MissionConditionDriveWell8evaluateEi
 * MissionConditionDriveWell::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61093
 * Address: 0x002e5d51  Size: 0x27c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: MissionConditionDriveWell.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61093
 * Status: analysis listing
 */

002e5d50 <_ZN25MissionConditionDriveWell8evaluateEi>:
  2e5d50:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e5d52:	4657      	mov	r7, sl
  2e5d54:	4646      	mov	r6, r8
  2e5d56:	b4c0      	push	{r6, r7}
  2e5d58:	4d94      	ldr	r5, [pc, #592]	(2e5fac <_ZN25MissionConditionDriveWell8evaluateEi+0x25c>)
  2e5d5a:	4a95      	ldr	r2, [pc, #596]	(2e5fb0 <_ZN25MissionConditionDriveWell8evaluateEi+0x260>)
  2e5d5c:	1c04      	adds	r4, r0, #0
  2e5d5e:	447d      	add	r5, pc
  2e5d60:	58ab      	ldr	r3, [r5, r2]
  2e5d62:	4690      	mov	r8, r2
  2e5d64:	1c0f      	adds	r7, r1, #0
  2e5d66:	681b      	ldr	r3, [r3, #0]
  2e5d68:	1c18      	adds	r0, r3, #0
  2e5d6a:	469a      	mov	sl, r3
  2e5d6c:	f7cf ffe2 	bl	2b5d34 <_ZN11CHudManager24useDriveWellBGInSpyGaugeEv>
  2e5d70:	4b90      	ldr	r3, [pc, #576]	(2e5fb4 <_ZN25MissionConditionDriveWell8evaluateEi+0x264>)
  2e5d72:	6866      	ldr	r6, [r4, #4]
  2e5d74:	58eb      	ldr	r3, [r5, r3]
  2e5d76:	6818      	ldr	r0, [r3, #0]
  2e5d78:	6803      	ldr	r3, [r0, #0]
  2e5d7a:	6c5b      	ldr	r3, [r3, #68]
  2e5d7c:	4798      	blx	r3
  2e5d7e:	1a36      	subs	r6, r6, r0
  2e5d80:	4271      	negs	r1, r6
  2e5d82:	4171      	adcs	r1, r6
  2e5d84:	4650      	mov	r0, sl
  2e5d86:	f7cf ffdb 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e5d8a:	6860      	ldr	r0, [r4, #4]
  2e5d8c:	2384      	movs	r3, #132
  2e5d8e:	6802      	ldr	r2, [r0, #0]
  2e5d90:	58d3      	ldr	r3, [r2, r3]
  2e5d92:	4798      	blx	r3
  2e5d94:	1c06      	adds	r6, r0, #0
  2e5d96:	68a0      	ldr	r0, [r4, #8]
  2e5d98:	4286      	cmp	r6, r0
  2e5d9a:	d003      	beq.n	2e5da4 <_ZN25MissionConditionDriveWell8evaluateEi+0x54>
  2e5d9c:	4286      	cmp	r6, r0
  2e5d9e:	da00      	bge.n	2e5da2 <_ZN25MissionConditionDriveWell8evaluateEi+0x52>
  2e5da0:	e0c1      	b.n	2e5f26 <_ZN25MissionConditionDriveWell8evaluateEi+0x1d6>
  2e5da2:	60a6      	str	r6, [r4, #8]
  2e5da4:	6860      	ldr	r0, [r4, #4]
  2e5da6:	4b84      	ldr	r3, [pc, #528]	(2e5fb8 <_ZN25MissionConditionDriveWell8evaluateEi+0x268>)
  2e5da8:	2102      	movs	r1, #2
  2e5daa:	5cc2      	ldrb	r2, [r0, r3]
  2e5dac:	420a      	tst	r2, r1
  2e5dae:	d007      	beq.n	2e5dc0 <_ZN25MissionConditionDriveWell8evaluateEi+0x70>
  2e5db0:	438a      	bics	r2, r1
  2e5db2:	54c2      	strb	r2, [r0, r3]
  2e5db4:	6920      	ldr	r0, [r4, #16]
  2e5db6:	4981      	ldr	r1, [pc, #516]	(2e5fbc <_ZN25MissionConditionDriveWell8evaluateEi+0x26c>)
  2e5db8:	f798 ed74 	blx	27e8a4 <_stack+0x1fe8a4>
  2e5dbc:	6120      	str	r0, [r4, #16]
  2e5dbe:	6860      	ldr	r0, [r4, #4]
  2e5dc0:	6802      	ldr	r2, [r0, #0]
  2e5dc2:	238c      	movs	r3, #140
  2e5dc4:	58d3      	ldr	r3, [r2, r3]
  2e5dc6:	4798      	blx	r3
  2e5dc8:	497d      	ldr	r1, [pc, #500]	(2e5fc0 <_ZN25MissionConditionDriveWell8evaluateEi+0x270>)
  2e5dca:	f798 ed36 	blx	27e838 <_stack+0x1fe838>
  2e5dce:	2800      	cmp	r0, #0
  2e5dd0:	d100      	bne.n	2e5dd4 <_ZN25MissionConditionDriveWell8evaluateEi+0x84>
  2e5dd2:	e08d      	b.n	2e5ef0 <_ZN25MissionConditionDriveWell8evaluateEi+0x1a0>
  2e5dd4:	00bb      	lsls	r3, r7, #2
  2e5dd6:	19db      	adds	r3, r3, r7
  2e5dd8:	0098      	lsls	r0, r3, #2
  2e5dda:	1818      	adds	r0, r3, r0
  2e5ddc:	f798 efd8 	blx	27ed90 <_stack+0x1fed90>
  2e5de0:	4978      	ldr	r1, [pc, #480]	(2e5fc4 <_ZN25MissionConditionDriveWell8evaluateEi+0x274>)
  2e5de2:	f799 e968 	blx	27f0b4 <_stack+0x1ff0b4>
  2e5de6:	2100      	movs	r1, #0
  2e5de8:	1c06      	adds	r6, r0, #0
  2e5dea:	f798 ed26 	blx	27e838 <_stack+0x1fe838>
  2e5dee:	2800      	cmp	r0, #0
  2e5df0:	d000      	beq.n	2e5df4 <_ZN25MissionConditionDriveWell8evaluateEi+0xa4>
  2e5df2:	e0b9      	b.n	2e5f68 <_ZN25MissionConditionDriveWell8evaluateEi+0x218>
  2e5df4:	6860      	ldr	r0, [r4, #4]
  2e5df6:	f060 fb8f 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  2e5dfa:	2800      	cmp	r0, #0
  2e5dfc:	d100      	bne.n	2e5e00 <_ZN25MissionConditionDriveWell8evaluateEi+0xb0>
  2e5dfe:	e06e      	b.n	2e5ede <_ZN25MissionConditionDriveWell8evaluateEi+0x18e>
  2e5e00:	2032      	movs	r0, #50
  2e5e02:	4378      	muls	r0, r7
  2e5e04:	f798 efc4 	blx	27ed90 <_stack+0x1fed90>
  2e5e08:	496e      	ldr	r1, [pc, #440]	(2e5fc4 <_ZN25MissionConditionDriveWell8evaluateEi+0x274>)
  2e5e0a:	f799 e954 	blx	27f0b4 <_stack+0x1ff0b4>
  2e5e0e:	2100      	movs	r1, #0
  2e5e10:	1c06      	adds	r6, r0, #0
  2e5e12:	f798 ed12 	blx	27e838 <_stack+0x1fe838>
  2e5e16:	2800      	cmp	r0, #0
  2e5e18:	d000      	beq.n	2e5e1c <_ZN25MissionConditionDriveWell8evaluateEi+0xcc>
  2e5e1a:	e0bb      	b.n	2e5f94 <_ZN25MissionConditionDriveWell8evaluateEi+0x244>
  2e5e1c:	6862      	ldr	r2, [r4, #4]
  2e5e1e:	2399      	movs	r3, #153
  2e5e20:	009b      	lsls	r3, r3, #2
  2e5e22:	2600      	movs	r6, #0
  2e5e24:	58d0      	ldr	r0, [r2, r3]
  2e5e26:	1c31      	adds	r1, r6, #0
  2e5e28:	f798 ed06 	blx	27e838 <_stack+0x1fe838>
  2e5e2c:	2800      	cmp	r0, #0
  2e5e2e:	d04e      	beq.n	2e5ece <_ZN25MissionConditionDriveWell8evaluateEi+0x17e>
  2e5e30:	2032      	movs	r0, #50
  2e5e32:	4378      	muls	r0, r7
  2e5e34:	f798 efac 	blx	27ed90 <_stack+0x1fed90>
  2e5e38:	4962      	ldr	r1, [pc, #392]	(2e5fc4 <_ZN25MissionConditionDriveWell8evaluateEi+0x274>)
  2e5e3a:	f799 e93c 	blx	27f0b4 <_stack+0x1ff0b4>
  2e5e3e:	1c31      	adds	r1, r6, #0
  2e5e40:	4682      	mov	sl, r0
  2e5e42:	f798 ecfa 	blx	27e838 <_stack+0x1fe838>
  2e5e46:	2800      	cmp	r0, #0
  2e5e48:	d000      	beq.n	2e5e4c <_ZN25MissionConditionDriveWell8evaluateEi+0xfc>
  2e5e4a:	e098      	b.n	2e5f7e <_ZN25MissionConditionDriveWell8evaluateEi+0x22e>
  2e5e4c:	f7a2 fbe6 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2e5e50:	6846      	ldr	r6, [r0, #4]
  2e5e52:	2e00      	cmp	r6, #0
  2e5e54:	d032      	beq.n	2e5ebc <_ZN25MissionConditionDriveWell8evaluateEi+0x16c>
  2e5e56:	00b8      	lsls	r0, r7, #2
  2e5e58:	19c7      	adds	r7, r0, r7
  2e5e5a:	0078      	lsls	r0, r7, #1
  2e5e5c:	f798 ef98 	blx	27ed90 <_stack+0x1fed90>
  2e5e60:	4958      	ldr	r1, [pc, #352]	(2e5fc4 <_ZN25MissionConditionDriveWell8evaluateEi+0x274>)
  2e5e62:	4682      	mov	sl, r0
  2e5e64:	f799 e926 	blx	27f0b4 <_stack+0x1ff0b4>
  2e5e68:	2100      	movs	r1, #0
  2e5e6a:	1c07      	adds	r7, r0, #0
  2e5e6c:	f798 ece4 	blx	27e838 <_stack+0x1fe838>
  2e5e70:	2800      	cmp	r0, #0
  2e5e72:	d16a      	bne.n	2e5f4a <_ZN25MissionConditionDriveWell8evaluateEi+0x1fa>
  2e5e74:	68e0      	ldr	r0, [r4, #12]
  2e5e76:	42b0      	cmp	r0, r6
  2e5e78:	d002      	beq.n	2e5e80 <_ZN25MissionConditionDriveWell8evaluateEi+0x130>
  2e5e7a:	42b0      	cmp	r0, r6
  2e5e7c:	db42      	blt.n	2e5f04 <_ZN25MissionConditionDriveWell8evaluateEi+0x1b4>
  2e5e7e:	60e6      	str	r6, [r4, #12]
  2e5e80:	4642      	mov	r2, r8
  2e5e82:	58ab      	ldr	r3, [r5, r2]
  2e5e84:	6921      	ldr	r1, [r4, #16]
  2e5e86:	484f      	ldr	r0, [pc, #316]	(2e5fc4 <_ZN25MissionConditionDriveWell8evaluateEi+0x274>)
  2e5e88:	681a      	ldr	r2, [r3, #0]
  2e5e8a:	23b0      	movs	r3, #176
  2e5e8c:	58d5      	ldr	r5, [r2, r3]
  2e5e8e:	f798 ed0a 	blx	27e8a4 <_stack+0x1fe8a4>
  2e5e92:	494c      	ldr	r1, [pc, #304]	(2e5fc4 <_ZN25MissionConditionDriveWell8evaluateEi+0x274>)
  2e5e94:	f799 e90e 	blx	27f0b4 <_stack+0x1ff0b4>
  2e5e98:	1c01      	adds	r1, r0, #0
  2e5e9a:	1c28      	adds	r0, r5, #0
  2e5e9c:	f7d4 f81a 	bl	2b9ed4 <_ZN5Gauge13setPercentageEf>
  2e5ea0:	6920      	ldr	r0, [r4, #16]
  2e5ea2:	2100      	movs	r1, #0
  2e5ea4:	2500      	movs	r5, #0
  2e5ea6:	f798 ed6a 	blx	27e97c <_stack+0x1fe97c>
  2e5eaa:	2800      	cmp	r0, #0
  2e5eac:	d000      	beq.n	2e5eb0 <_ZN25MissionConditionDriveWell8evaluateEi+0x160>
  2e5eae:	2501      	movs	r5, #1
  2e5eb0:	062d      	lsls	r5, r5, #24
  2e5eb2:	0e28      	lsrs	r0, r5, #24
  2e5eb4:	bc0c      	pop	{r2, r3}
  2e5eb6:	4690      	mov	r8, r2
  2e5eb8:	469a      	mov	sl, r3
  2e5eba:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e5ebc:	2700      	movs	r7, #0
  2e5ebe:	6a20      	ldr	r0, [r4, #32]
  2e5ec0:	1c39      	adds	r1, r7, #0
  2e5ec2:	f798 ecba 	blx	27e838 <_stack+0x1fe838>
  2e5ec6:	2800      	cmp	r0, #0
  2e5ec8:	d0d4      	beq.n	2e5e74 <_ZN25MissionConditionDriveWell8evaluateEi+0x124>
  2e5eca:	6227      	str	r7, [r4, #32]
  2e5ecc:	e7d2      	b.n	2e5e74 <_ZN25MissionConditionDriveWell8evaluateEi+0x124>
  2e5ece:	69e0      	ldr	r0, [r4, #28]
  2e5ed0:	1c31      	adds	r1, r6, #0
  2e5ed2:	f798 ecb2 	blx	27e838 <_stack+0x1fe838>
  2e5ed6:	2800      	cmp	r0, #0
  2e5ed8:	d0b8      	beq.n	2e5e4c <_ZN25MissionConditionDriveWell8evaluateEi+0xfc>
  2e5eda:	61e6      	str	r6, [r4, #28]
  2e5edc:	e7b6      	b.n	2e5e4c <_ZN25MissionConditionDriveWell8evaluateEi+0xfc>
  2e5ede:	2600      	movs	r6, #0
  2e5ee0:	69a0      	ldr	r0, [r4, #24]
  2e5ee2:	1c31      	adds	r1, r6, #0
  2e5ee4:	f798 eca8 	blx	27e838 <_stack+0x1fe838>
  2e5ee8:	2800      	cmp	r0, #0
  2e5eea:	d097      	beq.n	2e5e1c <_ZN25MissionConditionDriveWell8evaluateEi+0xcc>
  2e5eec:	61a6      	str	r6, [r4, #24]
  2e5eee:	e795      	b.n	2e5e1c <_ZN25MissionConditionDriveWell8evaluateEi+0xcc>
  2e5ef0:	2600      	movs	r6, #0
  2e5ef2:	6960      	ldr	r0, [r4, #20]
  2e5ef4:	1c31      	adds	r1, r6, #0
  2e5ef6:	f798 eca0 	blx	27e838 <_stack+0x1fe838>
  2e5efa:	2800      	cmp	r0, #0
  2e5efc:	d100      	bne.n	2e5f00 <_ZN25MissionConditionDriveWell8evaluateEi+0x1b0>
  2e5efe:	e779      	b.n	2e5df4 <_ZN25MissionConditionDriveWell8evaluateEi+0xa4>
  2e5f00:	6166      	str	r6, [r4, #20]
  2e5f02:	e777      	b.n	2e5df4 <_ZN25MissionConditionDriveWell8evaluateEi+0xa4>
  2e5f04:	2364      	movs	r3, #100
  2e5f06:	1a30      	subs	r0, r6, r0
  2e5f08:	4358      	muls	r0, r3
  2e5f0a:	f798 ef42 	blx	27ed90 <_stack+0x1fed90>
  2e5f0e:	2100      	movs	r1, #0
  2e5f10:	1c07      	adds	r7, r0, #0
  2e5f12:	f798 ec92 	blx	27e838 <_stack+0x1fe838>
  2e5f16:	2800      	cmp	r0, #0
  2e5f18:	d0b1      	beq.n	2e5e7e <_ZN25MissionConditionDriveWell8evaluateEi+0x12e>
  2e5f1a:	6920      	ldr	r0, [r4, #16]
  2e5f1c:	1c39      	adds	r1, r7, #0
  2e5f1e:	f798 ecc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2e5f22:	6120      	str	r0, [r4, #16]
  2e5f24:	e7ab      	b.n	2e5e7e <_ZN25MissionConditionDriveWell8evaluateEi+0x12e>
  2e5f26:	1b80      	subs	r0, r0, r6
  2e5f28:	0083      	lsls	r3, r0, #2
  2e5f2a:	1818      	adds	r0, r3, r0
  2e5f2c:	f798 ef30 	blx	27ed90 <_stack+0x1fed90>
  2e5f30:	2100      	movs	r1, #0
  2e5f32:	4682      	mov	sl, r0
  2e5f34:	f798 ec80 	blx	27e838 <_stack+0x1fe838>
  2e5f38:	2800      	cmp	r0, #0
  2e5f3a:	d100      	bne.n	2e5f3e <_ZN25MissionConditionDriveWell8evaluateEi+0x1ee>
  2e5f3c:	e731      	b.n	2e5da2 <_ZN25MissionConditionDriveWell8evaluateEi+0x52>
  2e5f3e:	6920      	ldr	r0, [r4, #16]
  2e5f40:	4651      	mov	r1, sl
  2e5f42:	f798 ecb0 	blx	27e8a4 <_stack+0x1fe8a4>
  2e5f46:	6120      	str	r0, [r4, #16]
  2e5f48:	e72b      	b.n	2e5da2 <_ZN25MissionConditionDriveWell8evaluateEi+0x52>
  2e5f4a:	6a20      	ldr	r0, [r4, #32]
  2e5f4c:	1c39      	adds	r1, r7, #0
  2e5f4e:	f799 e846 	blx	27efdc <_stack+0x1fefdc>
  2e5f52:	491d      	ldr	r1, [pc, #116]	(2e5fc8 <_ZN25MissionConditionDriveWell8evaluateEi+0x278>)
  2e5f54:	6220      	str	r0, [r4, #32]
  2e5f56:	4650      	mov	r0, sl
  2e5f58:	f799 e8ac 	blx	27f0b4 <_stack+0x1ff0b4>
  2e5f5c:	1c01      	adds	r1, r0, #0
  2e5f5e:	6920      	ldr	r0, [r4, #16]
  2e5f60:	f799 e83c 	blx	27efdc <_stack+0x1fefdc>
  2e5f64:	6120      	str	r0, [r4, #16]
  2e5f66:	e785      	b.n	2e5e74 <_ZN25MissionConditionDriveWell8evaluateEi+0x124>
  2e5f68:	6960      	ldr	r0, [r4, #20]
  2e5f6a:	1c31      	adds	r1, r6, #0
  2e5f6c:	f799 e836 	blx	27efdc <_stack+0x1fefdc>
  2e5f70:	1c31      	adds	r1, r6, #0
  2e5f72:	6160      	str	r0, [r4, #20]
  2e5f74:	6920      	ldr	r0, [r4, #16]
  2e5f76:	f798 ec96 	blx	27e8a4 <_stack+0x1fe8a4>
  2e5f7a:	6120      	str	r0, [r4, #16]
  2e5f7c:	e73a      	b.n	2e5df4 <_ZN25MissionConditionDriveWell8evaluateEi+0xa4>
  2e5f7e:	69e0      	ldr	r0, [r4, #28]
  2e5f80:	4651      	mov	r1, sl
  2e5f82:	f799 e82c 	blx	27efdc <_stack+0x1fefdc>
  2e5f86:	4651      	mov	r1, sl
  2e5f88:	61e0      	str	r0, [r4, #28]
  2e5f8a:	6920      	ldr	r0, [r4, #16]
  2e5f8c:	f798 ec8a 	blx	27e8a4 <_stack+0x1fe8a4>
  2e5f90:	6120      	str	r0, [r4, #16]
  2e5f92:	e75b      	b.n	2e5e4c <_ZN25MissionConditionDriveWell8evaluateEi+0xfc>
  2e5f94:	69a0      	ldr	r0, [r4, #24]
  2e5f96:	1c31      	adds	r1, r6, #0
  2e5f98:	f799 e820 	blx	27efdc <_stack+0x1fefdc>
  2e5f9c:	1c31      	adds	r1, r6, #0
  2e5f9e:	61a0      	str	r0, [r4, #24]
  2e5fa0:	6920      	ldr	r0, [r4, #16]
  2e5fa2:	f798 ec80 	blx	27e8a4 <_stack+0x1fe8a4>
  2e5fa6:	6120      	str	r0, [r4, #16]
  2e5fa8:	e738      	b.n	2e5e1c <_ZN25MissionConditionDriveWell8evaluateEi+0xcc>
  2e5faa:	46c0      	nop			(mov r8, r8)
  2e5fac:	0038de26 	.word	0x0038de26
  2e5fb0:	000034a4 	.word	0x000034a4
  2e5fb4:	00002844 	.word	0x00002844
  2e5fb8:	00000225 	.word	0x00000225
  2e5fbc:	41a00000 	.word	0x41a00000
  2e5fc0:	42960000 	.word	0x42960000
  2e5fc4:	447a0000 	.word	0x447a0000
  2e5fc8:	c47a0000 	.word	0xc47a0000
