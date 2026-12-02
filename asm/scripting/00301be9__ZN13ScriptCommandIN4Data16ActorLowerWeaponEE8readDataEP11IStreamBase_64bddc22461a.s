/* _ZN13ScriptCommandIN4Data16ActorLowerWeaponEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorLowerWeapon>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50403
 * Address: 0x00301be9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50403
 * Status: analysis listing
 */

00301be8 <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEE8readDataEP11IStreamBase>:
  301be8:	b510      	push	{r4, lr}
  301bea:	3008      	adds	r0, #8
  301bec:	f7ff ff98 	bl	301b20 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase>
  301bf0:	bd10      	pop	{r4, pc}
