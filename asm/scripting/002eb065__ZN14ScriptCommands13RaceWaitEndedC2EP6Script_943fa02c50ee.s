/* _ZN14ScriptCommands13RaceWaitEndedC2EP6Script
 * ScriptCommands::RaceWaitEnded::RaceWaitEnded(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56403
 * Address: 0x002eb065  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56403
 * Status: analysis listing
 */

002eb064 <_ZN14ScriptCommands13RaceWaitEndedC2EP6Script>:
  2eb064:	2200      	movs	r2, #0
  2eb066:	4b06      	ldr	r3, [pc, #24]	(2eb080 <_ZN14ScriptCommands13RaceWaitEndedC2EP6Script+0x1c>)
  2eb068:	60c2      	str	r2, [r0, #12]
  2eb06a:	4a06      	ldr	r2, [pc, #24]	(2eb084 <_ZN14ScriptCommands13RaceWaitEndedC2EP6Script+0x20>)
  2eb06c:	447b      	add	r3, pc
  2eb06e:	6041      	str	r1, [r0, #4]
  2eb070:	589a      	ldr	r2, [r3, r2]
  2eb072:	1c13      	adds	r3, r2, #0
  2eb074:	3308      	adds	r3, #8
  2eb076:	3234      	adds	r2, #52
  2eb078:	6003      	str	r3, [r0, #0]
  2eb07a:	6082      	str	r2, [r0, #8]
  2eb07c:	4770      	bx	lr
  2eb07e:	46c0      	nop			(mov r8, r8)
  2eb080:	00388b18 	.word	0x00388b18
  2eb084:	00001660 	.word	0x00001660
