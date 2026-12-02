/* _ZN7Vehicle16aiSetDestinationEP11LevelObject
 * Vehicle::aiSetDestination(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66496
 * Address: 0x00335cdd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66496
 * Status: analysis listing
 */

00335cdc <_ZN7Vehicle16aiSetDestinationEP11LevelObject>:
  335cdc:	2388      	movs	r3, #136
  335cde:	009b      	lsls	r3, r3, #2
  335ce0:	50c1      	str	r1, [r0, r3]
  335ce2:	4770      	bx	lr
