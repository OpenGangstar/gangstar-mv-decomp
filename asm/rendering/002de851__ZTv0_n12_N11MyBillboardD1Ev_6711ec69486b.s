/* _ZTv0_n12_N11MyBillboardD1Ev
 * virtual thunk to MyBillboard::~MyBillboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62987
 * Address: 0x002de851  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62987
 * Status: analysis listing
 */

002de850 <_ZTv0_n12_N11MyBillboardD1Ev>:
  2de850:	b510      	push	{r4, lr}
  2de852:	6803      	ldr	r3, [r0, #0]
  2de854:	3b0c      	subs	r3, #12
  2de856:	681b      	ldr	r3, [r3, #0]
  2de858:	18c0      	adds	r0, r0, r3
  2de85a:	f7ff ffc7 	bl	2de7ec <_ZN11MyBillboardD1Ev>
  2de85e:	bd10      	pop	{r4, pc}
