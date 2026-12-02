/* _ZN14ScriptCommands9ActorMoveC1EP6Script
 * ScriptCommands::ActorMove::ActorMove(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65546
 * Address: 0x002e9505  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65546
 * Status: analysis listing
 */

002e9504 <_ZN14ScriptCommands9ActorMoveC1EP6Script>:
  2e9504:	2200      	movs	r2, #0
  2e9506:	4b06      	ldr	r3, [pc, #24]	(2e9520 <_ZN14ScriptCommands9ActorMoveC1EP6Script+0x1c>)
  2e9508:	61c2      	str	r2, [r0, #28]
  2e950a:	4a06      	ldr	r2, [pc, #24]	(2e9524 <_ZN14ScriptCommands9ActorMoveC1EP6Script+0x20>)
  2e950c:	447b      	add	r3, pc
  2e950e:	6041      	str	r1, [r0, #4]
  2e9510:	589a      	ldr	r2, [r3, r2]
  2e9512:	1c13      	adds	r3, r2, #0
  2e9514:	3308      	adds	r3, #8
  2e9516:	323c      	adds	r2, #60
  2e9518:	6003      	str	r3, [r0, #0]
  2e951a:	6082      	str	r2, [r0, #8]
  2e951c:	4770      	bx	lr
  2e951e:	46c0      	nop			(mov r8, r8)
  2e9520:	0038a678 	.word	0x0038a678
  2e9524:	000021e0 	.word	0x000021e0
