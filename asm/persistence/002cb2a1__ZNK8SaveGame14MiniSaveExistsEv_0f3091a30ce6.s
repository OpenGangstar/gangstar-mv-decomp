/* _ZNK8SaveGame14MiniSaveExistsEv
 * SaveGame::MiniSaveExists() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67609
 * Address: 0x002cb2a1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67609
 * Status: analysis listing
 */

002cb2a0 <_ZNK8SaveGame14MiniSaveExistsEv>:
  2cb2a0:	4b03      	ldr	r3, [pc, #12]	(2cb2b0 <_ZNK8SaveGame14MiniSaveExistsEv+0x10>)
  2cb2a2:	4a04      	ldr	r2, [pc, #16]	(2cb2b4 <_ZNK8SaveGame14MiniSaveExistsEv+0x14>)
  2cb2a4:	447b      	add	r3, pc
  2cb2a6:	589a      	ldr	r2, [r3, r2]
  2cb2a8:	232c      	movs	r3, #44
  2cb2aa:	5cd0      	ldrb	r0, [r2, r3]
  2cb2ac:	4770      	bx	lr
  2cb2ae:	46c0      	nop			(mov r8, r8)
  2cb2b0:	003a88e0 	.word	0x003a88e0
  2cb2b4:	00001ec4 	.word	0x00001ec4
