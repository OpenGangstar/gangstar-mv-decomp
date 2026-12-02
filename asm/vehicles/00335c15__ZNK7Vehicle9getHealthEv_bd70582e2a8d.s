/* _ZNK7Vehicle9getHealthEv
 * Vehicle::getHealth() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70997
 * Address: 0x00335c15  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70997
 * Status: analysis listing
 */

00335c14 <_ZNK7Vehicle9getHealthEv>:
  335c14:	23e7      	movs	r3, #231
  335c16:	009b      	lsls	r3, r3, #2
  335c18:	58c0      	ldr	r0, [r0, r3]
  335c1a:	4770      	bx	lr
