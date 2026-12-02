/* _ZN13ScriptCommandIN4Data15StoryDropWantedEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryDropWanted>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59719
 * Address: 0x003055ed  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59719
 * Status: analysis listing
 */

003055ec <_ZN13ScriptCommandIN4Data15StoryDropWantedEE8readDataEP11IStreamBase>:
  3055ec:	b510      	push	{r4, lr}
  3055ee:	3008      	adds	r0, #8
  3055f0:	f7ff ffc2 	bl	305578 <_ZN4Data15StoryDropWanted4readEP11IStreamBase>
  3055f4:	bd10      	pop	{r4, pc}
