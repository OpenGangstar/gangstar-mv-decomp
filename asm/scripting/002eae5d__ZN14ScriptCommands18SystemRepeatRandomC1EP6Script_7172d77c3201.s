/* _ZN14ScriptCommands18SystemRepeatRandomC1EP6Script
 * ScriptCommands::SystemRepeatRandom::SystemRepeatRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68835
 * Address: 0x002eae5d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68835
 * Status: analysis listing
 */

002eae5c <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script>:
  2eae5c:	2200      	movs	r2, #0
  2eae5e:	4b07      	ldr	r3, [pc, #28]	(2eae7c <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script+0x20>)
  2eae60:	60c2      	str	r2, [r0, #12]
  2eae62:	6102      	str	r2, [r0, #16]
  2eae64:	6142      	str	r2, [r0, #20]
  2eae66:	6182      	str	r2, [r0, #24]
  2eae68:	4a05      	ldr	r2, [pc, #20]	(2eae80 <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script+0x24>)
  2eae6a:	447b      	add	r3, pc
  2eae6c:	6041      	str	r1, [r0, #4]
  2eae6e:	589a      	ldr	r2, [r3, r2]
  2eae70:	1c13      	adds	r3, r2, #0
  2eae72:	3308      	adds	r3, #8
  2eae74:	3234      	adds	r2, #52
  2eae76:	6003      	str	r3, [r0, #0]
  2eae78:	6082      	str	r2, [r0, #8]
  2eae7a:	4770      	bx	lr
  2eae7c:	00388d1a 	.word	0x00388d1a
  2eae80:	0000261c 	.word	0x0000261c
