/* _ZNK9Character15getAIControllerEv
 * Character::getAIController() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63679
 * Address: 0x0030c06d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63679
 * Status: analysis listing
 */

0030c06c <_ZNK9Character15getAIControllerEv>:
  30c06c:	239d      	movs	r3, #157
  30c06e:	00db      	lsls	r3, r3, #3
  30c070:	58c0      	ldr	r0, [r0, r3]
  30c072:	4770      	bx	lr
