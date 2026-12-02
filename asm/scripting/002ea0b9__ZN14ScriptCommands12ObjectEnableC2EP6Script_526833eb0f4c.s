/* _ZN14ScriptCommands12ObjectEnableC2EP6Script
 * ScriptCommands::ObjectEnable::ObjectEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53401
 * Address: 0x002ea0b9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53401
 * Status: analysis listing
 */

002ea0b8 <_ZN14ScriptCommands12ObjectEnableC2EP6Script>:
  2ea0b8:	2200      	movs	r2, #0
  2ea0ba:	4b06      	ldr	r3, [pc, #24]	(2ea0d4 <_ZN14ScriptCommands12ObjectEnableC2EP6Script+0x1c>)
  2ea0bc:	6142      	str	r2, [r0, #20]
  2ea0be:	61c2      	str	r2, [r0, #28]
  2ea0c0:	4a05      	ldr	r2, [pc, #20]	(2ea0d8 <_ZN14ScriptCommands12ObjectEnableC2EP6Script+0x20>)
  2ea0c2:	447b      	add	r3, pc
  2ea0c4:	6041      	str	r1, [r0, #4]
  2ea0c6:	589a      	ldr	r2, [r3, r2]
  2ea0c8:	1c13      	adds	r3, r2, #0
  2ea0ca:	3308      	adds	r3, #8
  2ea0cc:	323c      	adds	r2, #60
  2ea0ce:	6003      	str	r3, [r0, #0]
  2ea0d0:	6082      	str	r2, [r0, #8]
  2ea0d2:	4770      	bx	lr
  2ea0d4:	00389ac2 	.word	0x00389ac2
  2ea0d8:	00001ed4 	.word	0x00001ed4
