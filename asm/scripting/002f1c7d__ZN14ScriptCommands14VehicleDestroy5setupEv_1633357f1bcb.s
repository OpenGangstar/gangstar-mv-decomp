/* _ZN14ScriptCommands14VehicleDestroy5setupEv
 * ScriptCommands::VehicleDestroy::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66956
 * Address: 0x002f1c7d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66956
 * Status: analysis listing
 */

002f1c7c <_ZN14ScriptCommands14VehicleDestroy5setupEv>:
  2f1c7c:	b510      	push	{r4, lr}
  2f1c7e:	1c04      	adds	r4, r0, #0
  2f1c80:	6961      	ldr	r1, [r4, #20]
  2f1c82:	6840      	ldr	r0, [r0, #4]
  2f1c84:	f7f6 f8f8 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1c88:	6863      	ldr	r3, [r4, #4]
  2f1c8a:	6158      	str	r0, [r3, #20]
  2f1c8c:	bd10      	pop	{r4, pc}
