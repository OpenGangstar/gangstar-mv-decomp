/* _ZN14ScriptCommands17SystemSpawnEnableC2EP6Script
 * ScriptCommands::SystemSpawnEnable::SystemSpawnEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51259
 * Address: 0x002eae89  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51259
 * Status: analysis listing
 */

002eae88 <_ZN14ScriptCommands17SystemSpawnEnableC2EP6Script>:
  2eae88:	2200      	movs	r2, #0
  2eae8a:	4b06      	ldr	r3, [pc, #24]	(2eaea4 <_ZN14ScriptCommands17SystemSpawnEnableC2EP6Script+0x1c>)
  2eae8c:	60c2      	str	r2, [r0, #12]
  2eae8e:	7402      	strb	r2, [r0, #16]
  2eae90:	4a05      	ldr	r2, [pc, #20]	(2eaea8 <_ZN14ScriptCommands17SystemSpawnEnableC2EP6Script+0x20>)
  2eae92:	447b      	add	r3, pc
  2eae94:	6041      	str	r1, [r0, #4]
  2eae96:	589a      	ldr	r2, [r3, r2]
  2eae98:	1c13      	adds	r3, r2, #0
  2eae9a:	3308      	adds	r3, #8
  2eae9c:	3234      	adds	r2, #52
  2eae9e:	6003      	str	r3, [r0, #0]
  2eaea0:	6082      	str	r2, [r0, #8]
  2eaea2:	4770      	bx	lr
  2eaea4:	00388cf2 	.word	0x00388cf2
  2eaea8:	00002a44 	.word	0x00002a44
