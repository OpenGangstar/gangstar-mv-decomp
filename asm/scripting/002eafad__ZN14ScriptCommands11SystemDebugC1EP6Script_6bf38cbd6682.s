/* _ZN14ScriptCommands11SystemDebugC1EP6Script
 * ScriptCommands::SystemDebug::SystemDebug(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56535
 * Address: 0x002eafad  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56535
 * Status: analysis listing
 */

002eafac <_ZN14ScriptCommands11SystemDebugC1EP6Script>:
  2eafac:	2200      	movs	r2, #0
  2eafae:	4b06      	ldr	r3, [pc, #24]	(2eafc8 <_ZN14ScriptCommands11SystemDebugC1EP6Script+0x1c>)
  2eafb0:	6142      	str	r2, [r0, #20]
  2eafb2:	4a06      	ldr	r2, [pc, #24]	(2eafcc <_ZN14ScriptCommands11SystemDebugC1EP6Script+0x20>)
  2eafb4:	447b      	add	r3, pc
  2eafb6:	6041      	str	r1, [r0, #4]
  2eafb8:	589a      	ldr	r2, [r3, r2]
  2eafba:	1c13      	adds	r3, r2, #0
  2eafbc:	3308      	adds	r3, #8
  2eafbe:	323c      	adds	r2, #60
  2eafc0:	6003      	str	r3, [r0, #0]
  2eafc2:	6082      	str	r2, [r0, #8]
  2eafc4:	4770      	bx	lr
  2eafc6:	46c0      	nop			(mov r8, r8)
  2eafc8:	00388bd0 	.word	0x00388bd0
  2eafcc:	00002aa8 	.word	0x00002aa8
