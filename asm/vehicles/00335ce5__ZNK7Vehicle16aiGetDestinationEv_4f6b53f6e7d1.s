/* _ZNK7Vehicle16aiGetDestinationEv
 * Vehicle::aiGetDestination() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59777
 * Address: 0x00335ce5  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59777
 * Status: analysis listing
 */

00335ce4 <_ZNK7Vehicle16aiGetDestinationEv>:
  335ce4:	2388      	movs	r3, #136
  335ce6:	009b      	lsls	r3, r3, #2
  335ce8:	58c0      	ldr	r0, [r0, r3]
  335cea:	4770      	bx	lr
