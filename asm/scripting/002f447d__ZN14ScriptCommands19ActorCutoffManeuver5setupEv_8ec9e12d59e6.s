/* _ZN14ScriptCommands19ActorCutoffManeuver5setupEv
 * ScriptCommands::ActorCutoffManeuver::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57802
 * Address: 0x002f447d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57802
 * Status: analysis listing
 */

002f447c <_ZN14ScriptCommands19ActorCutoffManeuver5setupEv>:
  2f447c:	b510      	push	{r4, lr}
  2f447e:	1c03      	adds	r3, r0, #0
  2f4480:	6959      	ldr	r1, [r3, #20]
  2f4482:	6840      	ldr	r0, [r0, #4]
  2f4484:	f7f3 fcf8 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f4488:	f017 ff52 	bl	30c330 <_ZN9Character14cutoffManeuverEv>
  2f448c:	bd10      	pop	{r4, pc}
