/* _ZN13ScriptCommandIN4Data11SystemDebugEE8readDataEP11IStreamBase
 * ScriptCommand<Data::SystemDebug>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63252
 * Address: 0x00306c41  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63252
 * Status: analysis listing
 */

00306c40 <_ZN13ScriptCommandIN4Data11SystemDebugEE8readDataEP11IStreamBase>:
  306c40:	b510      	push	{r4, lr}
  306c42:	3008      	adds	r0, #8
  306c44:	f7ff ff98 	bl	306b78 <_ZN4Data11SystemDebug4readEP11IStreamBase>
  306c48:	bd10      	pop	{r4, pc}
