/* _ZN14ScriptCommands16StoryRaiseWantedC2EP6Script
 * ScriptCommands::StoryRaiseWanted::StoryRaiseWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46291
 * Address: 0x002ea865  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46291
 * Status: analysis listing
 */

002ea864 <_ZN14ScriptCommands16StoryRaiseWantedC2EP6Script>:
  2ea864:	2200      	movs	r2, #0
  2ea866:	4b06      	ldr	r3, [pc, #24]	(2ea880 <_ZN14ScriptCommands16StoryRaiseWantedC2EP6Script+0x1c>)
  2ea868:	60c2      	str	r2, [r0, #12]
  2ea86a:	6102      	str	r2, [r0, #16]
  2ea86c:	4a05      	ldr	r2, [pc, #20]	(2ea884 <_ZN14ScriptCommands16StoryRaiseWantedC2EP6Script+0x20>)
  2ea86e:	447b      	add	r3, pc
  2ea870:	6041      	str	r1, [r0, #4]
  2ea872:	589a      	ldr	r2, [r3, r2]
  2ea874:	1c13      	adds	r3, r2, #0
  2ea876:	3308      	adds	r3, #8
  2ea878:	3234      	adds	r2, #52
  2ea87a:	6003      	str	r3, [r0, #0]
  2ea87c:	6082      	str	r2, [r0, #8]
  2ea87e:	4770      	bx	lr
  2ea880:	00389316 	.word	0x00389316
  2ea884:	00000c70 	.word	0x00000c70
