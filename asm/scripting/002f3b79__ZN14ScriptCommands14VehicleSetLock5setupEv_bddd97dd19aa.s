/* _ZN14ScriptCommands14VehicleSetLock5setupEv
 * ScriptCommands::VehicleSetLock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54504
 * Address: 0x002f3b79  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54504
 * Status: analysis listing
 */

002f3b78 <_ZN14ScriptCommands14VehicleSetLock5setupEv>:
  2f3b78:	b510      	push	{r4, lr}
  2f3b7a:	7c03      	ldrb	r3, [r0, #16]
  2f3b7c:	2b00      	cmp	r3, #0
  2f3b7e:	d105      	bne.n	2f3b8c <_ZN14ScriptCommands14VehicleSetLock5setupEv+0x14>
  2f3b80:	f015 f902 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3b84:	2100      	movs	r1, #0
  2f3b86:	f013 f975 	bl	306e74 <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
  2f3b8a:	bd10      	pop	{r4, pc}
  2f3b8c:	6843      	ldr	r3, [r0, #4]
  2f3b8e:	6981      	ldr	r1, [r0, #24]
  2f3b90:	1c18      	adds	r0, r3, #0
  2f3b92:	f7f4 f971 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3b96:	1c04      	adds	r4, r0, #0
  2f3b98:	f015 f8f6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3b9c:	1c21      	adds	r1, r4, #0
  2f3b9e:	f013 f969 	bl	306e74 <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
  2f3ba2:	e7f2      	b.n	2f3b8a <_ZN14ScriptCommands14VehicleSetLock5setupEv+0x12>
