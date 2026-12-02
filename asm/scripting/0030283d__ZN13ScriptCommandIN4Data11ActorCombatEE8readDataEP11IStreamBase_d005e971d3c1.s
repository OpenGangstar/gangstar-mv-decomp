/* _ZN13ScriptCommandIN4Data11ActorCombatEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorCombat>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67257
 * Address: 0x0030283d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67257
 * Status: analysis listing
 */

0030283c <_ZN13ScriptCommandIN4Data11ActorCombatEE8readDataEP11IStreamBase>:
  30283c:	b510      	push	{r4, lr}
  30283e:	3008      	adds	r0, #8
  302840:	f7ff ff9a 	bl	302778 <_ZN4Data11ActorCombat4readEP11IStreamBase>
  302844:	bd10      	pop	{r4, pc}
