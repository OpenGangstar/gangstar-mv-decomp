/* _ZN13ScriptCommandIN4Data10StoryTimerEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryTimer>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46921
 * Address: 0x0030566d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46921
 * Status: analysis listing
 */

0030566c <_ZN13ScriptCommandIN4Data10StoryTimerEE8readDataEP11IStreamBase>:
  30566c:	b510      	push	{r4, lr}
  30566e:	3008      	adds	r0, #8
  305670:	f7ff ffc2 	bl	3055f8 <_ZN4Data10StoryTimer4readEP11IStreamBase>
  305674:	bd10      	pop	{r4, pc}
