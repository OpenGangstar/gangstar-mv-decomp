/* _ZN14ScriptCommands18SystemRepeatRandomC2EP6Script
 * ScriptCommands::SystemRepeatRandom::SystemRepeatRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63920
 * Address: 0x002eae35  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63920
 * Status: analysis listing
 */

002eae34 <_ZN14ScriptCommands18SystemRepeatRandomC2EP6Script>:
  2eae34:	2200      	movs	r2, #0
  2eae36:	4b07      	ldr	r3, [pc, #28]	(2eae54 <_ZN14ScriptCommands18SystemRepeatRandomC2EP6Script+0x20>)
  2eae38:	60c2      	str	r2, [r0, #12]
  2eae3a:	6102      	str	r2, [r0, #16]
  2eae3c:	6142      	str	r2, [r0, #20]
  2eae3e:	6182      	str	r2, [r0, #24]
  2eae40:	4a05      	ldr	r2, [pc, #20]	(2eae58 <_ZN14ScriptCommands18SystemRepeatRandomC2EP6Script+0x24>)
  2eae42:	447b      	add	r3, pc
  2eae44:	6041      	str	r1, [r0, #4]
  2eae46:	589a      	ldr	r2, [r3, r2]
  2eae48:	1c13      	adds	r3, r2, #0
  2eae4a:	3308      	adds	r3, #8
  2eae4c:	3234      	adds	r2, #52
  2eae4e:	6003      	str	r3, [r0, #0]
  2eae50:	6082      	str	r2, [r0, #8]
  2eae52:	4770      	bx	lr
  2eae54:	00388d42 	.word	0x00388d42
  2eae58:	0000261c 	.word	0x0000261c
