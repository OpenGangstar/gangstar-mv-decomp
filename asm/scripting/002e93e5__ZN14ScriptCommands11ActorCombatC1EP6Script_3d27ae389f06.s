/* _ZN14ScriptCommands11ActorCombatC1EP6Script
 * ScriptCommands::ActorCombat::ActorCombat(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70300
 * Address: 0x002e93e5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70300
 * Status: analysis listing
 */

002e93e4 <_ZN14ScriptCommands11ActorCombatC1EP6Script>:
  2e93e4:	2200      	movs	r2, #0
  2e93e6:	4b06      	ldr	r3, [pc, #24]	(2e9400 <_ZN14ScriptCommands11ActorCombatC1EP6Script+0x1c>)
  2e93e8:	6142      	str	r2, [r0, #20]
  2e93ea:	4a06      	ldr	r2, [pc, #24]	(2e9404 <_ZN14ScriptCommands11ActorCombatC1EP6Script+0x20>)
  2e93ec:	447b      	add	r3, pc
  2e93ee:	6041      	str	r1, [r0, #4]
  2e93f0:	589a      	ldr	r2, [r3, r2]
  2e93f2:	1c13      	adds	r3, r2, #0
  2e93f4:	3308      	adds	r3, #8
  2e93f6:	323c      	adds	r2, #60
  2e93f8:	6003      	str	r3, [r0, #0]
  2e93fa:	6082      	str	r2, [r0, #8]
  2e93fc:	4770      	bx	lr
  2e93fe:	46c0      	nop			(mov r8, r8)
  2e9400:	0038a798 	.word	0x0038a798
  2e9404:	00002f8c 	.word	0x00002f8c
