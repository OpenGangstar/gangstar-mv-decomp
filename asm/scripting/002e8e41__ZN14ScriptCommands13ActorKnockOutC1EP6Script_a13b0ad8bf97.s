/* _ZN14ScriptCommands13ActorKnockOutC1EP6Script
 * ScriptCommands::ActorKnockOut::ActorKnockOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66087
 * Address: 0x002e8e41  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66087
 * Status: analysis listing
 */

002e8e40 <_ZN14ScriptCommands13ActorKnockOutC1EP6Script>:
  2e8e40:	2200      	movs	r2, #0
  2e8e42:	4b06      	ldr	r3, [pc, #24]	(2e8e5c <_ZN14ScriptCommands13ActorKnockOutC1EP6Script+0x1c>)
  2e8e44:	6142      	str	r2, [r0, #20]
  2e8e46:	4a06      	ldr	r2, [pc, #24]	(2e8e60 <_ZN14ScriptCommands13ActorKnockOutC1EP6Script+0x20>)
  2e8e48:	447b      	add	r3, pc
  2e8e4a:	6041      	str	r1, [r0, #4]
  2e8e4c:	589a      	ldr	r2, [r3, r2]
  2e8e4e:	1c13      	adds	r3, r2, #0
  2e8e50:	3308      	adds	r3, #8
  2e8e52:	323c      	adds	r2, #60
  2e8e54:	6003      	str	r3, [r0, #0]
  2e8e56:	6082      	str	r2, [r0, #8]
  2e8e58:	4770      	bx	lr
  2e8e5a:	46c0      	nop			(mov r8, r8)
  2e8e5c:	0038ad3c 	.word	0x0038ad3c
  2e8e60:	00001bc8 	.word	0x00001bc8
