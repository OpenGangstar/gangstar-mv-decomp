/* _ZN14ScriptCommands14ActorExitClimbC2EP6Script
 * ScriptCommands::ActorExitClimb::ActorExitClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55245
 * Address: 0x002e84f5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55245
 * Status: analysis listing
 */

002e84f4 <_ZN14ScriptCommands14ActorExitClimbC2EP6Script>:
  2e84f4:	2200      	movs	r2, #0
  2e84f6:	4b06      	ldr	r3, [pc, #24]	(2e8510 <_ZN14ScriptCommands14ActorExitClimbC2EP6Script+0x1c>)
  2e84f8:	6142      	str	r2, [r0, #20]
  2e84fa:	4a06      	ldr	r2, [pc, #24]	(2e8514 <_ZN14ScriptCommands14ActorExitClimbC2EP6Script+0x20>)
  2e84fc:	447b      	add	r3, pc
  2e84fe:	6041      	str	r1, [r0, #4]
  2e8500:	589a      	ldr	r2, [r3, r2]
  2e8502:	1c13      	adds	r3, r2, #0
  2e8504:	3308      	adds	r3, #8
  2e8506:	323c      	adds	r2, #60
  2e8508:	6003      	str	r3, [r0, #0]
  2e850a:	6082      	str	r2, [r0, #8]
  2e850c:	4770      	bx	lr
  2e850e:	46c0      	nop			(mov r8, r8)
  2e8510:	0038b688 	.word	0x0038b688
  2e8514:	00001d74 	.word	0x00001d74
