/* _ZN14ScriptCommands20StoryLockWantedLevel5setupEv
 * ScriptCommands::StoryLockWantedLevel::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69928
 * Address: 0x002f2929  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69928
 * Status: analysis listing
 */

002f2928 <_ZN14ScriptCommands20StoryLockWantedLevel5setupEv>:
  2f2928:	b510      	push	{r4, lr}
  2f292a:	1c04      	adds	r4, r0, #0
  2f292c:	f016 fa2c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f2930:	69a1      	ldr	r1, [r4, #24]
  2f2932:	6962      	ldr	r2, [r4, #20]
  2f2934:	7c23      	ldrb	r3, [r4, #16]
  2f2936:	f014 fcbd 	bl	3072b4 <_ZN13ScriptManager15lockWantedLevelEiib>
  2f293a:	bd10      	pop	{r4, pc}
