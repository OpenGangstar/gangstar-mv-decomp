/* _ZN14ScriptCommands14StorySetWantedC1EP6Script
 * ScriptCommands::StorySetWanted::StorySetWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61225
 * Address: 0x002ea841  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61225
 * Status: analysis listing
 */

002ea840 <_ZN14ScriptCommands14StorySetWantedC1EP6Script>:
  2ea840:	2200      	movs	r2, #0
  2ea842:	4b06      	ldr	r3, [pc, #24]	(2ea85c <_ZN14ScriptCommands14StorySetWantedC1EP6Script+0x1c>)
  2ea844:	60c2      	str	r2, [r0, #12]
  2ea846:	6102      	str	r2, [r0, #16]
  2ea848:	4a05      	ldr	r2, [pc, #20]	(2ea860 <_ZN14ScriptCommands14StorySetWantedC1EP6Script+0x20>)
  2ea84a:	447b      	add	r3, pc
  2ea84c:	6041      	str	r1, [r0, #4]
  2ea84e:	589a      	ldr	r2, [r3, r2]
  2ea850:	1c13      	adds	r3, r2, #0
  2ea852:	3308      	adds	r3, #8
  2ea854:	3234      	adds	r2, #52
  2ea856:	6003      	str	r3, [r0, #0]
  2ea858:	6082      	str	r2, [r0, #8]
  2ea85a:	4770      	bx	lr
  2ea85c:	0038933a 	.word	0x0038933a
  2ea860:	0000149c 	.word	0x0000149c
