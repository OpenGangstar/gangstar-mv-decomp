/* _ZN14ScriptCommands16ActorMeleeAttack5setupEv
 * ScriptCommands::ActorMeleeAttack::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49993
 * Address: 0x002f3f91  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49993
 * Status: analysis listing
 */

002f3f90 <_ZN14ScriptCommands16ActorMeleeAttack5setupEv>:
  2f3f90:	b510      	push	{r4, lr}
  2f3f92:	1c03      	adds	r3, r0, #0
  2f3f94:	6959      	ldr	r1, [r3, #20]
  2f3f96:	6840      	ldr	r0, [r0, #4]
  2f3f98:	f7f3 ff6e 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3f9c:	f01a f800 	bl	30dfa0 <_ZN9Character11meleeAttackEv>
  2f3fa0:	bd10      	pop	{r4, pc}
