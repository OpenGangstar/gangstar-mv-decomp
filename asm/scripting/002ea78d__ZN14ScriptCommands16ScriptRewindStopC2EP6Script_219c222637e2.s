/* _ZN14ScriptCommands16ScriptRewindStopC2EP6Script
 * ScriptCommands::ScriptRewindStop::ScriptRewindStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47740
 * Address: 0x002ea78d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47740
 * Status: analysis listing
 */

002ea78c <_ZN14ScriptCommands16ScriptRewindStopC2EP6Script>:
  2ea78c:	2200      	movs	r2, #0
  2ea78e:	4b06      	ldr	r3, [pc, #24]	(2ea7a8 <_ZN14ScriptCommands16ScriptRewindStopC2EP6Script+0x1c>)
  2ea790:	60c2      	str	r2, [r0, #12]
  2ea792:	4a06      	ldr	r2, [pc, #24]	(2ea7ac <_ZN14ScriptCommands16ScriptRewindStopC2EP6Script+0x20>)
  2ea794:	447b      	add	r3, pc
  2ea796:	6041      	str	r1, [r0, #4]
  2ea798:	589a      	ldr	r2, [r3, r2]
  2ea79a:	1c13      	adds	r3, r2, #0
  2ea79c:	3308      	adds	r3, #8
  2ea79e:	3234      	adds	r2, #52
  2ea7a0:	6003      	str	r3, [r0, #0]
  2ea7a2:	6082      	str	r2, [r0, #8]
  2ea7a4:	4770      	bx	lr
  2ea7a6:	46c0      	nop			(mov r8, r8)
  2ea7a8:	003893f0 	.word	0x003893f0
  2ea7ac:	00002a18 	.word	0x00002a18
