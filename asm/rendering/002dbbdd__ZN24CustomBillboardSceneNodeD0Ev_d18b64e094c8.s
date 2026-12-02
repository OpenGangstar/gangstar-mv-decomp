/* _ZN24CustomBillboardSceneNodeD0Ev
 * CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59204
 * Address: 0x002dbbdd  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59204
 * Status: analysis listing
 */

002dbbdc <_ZN24CustomBillboardSceneNodeD0Ev>:
  2dbbdc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2dbbde:	4d10      	ldr	r5, [pc, #64]	(2dbc20 <_ZN24CustomBillboardSceneNodeD0Ev+0x44>)
  2dbbe0:	4b10      	ldr	r3, [pc, #64]	(2dbc24 <_ZN24CustomBillboardSceneNodeD0Ev+0x48>)
  2dbbe2:	4e11      	ldr	r6, [pc, #68]	(2dbc28 <_ZN24CustomBillboardSceneNodeD0Ev+0x4c>)
  2dbbe4:	447d      	add	r5, pc
  2dbbe6:	58eb      	ldr	r3, [r5, r3]
  2dbbe8:	59ae      	ldr	r6, [r5, r6]
  2dbbea:	27e8      	movs	r7, #232
  2dbbec:	1c1a      	adds	r2, r3, #0
  2dbbee:	3321      	adds	r3, #33
  2dbbf0:	007f      	lsls	r7, r7, #1
  2dbbf2:	321c      	adds	r2, #28
  2dbbf4:	33ff      	adds	r3, #255
  2dbbf6:	1d31      	adds	r1, r6, #4
  2dbbf8:	6002      	str	r2, [r0, #0]
  2dbbfa:	51c3      	str	r3, [r0, r7]
  2dbbfc:	1c04      	adds	r4, r0, #0
  2dbbfe:	f1bb f827 	bl	496c50 <_ZN6glitch7collada14CRootSceneNodeD2Ev>
  2dbc02:	6bf3      	ldr	r3, [r6, #60]
  2dbc04:	6c32      	ldr	r2, [r6, #64]
  2dbc06:	1c20      	adds	r0, r4, #0
  2dbc08:	6023      	str	r3, [r4, #0]
  2dbc0a:	3b0c      	subs	r3, #12
  2dbc0c:	681b      	ldr	r3, [r3, #0]
  2dbc0e:	50e2      	str	r2, [r4, r3]
  2dbc10:	4b06      	ldr	r3, [pc, #24]	(2dbc2c <_ZN24CustomBillboardSceneNodeD0Ev+0x50>)
  2dbc12:	58eb      	ldr	r3, [r5, r3]
  2dbc14:	3308      	adds	r3, #8
  2dbc16:	51e3      	str	r3, [r4, r7]
  2dbc18:	f7a5 fc04 	bl	281424 <_ZdlPv>
  2dbc1c:	1c20      	adds	r0, r4, #0
  2dbc1e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2dbc20:	00397fa0 	.word	0x00397fa0
  2dbc24:	00003658 	.word	0x00003658
  2dbc28:	000027f0 	.word	0x000027f0
  2dbc2c:	00001f2c 	.word	0x00001f2c
