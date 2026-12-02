/* _ZN14ScriptCommands13ObjectDisableC1EP6Script
 * ScriptCommands::ObjectDisable::ObjectDisable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68799
 * Address: 0x002ea095  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68799
 * Status: analysis listing
 */

002ea094 <_ZN14ScriptCommands13ObjectDisableC1EP6Script>:
  2ea094:	2200      	movs	r2, #0
  2ea096:	4b06      	ldr	r3, [pc, #24]	(2ea0b0 <_ZN14ScriptCommands13ObjectDisableC1EP6Script+0x1c>)
  2ea098:	6142      	str	r2, [r0, #20]
  2ea09a:	4a06      	ldr	r2, [pc, #24]	(2ea0b4 <_ZN14ScriptCommands13ObjectDisableC1EP6Script+0x20>)
  2ea09c:	447b      	add	r3, pc
  2ea09e:	6041      	str	r1, [r0, #4]
  2ea0a0:	589a      	ldr	r2, [r3, r2]
  2ea0a2:	1c13      	adds	r3, r2, #0
  2ea0a4:	3308      	adds	r3, #8
  2ea0a6:	323c      	adds	r2, #60
  2ea0a8:	6003      	str	r3, [r0, #0]
  2ea0aa:	6082      	str	r2, [r0, #8]
  2ea0ac:	4770      	bx	lr
  2ea0ae:	46c0      	nop			(mov r8, r8)
  2ea0b0:	00389ae8 	.word	0x00389ae8
  2ea0b4:	00002da4 	.word	0x00002da4
