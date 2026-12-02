/* _ZN14ScriptCommands16ActorPitManeuver5setupEv
 * ScriptCommands::ActorPitManeuver::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58138
 * Address: 0x002f4491  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58138
 * Status: analysis listing
 */

002f4490 <_ZN14ScriptCommands16ActorPitManeuver5setupEv>:
  2f4490:	b510      	push	{r4, lr}
  2f4492:	1c03      	adds	r3, r0, #0
  2f4494:	6959      	ldr	r1, [r3, #20]
  2f4496:	6840      	ldr	r0, [r0, #4]
  2f4498:	f7f3 fcee 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f449c:	f017 fe9a 	bl	30c1d4 <_ZN9Character11pitManeuverEv>
  2f44a0:	bd10      	pop	{r4, pc}
