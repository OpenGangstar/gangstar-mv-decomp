/* _ZN14ScriptCommands15ActorWaitGetOut6updateEi
 * ScriptCommands::ActorWaitGetOut::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59635
 * Address: 0x002e9691  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59635
 * Status: analysis listing
 */

002e9690 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi>:
  2e9690:	6843      	ldr	r3, [r0, #4]
  2e9692:	695a      	ldr	r2, [r3, #20]
  2e9694:	4b02      	ldr	r3, [pc, #8]	(2e96a0 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0x10>)
  2e9696:	58d0      	ldr	r0, [r2, r3]
  2e9698:	03c0      	lsls	r0, r0, #15
  2e969a:	0fc0      	lsrs	r0, r0, #31
  2e969c:	4770      	bx	lr
  2e969e:	46c0      	nop			(mov r8, r8)
  2e96a0:	00000584 	.word	0x00000584
