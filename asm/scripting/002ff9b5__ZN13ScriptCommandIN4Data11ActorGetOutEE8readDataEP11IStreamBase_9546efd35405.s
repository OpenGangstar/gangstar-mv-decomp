/* _ZN13ScriptCommandIN4Data11ActorGetOutEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorGetOut>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65189
 * Address: 0x002ff9b5  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65189
 * Status: analysis listing
 */

002ff9b4 <_ZN13ScriptCommandIN4Data11ActorGetOutEE8readDataEP11IStreamBase>:
  2ff9b4:	b510      	push	{r4, lr}
  2ff9b6:	3008      	adds	r0, #8
  2ff9b8:	f7ff ff94 	bl	2ff8e4 <_ZN4Data11ActorGetOut4readEP11IStreamBase>
  2ff9bc:	bd10      	pop	{r4, pc}
