/* _ZN13ScriptCommandIN4Data14VehicleDestroyEE8readDataEP11IStreamBase
 * ScriptCommand<Data::VehicleDestroy>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46351
 * Address: 0x003035bd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46351
 * Status: analysis listing
 */

003035bc <_ZN13ScriptCommandIN4Data14VehicleDestroyEE8readDataEP11IStreamBase>:
  3035bc:	b510      	push	{r4, lr}
  3035be:	3008      	adds	r0, #8
  3035c0:	f7ff ff98 	bl	3034f4 <_ZN4Data14VehicleDestroy4readEP11IStreamBase>
  3035c4:	bd10      	pop	{r4, pc}
