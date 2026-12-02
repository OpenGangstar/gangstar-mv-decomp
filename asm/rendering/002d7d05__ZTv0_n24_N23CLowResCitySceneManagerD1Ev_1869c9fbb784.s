/* _ZTv0_n24_N23CLowResCitySceneManagerD1Ev
 * virtual thunk to CLowResCitySceneManager::~CLowResCitySceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54802
 * Address: 0x002d7d05  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54802
 * Status: analysis listing
 */

002d7d04 <_ZTv0_n24_N23CLowResCitySceneManagerD1Ev>:
  2d7d04:	b510      	push	{r4, lr}
  2d7d06:	6803      	ldr	r3, [r0, #0]
  2d7d08:	3b18      	subs	r3, #24
  2d7d0a:	681b      	ldr	r3, [r3, #0]
  2d7d0c:	18c0      	adds	r0, r0, r3
  2d7d0e:	f7ff ffcd 	bl	2d7cac <_ZN23CLowResCitySceneManagerD1Ev>
  2d7d12:	bd10      	pop	{r4, pc}
