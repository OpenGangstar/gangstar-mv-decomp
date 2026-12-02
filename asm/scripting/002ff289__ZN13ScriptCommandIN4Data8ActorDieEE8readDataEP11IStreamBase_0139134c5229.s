/* _ZN13ScriptCommandIN4Data8ActorDieEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorDie>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59150
 * Address: 0x002ff289  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59150
 * Status: analysis listing
 */

002ff288 <_ZN13ScriptCommandIN4Data8ActorDieEE8readDataEP11IStreamBase>:
  2ff288:	b510      	push	{r4, lr}
  2ff28a:	3008      	adds	r0, #8
  2ff28c:	f7ff ff90 	bl	2ff1b0 <_ZN4Data8ActorDie4readEP11IStreamBase>
  2ff290:	bd10      	pop	{r4, pc}
