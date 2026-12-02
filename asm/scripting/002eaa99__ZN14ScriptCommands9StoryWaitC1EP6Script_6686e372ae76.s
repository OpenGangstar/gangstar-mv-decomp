/* _ZN14ScriptCommands9StoryWaitC1EP6Script
 * ScriptCommands::StoryWait::StoryWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47183
 * Address: 0x002eaa99  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47183
 * Status: analysis listing
 */

002eaa98 <_ZN14ScriptCommands9StoryWaitC1EP6Script>:
  2eaa98:	2200      	movs	r2, #0
  2eaa9a:	4b06      	ldr	r3, [pc, #24]	(2eaab4 <_ZN14ScriptCommands9StoryWaitC1EP6Script+0x1c>)
  2eaa9c:	60c2      	str	r2, [r0, #12]
  2eaa9e:	6102      	str	r2, [r0, #16]
  2eaaa0:	4a05      	ldr	r2, [pc, #20]	(2eaab8 <_ZN14ScriptCommands9StoryWaitC1EP6Script+0x20>)
  2eaaa2:	447b      	add	r3, pc
  2eaaa4:	6041      	str	r1, [r0, #4]
  2eaaa6:	589a      	ldr	r2, [r3, r2]
  2eaaa8:	1c13      	adds	r3, r2, #0
  2eaaaa:	3308      	adds	r3, #8
  2eaaac:	3234      	adds	r2, #52
  2eaaae:	6003      	str	r3, [r0, #0]
  2eaab0:	6082      	str	r2, [r0, #8]
  2eaab2:	4770      	bx	lr
  2eaab4:	003890e2 	.word	0x003890e2
  2eaab8:	00001c04 	.word	0x00001c04
