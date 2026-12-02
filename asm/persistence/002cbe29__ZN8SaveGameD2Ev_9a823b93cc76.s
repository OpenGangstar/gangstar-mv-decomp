/* _ZN8SaveGameD2Ev
 * SaveGame::~SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53654
 * Address: 0x002cbe29  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53654
 * Status: analysis listing
 */

002cbe28 <_ZN8SaveGameD2Ev>:
  2cbe28:	b510      	push	{r4, lr}
  2cbe2a:	4b05      	ldr	r3, [pc, #20]	(2cbe40 <_ZN8SaveGameD2Ev+0x18>)
  2cbe2c:	4a05      	ldr	r2, [pc, #20]	(2cbe44 <_ZN8SaveGameD2Ev+0x1c>)
  2cbe2e:	1c04      	adds	r4, r0, #0
  2cbe30:	447b      	add	r3, pc
  2cbe32:	589a      	ldr	r2, [r3, r2]
  2cbe34:	3208      	adds	r2, #8
  2cbe36:	6002      	str	r2, [r0, #0]
  2cbe38:	f7fe fbfa 	bl	2ca630 <_ZN11PersistenceD2Ev>
  2cbe3c:	1c20      	adds	r0, r4, #0
  2cbe3e:	bd10      	pop	{r4, pc}
  2cbe40:	003a7d54 	.word	0x003a7d54
  2cbe44:	000011bc 	.word	0x000011bc
