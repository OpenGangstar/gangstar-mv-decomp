/* _ZN14ScriptCommands12ActorStunnedC2EP6Script
 * ScriptCommands::ActorStunned::ActorStunned(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52495
 * Address: 0x002e8eb1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52495
 * Status: analysis listing
 */

002e8eb0 <_ZN14ScriptCommands12ActorStunnedC2EP6Script>:
  2e8eb0:	2200      	movs	r2, #0
  2e8eb2:	4b06      	ldr	r3, [pc, #24]	(2e8ecc <_ZN14ScriptCommands12ActorStunnedC2EP6Script+0x1c>)
  2e8eb4:	6142      	str	r2, [r0, #20]
  2e8eb6:	4a06      	ldr	r2, [pc, #24]	(2e8ed0 <_ZN14ScriptCommands12ActorStunnedC2EP6Script+0x20>)
  2e8eb8:	447b      	add	r3, pc
  2e8eba:	6041      	str	r1, [r0, #4]
  2e8ebc:	589a      	ldr	r2, [r3, r2]
  2e8ebe:	1c13      	adds	r3, r2, #0
  2e8ec0:	3308      	adds	r3, #8
  2e8ec2:	323c      	adds	r2, #60
  2e8ec4:	6003      	str	r3, [r0, #0]
  2e8ec6:	6082      	str	r2, [r0, #8]
  2e8ec8:	4770      	bx	lr
  2e8eca:	46c0      	nop			(mov r8, r8)
  2e8ecc:	0038accc 	.word	0x0038accc
  2e8ed0:	00000a0c 	.word	0x00000a0c
