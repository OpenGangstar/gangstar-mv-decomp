/* _ZN14ScriptCommands9ActorDownC2EP6Script
 * ScriptCommands::ActorDown::ActorDown(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57142
 * Address: 0x002e8e69  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57142
 * Status: analysis listing
 */

002e8e68 <_ZN14ScriptCommands9ActorDownC2EP6Script>:
  2e8e68:	2200      	movs	r2, #0
  2e8e6a:	4b06      	ldr	r3, [pc, #24]	(2e8e84 <_ZN14ScriptCommands9ActorDownC2EP6Script+0x1c>)
  2e8e6c:	6142      	str	r2, [r0, #20]
  2e8e6e:	4a06      	ldr	r2, [pc, #24]	(2e8e88 <_ZN14ScriptCommands9ActorDownC2EP6Script+0x20>)
  2e8e70:	447b      	add	r3, pc
  2e8e72:	6041      	str	r1, [r0, #4]
  2e8e74:	589a      	ldr	r2, [r3, r2]
  2e8e76:	1c13      	adds	r3, r2, #0
  2e8e78:	3308      	adds	r3, #8
  2e8e7a:	323c      	adds	r2, #60
  2e8e7c:	6003      	str	r3, [r0, #0]
  2e8e7e:	6082      	str	r2, [r0, #8]
  2e8e80:	4770      	bx	lr
  2e8e82:	46c0      	nop			(mov r8, r8)
  2e8e84:	0038ad14 	.word	0x0038ad14
  2e8e88:	00001124 	.word	0x00001124
