/* _ZN7MolotovD2Ev
 * Molotov::~Molotov()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53073
 * Address: 0x002c4801  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53073
 * Status: analysis listing
 */

002c4800 <_ZN7MolotovD2Ev>:
  2c4800:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c4802:	4d1d      	ldr	r5, [pc, #116]	(2c4878 <_ZN7MolotovD2Ev+0x78>)
  2c4804:	4b1d      	ldr	r3, [pc, #116]	(2c487c <_ZN7MolotovD2Ev+0x7c>)
  2c4806:	6ac1      	ldr	r1, [r0, #44]
  2c4808:	447d      	add	r5, pc
  2c480a:	58eb      	ldr	r3, [r5, r3]
  2c480c:	1c04      	adds	r4, r0, #0
  2c480e:	3308      	adds	r3, #8
  2c4810:	6003      	str	r3, [r0, #0]
  2c4812:	2900      	cmp	r1, #0
  2c4814:	d014      	beq.n	2c4840 <_ZN7MolotovD2Ev+0x40>
  2c4816:	2790      	movs	r7, #144
  2c4818:	59ce      	ldr	r6, [r1, r7]
  2c481a:	2e00      	cmp	r6, #0
  2c481c:	d009      	beq.n	2c4832 <_ZN7MolotovD2Ev+0x32>
  2c481e:	1c30      	adds	r0, r6, #0
  2c4820:	f7c9 ffb8 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2c4824:	1c30      	adds	r0, r6, #0
  2c4826:	f7ca fec7 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2c482a:	6ae3      	ldr	r3, [r4, #44]
  2c482c:	2200      	movs	r2, #0
  2c482e:	51da      	str	r2, [r3, r7]
  2c4830:	6ae1      	ldr	r1, [r4, #44]
  2c4832:	4b13      	ldr	r3, [pc, #76]	(2c4880 <_ZN7MolotovD2Ev+0x80>)
  2c4834:	58eb      	ldr	r3, [r5, r3]
  2c4836:	6818      	ldr	r0, [r3, #0]
  2c4838:	f2a8 f992 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2c483c:	2300      	movs	r3, #0
  2c483e:	62e3      	str	r3, [r4, #44]
  2c4840:	69a5      	ldr	r5, [r4, #24]
  2c4842:	2d00      	cmp	r5, #0
  2c4844:	d007      	beq.n	2c4856 <_ZN7MolotovD2Ev+0x56>
  2c4846:	1c28      	adds	r0, r5, #0
  2c4848:	f7e7 fd58 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2c484c:	1c28      	adds	r0, r5, #0
  2c484e:	f7bc fde9 	bl	281424 <_ZdlPv>
  2c4852:	2300      	movs	r3, #0
  2c4854:	61a3      	str	r3, [r4, #24]
  2c4856:	2565      	movs	r5, #101
  2c4858:	5d63      	ldrb	r3, [r4, r5]
  2c485a:	2b00      	cmp	r3, #0
  2c485c:	d005      	beq.n	2c486a <_ZN7MolotovD2Ev+0x6a>
  2c485e:	6b60      	ldr	r0, [r4, #52]
  2c4860:	f047 fe7a 	bl	30c558 <_ZN9Character17onMolotovLaunchedEv>
  2c4864:	2300      	movs	r3, #0
  2c4866:	6523      	str	r3, [r4, #80]
  2c4868:	5563      	strb	r3, [r4, r5]
  2c486a:	2300      	movs	r3, #0
  2c486c:	6563      	str	r3, [r4, #84]
  2c486e:	1c20      	adds	r0, r4, #0
  2c4870:	f7dd fd58 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c4874:	1c20      	adds	r0, r4, #0
  2c4876:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c4878:	003af37c 	.word	0x003af37c
  2c487c:	00002294 	.word	0x00002294
  2c4880:	000012ac 	.word	0x000012ac
