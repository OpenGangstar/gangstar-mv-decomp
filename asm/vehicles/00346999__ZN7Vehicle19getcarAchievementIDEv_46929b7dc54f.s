/* _ZN7Vehicle19getcarAchievementIDEv
 * Vehicle::getcarAchievementID()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47270
 * Address: 0x00346999  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47270
 * Status: analysis listing
 */

00346998 <_ZN7Vehicle19getcarAchievementIDEv>:
  346998:	23e8      	movs	r3, #232
  34699a:	009b      	lsls	r3, r3, #2
  34699c:	58c0      	ldr	r0, [r0, r3]
  34699e:	4770      	bx	lr
