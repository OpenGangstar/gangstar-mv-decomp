/* _ZN8SaveGame11BlockWeaponD1Ev
 * SaveGame::BlockWeapon::~BlockWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50742
 * Address: 0x002cb1e5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50742
 * Status: analysis listing
 */

002cb1e4 <_ZN8SaveGame11BlockWeaponD1Ev>:
  2cb1e4:	4b03      	ldr	r3, [pc, #12]	(2cb1f4 <_ZN8SaveGame11BlockWeaponD1Ev+0x10>)
  2cb1e6:	4a04      	ldr	r2, [pc, #16]	(2cb1f8 <_ZN8SaveGame11BlockWeaponD1Ev+0x14>)
  2cb1e8:	447b      	add	r3, pc
  2cb1ea:	589a      	ldr	r2, [r3, r2]
  2cb1ec:	3208      	adds	r2, #8
  2cb1ee:	6002      	str	r2, [r0, #0]
  2cb1f0:	4770      	bx	lr
  2cb1f2:	46c0      	nop			(mov r8, r8)
  2cb1f4:	003a899c 	.word	0x003a899c
  2cb1f8:	00002d38 	.word	0x00002d38
