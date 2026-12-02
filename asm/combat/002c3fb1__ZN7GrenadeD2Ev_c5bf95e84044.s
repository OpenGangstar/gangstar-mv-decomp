/* _ZN7GrenadeD2Ev
 * Grenade::~Grenade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54189
 * Address: 0x002c3fb1  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54189
 * Status: analysis listing
 */

002c3fb0 <_ZN7GrenadeD2Ev>:
  2c3fb0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c3fb2:	4d1d      	ldr	r5, [pc, #116]	(2c4028 <_ZN7GrenadeD2Ev+0x78>)
  2c3fb4:	4b1d      	ldr	r3, [pc, #116]	(2c402c <_ZN7GrenadeD2Ev+0x7c>)
  2c3fb6:	6ac1      	ldr	r1, [r0, #44]
  2c3fb8:	447d      	add	r5, pc
  2c3fba:	58eb      	ldr	r3, [r5, r3]
  2c3fbc:	1c04      	adds	r4, r0, #0
  2c3fbe:	3308      	adds	r3, #8
  2c3fc0:	6003      	str	r3, [r0, #0]
  2c3fc2:	2900      	cmp	r1, #0
  2c3fc4:	d014      	beq.n	2c3ff0 <_ZN7GrenadeD2Ev+0x40>
  2c3fc6:	2790      	movs	r7, #144
  2c3fc8:	59ce      	ldr	r6, [r1, r7]
  2c3fca:	2e00      	cmp	r6, #0
  2c3fcc:	d009      	beq.n	2c3fe2 <_ZN7GrenadeD2Ev+0x32>
  2c3fce:	1c30      	adds	r0, r6, #0
  2c3fd0:	f7ca fbe0 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2c3fd4:	1c30      	adds	r0, r6, #0
  2c3fd6:	f7cb faef 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2c3fda:	6ae3      	ldr	r3, [r4, #44]
  2c3fdc:	2200      	movs	r2, #0
  2c3fde:	51da      	str	r2, [r3, r7]
  2c3fe0:	6ae1      	ldr	r1, [r4, #44]
  2c3fe2:	4b13      	ldr	r3, [pc, #76]	(2c4030 <_ZN7GrenadeD2Ev+0x80>)
  2c3fe4:	58eb      	ldr	r3, [r5, r3]
  2c3fe6:	6818      	ldr	r0, [r3, #0]
  2c3fe8:	f2a8 fdba 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2c3fec:	2300      	movs	r3, #0
  2c3fee:	62e3      	str	r3, [r4, #44]
  2c3ff0:	69a5      	ldr	r5, [r4, #24]
  2c3ff2:	2d00      	cmp	r5, #0
  2c3ff4:	d007      	beq.n	2c4006 <_ZN7GrenadeD2Ev+0x56>
  2c3ff6:	1c28      	adds	r0, r5, #0
  2c3ff8:	f7e8 f980 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2c3ffc:	1c28      	adds	r0, r5, #0
  2c3ffe:	f7bd fa11 	bl	281424 <_ZdlPv>
  2c4002:	2300      	movs	r3, #0
  2c4004:	61a3      	str	r3, [r4, #24]
  2c4006:	2561      	movs	r5, #97
  2c4008:	5d63      	ldrb	r3, [r4, r5]
  2c400a:	2b00      	cmp	r3, #0
  2c400c:	d005      	beq.n	2c401a <_ZN7GrenadeD2Ev+0x6a>
  2c400e:	6b60      	ldr	r0, [r4, #52]
  2c4010:	f048 faa0 	bl	30c554 <_ZN9Character17onGrenadeLaunchedEv>
  2c4014:	2300      	movs	r3, #0
  2c4016:	6523      	str	r3, [r4, #80]
  2c4018:	5563      	strb	r3, [r4, r5]
  2c401a:	2300      	movs	r3, #0
  2c401c:	6563      	str	r3, [r4, #84]
  2c401e:	1c20      	adds	r0, r4, #0
  2c4020:	f7de f980 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c4024:	1c20      	adds	r0, r4, #0
  2c4026:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c4028:	003afbcc 	.word	0x003afbcc
  2c402c:	0000337c 	.word	0x0000337c
  2c4030:	000012ac 	.word	0x000012ac
