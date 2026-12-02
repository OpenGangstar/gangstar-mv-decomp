/* _ZNK9Character15getCameraOffsetEv
 * Character::getCameraOffset() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66059
 * Address: 0x0030bfcd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66059
 * Status: analysis listing
 */

0030bfcc <_ZNK9Character15getCameraOffsetEv>:
  30bfcc:	23a1      	movs	r3, #161
  30bfce:	00db      	lsls	r3, r3, #3
  30bfd0:	18c0      	adds	r0, r0, r3
  30bfd2:	4770      	bx	lr
