/* _ZN13ScriptCommandIN4Data13ActorWaitStopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorWaitStop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50225
 * Address: 0x00303181  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50225
 * Status: analysis listing
 */

00303180 <_ZN13ScriptCommandIN4Data13ActorWaitStopEE8readDataEP11IStreamBase>:
  303180:	b510      	push	{r4, lr}
  303182:	3008      	adds	r0, #8
  303184:	f7ff ff98 	bl	3030b8 <_ZN4Data13ActorWaitStop4readEP11IStreamBase>
  303188:	bd10      	pop	{r4, pc}
