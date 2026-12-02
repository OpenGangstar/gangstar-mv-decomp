/* _ZN14ScriptCommands12ActorStunnedC1EP6Script
 * ScriptCommands::ActorStunned::ActorStunned(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55385
 * Address: 0x002e8ed5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55385
 * Status: analysis listing
 */

002e8ed4 <_ZN14ScriptCommands12ActorStunnedC1EP6Script>:
  2e8ed4:	2200      	movs	r2, #0
  2e8ed6:	4b06      	ldr	r3, [pc, #24]	(2e8ef0 <_ZN14ScriptCommands12ActorStunnedC1EP6Script+0x1c>)
  2e8ed8:	6142      	str	r2, [r0, #20]
  2e8eda:	4a06      	ldr	r2, [pc, #24]	(2e8ef4 <_ZN14ScriptCommands12ActorStunnedC1EP6Script+0x20>)
  2e8edc:	447b      	add	r3, pc
  2e8ede:	6041      	str	r1, [r0, #4]
  2e8ee0:	589a      	ldr	r2, [r3, r2]
  2e8ee2:	1c13      	adds	r3, r2, #0
  2e8ee4:	3308      	adds	r3, #8
  2e8ee6:	323c      	adds	r2, #60
  2e8ee8:	6003      	str	r3, [r0, #0]
  2e8eea:	6082      	str	r2, [r0, #8]
  2e8eec:	4770      	bx	lr
  2e8eee:	46c0      	nop			(mov r8, r8)
  2e8ef0:	0038aca8 	.word	0x0038aca8
  2e8ef4:	00000a0c 	.word	0x00000a0c
