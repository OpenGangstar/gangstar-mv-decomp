/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script
 * ScriptCommands::PlayerWaitForTargetInSniperSight::PlayerWaitForTargetInSniperSight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60529
 * Address: 0x002ea5b9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60529
 * Status: analysis listing
 */

002ea5b8 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script>:
  2ea5b8:	2200      	movs	r2, #0
  2ea5ba:	4b06      	ldr	r3, [pc, #24]	(2ea5d4 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script+0x1c>)
  2ea5bc:	6142      	str	r2, [r0, #20]
  2ea5be:	4a06      	ldr	r2, [pc, #24]	(2ea5d8 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script+0x20>)
  2ea5c0:	447b      	add	r3, pc
  2ea5c2:	6041      	str	r1, [r0, #4]
  2ea5c4:	589a      	ldr	r2, [r3, r2]
  2ea5c6:	1c13      	adds	r3, r2, #0
  2ea5c8:	3308      	adds	r3, #8
  2ea5ca:	323c      	adds	r2, #60
  2ea5cc:	6003      	str	r3, [r0, #0]
  2ea5ce:	6082      	str	r2, [r0, #8]
  2ea5d0:	4770      	bx	lr
  2ea5d2:	46c0      	nop			(mov r8, r8)
  2ea5d4:	003895c4 	.word	0x003895c4
  2ea5d8:	0000139c 	.word	0x0000139c
