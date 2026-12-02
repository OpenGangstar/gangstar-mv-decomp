/* _ZN14ScriptCommands12ScriptAssignC2EP6Script
 * ScriptCommands::ScriptAssign::ScriptAssign(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54216
 * Address: 0x002ea6b5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54216
 * Status: analysis listing
 */

002ea6b4 <_ZN14ScriptCommands12ScriptAssignC2EP6Script>:
  2ea6b4:	2200      	movs	r2, #0
  2ea6b6:	4b06      	ldr	r3, [pc, #24]	(2ea6d0 <_ZN14ScriptCommands12ScriptAssignC2EP6Script+0x1c>)
  2ea6b8:	6142      	str	r2, [r0, #20]
  2ea6ba:	61c2      	str	r2, [r0, #28]
  2ea6bc:	4a05      	ldr	r2, [pc, #20]	(2ea6d4 <_ZN14ScriptCommands12ScriptAssignC2EP6Script+0x20>)
  2ea6be:	447b      	add	r3, pc
  2ea6c0:	6041      	str	r1, [r0, #4]
  2ea6c2:	589a      	ldr	r2, [r3, r2]
  2ea6c4:	1c13      	adds	r3, r2, #0
  2ea6c6:	3308      	adds	r3, #8
  2ea6c8:	323c      	adds	r2, #60
  2ea6ca:	6003      	str	r3, [r0, #0]
  2ea6cc:	6082      	str	r2, [r0, #8]
  2ea6ce:	4770      	bx	lr
  2ea6d0:	003894c6 	.word	0x003894c6
  2ea6d4:	00002ad8 	.word	0x00002ad8
