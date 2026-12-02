/* _ZTv0_n12_N11MyBillboardD0Ev
 * virtual thunk to MyBillboard::~MyBillboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71655
 * Address: 0x002de8dd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71655
 * Status: analysis listing
 */

002de8dc <_ZTv0_n12_N11MyBillboardD0Ev>:
  2de8dc:	b510      	push	{r4, lr}
  2de8de:	6803      	ldr	r3, [r0, #0]
  2de8e0:	3b0c      	subs	r3, #12
  2de8e2:	681b      	ldr	r3, [r3, #0]
  2de8e4:	18c0      	adds	r0, r0, r3
  2de8e6:	f7ff ffc5 	bl	2de874 <_ZN11MyBillboardD0Ev>
  2de8ea:	bd10      	pop	{r4, pc}
