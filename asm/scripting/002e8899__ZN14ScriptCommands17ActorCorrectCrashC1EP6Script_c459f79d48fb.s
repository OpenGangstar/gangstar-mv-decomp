/* _ZN14ScriptCommands17ActorCorrectCrashC1EP6Script
 * ScriptCommands::ActorCorrectCrash::ActorCorrectCrash(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70744
 * Address: 0x002e8899  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70744
 * Status: analysis listing
 */

002e8898 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script>:
  2e8898:	2200      	movs	r2, #0
  2e889a:	4b06      	ldr	r3, [pc, #24]	(2e88b4 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script+0x1c>)
  2e889c:	6142      	str	r2, [r0, #20]
  2e889e:	4a06      	ldr	r2, [pc, #24]	(2e88b8 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script+0x20>)
  2e88a0:	447b      	add	r3, pc
  2e88a2:	6041      	str	r1, [r0, #4]
  2e88a4:	589a      	ldr	r2, [r3, r2]
  2e88a6:	1c13      	adds	r3, r2, #0
  2e88a8:	3308      	adds	r3, #8
  2e88aa:	323c      	adds	r2, #60
  2e88ac:	6003      	str	r3, [r0, #0]
  2e88ae:	6082      	str	r2, [r0, #8]
  2e88b0:	4770      	bx	lr
  2e88b2:	46c0      	nop			(mov r8, r8)
  2e88b4:	0038b2e4 	.word	0x0038b2e4
  2e88b8:	00000d40 	.word	0x00000d40
