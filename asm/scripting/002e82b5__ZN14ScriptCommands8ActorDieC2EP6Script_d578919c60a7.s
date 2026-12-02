/* _ZN14ScriptCommands8ActorDieC2EP6Script
 * ScriptCommands::ActorDie::ActorDie(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66269
 * Address: 0x002e82b5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66269
 * Status: analysis listing
 */

002e82b4 <_ZN14ScriptCommands8ActorDieC2EP6Script>:
  2e82b4:	2200      	movs	r2, #0
  2e82b6:	4b06      	ldr	r3, [pc, #24]	(2e82d0 <_ZN14ScriptCommands8ActorDieC2EP6Script+0x1c>)
  2e82b8:	6182      	str	r2, [r0, #24]
  2e82ba:	4a06      	ldr	r2, [pc, #24]	(2e82d4 <_ZN14ScriptCommands8ActorDieC2EP6Script+0x20>)
  2e82bc:	447b      	add	r3, pc
  2e82be:	6041      	str	r1, [r0, #4]
  2e82c0:	589a      	ldr	r2, [r3, r2]
  2e82c2:	1c13      	adds	r3, r2, #0
  2e82c4:	3308      	adds	r3, #8
  2e82c6:	323c      	adds	r2, #60
  2e82c8:	6003      	str	r3, [r0, #0]
  2e82ca:	6082      	str	r2, [r0, #8]
  2e82cc:	4770      	bx	lr
  2e82ce:	46c0      	nop			(mov r8, r8)
  2e82d0:	0038b8c8 	.word	0x0038b8c8
  2e82d4:	0000166c 	.word	0x0000166c
