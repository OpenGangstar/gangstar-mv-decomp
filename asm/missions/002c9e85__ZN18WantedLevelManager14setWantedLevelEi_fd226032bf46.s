/* _ZN18WantedLevelManager14setWantedLevelEi
 * WantedLevelManager::setWantedLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57882
 * Address: 0x002c9e85  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57882
 * Status: analysis listing
 */

002c9e84 <_ZN18WantedLevelManager14setWantedLevelEi>:
  2c9e84:	6843      	ldr	r3, [r0, #4]
  2c9e86:	428b      	cmp	r3, r1
  2c9e88:	da03      	bge.n	2c9e92 <_ZN18WantedLevelManager14setWantedLevelEi+0xe>
  2c9e8a:	2364      	movs	r3, #100
  2c9e8c:	6041      	str	r1, [r0, #4]
  2c9e8e:	4359      	muls	r1, r3
  2c9e90:	60c1      	str	r1, [r0, #12]
  2c9e92:	4770      	bx	lr
