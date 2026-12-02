/* _ZN14ScriptCommands14ActorTakeCoverC2EP6Script
 * ScriptCommands::ActorTakeCover::ActorTakeCover(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71998
 * Address: 0x002e96ed  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71998
 * Status: analysis listing
 */

002e96ec <_ZN14ScriptCommands14ActorTakeCoverC2EP6Script>:
  2e96ec:	2200      	movs	r2, #0
  2e96ee:	4b06      	ldr	r3, [pc, #24]	(2e9708 <_ZN14ScriptCommands14ActorTakeCoverC2EP6Script+0x1c>)
  2e96f0:	6142      	str	r2, [r0, #20]
  2e96f2:	4a06      	ldr	r2, [pc, #24]	(2e970c <_ZN14ScriptCommands14ActorTakeCoverC2EP6Script+0x20>)
  2e96f4:	447b      	add	r3, pc
  2e96f6:	6041      	str	r1, [r0, #4]
  2e96f8:	589a      	ldr	r2, [r3, r2]
  2e96fa:	1c13      	adds	r3, r2, #0
  2e96fc:	3308      	adds	r3, #8
  2e96fe:	323c      	adds	r2, #60
  2e9700:	6003      	str	r3, [r0, #0]
  2e9702:	6082      	str	r2, [r0, #8]
  2e9704:	4770      	bx	lr
  2e9706:	46c0      	nop			(mov r8, r8)
  2e9708:	0038a490 	.word	0x0038a490
  2e970c:	00000f44 	.word	0x00000f44
