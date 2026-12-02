/* _ZN14ScriptCommands15StoryWaitStolen6revertEv
 * ScriptCommands::StoryWaitStolen::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61407
 * Address: 0x002f2229  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61407
 * Status: analysis listing
 */

002f2228 <_ZN14ScriptCommands15StoryWaitStolen6revertEv>:
  2f2228:	b510      	push	{r4, lr}
  2f222a:	1c03      	adds	r3, r0, #0
  2f222c:	6959      	ldr	r1, [r3, #20]
  2f222e:	6840      	ldr	r0, [r0, #4]
  2f2230:	f7f5 fe22 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2234:	2101      	movs	r1, #1
  2f2236:	1c04      	adds	r4, r0, #0
  2f2238:	4249      	negs	r1, r1
  2f223a:	f7af fd49 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f223e:	1c20      	adds	r0, r4, #0
  2f2240:	2100      	movs	r1, #0
  2f2242:	2201      	movs	r2, #1
  2f2244:	f7c4 fb7a 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f2248:	bd10      	pop	{r4, pc}
