/* _ZN8SaveGame11BlockWeaponD0Ev
 * SaveGame::BlockWeapon::~BlockWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69226
 * Address: 0x002cb4a9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69226
 * Status: analysis listing
 */

002cb4a8 <_ZN8SaveGame11BlockWeaponD0Ev>:
  2cb4a8:	b510      	push	{r4, lr}
  2cb4aa:	4b05      	ldr	r3, [pc, #20]	(2cb4c0 <_ZN8SaveGame11BlockWeaponD0Ev+0x18>)
  2cb4ac:	4a05      	ldr	r2, [pc, #20]	(2cb4c4 <_ZN8SaveGame11BlockWeaponD0Ev+0x1c>)
  2cb4ae:	1c04      	adds	r4, r0, #0
  2cb4b0:	447b      	add	r3, pc
  2cb4b2:	589a      	ldr	r2, [r3, r2]
  2cb4b4:	3208      	adds	r2, #8
  2cb4b6:	6002      	str	r2, [r0, #0]
  2cb4b8:	f7b5 ffb4 	bl	281424 <_ZdlPv>
  2cb4bc:	1c20      	adds	r0, r4, #0
  2cb4be:	bd10      	pop	{r4, pc}
  2cb4c0:	003a86d4 	.word	0x003a86d4
  2cb4c4:	00002d38 	.word	0x00002d38
