/* _ZN14ScriptCommands17ActorCorrectCrashC2EP6Script
 * ScriptCommands::ActorCorrectCrash::ActorCorrectCrash(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55122
 * Address: 0x002e8875  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55122
 * Status: analysis listing
 */

002e8874 <_ZN14ScriptCommands17ActorCorrectCrashC2EP6Script>:
  2e8874:	2200      	movs	r2, #0
  2e8876:	4b06      	ldr	r3, [pc, #24]	(2e8890 <_ZN14ScriptCommands17ActorCorrectCrashC2EP6Script+0x1c>)
  2e8878:	6142      	str	r2, [r0, #20]
  2e887a:	4a06      	ldr	r2, [pc, #24]	(2e8894 <_ZN14ScriptCommands17ActorCorrectCrashC2EP6Script+0x20>)
  2e887c:	447b      	add	r3, pc
  2e887e:	6041      	str	r1, [r0, #4]
  2e8880:	589a      	ldr	r2, [r3, r2]
  2e8882:	1c13      	adds	r3, r2, #0
  2e8884:	3308      	adds	r3, #8
  2e8886:	323c      	adds	r2, #60
  2e8888:	6003      	str	r3, [r0, #0]
  2e888a:	6082      	str	r2, [r0, #8]
  2e888c:	4770      	bx	lr
  2e888e:	46c0      	nop			(mov r8, r8)
  2e8890:	0038b308 	.word	0x0038b308
  2e8894:	00000d40 	.word	0x00000d40
