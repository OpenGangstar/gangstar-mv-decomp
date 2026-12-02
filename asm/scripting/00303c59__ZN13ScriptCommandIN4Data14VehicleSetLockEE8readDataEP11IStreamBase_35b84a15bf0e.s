/* _ZN13ScriptCommandIN4Data14VehicleSetLockEE8readDataEP11IStreamBase
 * ScriptCommand<Data::VehicleSetLock>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60065
 * Address: 0x00303c59  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60065
 * Status: analysis listing
 */

00303c58 <_ZN13ScriptCommandIN4Data14VehicleSetLockEE8readDataEP11IStreamBase>:
  303c58:	b510      	push	{r4, lr}
  303c5a:	3008      	adds	r0, #8
  303c5c:	f7ff ff94 	bl	303b88 <_ZN4Data14VehicleSetLock4readEP11IStreamBase>
  303c60:	bd10      	pop	{r4, pc}
