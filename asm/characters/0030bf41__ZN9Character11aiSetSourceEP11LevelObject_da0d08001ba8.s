/* _ZN9Character11aiSetSourceEP11LevelObject
 * Character::aiSetSource(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68997
 * Address: 0x0030bf41  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68997
 * Status: analysis listing
 */

0030bf40 <_ZN9Character11aiSetSourceEP11LevelObject>:
  30bf40:	239a      	movs	r3, #154
  30bf42:	00db      	lsls	r3, r3, #3
  30bf44:	50c1      	str	r1, [r0, r3]
  30bf46:	4770      	bx	lr
