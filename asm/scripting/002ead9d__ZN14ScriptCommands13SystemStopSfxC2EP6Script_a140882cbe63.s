/* _ZN14ScriptCommands13SystemStopSfxC2EP6Script
 * ScriptCommands::SystemStopSfx::SystemStopSfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58656
 * Address: 0x002ead9d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58656
 * Status: analysis listing
 */

002ead9c <_ZN14ScriptCommands13SystemStopSfxC2EP6Script>:
  2ead9c:	2200      	movs	r2, #0
  2ead9e:	4b06      	ldr	r3, [pc, #24]	(2eadb8 <_ZN14ScriptCommands13SystemStopSfxC2EP6Script+0x1c>)
  2eada0:	60c2      	str	r2, [r0, #12]
  2eada2:	6102      	str	r2, [r0, #16]
  2eada4:	4a05      	ldr	r2, [pc, #20]	(2eadbc <_ZN14ScriptCommands13SystemStopSfxC2EP6Script+0x20>)
  2eada6:	447b      	add	r3, pc
  2eada8:	6041      	str	r1, [r0, #4]
  2eadaa:	589a      	ldr	r2, [r3, r2]
  2eadac:	1c13      	adds	r3, r2, #0
  2eadae:	3308      	adds	r3, #8
  2eadb0:	3234      	adds	r2, #52
  2eadb2:	6003      	str	r3, [r0, #0]
  2eadb4:	6082      	str	r2, [r0, #8]
  2eadb6:	4770      	bx	lr
  2eadb8:	00388dde 	.word	0x00388dde
  2eadbc:	00000eac 	.word	0x00000eac
