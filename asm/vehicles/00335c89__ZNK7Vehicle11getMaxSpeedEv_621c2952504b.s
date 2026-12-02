/* _ZNK7Vehicle11getMaxSpeedEv
 * Vehicle::getMaxSpeed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64578
 * Address: 0x00335c89  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64578
 * Status: analysis listing
 */

00335c88 <_ZNK7Vehicle11getMaxSpeedEv>:
  335c88:	23a8      	movs	r3, #168
  335c8a:	009b      	lsls	r3, r3, #2
  335c8c:	58c0      	ldr	r0, [r0, r3]
  335c8e:	4770      	bx	lr
