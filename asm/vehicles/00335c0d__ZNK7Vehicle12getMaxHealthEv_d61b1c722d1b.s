/* _ZNK7Vehicle12getMaxHealthEv
 * Vehicle::getMaxHealth() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63987
 * Address: 0x00335c0d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63987
 * Status: analysis listing
 */

00335c0c <_ZNK7Vehicle12getMaxHealthEv>:
  335c0c:	23e6      	movs	r3, #230
  335c0e:	009b      	lsls	r3, r3, #2
  335c10:	58c0      	ldr	r0, [r0, r3]
  335c12:	4770      	bx	lr
