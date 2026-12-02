/* _ZN13ScriptCommandIN4Data14ObjectToEscapeEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ObjectToEscape>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66044
 * Address: 0x00304d39  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66044
 * Status: analysis listing
 */

00304d38 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEE8readDataEP11IStreamBase>:
  304d38:	b510      	push	{r4, lr}
  304d3a:	3008      	adds	r0, #8
  304d3c:	f7ff ff76 	bl	304c2c <_ZN4Data14ObjectToEscape4readEP11IStreamBase>
  304d40:	bd10      	pop	{r4, pc}
