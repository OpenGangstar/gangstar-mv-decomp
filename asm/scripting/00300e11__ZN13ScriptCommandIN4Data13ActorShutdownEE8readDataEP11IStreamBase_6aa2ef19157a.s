/* _ZN13ScriptCommandIN4Data13ActorShutdownEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorShutdown>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56972
 * Address: 0x00300e11  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56972
 * Status: analysis listing
 */

00300e10 <_ZN13ScriptCommandIN4Data13ActorShutdownEE8readDataEP11IStreamBase>:
  300e10:	b510      	push	{r4, lr}
  300e12:	3008      	adds	r0, #8
  300e14:	f7ff ff98 	bl	300d48 <_ZN4Data13ActorShutdown4readEP11IStreamBase>
  300e18:	bd10      	pop	{r4, pc}
