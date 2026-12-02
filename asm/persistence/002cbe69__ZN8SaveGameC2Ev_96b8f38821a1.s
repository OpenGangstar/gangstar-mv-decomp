/* _ZN8SaveGameC2Ev
 * SaveGame::SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58888
 * Address: 0x002cbe69  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58888
 * Status: analysis listing
 */

002cbe68 <_ZN8SaveGameC2Ev>:
  2cbe68:	b570      	push	{r4, r5, r6, lr}
  2cbe6a:	4c05      	ldr	r4, [pc, #20]	(2cbe80 <_ZN8SaveGameC2Ev+0x18>)
  2cbe6c:	1c05      	adds	r5, r0, #0
  2cbe6e:	f7fe fbc3 	bl	2ca5f8 <_ZN11PersistenceC2Ev>
  2cbe72:	4b04      	ldr	r3, [pc, #16]	(2cbe84 <_ZN8SaveGameC2Ev+0x1c>)
  2cbe74:	447c      	add	r4, pc
  2cbe76:	1c28      	adds	r0, r5, #0
  2cbe78:	58e3      	ldr	r3, [r4, r3]
  2cbe7a:	3308      	adds	r3, #8
  2cbe7c:	602b      	str	r3, [r5, #0]
  2cbe7e:	bd70      	pop	{r4, r5, r6, pc}
  2cbe80:	003a7d10 	.word	0x003a7d10
  2cbe84:	000011bc 	.word	0x000011bc
