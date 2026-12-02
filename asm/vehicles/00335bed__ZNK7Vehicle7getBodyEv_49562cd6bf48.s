/* _ZNK7Vehicle7getBodyEv
 * Vehicle::getBody() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65691
 * Address: 0x00335bed  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65691
 * Status: analysis listing
 */

00335bec <_ZNK7Vehicle7getBodyEv>:
  335bec:	2394      	movs	r3, #148
  335bee:	009b      	lsls	r3, r3, #2
  335bf0:	58c0      	ldr	r0, [r0, r3]
  335bf2:	4770      	bx	lr
