/* _ZN14ScriptCommands9ActorWalkC1EP6Script
 * ScriptCommands::ActorWalk::ActorWalk(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71219
 * Address: 0x002e9475  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71219
 * Status: analysis listing
 */

002e9474 <_ZN14ScriptCommands9ActorWalkC1EP6Script>:
  2e9474:	2200      	movs	r2, #0
  2e9476:	4b06      	ldr	r3, [pc, #24]	(2e9490 <_ZN14ScriptCommands9ActorWalkC1EP6Script+0x1c>)
  2e9478:	6182      	str	r2, [r0, #24]
  2e947a:	4a06      	ldr	r2, [pc, #24]	(2e9494 <_ZN14ScriptCommands9ActorWalkC1EP6Script+0x20>)
  2e947c:	447b      	add	r3, pc
  2e947e:	6041      	str	r1, [r0, #4]
  2e9480:	589a      	ldr	r2, [r3, r2]
  2e9482:	1c13      	adds	r3, r2, #0
  2e9484:	3308      	adds	r3, #8
  2e9486:	323c      	adds	r2, #60
  2e9488:	6003      	str	r3, [r0, #0]
  2e948a:	6082      	str	r2, [r0, #8]
  2e948c:	4770      	bx	lr
  2e948e:	46c0      	nop			(mov r8, r8)
  2e9490:	0038a708 	.word	0x0038a708
  2e9494:	00000f70 	.word	0x00000f70
