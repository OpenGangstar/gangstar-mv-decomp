/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight5setupEv
 * ScriptCommands::PlayerWaitForTargetInSniperSight::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59862
 * Address: 0x002f2349  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59862
 * Status: analysis listing
 */

002f2348 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight5setupEv>:
  2f2348:	b510      	push	{r4, lr}
  2f234a:	1c04      	adds	r4, r0, #0
  2f234c:	6961      	ldr	r1, [r4, #20]
  2f234e:	6840      	ldr	r0, [r0, #4]
  2f2350:	f7f5 fd92 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2354:	2100      	movs	r1, #0
  2f2356:	61a0      	str	r0, [r4, #24]
  2f2358:	f7af fcba 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f235c:	69a0      	ldr	r0, [r4, #24]
  2f235e:	2101      	movs	r1, #1
  2f2360:	2201      	movs	r2, #1
  2f2362:	f7c4 faeb 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f2366:	bd10      	pop	{r4, pc}
