/* _ZN13ScriptCommandIN4Data20StoryLockWantedLevelEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryLockWantedLevel>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63371
 * Address: 0x002fec3d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63371
 * Status: analysis listing
 */

002fec3c <_ZN13ScriptCommandIN4Data20StoryLockWantedLevelEE8readDataEP11IStreamBase>:
  2fec3c:	b510      	push	{r4, lr}
  2fec3e:	3008      	adds	r0, #8
  2fec40:	f7ff ffa2 	bl	2feb88 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase>
  2fec44:	bd10      	pop	{r4, pc}
