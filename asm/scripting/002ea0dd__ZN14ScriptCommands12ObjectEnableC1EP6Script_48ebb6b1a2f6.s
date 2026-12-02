/* _ZN14ScriptCommands12ObjectEnableC1EP6Script
 * ScriptCommands::ObjectEnable::ObjectEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65168
 * Address: 0x002ea0dd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65168
 * Status: analysis listing
 */

002ea0dc <_ZN14ScriptCommands12ObjectEnableC1EP6Script>:
  2ea0dc:	2200      	movs	r2, #0
  2ea0de:	4b06      	ldr	r3, [pc, #24]	(2ea0f8 <_ZN14ScriptCommands12ObjectEnableC1EP6Script+0x1c>)
  2ea0e0:	6142      	str	r2, [r0, #20]
  2ea0e2:	61c2      	str	r2, [r0, #28]
  2ea0e4:	4a05      	ldr	r2, [pc, #20]	(2ea0fc <_ZN14ScriptCommands12ObjectEnableC1EP6Script+0x20>)
  2ea0e6:	447b      	add	r3, pc
  2ea0e8:	6041      	str	r1, [r0, #4]
  2ea0ea:	589a      	ldr	r2, [r3, r2]
  2ea0ec:	1c13      	adds	r3, r2, #0
  2ea0ee:	3308      	adds	r3, #8
  2ea0f0:	323c      	adds	r2, #60
  2ea0f2:	6003      	str	r3, [r0, #0]
  2ea0f4:	6082      	str	r2, [r0, #8]
  2ea0f6:	4770      	bx	lr
  2ea0f8:	00389a9e 	.word	0x00389a9e
  2ea0fc:	00001ed4 	.word	0x00001ed4
