/* _ZN13ScriptCommandIN4Data22SystemWaitForStreamingEE8readDataEP11IStreamBase
 * ScriptCommand<Data::SystemWaitForStreaming>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59921
 * Address: 0x002feced  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59921
 * Status: analysis listing
 */

002fecec <_ZN13ScriptCommandIN4Data22SystemWaitForStreamingEE8readDataEP11IStreamBase>:
  2fecec:	b510      	push	{r4, lr}
  2fecee:	3008      	adds	r0, #8
  2fecf0:	f7ff ffd6 	bl	2feca0 <_ZN4Data22SystemWaitForStreaming4readEP11IStreamBase>
  2fecf4:	bd10      	pop	{r4, pc}
