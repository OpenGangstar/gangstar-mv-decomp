/* _ZTv0_n12_N19CCustomSceneManagerD0Ev
 * virtual thunk to CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60878
 * Address: 0x002da259  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60878
 * Status: analysis listing
 */

002da258 <_ZTv0_n12_N19CCustomSceneManagerD0Ev>:
  2da258:	b510      	push	{r4, lr}
  2da25a:	6803      	ldr	r3, [r0, #0]
  2da25c:	3b0c      	subs	r3, #12
  2da25e:	681b      	ldr	r3, [r3, #0]
  2da260:	18c0      	adds	r0, r0, r3
  2da262:	f7fc ffd3 	bl	2d720c <_ZN19CCustomSceneManagerD0Ev>
  2da266:	bd10      	pop	{r4, pc}
