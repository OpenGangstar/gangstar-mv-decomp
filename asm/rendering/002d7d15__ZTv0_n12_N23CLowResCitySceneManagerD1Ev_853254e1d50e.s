/* _ZTv0_n12_N23CLowResCitySceneManagerD1Ev
 * virtual thunk to CLowResCitySceneManager::~CLowResCitySceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53670
 * Address: 0x002d7d15  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53670
 * Status: analysis listing
 */

002d7d14 <_ZTv0_n12_N23CLowResCitySceneManagerD1Ev>:
  2d7d14:	b510      	push	{r4, lr}
  2d7d16:	6803      	ldr	r3, [r0, #0]
  2d7d18:	3b0c      	subs	r3, #12
  2d7d1a:	681b      	ldr	r3, [r3, #0]
  2d7d1c:	18c0      	adds	r0, r0, r3
  2d7d1e:	f7ff ffc5 	bl	2d7cac <_ZN23CLowResCitySceneManagerD1Ev>
  2d7d22:	bd10      	pop	{r4, pc}
