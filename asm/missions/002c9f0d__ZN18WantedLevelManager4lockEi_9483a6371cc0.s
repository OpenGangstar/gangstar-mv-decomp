/* _ZN18WantedLevelManager4lockEi
 * WantedLevelManager::lock(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50687
 * Address: 0x002c9f0d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50687
 * Status: analysis listing
 */

002c9f0c <_ZN18WantedLevelManager4lockEi>:
  2c9f0c:	1c4b      	adds	r3, r1, #1
  2c9f0e:	d000      	beq.n	2c9f12 <_ZN18WantedLevelManager4lockEi+0x6>
  2c9f10:	6081      	str	r1, [r0, #8]
  2c9f12:	2201      	movs	r2, #1
  2c9f14:	2362      	movs	r3, #98
  2c9f16:	54c2      	strb	r2, [r0, r3]
  2c9f18:	4770      	bx	lr
