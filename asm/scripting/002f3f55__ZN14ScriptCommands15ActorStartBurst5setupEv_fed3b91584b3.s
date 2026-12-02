/* _ZN14ScriptCommands15ActorStartBurst5setupEv
 * ScriptCommands::ActorStartBurst::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52761
 * Address: 0x002f3f55  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52761
 * Status: analysis listing
 */

002f3f54 <_ZN14ScriptCommands15ActorStartBurst5setupEv>:
  2f3f54:	b510      	push	{r4, lr}
  2f3f56:	1c03      	adds	r3, r0, #0
  2f3f58:	6959      	ldr	r1, [r3, #20]
  2f3f5a:	6840      	ldr	r0, [r0, #4]
  2f3f5c:	f7f3 ff8c 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3f60:	f019 fbc0 	bl	30d6e4 <_ZN9Character10startBurstEv>
  2f3f64:	bd10      	pop	{r4, pc}
