/* _ZN14ScriptCommands13SystemStopSfxC1EP6Script
 * ScriptCommands::SystemStopSfx::SystemStopSfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50424
 * Address: 0x002eadc1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50424
 * Status: analysis listing
 */

002eadc0 <_ZN14ScriptCommands13SystemStopSfxC1EP6Script>:
  2eadc0:	2200      	movs	r2, #0
  2eadc2:	4b06      	ldr	r3, [pc, #24]	(2eaddc <_ZN14ScriptCommands13SystemStopSfxC1EP6Script+0x1c>)
  2eadc4:	60c2      	str	r2, [r0, #12]
  2eadc6:	6102      	str	r2, [r0, #16]
  2eadc8:	4a05      	ldr	r2, [pc, #20]	(2eade0 <_ZN14ScriptCommands13SystemStopSfxC1EP6Script+0x20>)
  2eadca:	447b      	add	r3, pc
  2eadcc:	6041      	str	r1, [r0, #4]
  2eadce:	589a      	ldr	r2, [r3, r2]
  2eadd0:	1c13      	adds	r3, r2, #0
  2eadd2:	3308      	adds	r3, #8
  2eadd4:	3234      	adds	r2, #52
  2eadd6:	6003      	str	r3, [r0, #0]
  2eadd8:	6082      	str	r2, [r0, #8]
  2eadda:	4770      	bx	lr
  2eaddc:	00388dba 	.word	0x00388dba
  2eade0:	00000eac 	.word	0x00000eac
