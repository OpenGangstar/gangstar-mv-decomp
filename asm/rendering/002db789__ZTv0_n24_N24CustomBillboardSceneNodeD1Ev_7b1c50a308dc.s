/* _ZTv0_n24_N24CustomBillboardSceneNodeD1Ev
 * virtual thunk to CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69046
 * Address: 0x002db789  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69046
 * Status: analysis listing
 */

002db788 <_ZTv0_n24_N24CustomBillboardSceneNodeD1Ev>:
  2db788:	b510      	push	{r4, lr}
  2db78a:	6803      	ldr	r3, [r0, #0]
  2db78c:	3b18      	subs	r3, #24
  2db78e:	681b      	ldr	r3, [r3, #0]
  2db790:	18c0      	adds	r0, r0, r3
  2db792:	f7ff ffd1 	bl	2db738 <_ZN24CustomBillboardSceneNodeD1Ev>
  2db796:	bd10      	pop	{r4, pc}
