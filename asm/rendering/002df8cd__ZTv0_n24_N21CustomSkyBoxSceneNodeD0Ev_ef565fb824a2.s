/* _ZTv0_n24_N21CustomSkyBoxSceneNodeD0Ev
 * virtual thunk to CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56147
 * Address: 0x002df8cd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56147
 * Status: analysis listing
 */

002df8cc <_ZTv0_n24_N21CustomSkyBoxSceneNodeD0Ev>:
  2df8cc:	b510      	push	{r4, lr}
  2df8ce:	6803      	ldr	r3, [r0, #0]
  2df8d0:	3b18      	subs	r3, #24
  2df8d2:	681b      	ldr	r3, [r3, #0]
  2df8d4:	18c0      	adds	r0, r0, r3
  2df8d6:	f7fe fcf3 	bl	2de2c0 <_ZN21CustomSkyBoxSceneNodeD0Ev>
  2df8da:	bd10      	pop	{r4, pc}
