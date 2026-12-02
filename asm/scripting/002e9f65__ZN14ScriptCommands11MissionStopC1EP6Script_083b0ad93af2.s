/* _ZN14ScriptCommands11MissionStopC1EP6Script
 * ScriptCommands::MissionStop::MissionStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54324
 * Address: 0x002e9f65  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54324
 * Status: analysis listing
 */

002e9f64 <_ZN14ScriptCommands11MissionStopC1EP6Script>:
  2e9f64:	2200      	movs	r2, #0
  2e9f66:	4b06      	ldr	r3, [pc, #24]	(2e9f80 <_ZN14ScriptCommands11MissionStopC1EP6Script+0x1c>)
  2e9f68:	60c2      	str	r2, [r0, #12]
  2e9f6a:	4a06      	ldr	r2, [pc, #24]	(2e9f84 <_ZN14ScriptCommands11MissionStopC1EP6Script+0x20>)
  2e9f6c:	447b      	add	r3, pc
  2e9f6e:	6041      	str	r1, [r0, #4]
  2e9f70:	589a      	ldr	r2, [r3, r2]
  2e9f72:	1c13      	adds	r3, r2, #0
  2e9f74:	3308      	adds	r3, #8
  2e9f76:	3234      	adds	r2, #52
  2e9f78:	6003      	str	r3, [r0, #0]
  2e9f7a:	6082      	str	r2, [r0, #8]
  2e9f7c:	4770      	bx	lr
  2e9f7e:	46c0      	nop			(mov r8, r8)
  2e9f80:	00389c18 	.word	0x00389c18
  2e9f84:	00001cc8 	.word	0x00001cc8
