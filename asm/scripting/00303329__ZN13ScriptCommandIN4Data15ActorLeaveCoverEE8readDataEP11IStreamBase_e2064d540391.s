/* _ZN13ScriptCommandIN4Data15ActorLeaveCoverEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorLeaveCover>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72329
 * Address: 0x00303329  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72329
 * Status: analysis listing
 */

00303328 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEE8readDataEP11IStreamBase>:
  303328:	b510      	push	{r4, lr}
  30332a:	3008      	adds	r0, #8
  30332c:	f7ff ff98 	bl	303260 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase>
  303330:	bd10      	pop	{r4, pc}
