/* _ZTv0_n12_N21CustomSkyBoxSceneNodeD0Ev
 * virtual thunk to CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55932
 * Address: 0x002df8dd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55932
 * Status: analysis listing
 */

002df8dc <_ZTv0_n12_N21CustomSkyBoxSceneNodeD0Ev>:
  2df8dc:	b510      	push	{r4, lr}
  2df8de:	6803      	ldr	r3, [r0, #0]
  2df8e0:	3b0c      	subs	r3, #12
  2df8e2:	681b      	ldr	r3, [r3, #0]
  2df8e4:	18c0      	adds	r0, r0, r3
  2df8e6:	f7fe fceb 	bl	2de2c0 <_ZN21CustomSkyBoxSceneNodeD0Ev>
  2df8ea:	bd10      	pop	{r4, pc}
