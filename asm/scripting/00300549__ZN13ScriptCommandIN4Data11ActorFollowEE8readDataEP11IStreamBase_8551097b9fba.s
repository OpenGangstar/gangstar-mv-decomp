/* _ZN13ScriptCommandIN4Data11ActorFollowEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorFollow>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61370
 * Address: 0x00300549  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61370
 * Status: analysis listing
 */

00300548 <_ZN13ScriptCommandIN4Data11ActorFollowEE8readDataEP11IStreamBase>:
  300548:	b510      	push	{r4, lr}
  30054a:	3008      	adds	r0, #8
  30054c:	f7ff ff60 	bl	300410 <_ZN4Data11ActorFollow4readEP11IStreamBase>
  300550:	bd10      	pop	{r4, pc}
