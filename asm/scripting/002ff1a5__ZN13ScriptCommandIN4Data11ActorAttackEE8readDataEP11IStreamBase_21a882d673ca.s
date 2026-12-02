/* _ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorAttack>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69293
 * Address: 0x002ff1a5  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69293
 * Status: analysis listing
 */

002ff1a4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase>:
  2ff1a4:	b510      	push	{r4, lr}
  2ff1a6:	3008      	adds	r0, #8
  2ff1a8:	f7ff ff46 	bl	2ff038 <_ZN4Data11ActorAttack4readEP11IStreamBase>
  2ff1ac:	bd10      	pop	{r4, pc}
