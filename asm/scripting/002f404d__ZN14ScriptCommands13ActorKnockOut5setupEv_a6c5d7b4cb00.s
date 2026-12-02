/* _ZN14ScriptCommands13ActorKnockOut5setupEv
 * ScriptCommands::ActorKnockOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57045
 * Address: 0x002f404d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57045
 * Status: analysis listing
 */

002f404c <_ZN14ScriptCommands13ActorKnockOut5setupEv>:
  2f404c:	b510      	push	{r4, lr}
  2f404e:	6843      	ldr	r3, [r0, #4]
  2f4050:	6958      	ldr	r0, [r3, #20]
  2f4052:	f01a f97b 	bl	30e34c <_ZN9Character8knockOutEv>
  2f4056:	bd10      	pop	{r4, pc}
