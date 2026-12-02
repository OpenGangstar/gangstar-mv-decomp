/* _ZN14ScriptCommands17ActorCorrectCrash5setupEv
 * ScriptCommands::ActorCorrectCrash::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57178
 * Address: 0x002f44b9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57178
 * Status: analysis listing
 */

002f44b8 <_ZN14ScriptCommands17ActorCorrectCrash5setupEv>:
  2f44b8:	b510      	push	{r4, lr}
  2f44ba:	1c03      	adds	r3, r0, #0
  2f44bc:	6959      	ldr	r1, [r3, #20]
  2f44be:	6840      	ldr	r0, [r0, #4]
  2f44c0:	f7f3 fcda 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f44c4:	f01f fd6c 	bl	313fa0 <_ZN9Character12correctCrashEv>
  2f44c8:	bd10      	pop	{r4, pc}
