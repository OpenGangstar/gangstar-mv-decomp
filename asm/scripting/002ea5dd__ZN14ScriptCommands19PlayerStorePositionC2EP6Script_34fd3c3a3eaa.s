/* _ZN14ScriptCommands19PlayerStorePositionC2EP6Script
 * ScriptCommands::PlayerStorePosition::PlayerStorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53135
 * Address: 0x002ea5dd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53135
 * Status: analysis listing
 */

002ea5dc <_ZN14ScriptCommands19PlayerStorePositionC2EP6Script>:
  2ea5dc:	2200      	movs	r2, #0
  2ea5de:	4b06      	ldr	r3, [pc, #24]	(2ea5f8 <_ZN14ScriptCommands19PlayerStorePositionC2EP6Script+0x1c>)
  2ea5e0:	60c2      	str	r2, [r0, #12]
  2ea5e2:	4a06      	ldr	r2, [pc, #24]	(2ea5fc <_ZN14ScriptCommands19PlayerStorePositionC2EP6Script+0x20>)
  2ea5e4:	447b      	add	r3, pc
  2ea5e6:	6041      	str	r1, [r0, #4]
  2ea5e8:	589a      	ldr	r2, [r3, r2]
  2ea5ea:	1c13      	adds	r3, r2, #0
  2ea5ec:	3308      	adds	r3, #8
  2ea5ee:	3234      	adds	r2, #52
  2ea5f0:	6003      	str	r3, [r0, #0]
  2ea5f2:	6082      	str	r2, [r0, #8]
  2ea5f4:	4770      	bx	lr
  2ea5f6:	46c0      	nop			(mov r8, r8)
  2ea5f8:	003895a0 	.word	0x003895a0
  2ea5fc:	00003140 	.word	0x00003140
