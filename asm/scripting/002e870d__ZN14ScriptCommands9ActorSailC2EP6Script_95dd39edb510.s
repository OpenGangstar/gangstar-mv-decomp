/* _ZN14ScriptCommands9ActorSailC2EP6Script
 * ScriptCommands::ActorSail::ActorSail(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48488
 * Address: 0x002e870d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48488
 * Status: analysis listing
 */

002e870c <_ZN14ScriptCommands9ActorSailC2EP6Script>:
  2e870c:	2200      	movs	r2, #0
  2e870e:	4b06      	ldr	r3, [pc, #24]	(2e8728 <_ZN14ScriptCommands9ActorSailC2EP6Script+0x1c>)
  2e8710:	6142      	str	r2, [r0, #20]
  2e8712:	4a06      	ldr	r2, [pc, #24]	(2e872c <_ZN14ScriptCommands9ActorSailC2EP6Script+0x20>)
  2e8714:	447b      	add	r3, pc
  2e8716:	6041      	str	r1, [r0, #4]
  2e8718:	589a      	ldr	r2, [r3, r2]
  2e871a:	1c13      	adds	r3, r2, #0
  2e871c:	3308      	adds	r3, #8
  2e871e:	323c      	adds	r2, #60
  2e8720:	6003      	str	r3, [r0, #0]
  2e8722:	6082      	str	r2, [r0, #8]
  2e8724:	4770      	bx	lr
  2e8726:	46c0      	nop			(mov r8, r8)
  2e8728:	0038b470 	.word	0x0038b470
  2e872c:	000015cc 	.word	0x000015cc
