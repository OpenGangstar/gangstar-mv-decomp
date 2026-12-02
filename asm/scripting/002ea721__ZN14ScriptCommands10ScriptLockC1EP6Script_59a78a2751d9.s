/* _ZN14ScriptCommands10ScriptLockC1EP6Script
 * ScriptCommands::ScriptLock::ScriptLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65771
 * Address: 0x002ea721  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65771
 * Status: analysis listing
 */

002ea720 <_ZN14ScriptCommands10ScriptLockC1EP6Script>:
  2ea720:	2200      	movs	r2, #0
  2ea722:	4b06      	ldr	r3, [pc, #24]	(2ea73c <_ZN14ScriptCommands10ScriptLockC1EP6Script+0x1c>)
  2ea724:	60c2      	str	r2, [r0, #12]
  2ea726:	6102      	str	r2, [r0, #16]
  2ea728:	4a05      	ldr	r2, [pc, #20]	(2ea740 <_ZN14ScriptCommands10ScriptLockC1EP6Script+0x20>)
  2ea72a:	447b      	add	r3, pc
  2ea72c:	6041      	str	r1, [r0, #4]
  2ea72e:	589a      	ldr	r2, [r3, r2]
  2ea730:	1c13      	adds	r3, r2, #0
  2ea732:	3308      	adds	r3, #8
  2ea734:	3234      	adds	r2, #52
  2ea736:	6003      	str	r3, [r0, #0]
  2ea738:	6082      	str	r2, [r0, #8]
  2ea73a:	4770      	bx	lr
  2ea73c:	0038945a 	.word	0x0038945a
  2ea740:	00000a18 	.word	0x00000a18
