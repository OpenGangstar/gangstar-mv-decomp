/* _ZN14ScriptCommands14ActorMeleeKick5setupEv
 * ScriptCommands::ActorMeleeKick::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48253
 * Address: 0x002f3fb9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48253
 * Status: analysis listing
 */

002f3fb8 <_ZN14ScriptCommands14ActorMeleeKick5setupEv>:
  2f3fb8:	b510      	push	{r4, lr}
  2f3fba:	1c03      	adds	r3, r0, #0
  2f3fbc:	6959      	ldr	r1, [r3, #20]
  2f3fbe:	6840      	ldr	r0, [r0, #4]
  2f3fc0:	f7f3 ff5a 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3fc4:	f022 ff40 	bl	316e48 <_ZN9Character9meleeKickEv>
  2f3fc8:	bd10      	pop	{r4, pc}
