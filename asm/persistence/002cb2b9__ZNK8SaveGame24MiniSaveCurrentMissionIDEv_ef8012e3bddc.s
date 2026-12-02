/* _ZNK8SaveGame24MiniSaveCurrentMissionIDEv
 * SaveGame::MiniSaveCurrentMissionID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60262
 * Address: 0x002cb2b9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60262
 * Status: analysis listing
 */

002cb2b8 <_ZNK8SaveGame24MiniSaveCurrentMissionIDEv>:
  2cb2b8:	4b02      	ldr	r3, [pc, #8]	(2cb2c4 <_ZNK8SaveGame24MiniSaveCurrentMissionIDEv+0xc>)
  2cb2ba:	4a03      	ldr	r2, [pc, #12]	(2cb2c8 <_ZNK8SaveGame24MiniSaveCurrentMissionIDEv+0x10>)
  2cb2bc:	447b      	add	r3, pc
  2cb2be:	589b      	ldr	r3, [r3, r2]
  2cb2c0:	6a98      	ldr	r0, [r3, #40]
  2cb2c2:	4770      	bx	lr
  2cb2c4:	003a88c8 	.word	0x003a88c8
  2cb2c8:	00001ec4 	.word	0x00001ec4
