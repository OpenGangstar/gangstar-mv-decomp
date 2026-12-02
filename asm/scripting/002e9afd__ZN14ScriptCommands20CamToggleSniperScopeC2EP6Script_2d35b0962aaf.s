/* _ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script
 * ScriptCommands::CamToggleSniperScope::CamToggleSniperScope(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57976
 * Address: 0x002e9afd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57976
 * Status: analysis listing
 */

002e9afc <_ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script>:
  2e9afc:	2200      	movs	r2, #0
  2e9afe:	4b06      	ldr	r3, [pc, #24]	(2e9b18 <_ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script+0x1c>)
  2e9b00:	60c2      	str	r2, [r0, #12]
  2e9b02:	7402      	strb	r2, [r0, #16]
  2e9b04:	4a05      	ldr	r2, [pc, #20]	(2e9b1c <_ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script+0x20>)
  2e9b06:	447b      	add	r3, pc
  2e9b08:	6041      	str	r1, [r0, #4]
  2e9b0a:	589a      	ldr	r2, [r3, r2]
  2e9b0c:	1c13      	adds	r3, r2, #0
  2e9b0e:	3308      	adds	r3, #8
  2e9b10:	3234      	adds	r2, #52
  2e9b12:	6003      	str	r3, [r0, #0]
  2e9b14:	6082      	str	r2, [r0, #8]
  2e9b16:	4770      	bx	lr
  2e9b18:	0038a07e 	.word	0x0038a07e
  2e9b1c:	000011d4 	.word	0x000011d4
