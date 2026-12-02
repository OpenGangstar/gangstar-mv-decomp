/* _ZN14ScriptCommands17SystemSpawnEnableC1EP6Script
 * ScriptCommands::SystemSpawnEnable::SystemSpawnEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70978
 * Address: 0x002eaead  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70978
 * Status: analysis listing
 */

002eaeac <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script>:
  2eaeac:	2200      	movs	r2, #0
  2eaeae:	4b06      	ldr	r3, [pc, #24]	(2eaec8 <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script+0x1c>)
  2eaeb0:	60c2      	str	r2, [r0, #12]
  2eaeb2:	7402      	strb	r2, [r0, #16]
  2eaeb4:	4a05      	ldr	r2, [pc, #20]	(2eaecc <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script+0x20>)
  2eaeb6:	447b      	add	r3, pc
  2eaeb8:	6041      	str	r1, [r0, #4]
  2eaeba:	589a      	ldr	r2, [r3, r2]
  2eaebc:	1c13      	adds	r3, r2, #0
  2eaebe:	3308      	adds	r3, #8
  2eaec0:	3234      	adds	r2, #52
  2eaec2:	6003      	str	r3, [r0, #0]
  2eaec4:	6082      	str	r2, [r0, #8]
  2eaec6:	4770      	bx	lr
  2eaec8:	00388cce 	.word	0x00388cce
  2eaecc:	00002a44 	.word	0x00002a44
