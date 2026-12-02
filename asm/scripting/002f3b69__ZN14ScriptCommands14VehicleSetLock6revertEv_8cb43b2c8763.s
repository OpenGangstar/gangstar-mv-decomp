/* _ZN14ScriptCommands14VehicleSetLock6revertEv
 * ScriptCommands::VehicleSetLock::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72504
 * Address: 0x002f3b69  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72504
 * Status: analysis listing
 */

002f3b68 <_ZN14ScriptCommands14VehicleSetLock6revertEv>:
  2f3b68:	b510      	push	{r4, lr}
  2f3b6a:	f015 f90d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3b6e:	2100      	movs	r1, #0
  2f3b70:	f013 f980 	bl	306e74 <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
  2f3b74:	bd10      	pop	{r4, pc}
