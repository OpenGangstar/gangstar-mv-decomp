/* _ZN14ScriptCommands12SystemRandomC1EP6Script
 * ScriptCommands::SystemRandom::SystemRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62431
 * Address: 0x002eae0d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62431
 * Status: analysis listing
 */

002eae0c <_ZN14ScriptCommands12SystemRandomC1EP6Script>:
  2eae0c:	2200      	movs	r2, #0
  2eae0e:	4b07      	ldr	r3, [pc, #28]	(2eae2c <_ZN14ScriptCommands12SystemRandomC1EP6Script+0x20>)
  2eae10:	60c2      	str	r2, [r0, #12]
  2eae12:	6102      	str	r2, [r0, #16]
  2eae14:	6142      	str	r2, [r0, #20]
  2eae16:	6182      	str	r2, [r0, #24]
  2eae18:	4a05      	ldr	r2, [pc, #20]	(2eae30 <_ZN14ScriptCommands12SystemRandomC1EP6Script+0x24>)
  2eae1a:	447b      	add	r3, pc
  2eae1c:	6041      	str	r1, [r0, #4]
  2eae1e:	589a      	ldr	r2, [r3, r2]
  2eae20:	1c13      	adds	r3, r2, #0
  2eae22:	3308      	adds	r3, #8
  2eae24:	3234      	adds	r2, #52
  2eae26:	6003      	str	r3, [r0, #0]
  2eae28:	6082      	str	r2, [r0, #8]
  2eae2a:	4770      	bx	lr
  2eae2c:	00388d6a 	.word	0x00388d6a
  2eae30:	00003454 	.word	0x00003454
