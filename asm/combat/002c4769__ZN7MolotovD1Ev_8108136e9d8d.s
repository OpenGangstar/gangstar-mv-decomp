/* _ZN7MolotovD1Ev
 * Molotov::~Molotov()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59176
 * Address: 0x002c4769  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59176
 * Status: analysis listing
 */

002c4768 <_ZN7MolotovD1Ev>:
  2c4768:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c476a:	4d1d      	ldr	r5, [pc, #116]	(2c47e0 <_ZN7MolotovD1Ev+0x78>)
  2c476c:	4b1d      	ldr	r3, [pc, #116]	(2c47e4 <_ZN7MolotovD1Ev+0x7c>)
  2c476e:	6ac1      	ldr	r1, [r0, #44]
  2c4770:	447d      	add	r5, pc
  2c4772:	58eb      	ldr	r3, [r5, r3]
  2c4774:	1c04      	adds	r4, r0, #0
  2c4776:	3308      	adds	r3, #8
  2c4778:	6003      	str	r3, [r0, #0]
  2c477a:	2900      	cmp	r1, #0
  2c477c:	d014      	beq.n	2c47a8 <_ZN7MolotovD1Ev+0x40>
  2c477e:	2790      	movs	r7, #144
  2c4780:	59ce      	ldr	r6, [r1, r7]
  2c4782:	2e00      	cmp	r6, #0
  2c4784:	d009      	beq.n	2c479a <_ZN7MolotovD1Ev+0x32>
  2c4786:	1c30      	adds	r0, r6, #0
  2c4788:	f7ca f804 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2c478c:	1c30      	adds	r0, r6, #0
  2c478e:	f7ca ff13 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2c4792:	6ae3      	ldr	r3, [r4, #44]
  2c4794:	2200      	movs	r2, #0
  2c4796:	51da      	str	r2, [r3, r7]
  2c4798:	6ae1      	ldr	r1, [r4, #44]
  2c479a:	4b13      	ldr	r3, [pc, #76]	(2c47e8 <_ZN7MolotovD1Ev+0x80>)
  2c479c:	58eb      	ldr	r3, [r5, r3]
  2c479e:	6818      	ldr	r0, [r3, #0]
  2c47a0:	f2a8 f9de 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2c47a4:	2300      	movs	r3, #0
  2c47a6:	62e3      	str	r3, [r4, #44]
  2c47a8:	69a5      	ldr	r5, [r4, #24]
  2c47aa:	2d00      	cmp	r5, #0
  2c47ac:	d007      	beq.n	2c47be <_ZN7MolotovD1Ev+0x56>
  2c47ae:	1c28      	adds	r0, r5, #0
  2c47b0:	f7e7 fda4 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2c47b4:	1c28      	adds	r0, r5, #0
  2c47b6:	f7bc fe35 	bl	281424 <_ZdlPv>
  2c47ba:	2300      	movs	r3, #0
  2c47bc:	61a3      	str	r3, [r4, #24]
  2c47be:	2565      	movs	r5, #101
  2c47c0:	5d63      	ldrb	r3, [r4, r5]
  2c47c2:	2b00      	cmp	r3, #0
  2c47c4:	d005      	beq.n	2c47d2 <_ZN7MolotovD1Ev+0x6a>
  2c47c6:	6b60      	ldr	r0, [r4, #52]
  2c47c8:	f047 fec6 	bl	30c558 <_ZN9Character17onMolotovLaunchedEv>
  2c47cc:	2300      	movs	r3, #0
  2c47ce:	6523      	str	r3, [r4, #80]
  2c47d0:	5563      	strb	r3, [r4, r5]
  2c47d2:	2300      	movs	r3, #0
  2c47d4:	6563      	str	r3, [r4, #84]
  2c47d6:	1c20      	adds	r0, r4, #0
  2c47d8:	f7dd fda4 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c47dc:	1c20      	adds	r0, r4, #0
  2c47de:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c47e0:	003af414 	.word	0x003af414
  2c47e4:	00002294 	.word	0x00002294
  2c47e8:	000012ac 	.word	0x000012ac
