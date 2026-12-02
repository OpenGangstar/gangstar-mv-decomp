/* _ZN14ScriptCommands9StoryWaitC2EP6Script
 * ScriptCommands::StoryWait::StoryWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59484
 * Address: 0x002eaa75  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59484
 * Status: analysis listing
 */

002eaa74 <_ZN14ScriptCommands9StoryWaitC2EP6Script>:
  2eaa74:	2200      	movs	r2, #0
  2eaa76:	4b06      	ldr	r3, [pc, #24]	(2eaa90 <_ZN14ScriptCommands9StoryWaitC2EP6Script+0x1c>)
  2eaa78:	60c2      	str	r2, [r0, #12]
  2eaa7a:	6102      	str	r2, [r0, #16]
  2eaa7c:	4a05      	ldr	r2, [pc, #20]	(2eaa94 <_ZN14ScriptCommands9StoryWaitC2EP6Script+0x20>)
  2eaa7e:	447b      	add	r3, pc
  2eaa80:	6041      	str	r1, [r0, #4]
  2eaa82:	589a      	ldr	r2, [r3, r2]
  2eaa84:	1c13      	adds	r3, r2, #0
  2eaa86:	3308      	adds	r3, #8
  2eaa88:	3234      	adds	r2, #52
  2eaa8a:	6003      	str	r3, [r0, #0]
  2eaa8c:	6082      	str	r2, [r0, #8]
  2eaa8e:	4770      	bx	lr
  2eaa90:	00389106 	.word	0x00389106
  2eaa94:	00001c04 	.word	0x00001c04
