/* _ZN14ScriptCommands11TutorialPop5setupEv
 * ScriptCommands::TutorialPop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70502
 * Address: 0x002fa7a9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70502
 * Status: analysis listing
 */

002fa7a8 <_ZN14ScriptCommands11TutorialPop5setupEv>:
  2fa7a8:	b510      	push	{r4, lr}
  2fa7aa:	1c04      	adds	r4, r0, #0
  2fa7ac:	f7d3 fad4 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fa7b0:	6803      	ldr	r3, [r0, #0]
  2fa7b2:	07da      	lsls	r2, r3, #31
  2fa7b4:	d509      	bpl.n	2fa7ca <_ZN14ScriptCommands11TutorialPop5setupEv+0x22>
  2fa7b6:	f05b fb91 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fa7ba:	6961      	ldr	r1, [r4, #20]
  2fa7bc:	6922      	ldr	r2, [r4, #16]
  2fa7be:	f05a f88b 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  2fa7c2:	f78a fc09 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2fa7c6:	f7cf fbd1 	bl	2c9f6c <_ZN12StateMachine9pushStateI18GSBlockingTutorialEEPT_v>
  2fa7ca:	bd10      	pop	{r4, pc}
