/* _ZN14ScriptCommands14MissionStoreIDC1EP6Script
 * ScriptCommands::MissionStoreID::MissionStoreID(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57763
 * Address: 0x002ea041  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57763
 * Status: analysis listing
 */

002ea040 <_ZN14ScriptCommands14MissionStoreIDC1EP6Script>:
  2ea040:	2200      	movs	r2, #0
  2ea042:	4b06      	ldr	r3, [pc, #24]	(2ea05c <_ZN14ScriptCommands14MissionStoreIDC1EP6Script+0x1c>)
  2ea044:	60c2      	str	r2, [r0, #12]
  2ea046:	6102      	str	r2, [r0, #16]
  2ea048:	4a05      	ldr	r2, [pc, #20]	(2ea060 <_ZN14ScriptCommands14MissionStoreIDC1EP6Script+0x20>)
  2ea04a:	447b      	add	r3, pc
  2ea04c:	6041      	str	r1, [r0, #4]
  2ea04e:	589a      	ldr	r2, [r3, r2]
  2ea050:	1c13      	adds	r3, r2, #0
  2ea052:	3308      	adds	r3, #8
  2ea054:	3234      	adds	r2, #52
  2ea056:	6003      	str	r3, [r0, #0]
  2ea058:	6082      	str	r2, [r0, #8]
  2ea05a:	4770      	bx	lr
  2ea05c:	00389b3a 	.word	0x00389b3a
  2ea060:	000017b4 	.word	0x000017b4
