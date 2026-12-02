/* _ZN14ScriptCommands13ActorShutdownC1EP6Script
 * ScriptCommands::ActorShutdown::ActorShutdown(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55103
 * Address: 0x002e8bf9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55103
 * Status: analysis listing
 */

002e8bf8 <_ZN14ScriptCommands13ActorShutdownC1EP6Script>:
  2e8bf8:	2200      	movs	r2, #0
  2e8bfa:	4b06      	ldr	r3, [pc, #24]	(2e8c14 <_ZN14ScriptCommands13ActorShutdownC1EP6Script+0x1c>)
  2e8bfc:	6142      	str	r2, [r0, #20]
  2e8bfe:	4a06      	ldr	r2, [pc, #24]	(2e8c18 <_ZN14ScriptCommands13ActorShutdownC1EP6Script+0x20>)
  2e8c00:	447b      	add	r3, pc
  2e8c02:	6041      	str	r1, [r0, #4]
  2e8c04:	589a      	ldr	r2, [r3, r2]
  2e8c06:	1c13      	adds	r3, r2, #0
  2e8c08:	3308      	adds	r3, #8
  2e8c0a:	323c      	adds	r2, #60
  2e8c0c:	6003      	str	r3, [r0, #0]
  2e8c0e:	6082      	str	r2, [r0, #8]
  2e8c10:	4770      	bx	lr
  2e8c12:	46c0      	nop			(mov r8, r8)
  2e8c14:	0038af84 	.word	0x0038af84
  2e8c18:	00001328 	.word	0x00001328
