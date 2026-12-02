/* _ZN14ScriptCommands12MissionStartC2EP6Script
 * ScriptCommands::MissionStart::MissionStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46409
 * Address: 0x002e9ef5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46409
 * Status: analysis listing
 */

002e9ef4 <_ZN14ScriptCommands12MissionStartC2EP6Script>:
  2e9ef4:	2200      	movs	r2, #0
  2e9ef6:	4b06      	ldr	r3, [pc, #24]	(2e9f10 <_ZN14ScriptCommands12MissionStartC2EP6Script+0x1c>)
  2e9ef8:	60c2      	str	r2, [r0, #12]
  2e9efa:	6102      	str	r2, [r0, #16]
  2e9efc:	4a05      	ldr	r2, [pc, #20]	(2e9f14 <_ZN14ScriptCommands12MissionStartC2EP6Script+0x20>)
  2e9efe:	447b      	add	r3, pc
  2e9f00:	6041      	str	r1, [r0, #4]
  2e9f02:	589a      	ldr	r2, [r3, r2]
  2e9f04:	1c13      	adds	r3, r2, #0
  2e9f06:	3308      	adds	r3, #8
  2e9f08:	3234      	adds	r2, #52
  2e9f0a:	6003      	str	r3, [r0, #0]
  2e9f0c:	6082      	str	r2, [r0, #8]
  2e9f0e:	4770      	bx	lr
  2e9f10:	00389c86 	.word	0x00389c86
  2e9f14:	000005b0 	.word	0x000005b0
