/* _ZNK7Vehicle16getTurnIntensityEv
 * Vehicle::getTurnIntensity() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61166
 * Address: 0x00335c35  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61166
 * Status: analysis listing
 */

00335c34 <_ZNK7Vehicle16getTurnIntensityEv>:
  335c34:	23bc      	movs	r3, #188
  335c36:	005b      	lsls	r3, r3, #1
  335c38:	58c0      	ldr	r0, [r0, r3]
  335c3a:	4770      	bx	lr
