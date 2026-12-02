/* _ZTv0_n24_N21CustomSkyBoxSceneNodeD1Ev
 * virtual thunk to CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67869
 * Address: 0x002df8ed  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67869
 * Status: analysis listing
 */

002df8ec <_ZTv0_n24_N21CustomSkyBoxSceneNodeD1Ev>:
  2df8ec:	b510      	push	{r4, lr}
  2df8ee:	6803      	ldr	r3, [r0, #0]
  2df8f0:	3b18      	subs	r3, #24
  2df8f2:	681b      	ldr	r3, [r3, #0]
  2df8f4:	18c0      	adds	r0, r0, r3
  2df8f6:	f7fe fc33 	bl	2de160 <_ZN21CustomSkyBoxSceneNodeD1Ev>
  2df8fa:	bd10      	pop	{r4, pc}
