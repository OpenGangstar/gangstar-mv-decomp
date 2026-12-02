/* _ZN8SaveGameC1Ev
 * SaveGame::SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66971
 * Address: 0x002cbe49  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66971
 * Status: analysis listing
 */

002cbe48 <_ZN8SaveGameC1Ev>:
  2cbe48:	b570      	push	{r4, r5, r6, lr}
  2cbe4a:	4c05      	ldr	r4, [pc, #20]	(2cbe60 <_ZN8SaveGameC1Ev+0x18>)
  2cbe4c:	1c05      	adds	r5, r0, #0
  2cbe4e:	f7fe fbd3 	bl	2ca5f8 <_ZN11PersistenceC2Ev>
  2cbe52:	4b04      	ldr	r3, [pc, #16]	(2cbe64 <_ZN8SaveGameC1Ev+0x1c>)
  2cbe54:	447c      	add	r4, pc
  2cbe56:	1c28      	adds	r0, r5, #0
  2cbe58:	58e3      	ldr	r3, [r4, r3]
  2cbe5a:	3308      	adds	r3, #8
  2cbe5c:	602b      	str	r3, [r5, #0]
  2cbe5e:	bd70      	pop	{r4, r5, r6, pc}
  2cbe60:	003a7d30 	.word	0x003a7d30
  2cbe64:	000011bc 	.word	0x000011bc
