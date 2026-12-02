/* _ZN13ScriptCommandIN4Data10ActorDriveEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorDrive>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64454
 * Address: 0x002ff77d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64454
 * Status: analysis listing
 */

002ff77c <_ZN13ScriptCommandIN4Data10ActorDriveEE8readDataEP11IStreamBase>:
  2ff77c:	b510      	push	{r4, lr}
  2ff77e:	3008      	adds	r0, #8
  2ff780:	f7ff ff98 	bl	2ff6b4 <_ZN4Data10ActorDrive4readEP11IStreamBase>
  2ff784:	bd10      	pop	{r4, pc}
