/* _ZN13ScriptCommandIN4Data16ActorMeleeAttackEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorMeleeAttack>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59837
 * Address: 0x00301f35  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59837
 * Status: analysis listing
 */

00301f34 <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEE8readDataEP11IStreamBase>:
  301f34:	b510      	push	{r4, lr}
  301f36:	3008      	adds	r0, #8
  301f38:	f7ff ff9a 	bl	301e70 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase>
  301f3c:	bd10      	pop	{r4, pc}
