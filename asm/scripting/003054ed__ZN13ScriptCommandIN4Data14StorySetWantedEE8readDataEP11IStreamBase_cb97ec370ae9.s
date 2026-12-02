/* _ZN13ScriptCommandIN4Data14StorySetWantedEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StorySetWanted>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57059
 * Address: 0x003054ed  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57059
 * Status: analysis listing
 */

003054ec <_ZN13ScriptCommandIN4Data14StorySetWantedEE8readDataEP11IStreamBase>:
  3054ec:	b510      	push	{r4, lr}
  3054ee:	3008      	adds	r0, #8
  3054f0:	f7ff ffc2 	bl	305478 <_ZN4Data14StorySetWanted4readEP11IStreamBase>
  3054f4:	bd10      	pop	{r4, pc}
