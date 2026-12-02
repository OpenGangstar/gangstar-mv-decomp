/* _ZN14ScriptCommands16ActorRaiseWeapon5setupEv
 * ScriptCommands::ActorRaiseWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57687
 * Address: 0x002f3fe1  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57687
 * Status: analysis listing
 */

002f3fe0 <_ZN14ScriptCommands16ActorRaiseWeapon5setupEv>:
  2f3fe0:	b510      	push	{r4, lr}
  2f3fe2:	1c03      	adds	r3, r0, #0
  2f3fe4:	6959      	ldr	r1, [r3, #20]
  2f3fe6:	6840      	ldr	r0, [r0, #4]
  2f3fe8:	f7f3 ff46 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3fec:	f024 ff54 	bl	318e98 <_ZN9Character10drawWeaponEv>
  2f3ff0:	bd10      	pop	{r4, pc}
