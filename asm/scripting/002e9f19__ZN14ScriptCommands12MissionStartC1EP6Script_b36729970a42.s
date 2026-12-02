/* _ZN14ScriptCommands12MissionStartC1EP6Script
 * ScriptCommands::MissionStart::MissionStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68920
 * Address: 0x002e9f19  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68920
 * Status: analysis listing
 */

002e9f18 <_ZN14ScriptCommands12MissionStartC1EP6Script>:
  2e9f18:	2200      	movs	r2, #0
  2e9f1a:	4b06      	ldr	r3, [pc, #24]	(2e9f34 <_ZN14ScriptCommands12MissionStartC1EP6Script+0x1c>)
  2e9f1c:	60c2      	str	r2, [r0, #12]
  2e9f1e:	6102      	str	r2, [r0, #16]
  2e9f20:	4a05      	ldr	r2, [pc, #20]	(2e9f38 <_ZN14ScriptCommands12MissionStartC1EP6Script+0x20>)
  2e9f22:	447b      	add	r3, pc
  2e9f24:	6041      	str	r1, [r0, #4]
  2e9f26:	589a      	ldr	r2, [r3, r2]
  2e9f28:	1c13      	adds	r3, r2, #0
  2e9f2a:	3308      	adds	r3, #8
  2e9f2c:	3234      	adds	r2, #52
  2e9f2e:	6003      	str	r3, [r0, #0]
  2e9f30:	6082      	str	r2, [r0, #8]
  2e9f32:	4770      	bx	lr
  2e9f34:	00389c62 	.word	0x00389c62
  2e9f38:	000005b0 	.word	0x000005b0
