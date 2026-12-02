/* _ZN14ScriptCommands12HudHighlightC1EP6Script
 * ScriptCommands::HudHighlight::HudHighlight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56179
 * Address: 0x002e9de9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56179
 * Status: analysis listing
 */

002e9de8 <_ZN14ScriptCommands12HudHighlightC1EP6Script>:
  2e9de8:	2200      	movs	r2, #0
  2e9dea:	4b06      	ldr	r3, [pc, #24]	(2e9e04 <_ZN14ScriptCommands12HudHighlightC1EP6Script+0x1c>)
  2e9dec:	60c2      	str	r2, [r0, #12]
  2e9dee:	6102      	str	r2, [r0, #16]
  2e9df0:	4a05      	ldr	r2, [pc, #20]	(2e9e08 <_ZN14ScriptCommands12HudHighlightC1EP6Script+0x20>)
  2e9df2:	447b      	add	r3, pc
  2e9df4:	6041      	str	r1, [r0, #4]
  2e9df6:	589a      	ldr	r2, [r3, r2]
  2e9df8:	1c13      	adds	r3, r2, #0
  2e9dfa:	3308      	adds	r3, #8
  2e9dfc:	3234      	adds	r2, #52
  2e9dfe:	6003      	str	r3, [r0, #0]
  2e9e00:	6082      	str	r2, [r0, #8]
  2e9e02:	4770      	bx	lr
  2e9e04:	00389d92 	.word	0x00389d92
  2e9e08:	00001cc4 	.word	0x00001cc4
