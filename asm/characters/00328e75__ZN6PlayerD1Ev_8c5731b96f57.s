/* _ZN6PlayerD1Ev
 * Player::~Player()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64805
 * Address: 0x00328e75  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64805
 * Status: analysis listing
 */

00328e74 <_ZN6PlayerD1Ev>:
  328e74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  328e76:	465f      	mov	r7, fp
  328e78:	4656      	mov	r6, sl
  328e7a:	464d      	mov	r5, r9
  328e7c:	4644      	mov	r4, r8
  328e7e:	b4f0      	push	{r4, r5, r6, r7}
  328e80:	4942      	ldr	r1, [pc, #264]	(328f8c <_ZN6PlayerD1Ev+0x118>)
  328e82:	4b43      	ldr	r3, [pc, #268]	(328f90 <_ZN6PlayerD1Ev+0x11c>)
  328e84:	4d43      	ldr	r5, [pc, #268]	(328f94 <_ZN6PlayerD1Ev+0x120>)
  328e86:	4688      	mov	r8, r1
  328e88:	44f8      	add	r8, pc
  328e8a:	4642      	mov	r2, r8
  328e8c:	58d3      	ldr	r3, [r2, r3]
  328e8e:	2196      	movs	r1, #150
  328e90:	0089      	lsls	r1, r1, #2
  328e92:	1c1a      	adds	r2, r3, #0
  328e94:	3208      	adds	r2, #8
  328e96:	6002      	str	r2, [r0, #0]
  328e98:	32b0      	adds	r2, #176
  328e9a:	6042      	str	r2, [r0, #4]
  328e9c:	22f5      	movs	r2, #245
  328e9e:	185b      	adds	r3, r3, r1
  328ea0:	0092      	lsls	r2, r2, #2
  328ea2:	5083      	str	r3, [r0, r2]
  328ea4:	4b3c      	ldr	r3, [pc, #240]	(328f98 <_ZN6PlayerD1Ev+0x124>)
  328ea6:	4642      	mov	r2, r8
  328ea8:	1c04      	adds	r4, r0, #0
  328eaa:	58d3      	ldr	r3, [r2, r3]
  328eac:	5961      	ldr	r1, [r4, r5]
  328eae:	6818      	ldr	r0, [r3, #0]
  328eb0:	f79e fe4e 	bl	2c7b50 <_ZNK13WeaponManager18releaseWeaponInfosEP11WeaponInfos>
  328eb4:	2300      	movs	r3, #0
  328eb6:	5163      	str	r3, [r4, r5]
  328eb8:	1d23      	adds	r3, r4, #4
  328eba:	1c18      	adds	r0, r3, #0
  328ebc:	469b      	mov	fp, r3
  328ebe:	f7e7 ffff 	bl	310ec0 <_ZN9Character11cleanPhysicEv>
  328ec2:	f759 faa1 	bl	282408 <_ZN11Application11GetInstanceEv>
  328ec6:	4b35      	ldr	r3, [pc, #212]	(328f9c <_ZN6PlayerD1Ev+0x128>)
  328ec8:	21ed      	movs	r1, #237
  328eca:	22eb      	movs	r2, #235
  328ecc:	58c3      	ldr	r3, [r0, r3]
  328ece:	00c9      	lsls	r1, r1, #3
  328ed0:	00d2      	lsls	r2, r2, #3
  328ed2:	69db      	ldr	r3, [r3, #28]
  328ed4:	1867      	adds	r7, r4, r1
  328ed6:	18a6      	adds	r6, r4, r2
  328ed8:	685b      	ldr	r3, [r3, #4]
  328eda:	2500      	movs	r5, #0
  328edc:	469a      	mov	sl, r3
  328ede:	4b30      	ldr	r3, [pc, #192]	(328fa0 <_ZN6PlayerD1Ev+0x12c>)
  328ee0:	4699      	mov	r9, r3
  328ee2:	4649      	mov	r1, r9
  328ee4:	5863      	ldr	r3, [r4, r1]
  328ee6:	42ab      	cmp	r3, r5
  328ee8:	d014      	beq.n	328f14 <_ZN6PlayerD1Ev+0xa0>
  328eea:	6830      	ldr	r0, [r6, #0]
  328eec:	2800      	cmp	r0, #0
  328eee:	d009      	beq.n	328f04 <_ZN6PlayerD1Ev+0x90>
  328ef0:	6803      	ldr	r3, [r0, #0]
  328ef2:	6e9b      	ldr	r3, [r3, #104]
  328ef4:	4798      	blx	r3
  328ef6:	6833      	ldr	r3, [r6, #0]
  328ef8:	681a      	ldr	r2, [r3, #0]
  328efa:	3a0c      	subs	r2, #12
  328efc:	6810      	ldr	r0, [r2, #0]
  328efe:	1818      	adds	r0, r3, r0
  328f00:	f759 f8f4 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  328f04:	6839      	ldr	r1, [r7, #0]
  328f06:	2900      	cmp	r1, #0
  328f08:	d004      	beq.n	328f14 <_ZN6PlayerD1Ev+0xa0>
  328f0a:	4652      	mov	r2, sl
  328f0c:	6813      	ldr	r3, [r2, #0]
  328f0e:	4650      	mov	r0, sl
  328f10:	6e1b      	ldr	r3, [r3, #96]
  328f12:	4798      	blx	r3
  328f14:	3501      	adds	r5, #1
  328f16:	371c      	adds	r7, #28
  328f18:	3604      	adds	r6, #4
  328f1a:	2d02      	cmp	r5, #2
  328f1c:	d1e1      	bne.n	328ee2 <_ZN6PlayerD1Ev+0x6e>
  328f1e:	4658      	mov	r0, fp
  328f20:	f7eb ffcc 	bl	314ebc <_ZN9Character5cleanEv>
  328f24:	69e5      	ldr	r5, [r4, #28]
  328f26:	2d00      	cmp	r5, #0
  328f28:	d005      	beq.n	328f36 <_ZN6PlayerD1Ev+0xc2>
  328f2a:	1c28      	adds	r0, r5, #0
  328f2c:	f783 f9e6 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  328f30:	1c28      	adds	r0, r5, #0
  328f32:	f758 fa77 	bl	281424 <_ZdlPv>
  328f36:	4e1b      	ldr	r6, [pc, #108]	(328fa4 <_ZN6PlayerD1Ev+0x130>)
  328f38:	2300      	movs	r3, #0
  328f3a:	61e3      	str	r3, [r4, #28]
  328f3c:	59a1      	ldr	r1, [r4, r6]
  328f3e:	2900      	cmp	r1, #0
  328f40:	d013      	beq.n	328f6a <_ZN6PlayerD1Ev+0xf6>
  328f42:	2390      	movs	r3, #144
  328f44:	58cd      	ldr	r5, [r1, r3]
  328f46:	2d00      	cmp	r5, #0
  328f48:	d006      	beq.n	328f58 <_ZN6PlayerD1Ev+0xe4>
  328f4a:	1c28      	adds	r0, r5, #0
  328f4c:	f765 fc22 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  328f50:	1c28      	adds	r0, r5, #0
  328f52:	f766 fb31 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  328f56:	59a1      	ldr	r1, [r4, r6]
  328f58:	4b13      	ldr	r3, [pc, #76]	(328fa8 <_ZN6PlayerD1Ev+0x134>)
  328f5a:	4642      	mov	r2, r8
  328f5c:	58d3      	ldr	r3, [r2, r3]
  328f5e:	6818      	ldr	r0, [r3, #0]
  328f60:	f243 fdfe 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  328f64:	4b0f      	ldr	r3, [pc, #60]	(328fa4 <_ZN6PlayerD1Ev+0x130>)
  328f66:	2200      	movs	r2, #0
  328f68:	50e2      	str	r2, [r4, r3]
  328f6a:	4b10      	ldr	r3, [pc, #64]	(328fac <_ZN6PlayerD1Ev+0x138>)
  328f6c:	58e0      	ldr	r0, [r4, r3]
  328f6e:	2800      	cmp	r0, #0
  328f70:	d002      	beq.n	328f78 <_ZN6PlayerD1Ev+0x104>
  328f72:	2100      	movs	r1, #0
  328f74:	f758 fa20 	bl	2813b8 <_Z10CustomFreePvi>
  328f78:	4658      	mov	r0, fp
  328f7a:	f7e9 fa93 	bl	3124a4 <_ZN9CharacterD2Ev>
  328f7e:	1c20      	adds	r0, r4, #0
  328f80:	bc3c      	pop	{r2, r3, r4, r5}
  328f82:	4690      	mov	r8, r2
  328f84:	4699      	mov	r9, r3
  328f86:	46a2      	mov	sl, r4
  328f88:	46ab      	mov	fp, r5
  328f8a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  328f8c:	0034acfc 	.word	0x0034acfc
  328f90:	00001fcc 	.word	0x00001fcc
  328f94:	000007ec 	.word	0x000007ec
  328f98:	00001224 	.word	0x00001224
  328f9c:	000179bc 	.word	0x000179bc
  328fa0:	00000754 	.word	0x00000754
  328fa4:	00000554 	.word	0x00000554
  328fa8:	000012ac 	.word	0x000012ac
  328fac:	000007dc 	.word	0x000007dc
