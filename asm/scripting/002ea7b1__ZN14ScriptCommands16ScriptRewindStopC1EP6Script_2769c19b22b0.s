/* _ZN14ScriptCommands16ScriptRewindStopC1EP6Script
 * ScriptCommands::ScriptRewindStop::ScriptRewindStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68957
 * Address: 0x002ea7b1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68957
 * Status: analysis listing
 */

002ea7b0 <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script>:
  2ea7b0:	2200      	movs	r2, #0
  2ea7b2:	4b06      	ldr	r3, [pc, #24]	(2ea7cc <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script+0x1c>)
  2ea7b4:	60c2      	str	r2, [r0, #12]
  2ea7b6:	4a06      	ldr	r2, [pc, #24]	(2ea7d0 <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script+0x20>)
  2ea7b8:	447b      	add	r3, pc
  2ea7ba:	6041      	str	r1, [r0, #4]
  2ea7bc:	589a      	ldr	r2, [r3, r2]
  2ea7be:	1c13      	adds	r3, r2, #0
  2ea7c0:	3308      	adds	r3, #8
  2ea7c2:	3234      	adds	r2, #52
  2ea7c4:	6003      	str	r3, [r0, #0]
  2ea7c6:	6082      	str	r2, [r0, #8]
  2ea7c8:	4770      	bx	lr
  2ea7ca:	46c0      	nop			(mov r8, r8)
  2ea7cc:	003893cc 	.word	0x003893cc
  2ea7d0:	00002a18 	.word	0x00002a18
