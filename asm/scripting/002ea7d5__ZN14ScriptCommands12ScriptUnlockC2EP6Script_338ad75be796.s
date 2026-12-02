/* _ZN14ScriptCommands12ScriptUnlockC2EP6Script
 * ScriptCommands::ScriptUnlock::ScriptUnlock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71875
 * Address: 0x002ea7d5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71875
 * Status: analysis listing
 */

002ea7d4 <_ZN14ScriptCommands12ScriptUnlockC2EP6Script>:
  2ea7d4:	2200      	movs	r2, #0
  2ea7d6:	4b06      	ldr	r3, [pc, #24]	(2ea7f0 <_ZN14ScriptCommands12ScriptUnlockC2EP6Script+0x1c>)
  2ea7d8:	60c2      	str	r2, [r0, #12]
  2ea7da:	6102      	str	r2, [r0, #16]
  2ea7dc:	4a05      	ldr	r2, [pc, #20]	(2ea7f4 <_ZN14ScriptCommands12ScriptUnlockC2EP6Script+0x20>)
  2ea7de:	447b      	add	r3, pc
  2ea7e0:	6041      	str	r1, [r0, #4]
  2ea7e2:	589a      	ldr	r2, [r3, r2]
  2ea7e4:	1c13      	adds	r3, r2, #0
  2ea7e6:	3308      	adds	r3, #8
  2ea7e8:	3234      	adds	r2, #52
  2ea7ea:	6003      	str	r3, [r0, #0]
  2ea7ec:	6082      	str	r2, [r0, #8]
  2ea7ee:	4770      	bx	lr
  2ea7f0:	003893a6 	.word	0x003893a6
  2ea7f4:	000027e8 	.word	0x000027e8
