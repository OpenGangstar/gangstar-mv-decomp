/* _ZN13ScriptCommandIN4Data14ActorSetWeaponEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorSetWeapon>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69729
 * Address: 0x00300d3d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69729
 * Status: analysis listing
 */

00300d3c <_ZN13ScriptCommandIN4Data14ActorSetWeaponEE8readDataEP11IStreamBase>:
  300d3c:	b510      	push	{r4, lr}
  300d3e:	3008      	adds	r0, #8
  300d40:	f7ff ff62 	bl	300c08 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase>
  300d44:	bd10      	pop	{r4, pc}
