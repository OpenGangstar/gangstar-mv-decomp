/* _ZNK11LevelObject9isEnabledEv
 * LevelObject::isEnabled() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51043
 * Address: 0x0029f721  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51043
 * Status: analysis listing
 */

0029f720 <_ZNK11LevelObject9isEnabledEv>:
  29f720:	8880      	ldrh	r0, [r0, #4]
  29f722:	2301      	movs	r3, #1
  29f724:	4018      	ands	r0, r3
  29f726:	4770      	bx	lr
