/* _ZN14ScriptCommands10ActorShoot5setupEv
 * ScriptCommands::ActorShoot::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55851
 * Address: 0x002f3f7d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55851
 * Status: analysis listing
 */

002f3f7c <_ZN14ScriptCommands10ActorShoot5setupEv>:
  2f3f7c:	b510      	push	{r4, lr}
  2f3f7e:	1c03      	adds	r3, r0, #0
  2f3f80:	6959      	ldr	r1, [r3, #20]
  2f3f82:	6840      	ldr	r0, [r0, #4]
  2f3f84:	f7f3 ff78 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3f88:	2101      	movs	r1, #1
  2f3f8a:	f024 f829 	bl	317fe0 <_ZN9Character9useWeaponEb>
  2f3f8e:	bd10      	pop	{r4, pc}
