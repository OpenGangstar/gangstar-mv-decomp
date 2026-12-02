/* _ZTv0_n12_N24CustomBillboardSceneNodeD1Ev
 * virtual thunk to CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52733
 * Address: 0x002db799  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52733
 * Status: analysis listing
 */

002db798 <_ZTv0_n12_N24CustomBillboardSceneNodeD1Ev>:
  2db798:	b510      	push	{r4, lr}
  2db79a:	6803      	ldr	r3, [r0, #0]
  2db79c:	3b0c      	subs	r3, #12
  2db79e:	681b      	ldr	r3, [r3, #0]
  2db7a0:	18c0      	adds	r0, r0, r3
  2db7a2:	f7ff ffc9 	bl	2db738 <_ZN24CustomBillboardSceneNodeD1Ev>
  2db7a6:	bd10      	pop	{r4, pc}
