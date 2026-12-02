/* _ZN14ScriptCommands14VehicleDestroy4skipEv
 * ScriptCommands::VehicleDestroy::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71257
 * Address: 0x002f3ce5  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71257
 * Status: analysis listing
 */

002f3ce4 <_ZN14ScriptCommands14VehicleDestroy4skipEv>:
  2f3ce4:	b510      	push	{r4, lr}
  2f3ce6:	6843      	ldr	r3, [r0, #4]
  2f3ce8:	2100      	movs	r1, #0
  2f3cea:	2200      	movs	r2, #0
  2f3cec:	6958      	ldr	r0, [r3, #20]
  2f3cee:	f05b fb97 	bl	34f420 <_ZN7Vehicle7explodeEbb>
  2f3cf2:	bd10      	pop	{r4, pc}
