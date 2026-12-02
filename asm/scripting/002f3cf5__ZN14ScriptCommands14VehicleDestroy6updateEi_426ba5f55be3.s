/* _ZN14ScriptCommands14VehicleDestroy6updateEi
 * ScriptCommands::VehicleDestroy::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63425
 * Address: 0x002f3cf5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63425
 * Status: analysis listing
 */

002f3cf4 <_ZN14ScriptCommands14VehicleDestroy6updateEi>:
  2f3cf4:	b510      	push	{r4, lr}
  2f3cf6:	6843      	ldr	r3, [r0, #4]
  2f3cf8:	2101      	movs	r1, #1
  2f3cfa:	2201      	movs	r2, #1
  2f3cfc:	6958      	ldr	r0, [r3, #20]
  2f3cfe:	f05b fb8f 	bl	34f420 <_ZN7Vehicle7explodeEbb>
  2f3d02:	2001      	movs	r0, #1
  2f3d04:	bd10      	pop	{r4, pc}
