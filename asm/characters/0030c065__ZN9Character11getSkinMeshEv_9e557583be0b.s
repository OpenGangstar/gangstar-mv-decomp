/* _ZN9Character11getSkinMeshEv
 * Character::getSkinMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65249
 * Address: 0x0030c065  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65249
 * Status: analysis listing
 */

0030c064 <_ZN9Character11getSkinMeshEv>:
  30c064:	23bb      	movs	r3, #187
  30c066:	009b      	lsls	r3, r3, #2
  30c068:	58c0      	ldr	r0, [r0, r3]
  30c06a:	4770      	bx	lr
