/* _ZN14ScriptCommands20StoryLockWantedLevel6revertEv
 * ScriptCommands::StoryLockWantedLevel::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54608
 * Address: 0x002f2915  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54608
 * Status: analysis listing
 */

002f2914 <_ZN14ScriptCommands20StoryLockWantedLevel6revertEv>:
  2f2914:	b510      	push	{r4, lr}
  2f2916:	1c04      	adds	r4, r0, #0
  2f2918:	f016 fa36 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f291c:	69a1      	ldr	r1, [r4, #24]
  2f291e:	6962      	ldr	r2, [r4, #20]
  2f2920:	2300      	movs	r3, #0
  2f2922:	f014 fcc7 	bl	3072b4 <_ZN13ScriptManager15lockWantedLevelEiib>
  2f2926:	bd10      	pop	{r4, pc}
