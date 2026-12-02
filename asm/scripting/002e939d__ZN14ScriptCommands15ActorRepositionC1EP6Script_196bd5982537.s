/* _ZN14ScriptCommands15ActorRepositionC1EP6Script
 * ScriptCommands::ActorReposition::ActorReposition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52316
 * Address: 0x002e939d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52316
 * Status: analysis listing
 */

002e939c <_ZN14ScriptCommands15ActorRepositionC1EP6Script>:
  2e939c:	2200      	movs	r2, #0
  2e939e:	4b06      	ldr	r3, [pc, #24]	(2e93b8 <_ZN14ScriptCommands15ActorRepositionC1EP6Script+0x1c>)
  2e93a0:	6142      	str	r2, [r0, #20]
  2e93a2:	4a06      	ldr	r2, [pc, #24]	(2e93bc <_ZN14ScriptCommands15ActorRepositionC1EP6Script+0x20>)
  2e93a4:	447b      	add	r3, pc
  2e93a6:	6041      	str	r1, [r0, #4]
  2e93a8:	589a      	ldr	r2, [r3, r2]
  2e93aa:	1c13      	adds	r3, r2, #0
  2e93ac:	3308      	adds	r3, #8
  2e93ae:	323c      	adds	r2, #60
  2e93b0:	6003      	str	r3, [r0, #0]
  2e93b2:	6082      	str	r2, [r0, #8]
  2e93b4:	4770      	bx	lr
  2e93b6:	46c0      	nop			(mov r8, r8)
  2e93b8:	0038a7e0 	.word	0x0038a7e0
  2e93bc:	00003690 	.word	0x00003690
