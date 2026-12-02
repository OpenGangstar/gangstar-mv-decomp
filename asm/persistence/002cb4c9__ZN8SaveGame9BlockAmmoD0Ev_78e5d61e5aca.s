/* _ZN8SaveGame9BlockAmmoD0Ev
 * SaveGame::BlockAmmo::~BlockAmmo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58091
 * Address: 0x002cb4c9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58091
 * Status: analysis listing
 */

002cb4c8 <_ZN8SaveGame9BlockAmmoD0Ev>:
  2cb4c8:	b510      	push	{r4, lr}
  2cb4ca:	4b05      	ldr	r3, [pc, #20]	(2cb4e0 <_ZN8SaveGame9BlockAmmoD0Ev+0x18>)
  2cb4cc:	4a05      	ldr	r2, [pc, #20]	(2cb4e4 <_ZN8SaveGame9BlockAmmoD0Ev+0x1c>)
  2cb4ce:	1c04      	adds	r4, r0, #0
  2cb4d0:	447b      	add	r3, pc
  2cb4d2:	589a      	ldr	r2, [r3, r2]
  2cb4d4:	3208      	adds	r2, #8
  2cb4d6:	6002      	str	r2, [r0, #0]
  2cb4d8:	f7b5 ffa4 	bl	281424 <_ZdlPv>
  2cb4dc:	1c20      	adds	r0, r4, #0
  2cb4de:	bd10      	pop	{r4, pc}
  2cb4e0:	003a86b4 	.word	0x003a86b4
  2cb4e4:	00002d38 	.word	0x00002d38
