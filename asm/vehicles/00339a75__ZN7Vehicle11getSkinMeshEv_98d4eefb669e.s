/* _ZN7Vehicle11getSkinMeshEv
 * Vehicle::getSkinMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63797
 * Address: 0x00339a75  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63797
 * Status: analysis listing
 */

00339a74 <_ZN7Vehicle11getSkinMeshEv>:
  339a74:	23b0      	movs	r3, #176
  339a76:	005b      	lsls	r3, r3, #1
  339a78:	58c0      	ldr	r0, [r0, r3]
  339a7a:	4770      	bx	lr
