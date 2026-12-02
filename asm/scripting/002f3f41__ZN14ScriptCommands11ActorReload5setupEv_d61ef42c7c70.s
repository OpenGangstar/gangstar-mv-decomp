/* _ZN14ScriptCommands11ActorReload5setupEv
 * ScriptCommands::ActorReload::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58323
 * Address: 0x002f3f41  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58323
 * Status: analysis listing
 */

002f3f40 <_ZN14ScriptCommands11ActorReload5setupEv>:
  2f3f40:	b510      	push	{r4, lr}
  2f3f42:	1c03      	adds	r3, r0, #0
  2f3f44:	6959      	ldr	r1, [r3, #20]
  2f3f46:	6840      	ldr	r0, [r0, #4]
  2f3f48:	f7f3 ff96 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3f4c:	f022 fdf0 	bl	316b30 <_ZN9Character12reloadWeaponEv>
  2f3f50:	bd10      	pop	{r4, pc}
