/* _ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script
 * ScriptCommands::ObjectSetRandomDestination::ObjectSetRandomDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52253
 * Address: 0x002ea2a1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52253
 * Status: analysis listing
 */

002ea2a0 <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script>:
  2ea2a0:	2200      	movs	r2, #0
  2ea2a2:	4b06      	ldr	r3, [pc, #24]	(2ea2bc <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script+0x1c>)
  2ea2a4:	6142      	str	r2, [r0, #20]
  2ea2a6:	4a06      	ldr	r2, [pc, #24]	(2ea2c0 <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script+0x20>)
  2ea2a8:	447b      	add	r3, pc
  2ea2aa:	6041      	str	r1, [r0, #4]
  2ea2ac:	589a      	ldr	r2, [r3, r2]
  2ea2ae:	1c13      	adds	r3, r2, #0
  2ea2b0:	3308      	adds	r3, #8
  2ea2b2:	323c      	adds	r2, #60
  2ea2b4:	6003      	str	r3, [r0, #0]
  2ea2b6:	6082      	str	r2, [r0, #8]
  2ea2b8:	4770      	bx	lr
  2ea2ba:	46c0      	nop			(mov r8, r8)
  2ea2bc:	003898dc 	.word	0x003898dc
  2ea2c0:	00001ef4 	.word	0x00001ef4
