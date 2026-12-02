/* _ZTv0_n12_N23CLowResCitySceneManagerD0Ev
 * virtual thunk to CLowResCitySceneManager::~CLowResCitySceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58038
 * Address: 0x002d7d49  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58038
 * Status: analysis listing
 */

002d7d48 <_ZTv0_n12_N23CLowResCitySceneManagerD0Ev>:
  2d7d48:	b510      	push	{r4, lr}
  2d7d4a:	6803      	ldr	r3, [r0, #0]
  2d7d4c:	3b0c      	subs	r3, #12
  2d7d4e:	681b      	ldr	r3, [r3, #0]
  2d7d50:	18c0      	adds	r0, r0, r3
  2d7d52:	f7ff ffe7 	bl	2d7d24 <_ZN23CLowResCitySceneManagerD0Ev>
  2d7d56:	bd10      	pop	{r4, pc}
