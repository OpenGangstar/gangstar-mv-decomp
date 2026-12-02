/* _ZN14ScriptCommands10CineFadeInC2EP6Script
 * ScriptCommands::CineFadeIn::CineFadeIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65596
 * Address: 0x002e9c35  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65596
 * Status: analysis listing
 */

002e9c34 <_ZN14ScriptCommands10CineFadeInC2EP6Script>:
  2e9c34:	2200      	movs	r2, #0
  2e9c36:	4b06      	ldr	r3, [pc, #24]	(2e9c50 <_ZN14ScriptCommands10CineFadeInC2EP6Script+0x1c>)
  2e9c38:	60c2      	str	r2, [r0, #12]
  2e9c3a:	6102      	str	r2, [r0, #16]
  2e9c3c:	4a05      	ldr	r2, [pc, #20]	(2e9c54 <_ZN14ScriptCommands10CineFadeInC2EP6Script+0x20>)
  2e9c3e:	447b      	add	r3, pc
  2e9c40:	6041      	str	r1, [r0, #4]
  2e9c42:	589a      	ldr	r2, [r3, r2]
  2e9c44:	1c13      	adds	r3, r2, #0
  2e9c46:	3308      	adds	r3, #8
  2e9c48:	3234      	adds	r2, #52
  2e9c4a:	6003      	str	r3, [r0, #0]
  2e9c4c:	6082      	str	r2, [r0, #8]
  2e9c4e:	4770      	bx	lr
  2e9c50:	00389f46 	.word	0x00389f46
  2e9c54:	000021a0 	.word	0x000021a0
