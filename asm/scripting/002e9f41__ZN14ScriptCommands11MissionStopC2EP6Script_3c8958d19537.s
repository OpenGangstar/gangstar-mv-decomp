/* _ZN14ScriptCommands11MissionStopC2EP6Script
 * ScriptCommands::MissionStop::MissionStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46253
 * Address: 0x002e9f41  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46253
 * Status: analysis listing
 */

002e9f40 <_ZN14ScriptCommands11MissionStopC2EP6Script>:
  2e9f40:	2200      	movs	r2, #0
  2e9f42:	4b06      	ldr	r3, [pc, #24]	(2e9f5c <_ZN14ScriptCommands11MissionStopC2EP6Script+0x1c>)
  2e9f44:	60c2      	str	r2, [r0, #12]
  2e9f46:	4a06      	ldr	r2, [pc, #24]	(2e9f60 <_ZN14ScriptCommands11MissionStopC2EP6Script+0x20>)
  2e9f48:	447b      	add	r3, pc
  2e9f4a:	6041      	str	r1, [r0, #4]
  2e9f4c:	589a      	ldr	r2, [r3, r2]
  2e9f4e:	1c13      	adds	r3, r2, #0
  2e9f50:	3308      	adds	r3, #8
  2e9f52:	3234      	adds	r2, #52
  2e9f54:	6003      	str	r3, [r0, #0]
  2e9f56:	6082      	str	r2, [r0, #8]
  2e9f58:	4770      	bx	lr
  2e9f5a:	46c0      	nop			(mov r8, r8)
  2e9f5c:	00389c3c 	.word	0x00389c3c
  2e9f60:	00001cc8 	.word	0x00001cc8
