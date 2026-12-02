/* _ZN25CCustomBatchGridSceneNode16IsAllDoneLoadingEv
 * CCustomBatchGridSceneNode::IsAllDoneLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54013
 * Address: 0x002cf481  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54013
 * Status: analysis listing
 */

002cf480 <_ZN25CCustomBatchGridSceneNode16IsAllDoneLoadingEv>:
  2cf480:	b510      	push	{r4, lr}
  2cf482:	f012 f9ad 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2cf486:	f011 ffd7 	bl	2e1438 <_ZN21CStreamTextureManager19getTexturesToStreamEv>
  2cf48a:	6803      	ldr	r3, [r0, #0]
  2cf48c:	6842      	ldr	r2, [r0, #4]
  2cf48e:	1ad0      	subs	r0, r2, r3
  2cf490:	1080      	asrs	r0, r0, #2
  2cf492:	4243      	negs	r3, r0
  2cf494:	4158      	adcs	r0, r3
  2cf496:	bd10      	pop	{r4, pc}
