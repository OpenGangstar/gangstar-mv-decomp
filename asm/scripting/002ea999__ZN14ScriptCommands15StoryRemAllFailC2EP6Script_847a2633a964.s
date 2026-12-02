/* _ZN14ScriptCommands15StoryRemAllFailC2EP6Script
 * ScriptCommands::StoryRemAllFail::StoryRemAllFail(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63251
 * Address: 0x002ea999  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63251
 * Status: analysis listing
 */

002ea998 <_ZN14ScriptCommands15StoryRemAllFailC2EP6Script>:
  2ea998:	2200      	movs	r2, #0
  2ea99a:	4b06      	ldr	r3, [pc, #24]	(2ea9b4 <_ZN14ScriptCommands15StoryRemAllFailC2EP6Script+0x1c>)
  2ea99c:	60c2      	str	r2, [r0, #12]
  2ea99e:	4a06      	ldr	r2, [pc, #24]	(2ea9b8 <_ZN14ScriptCommands15StoryRemAllFailC2EP6Script+0x20>)
  2ea9a0:	447b      	add	r3, pc
  2ea9a2:	6041      	str	r1, [r0, #4]
  2ea9a4:	589a      	ldr	r2, [r3, r2]
  2ea9a6:	1c13      	adds	r3, r2, #0
  2ea9a8:	3308      	adds	r3, #8
  2ea9aa:	3234      	adds	r2, #52
  2ea9ac:	6003      	str	r3, [r0, #0]
  2ea9ae:	6082      	str	r2, [r0, #8]
  2ea9b0:	4770      	bx	lr
  2ea9b2:	46c0      	nop			(mov r8, r8)
  2ea9b4:	003891e4 	.word	0x003891e4
  2ea9b8:	000032d8 	.word	0x000032d8
