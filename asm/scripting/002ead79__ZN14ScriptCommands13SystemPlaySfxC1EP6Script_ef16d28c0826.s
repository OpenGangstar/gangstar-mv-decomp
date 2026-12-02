/* _ZN14ScriptCommands13SystemPlaySfxC1EP6Script
 * ScriptCommands::SystemPlaySfx::SystemPlaySfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59620
 * Address: 0x002ead79  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59620
 * Status: analysis listing
 */

002ead78 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script>:
  2ead78:	2200      	movs	r2, #0
  2ead7a:	4b06      	ldr	r3, [pc, #24]	(2ead94 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script+0x1c>)
  2ead7c:	60c2      	str	r2, [r0, #12]
  2ead7e:	6102      	str	r2, [r0, #16]
  2ead80:	4a05      	ldr	r2, [pc, #20]	(2ead98 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script+0x20>)
  2ead82:	447b      	add	r3, pc
  2ead84:	6041      	str	r1, [r0, #4]
  2ead86:	589a      	ldr	r2, [r3, r2]
  2ead88:	1c13      	adds	r3, r2, #0
  2ead8a:	3308      	adds	r3, #8
  2ead8c:	3234      	adds	r2, #52
  2ead8e:	6003      	str	r3, [r0, #0]
  2ead90:	6082      	str	r2, [r0, #8]
  2ead92:	4770      	bx	lr
  2ead94:	00388e02 	.word	0x00388e02
  2ead98:	000004d8 	.word	0x000004d8
