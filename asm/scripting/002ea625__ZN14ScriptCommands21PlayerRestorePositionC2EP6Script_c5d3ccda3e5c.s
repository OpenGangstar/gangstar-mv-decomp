/* _ZN14ScriptCommands21PlayerRestorePositionC2EP6Script
 * ScriptCommands::PlayerRestorePosition::PlayerRestorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48561
 * Address: 0x002ea625  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48561
 * Status: analysis listing
 */

002ea624 <_ZN14ScriptCommands21PlayerRestorePositionC2EP6Script>:
  2ea624:	2200      	movs	r2, #0
  2ea626:	4b06      	ldr	r3, [pc, #24]	(2ea640 <_ZN14ScriptCommands21PlayerRestorePositionC2EP6Script+0x1c>)
  2ea628:	60c2      	str	r2, [r0, #12]
  2ea62a:	4a06      	ldr	r2, [pc, #24]	(2ea644 <_ZN14ScriptCommands21PlayerRestorePositionC2EP6Script+0x20>)
  2ea62c:	447b      	add	r3, pc
  2ea62e:	6041      	str	r1, [r0, #4]
  2ea630:	589a      	ldr	r2, [r3, r2]
  2ea632:	1c13      	adds	r3, r2, #0
  2ea634:	3308      	adds	r3, #8
  2ea636:	3234      	adds	r2, #52
  2ea638:	6003      	str	r3, [r0, #0]
  2ea63a:	6082      	str	r2, [r0, #8]
  2ea63c:	4770      	bx	lr
  2ea63e:	46c0      	nop			(mov r8, r8)
  2ea640:	00389558 	.word	0x00389558
  2ea644:	0000108c 	.word	0x0000108c
