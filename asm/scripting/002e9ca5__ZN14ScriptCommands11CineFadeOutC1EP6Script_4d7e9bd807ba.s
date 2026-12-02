/* _ZN14ScriptCommands11CineFadeOutC1EP6Script
 * ScriptCommands::CineFadeOut::CineFadeOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68238
 * Address: 0x002e9ca5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68238
 * Status: analysis listing
 */

002e9ca4 <_ZN14ScriptCommands11CineFadeOutC1EP6Script>:
  2e9ca4:	2200      	movs	r2, #0
  2e9ca6:	4b06      	ldr	r3, [pc, #24]	(2e9cc0 <_ZN14ScriptCommands11CineFadeOutC1EP6Script+0x1c>)
  2e9ca8:	60c2      	str	r2, [r0, #12]
  2e9caa:	6102      	str	r2, [r0, #16]
  2e9cac:	4a05      	ldr	r2, [pc, #20]	(2e9cc4 <_ZN14ScriptCommands11CineFadeOutC1EP6Script+0x20>)
  2e9cae:	447b      	add	r3, pc
  2e9cb0:	6041      	str	r1, [r0, #4]
  2e9cb2:	589a      	ldr	r2, [r3, r2]
  2e9cb4:	1c13      	adds	r3, r2, #0
  2e9cb6:	3308      	adds	r3, #8
  2e9cb8:	3234      	adds	r2, #52
  2e9cba:	6003      	str	r3, [r0, #0]
  2e9cbc:	6082      	str	r2, [r0, #8]
  2e9cbe:	4770      	bx	lr
  2e9cc0:	00389ed6 	.word	0x00389ed6
  2e9cc4:	00002eec 	.word	0x00002eec
