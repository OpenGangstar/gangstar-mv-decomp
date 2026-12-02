/* _ZN13ScriptCommandIN4Data13SystemPlaySfxEE8readDataEP11IStreamBase
 * ScriptCommand<Data::SystemPlaySfx>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49281
 * Address: 0x002fe3a5  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49281
 * Status: analysis listing
 */

002fe3a4 <_ZN13ScriptCommandIN4Data13SystemPlaySfxEE8readDataEP11IStreamBase>:
  2fe3a4:	b510      	push	{r4, lr}
  2fe3a6:	3008      	adds	r0, #8
  2fe3a8:	f7ff ffc2 	bl	2fe330 <_ZN4Data13SystemPlaySfx4readEP11IStreamBase>
  2fe3ac:	bd10      	pop	{r4, pc}
