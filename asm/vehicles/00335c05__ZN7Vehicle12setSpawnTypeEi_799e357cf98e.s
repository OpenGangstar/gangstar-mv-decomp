/* _ZN7Vehicle12setSpawnTypeEi
 * Vehicle::setSpawnType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63862
 * Address: 0x00335c05  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63862
 * Status: analysis listing
 */

00335c04 <_ZN7Vehicle12setSpawnTypeEi>:
  335c04:	23aa      	movs	r3, #170
  335c06:	009b      	lsls	r3, r3, #2
  335c08:	50c1      	str	r1, [r0, r3]
  335c0a:	4770      	bx	lr
