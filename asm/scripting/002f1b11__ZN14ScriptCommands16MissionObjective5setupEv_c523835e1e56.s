/* _ZN14ScriptCommands16MissionObjective5setupEv
 * ScriptCommands::MissionObjective::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46696
 * Address: 0x002f1b11  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46696
 * Status: analysis listing
 */

002f1b10 <_ZN14ScriptCommands16MissionObjective5setupEv>:
  2f1b10:	b510      	push	{r4, lr}
  2f1b12:	1c04      	adds	r4, r0, #0
  2f1b14:	f7dc f920 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f1b18:	6921      	ldr	r1, [r4, #16]
  2f1b1a:	2200      	movs	r2, #0
  2f1b1c:	f7dc fa38 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  2f1b20:	bd10      	pop	{r4, pc}
