/* _ZNK9Character11aiGetSourceEv
 * Character::aiGetSource() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52617
 * Address: 0x0030bf49  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52617
 * Status: analysis listing
 */

0030bf48 <_ZNK9Character11aiGetSourceEv>:
  30bf48:	239a      	movs	r3, #154
  30bf4a:	00db      	lsls	r3, r3, #3
  30bf4c:	58c0      	ldr	r0, [r0, r3]
  30bf4e:	4770      	bx	lr
