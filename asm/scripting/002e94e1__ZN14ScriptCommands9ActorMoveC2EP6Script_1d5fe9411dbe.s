/* _ZN14ScriptCommands9ActorMoveC2EP6Script
 * ScriptCommands::ActorMove::ActorMove(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65694
 * Address: 0x002e94e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65694
 * Status: analysis listing
 */

002e94e0 <_ZN14ScriptCommands9ActorMoveC2EP6Script>:
  2e94e0:	2200      	movs	r2, #0
  2e94e2:	4b06      	ldr	r3, [pc, #24]	(2e94fc <_ZN14ScriptCommands9ActorMoveC2EP6Script+0x1c>)
  2e94e4:	61c2      	str	r2, [r0, #28]
  2e94e6:	4a06      	ldr	r2, [pc, #24]	(2e9500 <_ZN14ScriptCommands9ActorMoveC2EP6Script+0x20>)
  2e94e8:	447b      	add	r3, pc
  2e94ea:	6041      	str	r1, [r0, #4]
  2e94ec:	589a      	ldr	r2, [r3, r2]
  2e94ee:	1c13      	adds	r3, r2, #0
  2e94f0:	3308      	adds	r3, #8
  2e94f2:	323c      	adds	r2, #60
  2e94f4:	6003      	str	r3, [r0, #0]
  2e94f6:	6082      	str	r2, [r0, #8]
  2e94f8:	4770      	bx	lr
  2e94fa:	46c0      	nop			(mov r8, r8)
  2e94fc:	0038a69c 	.word	0x0038a69c
  2e9500:	000021e0 	.word	0x000021e0
