/* _ZN13ScriptCommandIN4Data17ActorBumpManeuverEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorBumpManeuver>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57617
 * Address: 0x00300335  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57617
 * Status: analysis listing
 */

00300334 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEE8readDataEP11IStreamBase>:
  300334:	b510      	push	{r4, lr}
  300336:	3008      	adds	r0, #8
  300338:	f7ff ff9a 	bl	300270 <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase>
  30033c:	bd10      	pop	{r4, pc}
