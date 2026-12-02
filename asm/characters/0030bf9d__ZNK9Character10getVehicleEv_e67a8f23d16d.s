/* _ZNK9Character10getVehicleEv
 * Character::getVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69962
 * Address: 0x0030bf9d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69962
 * Status: analysis listing
 */

0030bf9c <_ZNK9Character10getVehicleEv>:
  30bf9c:	23ab      	movs	r3, #171
  30bf9e:	00db      	lsls	r3, r3, #3
  30bfa0:	58c0      	ldr	r0, [r0, r3]
  30bfa2:	4770      	bx	lr
