/* _ZN14ScriptCommands25ActorSteerTowardDeepWater5setupEv
 * ScriptCommands::ActorSteerTowardDeepWater::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58729
 * Address: 0x002f4525  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58729
 * Status: analysis listing
 */

002f4524 <_ZN14ScriptCommands25ActorSteerTowardDeepWater5setupEv>:
  2f4524:	b510      	push	{r4, lr}
  2f4526:	6843      	ldr	r3, [r0, #4]
  2f4528:	6958      	ldr	r0, [r3, #20]
  2f452a:	f01b fa69 	bl	30fa00 <_ZN9Character20steerTowardDeepWaterEv>
  2f452e:	bd10      	pop	{r4, pc}
