/* _ZN9Character14aiSetIntentionEi
 * Character::aiSetIntention(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54423
 * Address: 0x0030bf51  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54423
 * Status: analysis listing
 */

0030bf50 <_ZN9Character14aiSetIntentionEi>:
  30bf50:	238c      	movs	r3, #140
  30bf52:	00db      	lsls	r3, r3, #3
  30bf54:	58c2      	ldr	r2, [r0, r3]
  30bf56:	4311      	orrs	r1, r2
  30bf58:	50c1      	str	r1, [r0, r3]
  30bf5a:	4770      	bx	lr
