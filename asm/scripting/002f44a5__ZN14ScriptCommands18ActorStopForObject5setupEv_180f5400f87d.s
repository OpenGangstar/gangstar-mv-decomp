/* _ZN14ScriptCommands18ActorStopForObject5setupEv
 * ScriptCommands::ActorStopForObject::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50357
 * Address: 0x002f44a5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50357
 * Status: analysis listing
 */

002f44a4 <_ZN14ScriptCommands18ActorStopForObject5setupEv>:
  2f44a4:	b510      	push	{r4, lr}
  2f44a6:	1c03      	adds	r3, r0, #0
  2f44a8:	6959      	ldr	r1, [r3, #20]
  2f44aa:	6840      	ldr	r0, [r0, #4]
  2f44ac:	f7f3 fce4 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f44b0:	f018 fa0a 	bl	30c8c8 <_ZN9Character13stopForObjectEv>
  2f44b4:	bd10      	pop	{r4, pc}
