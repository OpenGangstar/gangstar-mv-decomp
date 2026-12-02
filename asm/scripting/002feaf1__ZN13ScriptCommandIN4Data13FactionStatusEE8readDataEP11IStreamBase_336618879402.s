/* _ZN13ScriptCommandIN4Data13FactionStatusEE8readDataEP11IStreamBase
 * ScriptCommand<Data::FactionStatus>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71802
 * Address: 0x002feaf1  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71802
 * Status: analysis listing
 */

002feaf0 <_ZN13ScriptCommandIN4Data13FactionStatusEE8readDataEP11IStreamBase>:
  2feaf0:	b510      	push	{r4, lr}
  2feaf2:	3008      	adds	r0, #8
  2feaf4:	f7ff ffbc 	bl	2fea70 <_ZN4Data13FactionStatus4readEP11IStreamBase>
  2feaf8:	bd10      	pop	{r4, pc}
