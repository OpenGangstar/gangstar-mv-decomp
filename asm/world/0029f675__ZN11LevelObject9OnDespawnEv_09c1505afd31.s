/* _ZN11LevelObject9OnDespawnEv
 * LevelObject::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61666
 * Address: 0x0029f675  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61666
 * Status: analysis listing
 */

0029f674 <_ZN11LevelObject9OnDespawnEv>:
  29f674:	8883      	ldrh	r3, [r0, #4]
  29f676:	2201      	movs	r2, #1
  29f678:	4393      	bics	r3, r2
  29f67a:	8083      	strh	r3, [r0, #4]
  29f67c:	4770      	bx	lr
