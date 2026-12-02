/* _ZN14ScriptCommands13SystemPlaySfxC2EP6Script
 * ScriptCommands::SystemPlaySfx::SystemPlaySfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55337
 * Address: 0x002ead55  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55337
 * Status: analysis listing
 */

002ead54 <_ZN14ScriptCommands13SystemPlaySfxC2EP6Script>:
  2ead54:	2200      	movs	r2, #0
  2ead56:	4b06      	ldr	r3, [pc, #24]	(2ead70 <_ZN14ScriptCommands13SystemPlaySfxC2EP6Script+0x1c>)
  2ead58:	60c2      	str	r2, [r0, #12]
  2ead5a:	6102      	str	r2, [r0, #16]
  2ead5c:	4a05      	ldr	r2, [pc, #20]	(2ead74 <_ZN14ScriptCommands13SystemPlaySfxC2EP6Script+0x20>)
  2ead5e:	447b      	add	r3, pc
  2ead60:	6041      	str	r1, [r0, #4]
  2ead62:	589a      	ldr	r2, [r3, r2]
  2ead64:	1c13      	adds	r3, r2, #0
  2ead66:	3308      	adds	r3, #8
  2ead68:	3234      	adds	r2, #52
  2ead6a:	6003      	str	r3, [r0, #0]
  2ead6c:	6082      	str	r2, [r0, #8]
  2ead6e:	4770      	bx	lr
  2ead70:	00388e26 	.word	0x00388e26
  2ead74:	000004d8 	.word	0x000004d8
