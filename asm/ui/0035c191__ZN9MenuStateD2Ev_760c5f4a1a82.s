/* _ZN9MenuStateD2Ev
 * MenuState::~MenuState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67548
 * Address: 0x0035c191  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67548
 * Status: analysis listing
 */

0035c190 <_ZN9MenuStateD2Ev>:
  35c190:	b570      	push	{r4, r5, r6, lr}
  35c192:	4d1b      	ldr	r5, [pc, #108]	(35c200 <_ZN9MenuStateD2Ev+0x70>)
  35c194:	4b1b      	ldr	r3, [pc, #108]	(35c204 <_ZN9MenuStateD2Ev+0x74>)
  35c196:	1c04      	adds	r4, r0, #0
  35c198:	447d      	add	r5, pc
  35c19a:	58eb      	ldr	r3, [r5, r3]
  35c19c:	3308      	adds	r3, #8
  35c19e:	6003      	str	r3, [r0, #0]
  35c1a0:	6e23      	ldr	r3, [r4, #96]
  35c1a2:	305c      	adds	r0, #92
  35c1a4:	2b00      	cmp	r3, #0
  35c1a6:	dd20      	ble.n	35c1ea <_ZN9MenuStateD2Ev+0x5a>
  35c1a8:	2300      	movs	r3, #0
  35c1aa:	6623      	str	r3, [r4, #96]
  35c1ac:	2100      	movs	r1, #0
  35c1ae:	f7fc fe1b 	bl	358de8 <_ZN7gameswf5arrayIiE7reserveEi>
  35c1b2:	4b15      	ldr	r3, [pc, #84]	(35c208 <_ZN9MenuStateD2Ev+0x78>)
  35c1b4:	6d20      	ldr	r0, [r4, #80]
  35c1b6:	58eb      	ldr	r3, [r5, r3]
  35c1b8:	3308      	adds	r3, #8
  35c1ba:	6023      	str	r3, [r4, #0]
  35c1bc:	2800      	cmp	r0, #0
  35c1be:	d007      	beq.n	35c1d0 <_ZN9MenuStateD2Ev+0x40>
  35c1c0:	6803      	ldr	r3, [r0, #0]
  35c1c2:	3b01      	subs	r3, #1
  35c1c4:	6003      	str	r3, [r0, #0]
  35c1c6:	2b00      	cmp	r3, #0
  35c1c8:	d102      	bne.n	35c1d0 <_ZN9MenuStateD2Ev+0x40>
  35c1ca:	2100      	movs	r1, #0
  35c1cc:	f01b fb4a 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35c1d0:	6ca0      	ldr	r0, [r4, #72]
  35c1d2:	2800      	cmp	r0, #0
  35c1d4:	d007      	beq.n	35c1e6 <_ZN9MenuStateD2Ev+0x56>
  35c1d6:	6803      	ldr	r3, [r0, #0]
  35c1d8:	3b01      	subs	r3, #1
  35c1da:	6003      	str	r3, [r0, #0]
  35c1dc:	2b00      	cmp	r3, #0
  35c1de:	d102      	bne.n	35c1e6 <_ZN9MenuStateD2Ev+0x56>
  35c1e0:	2100      	movs	r1, #0
  35c1e2:	f01b fb3f 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35c1e6:	1c20      	adds	r0, r4, #0
  35c1e8:	bd70      	pop	{r4, r5, r6, pc}
  35c1ea:	2b00      	cmp	r3, #0
  35c1ec:	dadc      	bge.n	35c1a8 <_ZN9MenuStateD2Ev+0x18>
  35c1ee:	009a      	lsls	r2, r3, #2
  35c1f0:	2600      	movs	r6, #0
  35c1f2:	6801      	ldr	r1, [r0, #0]
  35c1f4:	3301      	adds	r3, #1
  35c1f6:	508e      	str	r6, [r1, r2]
  35c1f8:	3204      	adds	r2, #4
  35c1fa:	2b00      	cmp	r3, #0
  35c1fc:	d1f9      	bne.n	35c1f2 <_ZN9MenuStateD2Ev+0x62>
  35c1fe:	e7d3      	b.n	35c1a8 <_ZN9MenuStateD2Ev+0x18>
  35c200:	003179ec 	.word	0x003179ec
  35c204:	00001f78 	.word	0x00001f78
  35c208:	00001118 	.word	0x00001118
