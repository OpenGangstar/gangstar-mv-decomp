/* _ZN13ScriptCommandIN4Data17ActorFollowTargetEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorFollowTarget>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52921
 * Address: 0x003006ed  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52921
 * Status: analysis listing
 */

003006ec <_ZN13ScriptCommandIN4Data17ActorFollowTargetEE8readDataEP11IStreamBase>:
  3006ec:	b510      	push	{r4, lr}
  3006ee:	3008      	adds	r0, #8
  3006f0:	f7ff ff9a 	bl	300628 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase>
  3006f4:	bd10      	pop	{r4, pc}
