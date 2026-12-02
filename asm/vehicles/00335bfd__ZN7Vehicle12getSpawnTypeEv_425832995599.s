/* _ZN7Vehicle12getSpawnTypeEv
 * Vehicle::getSpawnType()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55818
 * Address: 0x00335bfd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55818
 * Status: analysis listing
 */

00335bfc <_ZN7Vehicle12getSpawnTypeEv>:
  335bfc:	23aa      	movs	r3, #170
  335bfe:	009b      	lsls	r3, r3, #2
  335c00:	58c0      	ldr	r0, [r0, r3]
  335c02:	4770      	bx	lr
