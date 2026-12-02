/* _ZN14ScriptCommands11ActorAttackC1EP6Script
 * ScriptCommands::ActorAttack::ActorAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62233
 * Address: 0x002e8291  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62233
 * Status: analysis listing
 */

002e8290 <_ZN14ScriptCommands11ActorAttackC1EP6Script>:
  2e8290:	2200      	movs	r2, #0
  2e8292:	4b06      	ldr	r3, [pc, #24]	(2e82ac <_ZN14ScriptCommands11ActorAttackC1EP6Script+0x1c>)
  2e8294:	6182      	str	r2, [r0, #24]
  2e8296:	6202      	str	r2, [r0, #32]
  2e8298:	4a05      	ldr	r2, [pc, #20]	(2e82b0 <_ZN14ScriptCommands11ActorAttackC1EP6Script+0x20>)
  2e829a:	447b      	add	r3, pc
  2e829c:	6041      	str	r1, [r0, #4]
  2e829e:	589a      	ldr	r2, [r3, r2]
  2e82a0:	1c13      	adds	r3, r2, #0
  2e82a2:	3308      	adds	r3, #8
  2e82a4:	323c      	adds	r2, #60
  2e82a6:	6003      	str	r3, [r0, #0]
  2e82a8:	6082      	str	r2, [r0, #8]
  2e82aa:	4770      	bx	lr
  2e82ac:	0038b8ea 	.word	0x0038b8ea
  2e82b0:	00003054 	.word	0x00003054
