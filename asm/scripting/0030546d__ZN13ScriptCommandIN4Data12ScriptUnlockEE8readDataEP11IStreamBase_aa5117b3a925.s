/* _ZN13ScriptCommandIN4Data12ScriptUnlockEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ScriptUnlock>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66998
 * Address: 0x0030546d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66998
 * Status: analysis listing
 */

0030546c <_ZN13ScriptCommandIN4Data12ScriptUnlockEE8readDataEP11IStreamBase>:
  30546c:	b510      	push	{r4, lr}
  30546e:	3008      	adds	r0, #8
  305470:	f7ff ffc2 	bl	3053f8 <_ZN4Data12ScriptUnlock4readEP11IStreamBase>
  305474:	bd10      	pop	{r4, pc}
