/* _ZN14ScriptCommands17ActorFollowTargetC1EP6Script
 * ScriptCommands::ActorFollowTarget::ActorFollowTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55346
 * Address: 0x002e83b1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55346
 * Status: analysis listing
 */

002e83b0 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script>:
  2e83b0:	2200      	movs	r2, #0
  2e83b2:	4b06      	ldr	r3, [pc, #24]	(2e83cc <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script+0x1c>)
  2e83b4:	6142      	str	r2, [r0, #20]
  2e83b6:	4a06      	ldr	r2, [pc, #24]	(2e83d0 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script+0x20>)
  2e83b8:	447b      	add	r3, pc
  2e83ba:	6041      	str	r1, [r0, #4]
  2e83bc:	589a      	ldr	r2, [r3, r2]
  2e83be:	1c13      	adds	r3, r2, #0
  2e83c0:	3308      	adds	r3, #8
  2e83c2:	323c      	adds	r2, #60
  2e83c4:	6003      	str	r3, [r0, #0]
  2e83c6:	6082      	str	r2, [r0, #8]
  2e83c8:	4770      	bx	lr
  2e83ca:	46c0      	nop			(mov r8, r8)
  2e83cc:	0038b7cc 	.word	0x0038b7cc
  2e83d0:	00003580 	.word	0x00003580
