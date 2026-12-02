/* _ZN14ScriptCommands13ActorCanFightC1EP6Script
 * ScriptCommands::ActorCanFight::ActorCanFight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56962
 * Address: 0x002e97e9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56962
 * Status: analysis listing
 */

002e97e8 <_ZN14ScriptCommands13ActorCanFightC1EP6Script>:
  2e97e8:	2200      	movs	r2, #0
  2e97ea:	4b06      	ldr	r3, [pc, #24]	(2e9804 <_ZN14ScriptCommands13ActorCanFightC1EP6Script+0x1c>)
  2e97ec:	6182      	str	r2, [r0, #24]
  2e97ee:	4a06      	ldr	r2, [pc, #24]	(2e9808 <_ZN14ScriptCommands13ActorCanFightC1EP6Script+0x20>)
  2e97f0:	447b      	add	r3, pc
  2e97f2:	6041      	str	r1, [r0, #4]
  2e97f4:	589a      	ldr	r2, [r3, r2]
  2e97f6:	1c13      	adds	r3, r2, #0
  2e97f8:	3308      	adds	r3, #8
  2e97fa:	323c      	adds	r2, #60
  2e97fc:	6003      	str	r3, [r0, #0]
  2e97fe:	6082      	str	r2, [r0, #8]
  2e9800:	4770      	bx	lr
  2e9802:	46c0      	nop			(mov r8, r8)
  2e9804:	0038a394 	.word	0x0038a394
  2e9808:	00002eb8 	.word	0x00002eb8
