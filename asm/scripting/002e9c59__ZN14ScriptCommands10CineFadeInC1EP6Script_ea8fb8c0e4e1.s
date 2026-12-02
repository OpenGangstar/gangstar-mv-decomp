/* _ZN14ScriptCommands10CineFadeInC1EP6Script
 * ScriptCommands::CineFadeIn::CineFadeIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48956
 * Address: 0x002e9c59  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48956
 * Status: analysis listing
 */

002e9c58 <_ZN14ScriptCommands10CineFadeInC1EP6Script>:
  2e9c58:	2200      	movs	r2, #0
  2e9c5a:	4b06      	ldr	r3, [pc, #24]	(2e9c74 <_ZN14ScriptCommands10CineFadeInC1EP6Script+0x1c>)
  2e9c5c:	60c2      	str	r2, [r0, #12]
  2e9c5e:	6102      	str	r2, [r0, #16]
  2e9c60:	4a05      	ldr	r2, [pc, #20]	(2e9c78 <_ZN14ScriptCommands10CineFadeInC1EP6Script+0x20>)
  2e9c62:	447b      	add	r3, pc
  2e9c64:	6041      	str	r1, [r0, #4]
  2e9c66:	589a      	ldr	r2, [r3, r2]
  2e9c68:	1c13      	adds	r3, r2, #0
  2e9c6a:	3308      	adds	r3, #8
  2e9c6c:	3234      	adds	r2, #52
  2e9c6e:	6003      	str	r3, [r0, #0]
  2e9c70:	6082      	str	r2, [r0, #8]
  2e9c72:	4770      	bx	lr
  2e9c74:	00389f22 	.word	0x00389f22
  2e9c78:	000021a0 	.word	0x000021a0
