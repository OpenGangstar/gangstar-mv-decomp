/* _ZN14ScriptCommands8ActorDieC1EP6Script
 * ScriptCommands::ActorDie::ActorDie(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51872
 * Address: 0x002e82d9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51872
 * Status: analysis listing
 */

002e82d8 <_ZN14ScriptCommands8ActorDieC1EP6Script>:
  2e82d8:	2200      	movs	r2, #0
  2e82da:	4b06      	ldr	r3, [pc, #24]	(2e82f4 <_ZN14ScriptCommands8ActorDieC1EP6Script+0x1c>)
  2e82dc:	6182      	str	r2, [r0, #24]
  2e82de:	4a06      	ldr	r2, [pc, #24]	(2e82f8 <_ZN14ScriptCommands8ActorDieC1EP6Script+0x20>)
  2e82e0:	447b      	add	r3, pc
  2e82e2:	6041      	str	r1, [r0, #4]
  2e82e4:	589a      	ldr	r2, [r3, r2]
  2e82e6:	1c13      	adds	r3, r2, #0
  2e82e8:	3308      	adds	r3, #8
  2e82ea:	323c      	adds	r2, #60
  2e82ec:	6003      	str	r3, [r0, #0]
  2e82ee:	6082      	str	r2, [r0, #8]
  2e82f0:	4770      	bx	lr
  2e82f2:	46c0      	nop			(mov r8, r8)
  2e82f4:	0038b8a4 	.word	0x0038b8a4
  2e82f8:	0000166c 	.word	0x0000166c
