/* _ZN14ScriptCommands13ActorKnockOutC2EP6Script
 * ScriptCommands::ActorKnockOut::ActorKnockOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47562
 * Address: 0x002e8e1d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47562
 * Status: analysis listing
 */

002e8e1c <_ZN14ScriptCommands13ActorKnockOutC2EP6Script>:
  2e8e1c:	2200      	movs	r2, #0
  2e8e1e:	4b06      	ldr	r3, [pc, #24]	(2e8e38 <_ZN14ScriptCommands13ActorKnockOutC2EP6Script+0x1c>)
  2e8e20:	6142      	str	r2, [r0, #20]
  2e8e22:	4a06      	ldr	r2, [pc, #24]	(2e8e3c <_ZN14ScriptCommands13ActorKnockOutC2EP6Script+0x20>)
  2e8e24:	447b      	add	r3, pc
  2e8e26:	6041      	str	r1, [r0, #4]
  2e8e28:	589a      	ldr	r2, [r3, r2]
  2e8e2a:	1c13      	adds	r3, r2, #0
  2e8e2c:	3308      	adds	r3, #8
  2e8e2e:	323c      	adds	r2, #60
  2e8e30:	6003      	str	r3, [r0, #0]
  2e8e32:	6082      	str	r2, [r0, #8]
  2e8e34:	4770      	bx	lr
  2e8e36:	46c0      	nop			(mov r8, r8)
  2e8e38:	0038ad60 	.word	0x0038ad60
  2e8e3c:	00001bc8 	.word	0x00001bc8
