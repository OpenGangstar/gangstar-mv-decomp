/* _ZNK7Vehicle6isDeadEv
 * Vehicle::isDead() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46608
 * Address: 0x00335c1d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46608
 * Status: analysis listing
 */

00335c1c <_ZNK7Vehicle6isDeadEv>:
  335c1c:	23e7      	movs	r3, #231
  335c1e:	009b      	lsls	r3, r3, #2
  335c20:	58c3      	ldr	r3, [r0, r3]
  335c22:	1e58      	subs	r0, r3, #1
  335c24:	4303      	orrs	r3, r0
  335c26:	0fd8      	lsrs	r0, r3, #31
  335c28:	4770      	bx	lr
