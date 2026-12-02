/* _ZN14ScriptCommands20ActorDriveRecklessly5setupEv
 * ScriptCommands::ActorDriveRecklessly::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46013
 * Address: 0x002f3c21  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46013
 * Status: analysis listing
 */

002f3c20 <_ZN14ScriptCommands20ActorDriveRecklessly5setupEv>:
  2f3c20:	b510      	push	{r4, lr}
  2f3c22:	1c04      	adds	r4, r0, #0
  2f3c24:	69a1      	ldr	r1, [r4, #24]
  2f3c26:	6840      	ldr	r0, [r0, #4]
  2f3c28:	f7f4 f926 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3c2c:	7c21      	ldrb	r1, [r4, #16]
  2f3c2e:	f01b fe91 	bl	30f954 <_ZN9Character18setDriveRecklesslyEb>
  2f3c32:	bd10      	pop	{r4, pc}
