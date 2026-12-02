/* _ZN9Character11aiSetTargetEP11LevelObject
 * Character::aiSetTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52625
 * Address: 0x0030bf69  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52625
 * Status: analysis listing
 */

0030bf68 <_ZN9Character11aiSetTargetEP11LevelObject>:
  30bf68:	239b      	movs	r3, #155
  30bf6a:	00db      	lsls	r3, r3, #3
  30bf6c:	50c1      	str	r1, [r0, r3]
  30bf6e:	4770      	bx	lr
