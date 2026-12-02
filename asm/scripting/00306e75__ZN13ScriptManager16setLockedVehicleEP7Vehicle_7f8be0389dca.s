/* _ZN13ScriptManager16setLockedVehicleEP7Vehicle
 * ScriptManager::setLockedVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65917
 * Address: 0x00306e75  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65917
 * Status: analysis listing
 */

00306e74 <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>:
  306e74:	23ca      	movs	r3, #202
  306e76:	009b      	lsls	r3, r3, #2
  306e78:	50c1      	str	r1, [r0, r3]
  306e7a:	23cb      	movs	r3, #203
  306e7c:	009b      	lsls	r3, r3, #2
  306e7e:	2200      	movs	r2, #0
  306e80:	54c2      	strb	r2, [r0, r3]
  306e82:	4770      	bx	lr
