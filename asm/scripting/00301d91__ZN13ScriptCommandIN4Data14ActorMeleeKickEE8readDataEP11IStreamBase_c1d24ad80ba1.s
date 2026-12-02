/* _ZN13ScriptCommandIN4Data14ActorMeleeKickEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorMeleeKick>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65327
 * Address: 0x00301d91  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65327
 * Status: analysis listing
 */

00301d90 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEE8readDataEP11IStreamBase>:
  301d90:	b510      	push	{r4, lr}
  301d92:	3008      	adds	r0, #8
  301d94:	f7ff ff98 	bl	301cc8 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase>
  301d98:	bd10      	pop	{r4, pc}
