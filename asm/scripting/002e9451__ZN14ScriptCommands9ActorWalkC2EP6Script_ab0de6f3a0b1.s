/* _ZN14ScriptCommands9ActorWalkC2EP6Script
 * ScriptCommands::ActorWalk::ActorWalk(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62774
 * Address: 0x002e9451  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62774
 * Status: analysis listing
 */

002e9450 <_ZN14ScriptCommands9ActorWalkC2EP6Script>:
  2e9450:	2200      	movs	r2, #0
  2e9452:	4b06      	ldr	r3, [pc, #24]	(2e946c <_ZN14ScriptCommands9ActorWalkC2EP6Script+0x1c>)
  2e9454:	6182      	str	r2, [r0, #24]
  2e9456:	4a06      	ldr	r2, [pc, #24]	(2e9470 <_ZN14ScriptCommands9ActorWalkC2EP6Script+0x20>)
  2e9458:	447b      	add	r3, pc
  2e945a:	6041      	str	r1, [r0, #4]
  2e945c:	589a      	ldr	r2, [r3, r2]
  2e945e:	1c13      	adds	r3, r2, #0
  2e9460:	3308      	adds	r3, #8
  2e9462:	323c      	adds	r2, #60
  2e9464:	6003      	str	r3, [r0, #0]
  2e9466:	6082      	str	r2, [r0, #8]
  2e9468:	4770      	bx	lr
  2e946a:	46c0      	nop			(mov r8, r8)
  2e946c:	0038a72c 	.word	0x0038a72c
  2e9470:	00000f70 	.word	0x00000f70
