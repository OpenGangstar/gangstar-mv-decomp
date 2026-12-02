/* _ZN14ScriptCommands15StoryDropWantedC1EP6Script
 * ScriptCommands::StoryDropWanted::StoryDropWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72328
 * Address: 0x002ea8d1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72328
 * Status: analysis listing
 */

002ea8d0 <_ZN14ScriptCommands15StoryDropWantedC1EP6Script>:
  2ea8d0:	2200      	movs	r2, #0
  2ea8d2:	4b06      	ldr	r3, [pc, #24]	(2ea8ec <_ZN14ScriptCommands15StoryDropWantedC1EP6Script+0x1c>)
  2ea8d4:	60c2      	str	r2, [r0, #12]
  2ea8d6:	6102      	str	r2, [r0, #16]
  2ea8d8:	4a05      	ldr	r2, [pc, #20]	(2ea8f0 <_ZN14ScriptCommands15StoryDropWantedC1EP6Script+0x20>)
  2ea8da:	447b      	add	r3, pc
  2ea8dc:	6041      	str	r1, [r0, #4]
  2ea8de:	589a      	ldr	r2, [r3, r2]
  2ea8e0:	1c13      	adds	r3, r2, #0
  2ea8e2:	3308      	adds	r3, #8
  2ea8e4:	3234      	adds	r2, #52
  2ea8e6:	6003      	str	r3, [r0, #0]
  2ea8e8:	6082      	str	r2, [r0, #8]
  2ea8ea:	4770      	bx	lr
  2ea8ec:	003892aa 	.word	0x003892aa
  2ea8f0:	000005c0 	.word	0x000005c0
