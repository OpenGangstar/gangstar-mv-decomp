/* _ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script
 * ScriptCommands::ObjectSetBehavior::ObjectSetBehavior(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55984
 * Address: 0x002ea1b5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55984
 * Status: analysis listing
 */

002ea1b4 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script>:
  2ea1b4:	2200      	movs	r2, #0
  2ea1b6:	4b06      	ldr	r3, [pc, #24]	(2ea1d0 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script+0x1c>)
  2ea1b8:	6182      	str	r2, [r0, #24]
  2ea1ba:	4a06      	ldr	r2, [pc, #24]	(2ea1d4 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script+0x20>)
  2ea1bc:	447b      	add	r3, pc
  2ea1be:	6041      	str	r1, [r0, #4]
  2ea1c0:	589a      	ldr	r2, [r3, r2]
  2ea1c2:	1c13      	adds	r3, r2, #0
  2ea1c4:	3308      	adds	r3, #8
  2ea1c6:	323c      	adds	r2, #60
  2ea1c8:	6003      	str	r3, [r0, #0]
  2ea1ca:	6082      	str	r2, [r0, #8]
  2ea1cc:	4770      	bx	lr
  2ea1ce:	46c0      	nop			(mov r8, r8)
  2ea1d0:	003899c8 	.word	0x003899c8
  2ea1d4:	000029f4 	.word	0x000029f4
