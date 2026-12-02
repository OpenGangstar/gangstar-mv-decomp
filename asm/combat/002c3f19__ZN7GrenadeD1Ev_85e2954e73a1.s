/* _ZN7GrenadeD1Ev
 * Grenade::~Grenade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69758
 * Address: 0x002c3f19  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69758
 * Status: analysis listing
 */

002c3f18 <_ZN7GrenadeD1Ev>:
  2c3f18:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c3f1a:	4d1d      	ldr	r5, [pc, #116]	(2c3f90 <_ZN7GrenadeD1Ev+0x78>)
  2c3f1c:	4b1d      	ldr	r3, [pc, #116]	(2c3f94 <_ZN7GrenadeD1Ev+0x7c>)
  2c3f1e:	6ac1      	ldr	r1, [r0, #44]
  2c3f20:	447d      	add	r5, pc
  2c3f22:	58eb      	ldr	r3, [r5, r3]
  2c3f24:	1c04      	adds	r4, r0, #0
  2c3f26:	3308      	adds	r3, #8
  2c3f28:	6003      	str	r3, [r0, #0]
  2c3f2a:	2900      	cmp	r1, #0
  2c3f2c:	d014      	beq.n	2c3f58 <_ZN7GrenadeD1Ev+0x40>
  2c3f2e:	2790      	movs	r7, #144
  2c3f30:	59ce      	ldr	r6, [r1, r7]
  2c3f32:	2e00      	cmp	r6, #0
  2c3f34:	d009      	beq.n	2c3f4a <_ZN7GrenadeD1Ev+0x32>
  2c3f36:	1c30      	adds	r0, r6, #0
  2c3f38:	f7ca fc2c 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2c3f3c:	1c30      	adds	r0, r6, #0
  2c3f3e:	f7cb fb3b 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2c3f42:	6ae3      	ldr	r3, [r4, #44]
  2c3f44:	2200      	movs	r2, #0
  2c3f46:	51da      	str	r2, [r3, r7]
  2c3f48:	6ae1      	ldr	r1, [r4, #44]
  2c3f4a:	4b13      	ldr	r3, [pc, #76]	(2c3f98 <_ZN7GrenadeD1Ev+0x80>)
  2c3f4c:	58eb      	ldr	r3, [r5, r3]
  2c3f4e:	6818      	ldr	r0, [r3, #0]
  2c3f50:	f2a8 fe06 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2c3f54:	2300      	movs	r3, #0
  2c3f56:	62e3      	str	r3, [r4, #44]
  2c3f58:	69a5      	ldr	r5, [r4, #24]
  2c3f5a:	2d00      	cmp	r5, #0
  2c3f5c:	d007      	beq.n	2c3f6e <_ZN7GrenadeD1Ev+0x56>
  2c3f5e:	1c28      	adds	r0, r5, #0
  2c3f60:	f7e8 f9cc 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2c3f64:	1c28      	adds	r0, r5, #0
  2c3f66:	f7bd fa5d 	bl	281424 <_ZdlPv>
  2c3f6a:	2300      	movs	r3, #0
  2c3f6c:	61a3      	str	r3, [r4, #24]
  2c3f6e:	2561      	movs	r5, #97
  2c3f70:	5d63      	ldrb	r3, [r4, r5]
  2c3f72:	2b00      	cmp	r3, #0
  2c3f74:	d005      	beq.n	2c3f82 <_ZN7GrenadeD1Ev+0x6a>
  2c3f76:	6b60      	ldr	r0, [r4, #52]
  2c3f78:	f048 faec 	bl	30c554 <_ZN9Character17onGrenadeLaunchedEv>
  2c3f7c:	2300      	movs	r3, #0
  2c3f7e:	6523      	str	r3, [r4, #80]
  2c3f80:	5563      	strb	r3, [r4, r5]
  2c3f82:	2300      	movs	r3, #0
  2c3f84:	6563      	str	r3, [r4, #84]
  2c3f86:	1c20      	adds	r0, r4, #0
  2c3f88:	f7de f9cc 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c3f8c:	1c20      	adds	r0, r4, #0
  2c3f8e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c3f90:	003afc64 	.word	0x003afc64
  2c3f94:	0000337c 	.word	0x0000337c
  2c3f98:	000012ac 	.word	0x000012ac
