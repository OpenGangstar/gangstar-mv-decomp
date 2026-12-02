/* _ZN8SaveGameD0Ev
 * SaveGame::~SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49662
 * Address: 0x002cbe15  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49662
 * Status: analysis listing
 */

002cbe14 <_ZN8SaveGameD0Ev>:
  2cbe14:	b510      	push	{r4, lr}
  2cbe16:	1c04      	adds	r4, r0, #0
  2cbe18:	f7ff ffec 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2cbe1c:	1c20      	adds	r0, r4, #0
  2cbe1e:	f7b5 fb01 	bl	281424 <_ZdlPv>
  2cbe22:	1c20      	adds	r0, r4, #0
  2cbe24:	bd10      	pop	{r4, pc}
