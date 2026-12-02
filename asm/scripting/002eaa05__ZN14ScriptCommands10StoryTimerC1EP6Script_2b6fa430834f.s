/* _ZN14ScriptCommands10StoryTimerC1EP6Script
 * ScriptCommands::StoryTimer::StoryTimer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63343
 * Address: 0x002eaa05  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63343
 * Status: analysis listing
 */

002eaa04 <_ZN14ScriptCommands10StoryTimerC1EP6Script>:
  2eaa04:	2200      	movs	r2, #0
  2eaa06:	4b06      	ldr	r3, [pc, #24]	(2eaa20 <_ZN14ScriptCommands10StoryTimerC1EP6Script+0x1c>)
  2eaa08:	60c2      	str	r2, [r0, #12]
  2eaa0a:	6102      	str	r2, [r0, #16]
  2eaa0c:	4a05      	ldr	r2, [pc, #20]	(2eaa24 <_ZN14ScriptCommands10StoryTimerC1EP6Script+0x20>)
  2eaa0e:	447b      	add	r3, pc
  2eaa10:	6041      	str	r1, [r0, #4]
  2eaa12:	589a      	ldr	r2, [r3, r2]
  2eaa14:	1c13      	adds	r3, r2, #0
  2eaa16:	3308      	adds	r3, #8
  2eaa18:	3234      	adds	r2, #52
  2eaa1a:	6003      	str	r3, [r0, #0]
  2eaa1c:	6082      	str	r2, [r0, #8]
  2eaa1e:	4770      	bx	lr
  2eaa20:	00389176 	.word	0x00389176
  2eaa24:	00000fc0 	.word	0x00000fc0
