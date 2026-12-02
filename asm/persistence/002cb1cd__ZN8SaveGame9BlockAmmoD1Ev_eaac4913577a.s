/* _ZN8SaveGame9BlockAmmoD1Ev
 * SaveGame::BlockAmmo::~BlockAmmo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62417
 * Address: 0x002cb1cd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62417
 * Status: analysis listing
 */

002cb1cc <_ZN8SaveGame9BlockAmmoD1Ev>:
  2cb1cc:	4b03      	ldr	r3, [pc, #12]	(2cb1dc <_ZN8SaveGame9BlockAmmoD1Ev+0x10>)
  2cb1ce:	4a04      	ldr	r2, [pc, #16]	(2cb1e0 <_ZN8SaveGame9BlockAmmoD1Ev+0x14>)
  2cb1d0:	447b      	add	r3, pc
  2cb1d2:	589a      	ldr	r2, [r3, r2]
  2cb1d4:	3208      	adds	r2, #8
  2cb1d6:	6002      	str	r2, [r0, #0]
  2cb1d8:	4770      	bx	lr
  2cb1da:	46c0      	nop			(mov r8, r8)
  2cb1dc:	003a89b4 	.word	0x003a89b4
  2cb1e0:	00002d38 	.word	0x00002d38
