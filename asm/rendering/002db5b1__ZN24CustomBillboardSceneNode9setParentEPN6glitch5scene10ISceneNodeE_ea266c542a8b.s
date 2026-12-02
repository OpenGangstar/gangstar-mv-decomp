/* _ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE
 * CustomBillboardSceneNode::setParent(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51500
 * Address: 0x002db5b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51500
 * Status: analysis listing
 */

002db5b0 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE>:
  2db5b0:	b510      	push	{r4, lr}
  2db5b2:	2900      	cmp	r1, #0
  2db5b4:	d00e      	beq.n	2db5d4 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE+0x24>
  2db5b6:	23dc      	movs	r3, #220
  2db5b8:	005b      	lsls	r3, r3, #1
  2db5ba:	58c2      	ldr	r2, [r0, r3]
  2db5bc:	428a      	cmp	r2, r1
  2db5be:	d008      	beq.n	2db5d2 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE+0x22>
  2db5c0:	50c1      	str	r1, [r0, r3]
  2db5c2:	23de      	movs	r3, #222
  2db5c4:	005b      	lsls	r3, r3, #1
  2db5c6:	2201      	movs	r2, #1
  2db5c8:	54c2      	strb	r2, [r0, r3]
  2db5ca:	6803      	ldr	r3, [r0, #0]
  2db5cc:	2101      	movs	r1, #1
  2db5ce:	6c9b      	ldr	r3, [r3, #72]
  2db5d0:	4798      	blx	r3
  2db5d2:	bd10      	pop	{r4, pc}
  2db5d4:	23dc      	movs	r3, #220
  2db5d6:	005b      	lsls	r3, r3, #1
  2db5d8:	50c1      	str	r1, [r0, r3]
  2db5da:	6803      	ldr	r3, [r0, #0]
  2db5dc:	2100      	movs	r1, #0
  2db5de:	6c9b      	ldr	r3, [r3, #72]
  2db5e0:	4798      	blx	r3
  2db5e2:	e7f6      	b.n	2db5d2 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE+0x22>
