/* _ZN14ScriptCommands17ActorStopShooting5setupEv
 * ScriptCommands::ActorStopShooting::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52143
 * Address: 0x002f3f69  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52143
 * Status: analysis listing
 */

002f3f68 <_ZN14ScriptCommands17ActorStopShooting5setupEv>:
  2f3f68:	b510      	push	{r4, lr}
  2f3f6a:	1c03      	adds	r3, r0, #0
  2f3f6c:	6959      	ldr	r1, [r3, #20]
  2f3f6e:	6840      	ldr	r0, [r0, #4]
  2f3f70:	f7f3 ff82 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3f74:	f01b f910 	bl	30f198 <_ZN9Character12stopShootingEv>
  2f3f78:	bd10      	pop	{r4, pc}
