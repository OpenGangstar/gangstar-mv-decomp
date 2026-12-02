/* _ZN4Boat11getSkinMeshEv
 * Boat::getSkinMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53784
 * Address: 0x00335d11  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53784
 * Status: analysis listing
 */

00335d10 <_ZN4Boat11getSkinMeshEv>:
  335d10:	239e      	movs	r3, #158
  335d12:	009b      	lsls	r3, r3, #2
  335d14:	58c0      	ldr	r0, [r0, r3]
  335d16:	4770      	bx	lr
