/* _ZN14ScriptCommands15StoryWaitKilled6revertEv
 * ScriptCommands::StoryWaitKilled::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58307
 * Address: 0x002f2711  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58307
 * Status: analysis listing
 */

002f2710 <_ZN14ScriptCommands15StoryWaitKilled6revertEv>:
  2f2710:	b510      	push	{r4, lr}
  2f2712:	1c04      	adds	r4, r0, #0
  2f2714:	6941      	ldr	r1, [r0, #20]
  2f2716:	f7ff ffcf 	bl	2f26b8 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  2f271a:	69e1      	ldr	r1, [r4, #28]
  2f271c:	1c20      	adds	r0, r4, #0
  2f271e:	f7ff ffcb 	bl	2f26b8 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  2f2722:	6a61      	ldr	r1, [r4, #36]
  2f2724:	1c20      	adds	r0, r4, #0
  2f2726:	f7ff ffc7 	bl	2f26b8 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  2f272a:	6ae1      	ldr	r1, [r4, #44]
  2f272c:	1c20      	adds	r0, r4, #0
  2f272e:	f7ff ffc3 	bl	2f26b8 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  2f2732:	6b61      	ldr	r1, [r4, #52]
  2f2734:	1c20      	adds	r0, r4, #0
  2f2736:	f7ff ffbf 	bl	2f26b8 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>
  2f273a:	bd10      	pop	{r4, pc}
