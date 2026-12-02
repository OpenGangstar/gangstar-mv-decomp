/* _ZN13ScriptCommandIN4Data9StoryWaitEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryWait>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68659
 * Address: 0x003056ed  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68659
 * Status: analysis listing
 */

003056ec <_ZN13ScriptCommandIN4Data9StoryWaitEE8readDataEP11IStreamBase>:
  3056ec:	b510      	push	{r4, lr}
  3056ee:	3008      	adds	r0, #8
  3056f0:	f7ff ffc2 	bl	305678 <_ZN4Data9StoryWait4readEP11IStreamBase>
  3056f4:	bd10      	pop	{r4, pc}
