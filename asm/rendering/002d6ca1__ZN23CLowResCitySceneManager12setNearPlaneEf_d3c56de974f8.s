/* _ZN23CLowResCitySceneManager12setNearPlaneEf
 * CLowResCitySceneManager::setNearPlane(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70379
 * Address: 0x002d6ca1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70379
 * Status: analysis listing
 */

002d6ca0 <_ZN23CLowResCitySceneManager12setNearPlaneEf>:
  2d6ca0:	23ad      	movs	r3, #173
  2d6ca2:	009b      	lsls	r3, r3, #2
  2d6ca4:	50c1      	str	r1, [r0, r3]
  2d6ca6:	4770      	bx	lr
