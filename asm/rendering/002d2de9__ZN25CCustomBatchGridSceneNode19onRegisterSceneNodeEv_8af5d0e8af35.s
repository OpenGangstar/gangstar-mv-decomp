/* _ZN25CCustomBatchGridSceneNode19onRegisterSceneNodeEv
 * CCustomBatchGridSceneNode::onRegisterSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69830
 * Address: 0x002d2de9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69830
 * Status: analysis listing
 */

002d2de8 <_ZN25CCustomBatchGridSceneNode19onRegisterSceneNodeEv>:
  2d2de8:	b510      	push	{r4, lr}
  2d2dea:	4b07      	ldr	r3, [pc, #28]	(2d2e08 <_ZN25CCustomBatchGridSceneNode19onRegisterSceneNodeEv+0x20>)
  2d2dec:	4a07      	ldr	r2, [pc, #28]	(2d2e0c <_ZN25CCustomBatchGridSceneNode19onRegisterSceneNodeEv+0x24>)
  2d2dee:	1c04      	adds	r4, r0, #0
  2d2df0:	447b      	add	r3, pc
  2d2df2:	589b      	ldr	r3, [r3, r2]
  2d2df4:	781b      	ldrb	r3, [r3, #0]
  2d2df6:	2b00      	cmp	r3, #0
  2d2df8:	d001      	beq.n	2d2dfe <_ZN25CCustomBatchGridSceneNode19onRegisterSceneNodeEv+0x16>
  2d2dfa:	f7fe f943 	bl	2d1084 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv>
  2d2dfe:	1c20      	adds	r0, r4, #0
  2d2e00:	f7ff ff30 	bl	2d2c64 <_ZN6glitch5scene23CBatchGridSceneNodeTmplINS0_15CBatchSceneNodeENS0_10CBatchMeshEE19onRegisterSceneNodeEv>
  2d2e04:	bd10      	pop	{r4, pc}
  2d2e06:	46c0      	nop			(mov r8, r8)
  2d2e08:	003a0d94 	.word	0x003a0d94
  2d2e0c:	00001e90 	.word	0x00001e90
