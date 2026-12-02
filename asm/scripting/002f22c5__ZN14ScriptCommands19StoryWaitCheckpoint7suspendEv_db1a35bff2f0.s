/* _ZN14ScriptCommands19StoryWaitCheckpoint7suspendEv
 * ScriptCommands::StoryWaitCheckpoint::suspend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56802
 * Address: 0x002f22c5  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56802
 * Status: analysis listing
 */

002f22c4 <_ZN14ScriptCommands19StoryWaitCheckpoint7suspendEv>:
  2f22c4:	b510      	push	{r4, lr}
  2f22c6:	1c03      	adds	r3, r0, #0
  2f22c8:	6959      	ldr	r1, [r3, #20]
  2f22ca:	6840      	ldr	r0, [r0, #4]
  2f22cc:	f7f5 fdd4 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f22d0:	2100      	movs	r1, #0
  2f22d2:	1c04      	adds	r4, r0, #0
  2f22d4:	2201      	movs	r2, #1
  2f22d6:	f7c4 fb31 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f22da:	6822      	ldr	r2, [r4, #0]
  2f22dc:	23ac      	movs	r3, #172
  2f22de:	1c20      	adds	r0, r4, #0
  2f22e0:	58d3      	ldr	r3, [r2, r3]
  2f22e2:	4798      	blx	r3
  2f22e4:	bd10      	pop	{r4, pc}
