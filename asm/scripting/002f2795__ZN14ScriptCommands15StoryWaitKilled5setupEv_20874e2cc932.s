/* _ZN14ScriptCommands15StoryWaitKilled5setupEv
 * ScriptCommands::StoryWaitKilled::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68623
 * Address: 0x002f2795  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68623
 * Status: analysis listing
 */

002f2794 <_ZN14ScriptCommands15StoryWaitKilled5setupEv>:
  2f2794:	b510      	push	{r4, lr}
  2f2796:	1c04      	adds	r4, r0, #0
  2f2798:	6941      	ldr	r1, [r0, #20]
  2f279a:	f7ff ffcf 	bl	2f273c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc>
  2f279e:	69e1      	ldr	r1, [r4, #28]
  2f27a0:	1c20      	adds	r0, r4, #0
  2f27a2:	f7ff ffcb 	bl	2f273c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc>
  2f27a6:	6a61      	ldr	r1, [r4, #36]
  2f27a8:	1c20      	adds	r0, r4, #0
  2f27aa:	f7ff ffc7 	bl	2f273c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc>
  2f27ae:	6ae1      	ldr	r1, [r4, #44]
  2f27b0:	1c20      	adds	r0, r4, #0
  2f27b2:	f7ff ffc3 	bl	2f273c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc>
  2f27b6:	6b61      	ldr	r1, [r4, #52]
  2f27b8:	1c20      	adds	r0, r4, #0
  2f27ba:	f7ff ffbf 	bl	2f273c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc>
  2f27be:	bd10      	pop	{r4, pc}
