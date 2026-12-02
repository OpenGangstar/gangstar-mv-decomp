/* _ZTv0_n24_N24CustomBillboardSceneNodeD0Ev
 * virtual thunk to CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50294
 * Address: 0x002dbc31  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50294
 * Status: analysis listing
 */

002dbc30 <_ZTv0_n24_N24CustomBillboardSceneNodeD0Ev>:
  2dbc30:	b510      	push	{r4, lr}
  2dbc32:	6803      	ldr	r3, [r0, #0]
  2dbc34:	3b18      	subs	r3, #24
  2dbc36:	681b      	ldr	r3, [r3, #0]
  2dbc38:	18c0      	adds	r0, r0, r3
  2dbc3a:	f7ff ffcf 	bl	2dbbdc <_ZN24CustomBillboardSceneNodeD0Ev>
  2dbc3e:	bd10      	pop	{r4, pc}
