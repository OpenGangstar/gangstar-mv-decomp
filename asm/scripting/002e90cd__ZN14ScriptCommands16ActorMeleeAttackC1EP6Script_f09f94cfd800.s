/* _ZN14ScriptCommands16ActorMeleeAttackC1EP6Script
 * ScriptCommands::ActorMeleeAttack::ActorMeleeAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53904
 * Address: 0x002e90cd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53904
 * Status: analysis listing
 */

002e90cc <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script>:
  2e90cc:	2200      	movs	r2, #0
  2e90ce:	4b06      	ldr	r3, [pc, #24]	(2e90e8 <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script+0x1c>)
  2e90d0:	6142      	str	r2, [r0, #20]
  2e90d2:	4a06      	ldr	r2, [pc, #24]	(2e90ec <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script+0x20>)
  2e90d4:	447b      	add	r3, pc
  2e90d6:	6041      	str	r1, [r0, #4]
  2e90d8:	589a      	ldr	r2, [r3, r2]
  2e90da:	1c13      	adds	r3, r2, #0
  2e90dc:	3308      	adds	r3, #8
  2e90de:	323c      	adds	r2, #60
  2e90e0:	6003      	str	r3, [r0, #0]
  2e90e2:	6082      	str	r2, [r0, #8]
  2e90e4:	4770      	bx	lr
  2e90e6:	46c0      	nop			(mov r8, r8)
  2e90e8:	0038aab0 	.word	0x0038aab0
  2e90ec:	00000ad8 	.word	0x00000ad8
