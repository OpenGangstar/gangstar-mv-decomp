/* _ZN13ScriptCommandIN4Data15VehicleSetSpeedEE8readDataEP11IStreamBase
 * ScriptCommand<Data::VehicleSetSpeed>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67494
 * Address: 0x00303819  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67494
 * Status: analysis listing
 */

00303818 <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEE8readDataEP11IStreamBase>:
  303818:	b510      	push	{r4, lr}
  30381a:	3008      	adds	r0, #8
  30381c:	f7ff ff7c 	bl	303718 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase>
  303820:	bd10      	pop	{r4, pc}
