/* _ZN14ScriptCommands17ActorBumpManeuver5setupEv
 * ScriptCommands::ActorBumpManeuver::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65971
 * Address: 0x002f4469  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65971
 * Status: analysis listing
 */

002f4468 <_ZN14ScriptCommands17ActorBumpManeuver5setupEv>:
  2f4468:	b510      	push	{r4, lr}
  2f446a:	1c03      	adds	r3, r0, #0
  2f446c:	6959      	ldr	r1, [r3, #20]
  2f446e:	6840      	ldr	r0, [r0, #4]
  2f4470:	f7f3 fd02 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f4474:	f017 ff36 	bl	30c2e4 <_ZN9Character12bumpManeuverEv>
  2f4478:	bd10      	pop	{r4, pc}
