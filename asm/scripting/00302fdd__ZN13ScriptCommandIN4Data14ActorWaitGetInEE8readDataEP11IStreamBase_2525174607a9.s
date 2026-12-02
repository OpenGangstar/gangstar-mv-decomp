/* _ZN13ScriptCommandIN4Data14ActorWaitGetInEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorWaitGetIn>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52053
 * Address: 0x00302fdd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52053
 * Status: analysis listing
 */

00302fdc <_ZN13ScriptCommandIN4Data14ActorWaitGetInEE8readDataEP11IStreamBase>:
  302fdc:	b510      	push	{r4, lr}
  302fde:	3008      	adds	r0, #8
  302fe0:	f7ff ff5e 	bl	302ea0 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase>
  302fe4:	bd10      	pop	{r4, pc}
