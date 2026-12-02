/* _ZN11MyBillboardD0Ev
 * MyBillboard::~MyBillboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62135
 * Address: 0x002de875  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62135
 * Status: analysis listing
 */

002de874 <_ZN11MyBillboardD0Ev>:
  2de874:	b570      	push	{r4, r5, r6, lr}
  2de876:	4d11      	ldr	r5, [pc, #68]	(2de8bc <_ZN11MyBillboardD0Ev+0x48>)
  2de878:	4b11      	ldr	r3, [pc, #68]	(2de8c0 <_ZN11MyBillboardD0Ev+0x4c>)
  2de87a:	26fe      	movs	r6, #254
  2de87c:	447d      	add	r5, pc
  2de87e:	58eb      	ldr	r3, [r5, r3]
  2de880:	0076      	lsls	r6, r6, #1
  2de882:	1c04      	adds	r4, r0, #0
  2de884:	1c1a      	adds	r2, r3, #0
  2de886:	3210      	adds	r2, #16
  2de888:	3371      	adds	r3, #113
  2de88a:	6002      	str	r2, [r0, #0]
  2de88c:	33ff      	adds	r3, #255
  2de88e:	325c      	adds	r2, #92
  2de890:	6042      	str	r2, [r0, #4]
  2de892:	5183      	str	r3, [r0, r6]
  2de894:	f7ff ff58 	bl	2de748 <_ZN6glitch5scene19CBillboardSceneNodeD2Ev.clone.4>
  2de898:	4b0a      	ldr	r3, [pc, #40]	(2de8c4 <_ZN11MyBillboardD0Ev+0x50>)
  2de89a:	1c20      	adds	r0, r4, #0
  2de89c:	58eb      	ldr	r3, [r5, r3]
  2de89e:	6bda      	ldr	r2, [r3, #60]
  2de8a0:	6c1b      	ldr	r3, [r3, #64]
  2de8a2:	6062      	str	r2, [r4, #4]
  2de8a4:	3a0c      	subs	r2, #12
  2de8a6:	6812      	ldr	r2, [r2, #0]
  2de8a8:	18a2      	adds	r2, r4, r2
  2de8aa:	6053      	str	r3, [r2, #4]
  2de8ac:	4b06      	ldr	r3, [pc, #24]	(2de8c8 <_ZN11MyBillboardD0Ev+0x54>)
  2de8ae:	58eb      	ldr	r3, [r5, r3]
  2de8b0:	3308      	adds	r3, #8
  2de8b2:	51a3      	str	r3, [r4, r6]
  2de8b4:	f7a2 fdb6 	bl	281424 <_ZdlPv>
  2de8b8:	1c20      	adds	r0, r4, #0
  2de8ba:	bd70      	pop	{r4, r5, r6, pc}
  2de8bc:	00395308 	.word	0x00395308
  2de8c0:	00001138 	.word	0x00001138
  2de8c4:	00001238 	.word	0x00001238
  2de8c8:	00001f2c 	.word	0x00001f2c
