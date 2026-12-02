/* _ZN14ScriptCommands15StoryDropWantedC2EP6Script
 * ScriptCommands::StoryDropWanted::StoryDropWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68591
 * Address: 0x002ea8ad  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68591
 * Status: analysis listing
 */

002ea8ac <_ZN14ScriptCommands15StoryDropWantedC2EP6Script>:
  2ea8ac:	2200      	movs	r2, #0
  2ea8ae:	4b06      	ldr	r3, [pc, #24]	(2ea8c8 <_ZN14ScriptCommands15StoryDropWantedC2EP6Script+0x1c>)
  2ea8b0:	60c2      	str	r2, [r0, #12]
  2ea8b2:	6102      	str	r2, [r0, #16]
  2ea8b4:	4a05      	ldr	r2, [pc, #20]	(2ea8cc <_ZN14ScriptCommands15StoryDropWantedC2EP6Script+0x20>)
  2ea8b6:	447b      	add	r3, pc
  2ea8b8:	6041      	str	r1, [r0, #4]
  2ea8ba:	589a      	ldr	r2, [r3, r2]
  2ea8bc:	1c13      	adds	r3, r2, #0
  2ea8be:	3308      	adds	r3, #8
  2ea8c0:	3234      	adds	r2, #52
  2ea8c2:	6003      	str	r3, [r0, #0]
  2ea8c4:	6082      	str	r2, [r0, #8]
  2ea8c6:	4770      	bx	lr
  2ea8c8:	003892ce 	.word	0x003892ce
  2ea8cc:	000005c0 	.word	0x000005c0
