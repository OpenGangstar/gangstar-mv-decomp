/* _ZTv0_n12_N24CustomBillboardSceneNodeD0Ev
 * virtual thunk to CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68204
 * Address: 0x002dbc41  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68204
 * Status: analysis listing
 */

002dbc40 <_ZTv0_n12_N24CustomBillboardSceneNodeD0Ev>:
  2dbc40:	b510      	push	{r4, lr}
  2dbc42:	6803      	ldr	r3, [r0, #0]
  2dbc44:	3b0c      	subs	r3, #12
  2dbc46:	681b      	ldr	r3, [r3, #0]
  2dbc48:	18c0      	adds	r0, r0, r3
  2dbc4a:	f7ff ffc7 	bl	2dbbdc <_ZN24CustomBillboardSceneNodeD0Ev>
  2dbc4e:	bd10      	pop	{r4, pc}
