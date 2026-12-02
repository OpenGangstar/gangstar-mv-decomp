/* _ZN8SaveGame8BlockV3DD1Ev
 * SaveGame::BlockV3D::~BlockV3D()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66290
 * Address: 0x002cb1b5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66290
 * Status: analysis listing
 */

002cb1b4 <_ZN8SaveGame8BlockV3DD1Ev>:
  2cb1b4:	4b03      	ldr	r3, [pc, #12]	(2cb1c4 <_ZN8SaveGame8BlockV3DD1Ev+0x10>)
  2cb1b6:	4a04      	ldr	r2, [pc, #16]	(2cb1c8 <_ZN8SaveGame8BlockV3DD1Ev+0x14>)
  2cb1b8:	447b      	add	r3, pc
  2cb1ba:	589a      	ldr	r2, [r3, r2]
  2cb1bc:	3208      	adds	r2, #8
  2cb1be:	6002      	str	r2, [r0, #0]
  2cb1c0:	4770      	bx	lr
  2cb1c2:	46c0      	nop			(mov r8, r8)
  2cb1c4:	003a89cc 	.word	0x003a89cc
  2cb1c8:	00002d38 	.word	0x00002d38
