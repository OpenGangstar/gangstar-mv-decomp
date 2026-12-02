/* _ZN14ScriptCommands14ActorExitClimbC1EP6Script
 * ScriptCommands::ActorExitClimb::ActorExitClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72171
 * Address: 0x002e8519  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72171
 * Status: analysis listing
 */

002e8518 <_ZN14ScriptCommands14ActorExitClimbC1EP6Script>:
  2e8518:	2200      	movs	r2, #0
  2e851a:	4b06      	ldr	r3, [pc, #24]	(2e8534 <_ZN14ScriptCommands14ActorExitClimbC1EP6Script+0x1c>)
  2e851c:	6142      	str	r2, [r0, #20]
  2e851e:	4a06      	ldr	r2, [pc, #24]	(2e8538 <_ZN14ScriptCommands14ActorExitClimbC1EP6Script+0x20>)
  2e8520:	447b      	add	r3, pc
  2e8522:	6041      	str	r1, [r0, #4]
  2e8524:	589a      	ldr	r2, [r3, r2]
  2e8526:	1c13      	adds	r3, r2, #0
  2e8528:	3308      	adds	r3, #8
  2e852a:	323c      	adds	r2, #60
  2e852c:	6003      	str	r3, [r0, #0]
  2e852e:	6082      	str	r2, [r0, #8]
  2e8530:	4770      	bx	lr
  2e8532:	46c0      	nop			(mov r8, r8)
  2e8534:	0038b664 	.word	0x0038b664
  2e8538:	00001d74 	.word	0x00001d74
