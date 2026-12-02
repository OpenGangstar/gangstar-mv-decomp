/* _ZN14ScriptCommands17ObjectSetPropertyC2EP6Script
 * ScriptCommands::ObjectSetProperty::ObjectSetProperty(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62773
 * Address: 0x002ea1d9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62773
 * Status: analysis listing
 */

002ea1d8 <_ZN14ScriptCommands17ObjectSetPropertyC2EP6Script>:
  2ea1d8:	2200      	movs	r2, #0
  2ea1da:	4b06      	ldr	r3, [pc, #24]	(2ea1f4 <_ZN14ScriptCommands17ObjectSetPropertyC2EP6Script+0x1c>)
  2ea1dc:	6182      	str	r2, [r0, #24]
  2ea1de:	4a06      	ldr	r2, [pc, #24]	(2ea1f8 <_ZN14ScriptCommands17ObjectSetPropertyC2EP6Script+0x20>)
  2ea1e0:	447b      	add	r3, pc
  2ea1e2:	6041      	str	r1, [r0, #4]
  2ea1e4:	589a      	ldr	r2, [r3, r2]
  2ea1e6:	1c13      	adds	r3, r2, #0
  2ea1e8:	3308      	adds	r3, #8
  2ea1ea:	323c      	adds	r2, #60
  2ea1ec:	6003      	str	r3, [r0, #0]
  2ea1ee:	6082      	str	r2, [r0, #8]
  2ea1f0:	4770      	bx	lr
  2ea1f2:	46c0      	nop			(mov r8, r8)
  2ea1f4:	003899a4 	.word	0x003899a4
  2ea1f8:	000026e4 	.word	0x000026e4
