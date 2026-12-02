/* _ZTv0_n24_N19CCustomSceneManagerD1Ev
 * virtual thunk to CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61374
 * Address: 0x002da269  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61374
 * Status: analysis listing
 */

002da268 <_ZTv0_n24_N19CCustomSceneManagerD1Ev>:
  2da268:	b510      	push	{r4, lr}
  2da26a:	6803      	ldr	r3, [r0, #0]
  2da26c:	3b18      	subs	r3, #24
  2da26e:	681b      	ldr	r3, [r3, #0]
  2da270:	18c0      	adds	r0, r0, r3
  2da272:	f7fc ff8f 	bl	2d7194 <_ZN19CCustomSceneManagerD1Ev>
  2da276:	bd10      	pop	{r4, pc}
