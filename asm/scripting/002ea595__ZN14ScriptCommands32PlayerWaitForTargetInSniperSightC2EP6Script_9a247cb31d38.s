/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script
 * ScriptCommands::PlayerWaitForTargetInSniperSight::PlayerWaitForTargetInSniperSight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67379
 * Address: 0x002ea595  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67379
 * Status: analysis listing
 */

002ea594 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script>:
  2ea594:	2200      	movs	r2, #0
  2ea596:	4b06      	ldr	r3, [pc, #24]	(2ea5b0 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script+0x1c>)
  2ea598:	6142      	str	r2, [r0, #20]
  2ea59a:	4a06      	ldr	r2, [pc, #24]	(2ea5b4 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script+0x20>)
  2ea59c:	447b      	add	r3, pc
  2ea59e:	6041      	str	r1, [r0, #4]
  2ea5a0:	589a      	ldr	r2, [r3, r2]
  2ea5a2:	1c13      	adds	r3, r2, #0
  2ea5a4:	3308      	adds	r3, #8
  2ea5a6:	323c      	adds	r2, #60
  2ea5a8:	6003      	str	r3, [r0, #0]
  2ea5aa:	6082      	str	r2, [r0, #8]
  2ea5ac:	4770      	bx	lr
  2ea5ae:	46c0      	nop			(mov r8, r8)
  2ea5b0:	003895e8 	.word	0x003895e8
  2ea5b4:	0000139c 	.word	0x0000139c
