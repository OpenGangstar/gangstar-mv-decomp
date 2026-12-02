/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6revertEv
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61443
 * Address: 0x002f2141  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61443
 * Status: analysis listing
 */

002f2140 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6revertEv>:
  2f2140:	b510      	push	{r4, lr}
  2f2142:	2000      	movs	r0, #0
  2f2144:	f03a f980 	bl	32c448 <_ZN9SpawnZone16SetChasedVehicleEP7Vehicle>
  2f2148:	bd10      	pop	{r4, pc}
