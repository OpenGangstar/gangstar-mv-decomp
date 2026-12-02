/* _ZN14ScriptCommands15StoryRemAllFailC1EP6Script
 * ScriptCommands::StoryRemAllFail::StoryRemAllFail(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47675
 * Address: 0x002ea9bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47675
 * Status: analysis listing
 */

002ea9bc <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script>:
  2ea9bc:	2200      	movs	r2, #0
  2ea9be:	4b06      	ldr	r3, [pc, #24]	(2ea9d8 <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script+0x1c>)
  2ea9c0:	60c2      	str	r2, [r0, #12]
  2ea9c2:	4a06      	ldr	r2, [pc, #24]	(2ea9dc <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script+0x20>)
  2ea9c4:	447b      	add	r3, pc
  2ea9c6:	6041      	str	r1, [r0, #4]
  2ea9c8:	589a      	ldr	r2, [r3, r2]
  2ea9ca:	1c13      	adds	r3, r2, #0
  2ea9cc:	3308      	adds	r3, #8
  2ea9ce:	3234      	adds	r2, #52
  2ea9d0:	6003      	str	r3, [r0, #0]
  2ea9d2:	6082      	str	r2, [r0, #8]
  2ea9d4:	4770      	bx	lr
  2ea9d6:	46c0      	nop			(mov r8, r8)
  2ea9d8:	003891c0 	.word	0x003891c0
  2ea9dc:	000032d8 	.word	0x000032d8
