/* _ZN13ScriptCommandIN4Data13ObjectReleaseEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ObjectRelease>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65062
 * Address: 0x00304759  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65062
 * Status: analysis listing
 */

00304758 <_ZN13ScriptCommandIN4Data13ObjectReleaseEE8readDataEP11IStreamBase>:
  304758:	b510      	push	{r4, lr}
  30475a:	3008      	adds	r0, #8
  30475c:	f7ff ff98 	bl	304690 <_ZN4Data13ObjectRelease4readEP11IStreamBase>
  304760:	bd10      	pop	{r4, pc}
