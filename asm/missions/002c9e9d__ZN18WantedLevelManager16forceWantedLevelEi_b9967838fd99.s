/* _ZN18WantedLevelManager16forceWantedLevelEi
 * WantedLevelManager::forceWantedLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51764
 * Address: 0x002c9e9d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51764
 * Status: analysis listing
 */

002c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>:
  2c9e9c:	2364      	movs	r3, #100
  2c9e9e:	434b      	muls	r3, r1
  2c9ea0:	6041      	str	r1, [r0, #4]
  2c9ea2:	60c3      	str	r3, [r0, #12]
  2c9ea4:	4770      	bx	lr
