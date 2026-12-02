/* _ZN9Character12getSpawnTypeEv
 * Character::getSpawnType()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50291
 * Address: 0x0030bf8d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50291
 * Status: analysis listing
 */

0030bf8c <_ZN9Character12getSpawnTypeEv>:
  30bf8c:	23ca      	movs	r3, #202
  30bf8e:	00db      	lsls	r3, r3, #3
  30bf90:	58c0      	ldr	r0, [r0, r3]
  30bf92:	4770      	bx	lr
