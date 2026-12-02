/* _ZN14ScriptCommands15StoryWaitEscapeC1EP6Script
 * ScriptCommands::StoryWaitEscape::StoryWaitEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70910
 * Address: 0x002eaa4d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70910
 * Status: analysis listing
 */

002eaa4c <_ZN14ScriptCommands15StoryWaitEscapeC1EP6Script>:
  2eaa4c:	2200      	movs	r2, #0
  2eaa4e:	4b06      	ldr	r3, [pc, #24]	(2eaa68 <_ZN14ScriptCommands15StoryWaitEscapeC1EP6Script+0x1c>)
  2eaa50:	60c2      	str	r2, [r0, #12]
  2eaa52:	4a06      	ldr	r2, [pc, #24]	(2eaa6c <_ZN14ScriptCommands15StoryWaitEscapeC1EP6Script+0x20>)
  2eaa54:	447b      	add	r3, pc
  2eaa56:	6041      	str	r1, [r0, #4]
  2eaa58:	589a      	ldr	r2, [r3, r2]
  2eaa5a:	1c13      	adds	r3, r2, #0
  2eaa5c:	3308      	adds	r3, #8
  2eaa5e:	3234      	adds	r2, #52
  2eaa60:	6003      	str	r3, [r0, #0]
  2eaa62:	6082      	str	r2, [r0, #8]
  2eaa64:	4770      	bx	lr
  2eaa66:	46c0      	nop			(mov r8, r8)
  2eaa68:	00389130 	.word	0x00389130
  2eaa6c:	000035e0 	.word	0x000035e0
