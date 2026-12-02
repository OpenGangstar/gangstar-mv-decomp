/* _ZN14ScriptCommands15StoryWaitBeaten5setupEv
 * ScriptCommands::StoryWaitBeaten::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53531
 * Address: 0x002f2819  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53531
 * Status: analysis listing
 */

002f2818 <_ZN14ScriptCommands15StoryWaitBeaten5setupEv>:
  2f2818:	b510      	push	{r4, lr}
  2f281a:	1c04      	adds	r4, r0, #0
  2f281c:	6941      	ldr	r1, [r0, #20]
  2f281e:	f7ff ffcf 	bl	2f27c0 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  2f2822:	69e1      	ldr	r1, [r4, #28]
  2f2824:	1c20      	adds	r0, r4, #0
  2f2826:	f7ff ffcb 	bl	2f27c0 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  2f282a:	6a61      	ldr	r1, [r4, #36]
  2f282c:	1c20      	adds	r0, r4, #0
  2f282e:	f7ff ffc7 	bl	2f27c0 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  2f2832:	6ae1      	ldr	r1, [r4, #44]
  2f2834:	1c20      	adds	r0, r4, #0
  2f2836:	f7ff ffc3 	bl	2f27c0 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  2f283a:	6b61      	ldr	r1, [r4, #52]
  2f283c:	1c20      	adds	r0, r4, #0
  2f283e:	f7ff ffbf 	bl	2f27c0 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  2f2842:	bd10      	pop	{r4, pc}
