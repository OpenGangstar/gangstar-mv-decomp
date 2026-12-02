/* _ZN14ScriptCommands16ActorMeleeAttackC2EP6Script
 * ScriptCommands::ActorMeleeAttack::ActorMeleeAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57094
 * Address: 0x002e90a9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57094
 * Status: analysis listing
 */

002e90a8 <_ZN14ScriptCommands16ActorMeleeAttackC2EP6Script>:
  2e90a8:	2200      	movs	r2, #0
  2e90aa:	4b06      	ldr	r3, [pc, #24]	(2e90c4 <_ZN14ScriptCommands16ActorMeleeAttackC2EP6Script+0x1c>)
  2e90ac:	6142      	str	r2, [r0, #20]
  2e90ae:	4a06      	ldr	r2, [pc, #24]	(2e90c8 <_ZN14ScriptCommands16ActorMeleeAttackC2EP6Script+0x20>)
  2e90b0:	447b      	add	r3, pc
  2e90b2:	6041      	str	r1, [r0, #4]
  2e90b4:	589a      	ldr	r2, [r3, r2]
  2e90b6:	1c13      	adds	r3, r2, #0
  2e90b8:	3308      	adds	r3, #8
  2e90ba:	323c      	adds	r2, #60
  2e90bc:	6003      	str	r3, [r0, #0]
  2e90be:	6082      	str	r2, [r0, #8]
  2e90c0:	4770      	bx	lr
  2e90c2:	46c0      	nop			(mov r8, r8)
  2e90c4:	0038aad4 	.word	0x0038aad4
  2e90c8:	00000ad8 	.word	0x00000ad8
