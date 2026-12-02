/* _ZN6RocketD1Ev
 * Rocket::~Rocket()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53119
 * Address: 0x002c5091  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53119
 * Status: analysis listing
 */

002c5090 <_ZN6RocketD1Ev>:
  2c5090:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c5092:	4d1c      	ldr	r5, [pc, #112]	(2c5104 <_ZN6RocketD1Ev+0x74>)
  2c5094:	4b1c      	ldr	r3, [pc, #112]	(2c5108 <_ZN6RocketD1Ev+0x78>)
  2c5096:	6ac1      	ldr	r1, [r0, #44]
  2c5098:	447d      	add	r5, pc
  2c509a:	58eb      	ldr	r3, [r5, r3]
  2c509c:	1c04      	adds	r4, r0, #0
  2c509e:	3308      	adds	r3, #8
  2c50a0:	6003      	str	r3, [r0, #0]
  2c50a2:	2900      	cmp	r1, #0
  2c50a4:	d014      	beq.n	2c50d0 <_ZN6RocketD1Ev+0x40>
  2c50a6:	2790      	movs	r7, #144
  2c50a8:	59ce      	ldr	r6, [r1, r7]
  2c50aa:	2e00      	cmp	r6, #0
  2c50ac:	d009      	beq.n	2c50c2 <_ZN6RocketD1Ev+0x32>
  2c50ae:	1c30      	adds	r0, r6, #0
  2c50b0:	f7c9 fb70 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2c50b4:	1c30      	adds	r0, r6, #0
  2c50b6:	f7ca fa7f 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2c50ba:	6ae3      	ldr	r3, [r4, #44]
  2c50bc:	2200      	movs	r2, #0
  2c50be:	51da      	str	r2, [r3, r7]
  2c50c0:	6ae1      	ldr	r1, [r4, #44]
  2c50c2:	4b12      	ldr	r3, [pc, #72]	(2c510c <_ZN6RocketD1Ev+0x7c>)
  2c50c4:	58eb      	ldr	r3, [r5, r3]
  2c50c6:	6818      	ldr	r0, [r3, #0]
  2c50c8:	f2a7 fd4a 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2c50cc:	2300      	movs	r3, #0
  2c50ce:	62e3      	str	r3, [r4, #44]
  2c50d0:	69a5      	ldr	r5, [r4, #24]
  2c50d2:	2d00      	cmp	r5, #0
  2c50d4:	d007      	beq.n	2c50e6 <_ZN6RocketD1Ev+0x56>
  2c50d6:	1c28      	adds	r0, r5, #0
  2c50d8:	f7e7 f910 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2c50dc:	1c28      	adds	r0, r5, #0
  2c50de:	f7bc f9a1 	bl	281424 <_ZdlPv>
  2c50e2:	2300      	movs	r3, #0
  2c50e4:	61a3      	str	r3, [r4, #24]
  2c50e6:	2559      	movs	r5, #89
  2c50e8:	5d63      	ldrb	r3, [r4, r5]
  2c50ea:	2b00      	cmp	r3, #0
  2c50ec:	d005      	beq.n	2c50fa <_ZN6RocketD1Ev+0x6a>
  2c50ee:	6b60      	ldr	r0, [r4, #52]
  2c50f0:	f047 fa2e 	bl	30c550 <_ZN9Character16onRocketLaunchedEv>
  2c50f4:	2300      	movs	r3, #0
  2c50f6:	6523      	str	r3, [r4, #80]
  2c50f8:	5563      	strb	r3, [r4, r5]
  2c50fa:	1c20      	adds	r0, r4, #0
  2c50fc:	f7dd f912 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c5100:	1c20      	adds	r0, r4, #0
  2c5102:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c5104:	003aeaec 	.word	0x003aeaec
  2c5108:	00001164 	.word	0x00001164
  2c510c:	000012ac 	.word	0x000012ac
