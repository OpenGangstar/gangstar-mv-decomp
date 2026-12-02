/* _ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script
 * ScriptCommands::CamToggleSniperScope::CamToggleSniperScope(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62222
 * Address: 0x002e9b21  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62222
 * Status: analysis listing
 */

002e9b20 <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script>:
  2e9b20:	2200      	movs	r2, #0
  2e9b22:	4b06      	ldr	r3, [pc, #24]	(2e9b3c <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script+0x1c>)
  2e9b24:	60c2      	str	r2, [r0, #12]
  2e9b26:	7402      	strb	r2, [r0, #16]
  2e9b28:	4a05      	ldr	r2, [pc, #20]	(2e9b40 <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script+0x20>)
  2e9b2a:	447b      	add	r3, pc
  2e9b2c:	6041      	str	r1, [r0, #4]
  2e9b2e:	589a      	ldr	r2, [r3, r2]
  2e9b30:	1c13      	adds	r3, r2, #0
  2e9b32:	3308      	adds	r3, #8
  2e9b34:	3234      	adds	r2, #52
  2e9b36:	6003      	str	r3, [r0, #0]
  2e9b38:	6082      	str	r2, [r0, #8]
  2e9b3a:	4770      	bx	lr
  2e9b3c:	0038a05a 	.word	0x0038a05a
  2e9b40:	000011d4 	.word	0x000011d4
