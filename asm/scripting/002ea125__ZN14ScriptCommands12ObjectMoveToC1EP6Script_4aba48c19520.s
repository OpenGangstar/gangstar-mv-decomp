/* _ZN14ScriptCommands12ObjectMoveToC1EP6Script
 * ScriptCommands::ObjectMoveTo::ObjectMoveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62216
 * Address: 0x002ea125  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62216
 * Status: analysis listing
 */

002ea124 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script>:
  2ea124:	2200      	movs	r2, #0
  2ea126:	4b06      	ldr	r3, [pc, #24]	(2ea140 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script+0x1c>)
  2ea128:	6142      	str	r2, [r0, #20]
  2ea12a:	61c2      	str	r2, [r0, #28]
  2ea12c:	4a05      	ldr	r2, [pc, #20]	(2ea144 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script+0x20>)
  2ea12e:	447b      	add	r3, pc
  2ea130:	6041      	str	r1, [r0, #4]
  2ea132:	589a      	ldr	r2, [r3, r2]
  2ea134:	1c13      	adds	r3, r2, #0
  2ea136:	3308      	adds	r3, #8
  2ea138:	323c      	adds	r2, #60
  2ea13a:	6003      	str	r3, [r0, #0]
  2ea13c:	6082      	str	r2, [r0, #8]
  2ea13e:	4770      	bx	lr
  2ea140:	00389a56 	.word	0x00389a56
  2ea144:	00001aa0 	.word	0x00001aa0
