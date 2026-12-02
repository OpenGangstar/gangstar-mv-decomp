/* _ZN8SaveGame8BlockV3DD0Ev
 * SaveGame::BlockV3D::~BlockV3D()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61334
 * Address: 0x002cb4e9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61334
 * Status: analysis listing
 */

002cb4e8 <_ZN8SaveGame8BlockV3DD0Ev>:
  2cb4e8:	b510      	push	{r4, lr}
  2cb4ea:	4b05      	ldr	r3, [pc, #20]	(2cb500 <_ZN8SaveGame8BlockV3DD0Ev+0x18>)
  2cb4ec:	4a05      	ldr	r2, [pc, #20]	(2cb504 <_ZN8SaveGame8BlockV3DD0Ev+0x1c>)
  2cb4ee:	1c04      	adds	r4, r0, #0
  2cb4f0:	447b      	add	r3, pc
  2cb4f2:	589a      	ldr	r2, [r3, r2]
  2cb4f4:	3208      	adds	r2, #8
  2cb4f6:	6002      	str	r2, [r0, #0]
  2cb4f8:	f7b5 ff94 	bl	281424 <_ZdlPv>
  2cb4fc:	1c20      	adds	r0, r4, #0
  2cb4fe:	bd10      	pop	{r4, pc}
  2cb500:	003a8694 	.word	0x003a8694
  2cb504:	00002d38 	.word	0x00002d38
