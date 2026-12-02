/* _ZN14ScriptCommands14ActorSneakFromC1EP6Script
 * ScriptCommands::ActorSneakFrom::ActorSneakFrom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62725
 * Address: 0x002e97a1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62725
 * Status: analysis listing
 */

002e97a0 <_ZN14ScriptCommands14ActorSneakFromC1EP6Script>:
  2e97a0:	2200      	movs	r2, #0
  2e97a2:	4b06      	ldr	r3, [pc, #24]	(2e97bc <_ZN14ScriptCommands14ActorSneakFromC1EP6Script+0x1c>)
  2e97a4:	6182      	str	r2, [r0, #24]
  2e97a6:	4a06      	ldr	r2, [pc, #24]	(2e97c0 <_ZN14ScriptCommands14ActorSneakFromC1EP6Script+0x20>)
  2e97a8:	447b      	add	r3, pc
  2e97aa:	6041      	str	r1, [r0, #4]
  2e97ac:	589a      	ldr	r2, [r3, r2]
  2e97ae:	1c13      	adds	r3, r2, #0
  2e97b0:	3308      	adds	r3, #8
  2e97b2:	323c      	adds	r2, #60
  2e97b4:	6003      	str	r3, [r0, #0]
  2e97b6:	6082      	str	r2, [r0, #8]
  2e97b8:	4770      	bx	lr
  2e97ba:	46c0      	nop			(mov r8, r8)
  2e97bc:	0038a3dc 	.word	0x0038a3dc
  2e97c0:	00000960 	.word	0x00000960
