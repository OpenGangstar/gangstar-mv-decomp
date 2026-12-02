/* _ZTv0_n12_N21CustomSkyBoxSceneNodeD1Ev
 * virtual thunk to CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66099
 * Address: 0x002df8fd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66099
 * Status: analysis listing
 */

002df8fc <_ZTv0_n12_N21CustomSkyBoxSceneNodeD1Ev>:
  2df8fc:	b510      	push	{r4, lr}
  2df8fe:	6803      	ldr	r3, [r0, #0]
  2df900:	3b0c      	subs	r3, #12
  2df902:	681b      	ldr	r3, [r3, #0]
  2df904:	18c0      	adds	r0, r0, r3
  2df906:	f7fe fc2b 	bl	2de160 <_ZN21CustomSkyBoxSceneNodeD1Ev>
  2df90a:	bd10      	pop	{r4, pc}
