/* _ZN14ScriptCommands10StoryTimerC2EP6Script
 * ScriptCommands::StoryTimer::StoryTimer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63420
 * Address: 0x002ea9e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63420
 * Status: analysis listing
 */

002ea9e0 <_ZN14ScriptCommands10StoryTimerC2EP6Script>:
  2ea9e0:	2200      	movs	r2, #0
  2ea9e2:	4b06      	ldr	r3, [pc, #24]	(2ea9fc <_ZN14ScriptCommands10StoryTimerC2EP6Script+0x1c>)
  2ea9e4:	60c2      	str	r2, [r0, #12]
  2ea9e6:	6102      	str	r2, [r0, #16]
  2ea9e8:	4a05      	ldr	r2, [pc, #20]	(2eaa00 <_ZN14ScriptCommands10StoryTimerC2EP6Script+0x20>)
  2ea9ea:	447b      	add	r3, pc
  2ea9ec:	6041      	str	r1, [r0, #4]
  2ea9ee:	589a      	ldr	r2, [r3, r2]
  2ea9f0:	1c13      	adds	r3, r2, #0
  2ea9f2:	3308      	adds	r3, #8
  2ea9f4:	3234      	adds	r2, #52
  2ea9f6:	6003      	str	r3, [r0, #0]
  2ea9f8:	6082      	str	r2, [r0, #8]
  2ea9fa:	4770      	bx	lr
  2ea9fc:	0038919a 	.word	0x0038919a
  2eaa00:	00000fc0 	.word	0x00000fc0
