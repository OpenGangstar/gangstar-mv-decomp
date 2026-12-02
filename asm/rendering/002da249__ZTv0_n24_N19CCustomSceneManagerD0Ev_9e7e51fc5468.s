/* _ZTv0_n24_N19CCustomSceneManagerD0Ev
 * virtual thunk to CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56693
 * Address: 0x002da249  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56693
 * Status: analysis listing
 */

002da248 <_ZTv0_n24_N19CCustomSceneManagerD0Ev>:
  2da248:	b510      	push	{r4, lr}
  2da24a:	6803      	ldr	r3, [r0, #0]
  2da24c:	3b18      	subs	r3, #24
  2da24e:	681b      	ldr	r3, [r3, #0]
  2da250:	18c0      	adds	r0, r0, r3
  2da252:	f7fc ffdb 	bl	2d720c <_ZN19CCustomSceneManagerD0Ev>
  2da256:	bd10      	pop	{r4, pc}
