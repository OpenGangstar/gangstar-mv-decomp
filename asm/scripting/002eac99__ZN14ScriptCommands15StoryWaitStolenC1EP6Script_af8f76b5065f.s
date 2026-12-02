/* _ZN14ScriptCommands15StoryWaitStolenC1EP6Script
 * ScriptCommands::StoryWaitStolen::StoryWaitStolen(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57555
 * Address: 0x002eac99  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57555
 * Status: analysis listing
 */

002eac98 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script>:
  2eac98:	2200      	movs	r2, #0
  2eac9a:	4b06      	ldr	r3, [pc, #24]	(2eacb4 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script+0x1c>)
  2eac9c:	6142      	str	r2, [r0, #20]
  2eac9e:	4a06      	ldr	r2, [pc, #24]	(2eacb8 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script+0x20>)
  2eaca0:	447b      	add	r3, pc
  2eaca2:	6041      	str	r1, [r0, #4]
  2eaca4:	589a      	ldr	r2, [r3, r2]
  2eaca6:	1c13      	adds	r3, r2, #0
  2eaca8:	3308      	adds	r3, #8
  2eacaa:	323c      	adds	r2, #60
  2eacac:	6003      	str	r3, [r0, #0]
  2eacae:	6082      	str	r2, [r0, #8]
  2eacb0:	4770      	bx	lr
  2eacb2:	46c0      	nop			(mov r8, r8)
  2eacb4:	00388ee4 	.word	0x00388ee4
  2eacb8:	000030f0 	.word	0x000030f0
