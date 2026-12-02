/* _ZN13ScriptCommandIN4Data20StoryWaitWantedLevelEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryWaitWantedLevel>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71066
 * Address: 0x002feb7d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71066
 * Status: analysis listing
 */

002feb7c <_ZN13ScriptCommandIN4Data20StoryWaitWantedLevelEE8readDataEP11IStreamBase>:
  2feb7c:	b510      	push	{r4, lr}
  2feb7e:	3008      	adds	r0, #8
  2feb80:	f7ff ffbc 	bl	2feafc <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase>
  2feb84:	bd10      	pop	{r4, pc}
