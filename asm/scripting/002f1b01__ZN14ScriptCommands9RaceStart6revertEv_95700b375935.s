/* _ZN14ScriptCommands9RaceStart6revertEv
 * ScriptCommands::RaceStart::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67276
 * Address: 0x002f1b01  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67276
 * Status: analysis listing
 */

002f1b00 <_ZN14ScriptCommands9RaceStart6revertEv>:
  2f1b00:	b510      	push	{r4, lr}
  2f1b02:	f7dc f929 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f1b06:	6880      	ldr	r0, [r0, #8]
  2f1b08:	f7f5 fb28 	bl	2e715c <_ZN4Race5resetEv>
  2f1b0c:	bd10      	pop	{r4, pc}
