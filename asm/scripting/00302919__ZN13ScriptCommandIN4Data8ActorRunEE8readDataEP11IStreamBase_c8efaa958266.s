/* _ZN13ScriptCommandIN4Data8ActorRunEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorRun>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52816
 * Address: 0x00302919  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52816
 * Status: analysis listing
 */

00302918 <_ZN13ScriptCommandIN4Data8ActorRunEE8readDataEP11IStreamBase>:
  302918:	b510      	push	{r4, lr}
  30291a:	3008      	adds	r0, #8
  30291c:	f7ff ff94 	bl	302848 <_ZN4Data8ActorRun4readEP11IStreamBase>
  302920:	bd10      	pop	{r4, pc}
