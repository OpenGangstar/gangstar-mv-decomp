/* _ZN11MyBillboardD1Ev
 * MyBillboard::~MyBillboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46383
 * Address: 0x002de7ed  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46383
 * Status: analysis listing
 */

002de7ec <_ZN11MyBillboardD1Ev>:
  2de7ec:	b570      	push	{r4, r5, r6, lr}
  2de7ee:	4d10      	ldr	r5, [pc, #64]	(2de830 <_ZN11MyBillboardD1Ev+0x44>)
  2de7f0:	4b10      	ldr	r3, [pc, #64]	(2de834 <_ZN11MyBillboardD1Ev+0x48>)
  2de7f2:	26fe      	movs	r6, #254
  2de7f4:	447d      	add	r5, pc
  2de7f6:	58eb      	ldr	r3, [r5, r3]
  2de7f8:	0076      	lsls	r6, r6, #1
  2de7fa:	1c04      	adds	r4, r0, #0
  2de7fc:	1c1a      	adds	r2, r3, #0
  2de7fe:	3210      	adds	r2, #16
  2de800:	3371      	adds	r3, #113
  2de802:	6002      	str	r2, [r0, #0]
  2de804:	33ff      	adds	r3, #255
  2de806:	325c      	adds	r2, #92
  2de808:	6042      	str	r2, [r0, #4]
  2de80a:	5183      	str	r3, [r0, r6]
  2de80c:	f7ff ff9c 	bl	2de748 <_ZN6glitch5scene19CBillboardSceneNodeD2Ev.clone.4>
  2de810:	4b09      	ldr	r3, [pc, #36]	(2de838 <_ZN11MyBillboardD1Ev+0x4c>)
  2de812:	1c20      	adds	r0, r4, #0
  2de814:	58eb      	ldr	r3, [r5, r3]
  2de816:	6bda      	ldr	r2, [r3, #60]
  2de818:	6c1b      	ldr	r3, [r3, #64]
  2de81a:	6062      	str	r2, [r4, #4]
  2de81c:	3a0c      	subs	r2, #12
  2de81e:	6812      	ldr	r2, [r2, #0]
  2de820:	18a2      	adds	r2, r4, r2
  2de822:	6053      	str	r3, [r2, #4]
  2de824:	4b05      	ldr	r3, [pc, #20]	(2de83c <_ZN11MyBillboardD1Ev+0x50>)
  2de826:	58eb      	ldr	r3, [r5, r3]
  2de828:	3308      	adds	r3, #8
  2de82a:	51a3      	str	r3, [r4, r6]
  2de82c:	bd70      	pop	{r4, r5, r6, pc}
  2de82e:	46c0      	nop			(mov r8, r8)
  2de830:	00395390 	.word	0x00395390
  2de834:	00001138 	.word	0x00001138
  2de838:	00001238 	.word	0x00001238
  2de83c:	00001f2c 	.word	0x00001f2c
