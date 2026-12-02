/* _ZN11LevelObject7OnSpawnEv
 * LevelObject::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55788
 * Address: 0x0029f669  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55788
 * Status: analysis listing
 */

0029f668 <_ZN11LevelObject7OnSpawnEv>:
  29f668:	8882      	ldrh	r2, [r0, #4]
  29f66a:	2381      	movs	r3, #129
  29f66c:	4313      	orrs	r3, r2
  29f66e:	8083      	strh	r3, [r0, #4]
  29f670:	4770      	bx	lr
