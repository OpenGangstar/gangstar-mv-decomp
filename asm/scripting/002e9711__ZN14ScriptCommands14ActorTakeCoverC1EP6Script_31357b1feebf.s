/* _ZN14ScriptCommands14ActorTakeCoverC1EP6Script
 * ScriptCommands::ActorTakeCover::ActorTakeCover(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57004
 * Address: 0x002e9711  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57004
 * Status: analysis listing
 */

002e9710 <_ZN14ScriptCommands14ActorTakeCoverC1EP6Script>:
  2e9710:	2200      	movs	r2, #0
  2e9712:	4b06      	ldr	r3, [pc, #24]	(2e972c <_ZN14ScriptCommands14ActorTakeCoverC1EP6Script+0x1c>)
  2e9714:	6142      	str	r2, [r0, #20]
  2e9716:	4a06      	ldr	r2, [pc, #24]	(2e9730 <_ZN14ScriptCommands14ActorTakeCoverC1EP6Script+0x20>)
  2e9718:	447b      	add	r3, pc
  2e971a:	6041      	str	r1, [r0, #4]
  2e971c:	589a      	ldr	r2, [r3, r2]
  2e971e:	1c13      	adds	r3, r2, #0
  2e9720:	3308      	adds	r3, #8
  2e9722:	323c      	adds	r2, #60
  2e9724:	6003      	str	r3, [r0, #0]
  2e9726:	6082      	str	r2, [r0, #8]
  2e9728:	4770      	bx	lr
  2e972a:	46c0      	nop			(mov r8, r8)
  2e972c:	0038a46c 	.word	0x0038a46c
  2e9730:	00000f44 	.word	0x00000f44
