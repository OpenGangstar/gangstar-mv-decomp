/* _ZN14ScriptCommands11CineFadeOutC2EP6Script
 * ScriptCommands::CineFadeOut::CineFadeOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62213
 * Address: 0x002e9c81  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62213
 * Status: analysis listing
 */

002e9c80 <_ZN14ScriptCommands11CineFadeOutC2EP6Script>:
  2e9c80:	2200      	movs	r2, #0
  2e9c82:	4b06      	ldr	r3, [pc, #24]	(2e9c9c <_ZN14ScriptCommands11CineFadeOutC2EP6Script+0x1c>)
  2e9c84:	60c2      	str	r2, [r0, #12]
  2e9c86:	6102      	str	r2, [r0, #16]
  2e9c88:	4a05      	ldr	r2, [pc, #20]	(2e9ca0 <_ZN14ScriptCommands11CineFadeOutC2EP6Script+0x20>)
  2e9c8a:	447b      	add	r3, pc
  2e9c8c:	6041      	str	r1, [r0, #4]
  2e9c8e:	589a      	ldr	r2, [r3, r2]
  2e9c90:	1c13      	adds	r3, r2, #0
  2e9c92:	3308      	adds	r3, #8
  2e9c94:	3234      	adds	r2, #52
  2e9c96:	6003      	str	r3, [r0, #0]
  2e9c98:	6082      	str	r2, [r0, #8]
  2e9c9a:	4770      	bx	lr
  2e9c9c:	00389efa 	.word	0x00389efa
  2e9ca0:	00002eec 	.word	0x00002eec
