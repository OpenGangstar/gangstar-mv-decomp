/* _ZN14ScriptCommands21PlayerRestorePositionC1EP6Script
 * ScriptCommands::PlayerRestorePosition::PlayerRestorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59755
 * Address: 0x002ea649  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59755
 * Status: analysis listing
 */

002ea648 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script>:
  2ea648:	2200      	movs	r2, #0
  2ea64a:	4b06      	ldr	r3, [pc, #24]	(2ea664 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script+0x1c>)
  2ea64c:	60c2      	str	r2, [r0, #12]
  2ea64e:	4a06      	ldr	r2, [pc, #24]	(2ea668 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script+0x20>)
  2ea650:	447b      	add	r3, pc
  2ea652:	6041      	str	r1, [r0, #4]
  2ea654:	589a      	ldr	r2, [r3, r2]
  2ea656:	1c13      	adds	r3, r2, #0
  2ea658:	3308      	adds	r3, #8
  2ea65a:	3234      	adds	r2, #52
  2ea65c:	6003      	str	r3, [r0, #0]
  2ea65e:	6082      	str	r2, [r0, #8]
  2ea660:	4770      	bx	lr
  2ea662:	46c0      	nop			(mov r8, r8)
  2ea664:	00389534 	.word	0x00389534
  2ea668:	0000108c 	.word	0x0000108c
