/* _ZN14ScriptCommands15ActorStartBurstC1EP6Script
 * ScriptCommands::ActorStartBurst::ActorStartBurst(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47610
 * Address: 0x002e91a5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47610
 * Status: analysis listing
 */

002e91a4 <_ZN14ScriptCommands15ActorStartBurstC1EP6Script>:
  2e91a4:	2200      	movs	r2, #0
  2e91a6:	4b06      	ldr	r3, [pc, #24]	(2e91c0 <_ZN14ScriptCommands15ActorStartBurstC1EP6Script+0x1c>)
  2e91a8:	6142      	str	r2, [r0, #20]
  2e91aa:	4a06      	ldr	r2, [pc, #24]	(2e91c4 <_ZN14ScriptCommands15ActorStartBurstC1EP6Script+0x20>)
  2e91ac:	447b      	add	r3, pc
  2e91ae:	6041      	str	r1, [r0, #4]
  2e91b0:	589a      	ldr	r2, [r3, r2]
  2e91b2:	1c13      	adds	r3, r2, #0
  2e91b4:	3308      	adds	r3, #8
  2e91b6:	323c      	adds	r2, #60
  2e91b8:	6003      	str	r3, [r0, #0]
  2e91ba:	6082      	str	r2, [r0, #8]
  2e91bc:	4770      	bx	lr
  2e91be:	46c0      	nop			(mov r8, r8)
  2e91c0:	0038a9d8 	.word	0x0038a9d8
  2e91c4:	00002184 	.word	0x00002184
