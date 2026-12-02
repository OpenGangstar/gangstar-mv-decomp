/* _ZN8SaveGame13MiniSaveEraseEv
 * SaveGame::MiniSaveErase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59821
 * Address: 0x002cb341  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59821
 * Status: analysis listing
 */

002cb340 <_ZN8SaveGame13MiniSaveEraseEv>:
  2cb340:	4b03      	ldr	r3, [pc, #12]	(2cb350 <_ZN8SaveGame13MiniSaveEraseEv+0x10>)
  2cb342:	4a04      	ldr	r2, [pc, #16]	(2cb354 <_ZN8SaveGame13MiniSaveEraseEv+0x14>)
  2cb344:	2100      	movs	r1, #0
  2cb346:	447b      	add	r3, pc
  2cb348:	589a      	ldr	r2, [r3, r2]
  2cb34a:	232c      	movs	r3, #44
  2cb34c:	54d1      	strb	r1, [r2, r3]
  2cb34e:	4770      	bx	lr
  2cb350:	003a883e 	.word	0x003a883e
  2cb354:	00001ec4 	.word	0x00001ec4
