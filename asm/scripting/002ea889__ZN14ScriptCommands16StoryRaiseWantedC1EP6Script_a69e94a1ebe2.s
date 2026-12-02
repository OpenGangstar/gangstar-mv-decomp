/* _ZN14ScriptCommands16StoryRaiseWantedC1EP6Script
 * ScriptCommands::StoryRaiseWanted::StoryRaiseWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69098
 * Address: 0x002ea889  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69098
 * Status: analysis listing
 */

002ea888 <_ZN14ScriptCommands16StoryRaiseWantedC1EP6Script>:
  2ea888:	2200      	movs	r2, #0
  2ea88a:	4b06      	ldr	r3, [pc, #24]	(2ea8a4 <_ZN14ScriptCommands16StoryRaiseWantedC1EP6Script+0x1c>)
  2ea88c:	60c2      	str	r2, [r0, #12]
  2ea88e:	6102      	str	r2, [r0, #16]
  2ea890:	4a05      	ldr	r2, [pc, #20]	(2ea8a8 <_ZN14ScriptCommands16StoryRaiseWantedC1EP6Script+0x20>)
  2ea892:	447b      	add	r3, pc
  2ea894:	6041      	str	r1, [r0, #4]
  2ea896:	589a      	ldr	r2, [r3, r2]
  2ea898:	1c13      	adds	r3, r2, #0
  2ea89a:	3308      	adds	r3, #8
  2ea89c:	3234      	adds	r2, #52
  2ea89e:	6003      	str	r3, [r0, #0]
  2ea8a0:	6082      	str	r2, [r0, #8]
  2ea8a2:	4770      	bx	lr
  2ea8a4:	003892f2 	.word	0x003892f2
  2ea8a8:	00000c70 	.word	0x00000c70
