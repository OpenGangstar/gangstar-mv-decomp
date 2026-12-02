/* _ZN14ScriptCommands15StoryWaitStolen4skipEv
 * ScriptCommands::StoryWaitStolen::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66141
 * Address: 0x002f224d  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66141
 * Status: analysis listing
 */

002f224c <_ZN14ScriptCommands15StoryWaitStolen4skipEv>:
  2f224c:	b510      	push	{r4, lr}
  2f224e:	6843      	ldr	r3, [r0, #4]
  2f2250:	2100      	movs	r1, #0
  2f2252:	2201      	movs	r2, #1
  2f2254:	6958      	ldr	r0, [r3, #20]
  2f2256:	f7c4 fb71 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f225a:	bd10      	pop	{r4, pc}
