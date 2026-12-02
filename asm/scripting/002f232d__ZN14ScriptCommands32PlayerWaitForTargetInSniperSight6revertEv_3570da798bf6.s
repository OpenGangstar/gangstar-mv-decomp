/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6revertEv
 * ScriptCommands::PlayerWaitForTargetInSniperSight::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69372
 * Address: 0x002f232d  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69372
 * Status: analysis listing
 */

002f232c <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6revertEv>:
  2f232c:	b510      	push	{r4, lr}
  2f232e:	2101      	movs	r1, #1
  2f2330:	1c04      	adds	r4, r0, #0
  2f2332:	4249      	negs	r1, r1
  2f2334:	6980      	ldr	r0, [r0, #24]
  2f2336:	f7af fccb 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f233a:	69a0      	ldr	r0, [r4, #24]
  2f233c:	2100      	movs	r1, #0
  2f233e:	2201      	movs	r2, #1
  2f2340:	f7c4 fafc 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f2344:	bd10      	pop	{r4, pc}
