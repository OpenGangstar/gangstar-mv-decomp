/* _ZTv0_n12_N19CCustomSceneManagerD1Ev
 * virtual thunk to CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48999
 * Address: 0x002da279  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48999
 * Status: analysis listing
 */

002da278 <_ZTv0_n12_N19CCustomSceneManagerD1Ev>:
  2da278:	b510      	push	{r4, lr}
  2da27a:	6803      	ldr	r3, [r0, #0]
  2da27c:	3b0c      	subs	r3, #12
  2da27e:	681b      	ldr	r3, [r3, #0]
  2da280:	18c0      	adds	r0, r0, r3
  2da282:	f7fc ff87 	bl	2d7194 <_ZN19CCustomSceneManagerD1Ev>
  2da286:	bd10      	pop	{r4, pc}
