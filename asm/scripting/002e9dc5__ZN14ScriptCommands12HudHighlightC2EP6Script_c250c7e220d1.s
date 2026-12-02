/* _ZN14ScriptCommands12HudHighlightC2EP6Script
 * ScriptCommands::HudHighlight::HudHighlight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47649
 * Address: 0x002e9dc5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47649
 * Status: analysis listing
 */

002e9dc4 <_ZN14ScriptCommands12HudHighlightC2EP6Script>:
  2e9dc4:	2200      	movs	r2, #0
  2e9dc6:	4b06      	ldr	r3, [pc, #24]	(2e9de0 <_ZN14ScriptCommands12HudHighlightC2EP6Script+0x1c>)
  2e9dc8:	60c2      	str	r2, [r0, #12]
  2e9dca:	6102      	str	r2, [r0, #16]
  2e9dcc:	4a05      	ldr	r2, [pc, #20]	(2e9de4 <_ZN14ScriptCommands12HudHighlightC2EP6Script+0x20>)
  2e9dce:	447b      	add	r3, pc
  2e9dd0:	6041      	str	r1, [r0, #4]
  2e9dd2:	589a      	ldr	r2, [r3, r2]
  2e9dd4:	1c13      	adds	r3, r2, #0
  2e9dd6:	3308      	adds	r3, #8
  2e9dd8:	3234      	adds	r2, #52
  2e9dda:	6003      	str	r3, [r0, #0]
  2e9ddc:	6082      	str	r2, [r0, #8]
  2e9dde:	4770      	bx	lr
  2e9de0:	00389db6 	.word	0x00389db6
  2e9de4:	00001cc4 	.word	0x00001cc4
