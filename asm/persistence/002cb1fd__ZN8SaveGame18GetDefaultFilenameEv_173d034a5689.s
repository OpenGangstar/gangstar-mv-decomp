/* _ZN8SaveGame18GetDefaultFilenameEv
 * SaveGame::GetDefaultFilename()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68863
 * Address: 0x002cb1fd  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68863
 * Status: analysis listing
 */

002cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>:
  2cb1fc:	4b02      	ldr	r3, [pc, #8]	(2cb208 <_ZN8SaveGame18GetDefaultFilenameEv+0xc>)
  2cb1fe:	4803      	ldr	r0, [pc, #12]	(2cb20c <_ZN8SaveGame18GetDefaultFilenameEv+0x10>)
  2cb200:	447b      	add	r3, pc
  2cb202:	1818      	adds	r0, r3, r0
  2cb204:	4770      	bx	lr
  2cb206:	46c0      	nop			(mov r8, r8)
  2cb208:	003a8984 	.word	0x003a8984
  2cb20c:	00003d90 	.word	0x00003d90
