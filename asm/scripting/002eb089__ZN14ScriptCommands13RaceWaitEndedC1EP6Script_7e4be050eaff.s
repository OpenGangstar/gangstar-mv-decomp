/* _ZN14ScriptCommands13RaceWaitEndedC1EP6Script
 * ScriptCommands::RaceWaitEnded::RaceWaitEnded(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64427
 * Address: 0x002eb089  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64427
 * Status: analysis listing
 */

002eb088 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script>:
  2eb088:	2200      	movs	r2, #0
  2eb08a:	4b06      	ldr	r3, [pc, #24]	(2eb0a4 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script+0x1c>)
  2eb08c:	60c2      	str	r2, [r0, #12]
  2eb08e:	4a06      	ldr	r2, [pc, #24]	(2eb0a8 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script+0x20>)
  2eb090:	447b      	add	r3, pc
  2eb092:	6041      	str	r1, [r0, #4]
  2eb094:	589a      	ldr	r2, [r3, r2]
  2eb096:	1c13      	adds	r3, r2, #0
  2eb098:	3308      	adds	r3, #8
  2eb09a:	3234      	adds	r2, #52
  2eb09c:	6003      	str	r3, [r0, #0]
  2eb09e:	6082      	str	r2, [r0, #8]
  2eb0a0:	4770      	bx	lr
  2eb0a2:	46c0      	nop			(mov r8, r8)
  2eb0a4:	00388af4 	.word	0x00388af4
  2eb0a8:	00001660 	.word	0x00001660
