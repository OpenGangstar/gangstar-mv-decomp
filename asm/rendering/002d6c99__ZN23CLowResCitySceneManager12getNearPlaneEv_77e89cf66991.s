/* _ZN23CLowResCitySceneManager12getNearPlaneEv
 * CLowResCitySceneManager::getNearPlane()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71236
 * Address: 0x002d6c99  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71236
 * Status: analysis listing
 */

002d6c98 <_ZN23CLowResCitySceneManager12getNearPlaneEv>:
  2d6c98:	23ad      	movs	r3, #173
  2d6c9a:	009b      	lsls	r3, r3, #2
  2d6c9c:	58c0      	ldr	r0, [r0, r3]
  2d6c9e:	4770      	bx	lr
