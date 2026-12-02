/* _ZN9Character16resetProgressionEv
 * Character::resetProgression()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49934
 * Address: 0x0030cc65  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49934
 * Status: analysis listing
 */

0030cc64 <_ZN9Character16resetProgressionEv>:
  30cc64:	23a7      	movs	r3, #167
  30cc66:	00db      	lsls	r3, r3, #3
  30cc68:	2200      	movs	r2, #0
  30cc6a:	50c2      	str	r2, [r0, r3]
  30cc6c:	4770      	bx	lr
