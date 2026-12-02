/* _ZN14ScriptCommands14MissionStoreIDC2EP6Script
 * ScriptCommands::MissionStoreID::MissionStoreID(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55156
 * Address: 0x002ea01d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55156
 * Status: analysis listing
 */

002ea01c <_ZN14ScriptCommands14MissionStoreIDC2EP6Script>:
  2ea01c:	2200      	movs	r2, #0
  2ea01e:	4b06      	ldr	r3, [pc, #24]	(2ea038 <_ZN14ScriptCommands14MissionStoreIDC2EP6Script+0x1c>)
  2ea020:	60c2      	str	r2, [r0, #12]
  2ea022:	6102      	str	r2, [r0, #16]
  2ea024:	4a05      	ldr	r2, [pc, #20]	(2ea03c <_ZN14ScriptCommands14MissionStoreIDC2EP6Script+0x20>)
  2ea026:	447b      	add	r3, pc
  2ea028:	6041      	str	r1, [r0, #4]
  2ea02a:	589a      	ldr	r2, [r3, r2]
  2ea02c:	1c13      	adds	r3, r2, #0
  2ea02e:	3308      	adds	r3, #8
  2ea030:	3234      	adds	r2, #52
  2ea032:	6003      	str	r3, [r0, #0]
  2ea034:	6082      	str	r2, [r0, #8]
  2ea036:	4770      	bx	lr
  2ea038:	00389b5e 	.word	0x00389b5e
  2ea03c:	000017b4 	.word	0x000017b4
