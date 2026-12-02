/* _ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv
 * ScriptCommands::StoryWaitCheckpoint::resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49571
 * Address: 0x002f22a1  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49571
 * Status: analysis listing
 */

002f22a0 <_ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv>:
  2f22a0:	b510      	push	{r4, lr}
  2f22a2:	1c03      	adds	r3, r0, #0
  2f22a4:	6959      	ldr	r1, [r3, #20]
  2f22a6:	6840      	ldr	r0, [r0, #4]
  2f22a8:	f7f5 fde6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f22ac:	2101      	movs	r1, #1
  2f22ae:	1c04      	adds	r4, r0, #0
  2f22b0:	2201      	movs	r2, #1
  2f22b2:	f7c4 fb43 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f22b6:	6822      	ldr	r2, [r4, #0]
  2f22b8:	23a8      	movs	r3, #168
  2f22ba:	1c20      	adds	r0, r4, #0
  2f22bc:	58d3      	ldr	r3, [r2, r3]
  2f22be:	4798      	blx	r3
  2f22c0:	bd10      	pop	{r4, pc}
