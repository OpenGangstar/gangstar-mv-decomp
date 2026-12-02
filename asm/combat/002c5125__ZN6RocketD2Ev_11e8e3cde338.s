/* _ZN6RocketD2Ev
 * Rocket::~Rocket()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71464
 * Address: 0x002c5125  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71464
 * Status: analysis listing
 */

002c5124 <_ZN6RocketD2Ev>:
  2c5124:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c5126:	4d1c      	ldr	r5, [pc, #112]	(2c5198 <_ZN6RocketD2Ev+0x74>)
  2c5128:	4b1c      	ldr	r3, [pc, #112]	(2c519c <_ZN6RocketD2Ev+0x78>)
  2c512a:	6ac1      	ldr	r1, [r0, #44]
  2c512c:	447d      	add	r5, pc
  2c512e:	58eb      	ldr	r3, [r5, r3]
  2c5130:	1c04      	adds	r4, r0, #0
  2c5132:	3308      	adds	r3, #8
  2c5134:	6003      	str	r3, [r0, #0]
  2c5136:	2900      	cmp	r1, #0
  2c5138:	d014      	beq.n	2c5164 <_ZN6RocketD2Ev+0x40>
  2c513a:	2790      	movs	r7, #144
  2c513c:	59ce      	ldr	r6, [r1, r7]
  2c513e:	2e00      	cmp	r6, #0
  2c5140:	d009      	beq.n	2c5156 <_ZN6RocketD2Ev+0x32>
  2c5142:	1c30      	adds	r0, r6, #0
  2c5144:	f7c9 fb26 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2c5148:	1c30      	adds	r0, r6, #0
  2c514a:	f7ca fa35 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2c514e:	6ae3      	ldr	r3, [r4, #44]
  2c5150:	2200      	movs	r2, #0
  2c5152:	51da      	str	r2, [r3, r7]
  2c5154:	6ae1      	ldr	r1, [r4, #44]
  2c5156:	4b12      	ldr	r3, [pc, #72]	(2c51a0 <_ZN6RocketD2Ev+0x7c>)
  2c5158:	58eb      	ldr	r3, [r5, r3]
  2c515a:	6818      	ldr	r0, [r3, #0]
  2c515c:	f2a7 fd00 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2c5160:	2300      	movs	r3, #0
  2c5162:	62e3      	str	r3, [r4, #44]
  2c5164:	69a5      	ldr	r5, [r4, #24]
  2c5166:	2d00      	cmp	r5, #0
  2c5168:	d007      	beq.n	2c517a <_ZN6RocketD2Ev+0x56>
  2c516a:	1c28      	adds	r0, r5, #0
  2c516c:	f7e7 f8c6 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2c5170:	1c28      	adds	r0, r5, #0
  2c5172:	f7bc f957 	bl	281424 <_ZdlPv>
  2c5176:	2300      	movs	r3, #0
  2c5178:	61a3      	str	r3, [r4, #24]
  2c517a:	2559      	movs	r5, #89
  2c517c:	5d63      	ldrb	r3, [r4, r5]
  2c517e:	2b00      	cmp	r3, #0
  2c5180:	d005      	beq.n	2c518e <_ZN6RocketD2Ev+0x6a>
  2c5182:	6b60      	ldr	r0, [r4, #52]
  2c5184:	f047 f9e4 	bl	30c550 <_ZN9Character16onRocketLaunchedEv>
  2c5188:	2300      	movs	r3, #0
  2c518a:	6523      	str	r3, [r4, #80]
  2c518c:	5563      	strb	r3, [r4, r5]
  2c518e:	1c20      	adds	r0, r4, #0
  2c5190:	f7dd f8c8 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c5194:	1c20      	adds	r0, r4, #0
  2c5196:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c5198:	003aea58 	.word	0x003aea58
  2c519c:	00001164 	.word	0x00001164
  2c51a0:	000012ac 	.word	0x000012ac
