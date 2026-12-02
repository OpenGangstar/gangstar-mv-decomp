/* _ZN14ScriptCommands12ObjectMoveToC2EP6Script
 * ScriptCommands::ObjectMoveTo::ObjectMoveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51033
 * Address: 0x002ea101  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51033
 * Status: analysis listing
 */

002ea100 <_ZN14ScriptCommands12ObjectMoveToC2EP6Script>:
  2ea100:	2200      	movs	r2, #0
  2ea102:	4b06      	ldr	r3, [pc, #24]	(2ea11c <_ZN14ScriptCommands12ObjectMoveToC2EP6Script+0x1c>)
  2ea104:	6142      	str	r2, [r0, #20]
  2ea106:	61c2      	str	r2, [r0, #28]
  2ea108:	4a05      	ldr	r2, [pc, #20]	(2ea120 <_ZN14ScriptCommands12ObjectMoveToC2EP6Script+0x20>)
  2ea10a:	447b      	add	r3, pc
  2ea10c:	6041      	str	r1, [r0, #4]
  2ea10e:	589a      	ldr	r2, [r3, r2]
  2ea110:	1c13      	adds	r3, r2, #0
  2ea112:	3308      	adds	r3, #8
  2ea114:	323c      	adds	r2, #60
  2ea116:	6003      	str	r3, [r0, #0]
  2ea118:	6082      	str	r2, [r0, #8]
  2ea11a:	4770      	bx	lr
  2ea11c:	00389a7a 	.word	0x00389a7a
  2ea120:	00001aa0 	.word	0x00001aa0
