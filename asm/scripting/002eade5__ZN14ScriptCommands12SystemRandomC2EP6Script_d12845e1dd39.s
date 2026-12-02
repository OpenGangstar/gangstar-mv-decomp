/* _ZN14ScriptCommands12SystemRandomC2EP6Script
 * ScriptCommands::SystemRandom::SystemRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47978
 * Address: 0x002eade5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47978
 * Status: analysis listing
 */

002eade4 <_ZN14ScriptCommands12SystemRandomC2EP6Script>:
  2eade4:	2200      	movs	r2, #0
  2eade6:	4b07      	ldr	r3, [pc, #28]	(2eae04 <_ZN14ScriptCommands12SystemRandomC2EP6Script+0x20>)
  2eade8:	60c2      	str	r2, [r0, #12]
  2eadea:	6102      	str	r2, [r0, #16]
  2eadec:	6142      	str	r2, [r0, #20]
  2eadee:	6182      	str	r2, [r0, #24]
  2eadf0:	4a05      	ldr	r2, [pc, #20]	(2eae08 <_ZN14ScriptCommands12SystemRandomC2EP6Script+0x24>)
  2eadf2:	447b      	add	r3, pc
  2eadf4:	6041      	str	r1, [r0, #4]
  2eadf6:	589a      	ldr	r2, [r3, r2]
  2eadf8:	1c13      	adds	r3, r2, #0
  2eadfa:	3308      	adds	r3, #8
  2eadfc:	3234      	adds	r2, #52
  2eadfe:	6003      	str	r3, [r0, #0]
  2eae00:	6082      	str	r2, [r0, #8]
  2eae02:	4770      	bx	lr
  2eae04:	00388d92 	.word	0x00388d92
  2eae08:	00003454 	.word	0x00003454
