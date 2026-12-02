/* _ZN14ScriptCommands10ScriptLockC2EP6Script
 * ScriptCommands::ScriptLock::ScriptLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62395
 * Address: 0x002ea6fd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62395
 * Status: analysis listing
 */

002ea6fc <_ZN14ScriptCommands10ScriptLockC2EP6Script>:
  2ea6fc:	2200      	movs	r2, #0
  2ea6fe:	4b06      	ldr	r3, [pc, #24]	(2ea718 <_ZN14ScriptCommands10ScriptLockC2EP6Script+0x1c>)
  2ea700:	60c2      	str	r2, [r0, #12]
  2ea702:	6102      	str	r2, [r0, #16]
  2ea704:	4a05      	ldr	r2, [pc, #20]	(2ea71c <_ZN14ScriptCommands10ScriptLockC2EP6Script+0x20>)
  2ea706:	447b      	add	r3, pc
  2ea708:	6041      	str	r1, [r0, #4]
  2ea70a:	589a      	ldr	r2, [r3, r2]
  2ea70c:	1c13      	adds	r3, r2, #0
  2ea70e:	3308      	adds	r3, #8
  2ea710:	3234      	adds	r2, #52
  2ea712:	6003      	str	r3, [r0, #0]
  2ea714:	6082      	str	r2, [r0, #8]
  2ea716:	4770      	bx	lr
  2ea718:	0038947e 	.word	0x0038947e
  2ea71c:	00000a18 	.word	0x00000a18
