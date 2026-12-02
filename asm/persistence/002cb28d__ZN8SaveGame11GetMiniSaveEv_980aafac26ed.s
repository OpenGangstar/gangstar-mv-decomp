/* _ZN8SaveGame11GetMiniSaveEv
 * SaveGame::GetMiniSave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67575
 * Address: 0x002cb28d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67575
 * Status: analysis listing
 */

002cb28c <_ZN8SaveGame11GetMiniSaveEv>:
  2cb28c:	4b02      	ldr	r3, [pc, #8]	(2cb298 <_ZN8SaveGame11GetMiniSaveEv+0xc>)
  2cb28e:	4a03      	ldr	r2, [pc, #12]	(2cb29c <_ZN8SaveGame11GetMiniSaveEv+0x10>)
  2cb290:	447b      	add	r3, pc
  2cb292:	5898      	ldr	r0, [r3, r2]
  2cb294:	4770      	bx	lr
  2cb296:	46c0      	nop			(mov r8, r8)
  2cb298:	003a88f4 	.word	0x003a88f4
  2cb29c:	00001ec4 	.word	0x00001ec4
