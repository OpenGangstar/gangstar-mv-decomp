/* _ZN13ScriptCommandIN4Data17ActorStopShootingEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorStopShooting>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49868
 * Address: 0x003020d9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49868
 * Status: analysis listing
 */

003020d8 <_ZN13ScriptCommandIN4Data17ActorStopShootingEE8readDataEP11IStreamBase>:
  3020d8:	b510      	push	{r4, lr}
  3020da:	3008      	adds	r0, #8
  3020dc:	f7ff ff9a 	bl	302014 <_ZN4Data17ActorStopShooting4readEP11IStreamBase>
  3020e0:	bd10      	pop	{r4, pc}
