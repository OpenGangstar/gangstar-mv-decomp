/* _ZN8SaveGameD1Ev
 * SaveGame::~SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54889
 * Address: 0x002cbdf5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54889
 * Status: analysis listing
 */

002cbdf4 <_ZN8SaveGameD1Ev>:
  2cbdf4:	b510      	push	{r4, lr}
  2cbdf6:	4b05      	ldr	r3, [pc, #20]	(2cbe0c <_ZN8SaveGameD1Ev+0x18>)
  2cbdf8:	4a05      	ldr	r2, [pc, #20]	(2cbe10 <_ZN8SaveGameD1Ev+0x1c>)
  2cbdfa:	1c04      	adds	r4, r0, #0
  2cbdfc:	447b      	add	r3, pc
  2cbdfe:	589a      	ldr	r2, [r3, r2]
  2cbe00:	3208      	adds	r2, #8
  2cbe02:	6002      	str	r2, [r0, #0]
  2cbe04:	f7fe fc14 	bl	2ca630 <_ZN11PersistenceD2Ev>
  2cbe08:	1c20      	adds	r0, r4, #0
  2cbe0a:	bd10      	pop	{r4, pc}
  2cbe0c:	003a7d88 	.word	0x003a7d88
  2cbe10:	000011bc 	.word	0x000011bc
