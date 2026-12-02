/* _ZN14ScriptCommands12ScriptAssignC1EP6Script
 * ScriptCommands::ScriptAssign::ScriptAssign(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69178
 * Address: 0x002ea6d9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69178
 * Status: analysis listing
 */

002ea6d8 <_ZN14ScriptCommands12ScriptAssignC1EP6Script>:
  2ea6d8:	2200      	movs	r2, #0
  2ea6da:	4b06      	ldr	r3, [pc, #24]	(2ea6f4 <_ZN14ScriptCommands12ScriptAssignC1EP6Script+0x1c>)
  2ea6dc:	6142      	str	r2, [r0, #20]
  2ea6de:	61c2      	str	r2, [r0, #28]
  2ea6e0:	4a05      	ldr	r2, [pc, #20]	(2ea6f8 <_ZN14ScriptCommands12ScriptAssignC1EP6Script+0x20>)
  2ea6e2:	447b      	add	r3, pc
  2ea6e4:	6041      	str	r1, [r0, #4]
  2ea6e6:	589a      	ldr	r2, [r3, r2]
  2ea6e8:	1c13      	adds	r3, r2, #0
  2ea6ea:	3308      	adds	r3, #8
  2ea6ec:	323c      	adds	r2, #60
  2ea6ee:	6003      	str	r3, [r0, #0]
  2ea6f0:	6082      	str	r2, [r0, #8]
  2ea6f2:	4770      	bx	lr
  2ea6f4:	003894a2 	.word	0x003894a2
  2ea6f8:	00002ad8 	.word	0x00002ad8
