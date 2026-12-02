/* _ZN13ScriptCommandIN4Data17ActorReloadWeaponEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorReloadWeapon>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50285
 * Address: 0x00302351  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50285
 * Status: analysis listing
 */

00302350 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEE8readDataEP11IStreamBase>:
  302350:	b510      	push	{r4, lr}
  302352:	3008      	adds	r0, #8
  302354:	f7ff ff9a 	bl	30228c <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase>
  302358:	bd10      	pop	{r4, pc}
