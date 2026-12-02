/* _ZN14ScriptCommands15StoryRemAllFail5setupEv
 * ScriptCommands::StoryRemAllFail::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68378
 * Address: 0x002f2909  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68378
 * Status: analysis listing
 */

002f2908 <_ZN14ScriptCommands15StoryRemAllFail5setupEv>:
  2f2908:	b510      	push	{r4, lr}
  2f290a:	f7db fa25 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f290e:	f7db fddd 	bl	2ce4cc <_ZN12StoryManager19clearFailConditionsEv>
  2f2912:	bd10      	pop	{r4, pc}
