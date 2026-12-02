/* _ZTv0_n24_N11MyBillboardD1Ev
 * virtual thunk to MyBillboard::~MyBillboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57489
 * Address: 0x002de841  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57489
 * Status: analysis listing
 */

002de840 <_ZTv0_n24_N11MyBillboardD1Ev>:
  2de840:	b510      	push	{r4, lr}
  2de842:	6803      	ldr	r3, [r0, #0]
  2de844:	3b18      	subs	r3, #24
  2de846:	681b      	ldr	r3, [r3, #0]
  2de848:	18c0      	adds	r0, r0, r3
  2de84a:	f7ff ffcf 	bl	2de7ec <_ZN11MyBillboardD1Ev>
  2de84e:	bd10      	pop	{r4, pc}
