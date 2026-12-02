/* _ZN14ScriptCommands15StoryWaitEscapeC2EP6Script
 * ScriptCommands::StoryWaitEscape::StoryWaitEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56120
 * Address: 0x002eaa29  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56120
 * Status: analysis listing
 */

002eaa28 <_ZN14ScriptCommands15StoryWaitEscapeC2EP6Script>:
  2eaa28:	2200      	movs	r2, #0
  2eaa2a:	4b06      	ldr	r3, [pc, #24]	(2eaa44 <_ZN14ScriptCommands15StoryWaitEscapeC2EP6Script+0x1c>)
  2eaa2c:	60c2      	str	r2, [r0, #12]
  2eaa2e:	4a06      	ldr	r2, [pc, #24]	(2eaa48 <_ZN14ScriptCommands15StoryWaitEscapeC2EP6Script+0x20>)
  2eaa30:	447b      	add	r3, pc
  2eaa32:	6041      	str	r1, [r0, #4]
  2eaa34:	589a      	ldr	r2, [r3, r2]
  2eaa36:	1c13      	adds	r3, r2, #0
  2eaa38:	3308      	adds	r3, #8
  2eaa3a:	3234      	adds	r2, #52
  2eaa3c:	6003      	str	r3, [r0, #0]
  2eaa3e:	6082      	str	r2, [r0, #8]
  2eaa40:	4770      	bx	lr
  2eaa42:	46c0      	nop			(mov r8, r8)
  2eaa44:	00389154 	.word	0x00389154
  2eaa48:	000035e0 	.word	0x000035e0
