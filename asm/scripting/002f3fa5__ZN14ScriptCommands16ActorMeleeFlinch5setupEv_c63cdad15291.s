/* _ZN14ScriptCommands16ActorMeleeFlinch5setupEv
 * ScriptCommands::ActorMeleeFlinch::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55530
 * Address: 0x002f3fa5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55530
 * Status: analysis listing
 */

002f3fa4 <_ZN14ScriptCommands16ActorMeleeFlinch5setupEv>:
  2f3fa4:	b510      	push	{r4, lr}
  2f3fa6:	1c03      	adds	r3, r0, #0
  2f3fa8:	6959      	ldr	r1, [r3, #20]
  2f3faa:	6840      	ldr	r0, [r0, #4]
  2f3fac:	f7f3 ff64 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3fb0:	f01a f88e 	bl	30e0d0 <_ZN9Character11meleeFlinchEv>
  2f3fb4:	bd10      	pop	{r4, pc}
