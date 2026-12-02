/* _ZN25CCustomBatchGridSceneNodeD1Ev
 * CCustomBatchGridSceneNode::~CCustomBatchGridSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69308
 * Address: 0x002d50b5  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69308
 * Status: analysis listing
 */

002d50b4 <_ZN25CCustomBatchGridSceneNodeD1Ev>:
  2d50b4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d50b6:	4647      	mov	r7, r8
  2d50b8:	b480      	push	{r7}
  2d50ba:	4e47      	ldr	r6, [pc, #284]	(2d51d8 <_ZN25CCustomBatchGridSceneNodeD1Ev+0x124>)
  2d50bc:	4b47      	ldr	r3, [pc, #284]	(2d51dc <_ZN25CCustomBatchGridSceneNodeD1Ev+0x128>)
  2d50be:	1c05      	adds	r5, r0, #0
  2d50c0:	447e      	add	r6, pc
  2d50c2:	58f3      	ldr	r3, [r6, r3]
  2d50c4:	1c1a      	adds	r2, r3, #0
  2d50c6:	321c      	adds	r2, #28
  2d50c8:	6002      	str	r2, [r0, #0]
  2d50ca:	333d      	adds	r3, #61
  2d50cc:	2284      	movs	r2, #132
  2d50ce:	33ff      	adds	r3, #255
  2d50d0:	0092      	lsls	r2, r2, #2
  2d50d2:	5083      	str	r3, [r0, r2]
  2d50d4:	2281      	movs	r2, #129
  2d50d6:	0092      	lsls	r2, r2, #2
  2d50d8:	1880      	adds	r0, r0, r2
  2d50da:	f7ff fb3f 	bl	2d475c <_ZNSt6vectorIN6glitch4core10position2dIiEESaIS3_EED1Ev>
  2d50de:	23fc      	movs	r3, #252
  2d50e0:	005b      	lsls	r3, r3, #1
  2d50e2:	18e8      	adds	r0, r5, r3
  2d50e4:	f7ff fb3a 	bl	2d475c <_ZNSt6vectorIN6glitch4core10position2dIiEESaIS3_EED1Ev>
  2d50e8:	22f2      	movs	r2, #242
  2d50ea:	0052      	lsls	r2, r2, #1
  2d50ec:	18a8      	adds	r0, r5, r2
  2d50ee:	f7ff fb7b 	bl	2d47e8 <_ZNSt6vectorIS_ISt4pairIiN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEESaIS7_EESaIS9_EED1Ev>
  2d50f2:	23ec      	movs	r3, #236
  2d50f4:	005b      	lsls	r3, r3, #1
  2d50f6:	18e8      	adds	r0, r5, r3
  2d50f8:	f7fa fd82 	bl	2cfc00 <_ZNSt6vectorIS_IPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EES5_IS7_EED1Ev>
  2d50fc:	23e2      	movs	r3, #226
  2d50fe:	005b      	lsls	r3, r3, #1
  2d5100:	58e8      	ldr	r0, [r5, r3]
  2d5102:	2800      	cmp	r0, #0
  2d5104:	d009      	beq.n	2d511a <_ZN25CCustomBatchGridSceneNodeD1Ev+0x66>
  2d5106:	23ea      	movs	r3, #234
  2d5108:	005b      	lsls	r3, r3, #1
  2d510a:	58e9      	ldr	r1, [r5, r3]
  2d510c:	1a09      	subs	r1, r1, r0
  2d510e:	1089      	asrs	r1, r1, #2
  2d5110:	0089      	lsls	r1, r1, #2
  2d5112:	2980      	cmp	r1, #128
  2d5114:	d85c      	bhi.n	2d51d0 <_ZN25CCustomBatchGridSceneNodeD1Ev+0x11c>
  2d5116:	f2d1 f915 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2d511a:	22d6      	movs	r2, #214
  2d511c:	0052      	lsls	r2, r2, #1
  2d511e:	18a8      	adds	r0, r5, r2
  2d5120:	f7ff ffac 	bl	2d507c <_ZNSt6vectorIN6glitch4core8vector2dIiEESaIS3_EED1Ev>
  2d5124:	23d0      	movs	r3, #208
  2d5126:	005b      	lsls	r3, r3, #1
  2d5128:	18e8      	adds	r0, r5, r3
  2d512a:	f7ff ffa7 	bl	2d507c <_ZNSt6vectorIN6glitch4core8vector2dIiEESaIS3_EED1Ev>
  2d512e:	4a2c      	ldr	r2, [pc, #176]	(2d51e0 <_ZN25CCustomBatchGridSceneNodeD1Ev+0x12c>)
  2d5130:	23ca      	movs	r3, #202
  2d5132:	005b      	lsls	r3, r3, #1
  2d5134:	58b2      	ldr	r2, [r6, r2]
  2d5136:	27c0      	movs	r7, #192
  2d5138:	007f      	lsls	r7, r7, #1
  2d513a:	3208      	adds	r2, #8
  2d513c:	50ea      	str	r2, [r5, r3]
  2d513e:	23c4      	movs	r3, #196
  2d5140:	005b      	lsls	r3, r3, #1
  2d5142:	50ea      	str	r2, [r5, r3]
  2d5144:	4a27      	ldr	r2, [pc, #156]	(2d51e4 <_ZN25CCustomBatchGridSceneNodeD1Ev+0x130>)
  2d5146:	58b3      	ldr	r3, [r6, r2]
  2d5148:	4690      	mov	r8, r2
  2d514a:	685a      	ldr	r2, [r3, #4]
  2d514c:	6ad9      	ldr	r1, [r3, #44]
  2d514e:	6b1b      	ldr	r3, [r3, #48]
  2d5150:	602a      	str	r2, [r5, #0]
  2d5152:	3a1c      	subs	r2, #28
  2d5154:	6812      	ldr	r2, [r2, #0]
  2d5156:	50a9      	str	r1, [r5, r2]
  2d5158:	682a      	ldr	r2, [r5, #0]
  2d515a:	3a0c      	subs	r2, #12
  2d515c:	6812      	ldr	r2, [r2, #0]
  2d515e:	50ab      	str	r3, [r5, r2]
  2d5160:	59eb      	ldr	r3, [r5, r7]
  2d5162:	2b00      	cmp	r3, #0
  2d5164:	d016      	beq.n	2d5194 <_ZN25CCustomBatchGridSceneNodeD1Ev+0xe0>
  2d5166:	1f1a      	subs	r2, r3, #4
  2d5168:	6812      	ldr	r2, [r2, #0]
  2d516a:	0054      	lsls	r4, r2, #1
  2d516c:	18a4      	adds	r4, r4, r2
  2d516e:	00a4      	lsls	r4, r4, #2
  2d5170:	191c      	adds	r4, r3, r4
  2d5172:	429c      	cmp	r4, r3
  2d5174:	d008      	beq.n	2d5188 <_ZN25CCustomBatchGridSceneNodeD1Ev+0xd4>
  2d5176:	3c0c      	subs	r4, #12
  2d5178:	6820      	ldr	r0, [r4, #0]
  2d517a:	2800      	cmp	r0, #0
  2d517c:	d0f9      	beq.n	2d5172 <_ZN25CCustomBatchGridSceneNodeD1Ev+0xbe>
  2d517e:	f7ac f969 	bl	281454 <_Z10GlitchFreePv>
  2d5182:	59eb      	ldr	r3, [r5, r7]
  2d5184:	429c      	cmp	r4, r3
  2d5186:	d1f6      	bne.n	2d5176 <_ZN25CCustomBatchGridSceneNodeD1Ev+0xc2>
  2d5188:	23c0      	movs	r3, #192
  2d518a:	005b      	lsls	r3, r3, #1
  2d518c:	58e8      	ldr	r0, [r5, r3]
  2d518e:	3808      	subs	r0, #8
  2d5190:	f7ac f942 	bl	281418 <_ZdaPv>
  2d5194:	23c2      	movs	r3, #194
  2d5196:	005b      	lsls	r3, r3, #1
  2d5198:	58e8      	ldr	r0, [r5, r3]
  2d519a:	2800      	cmp	r0, #0
  2d519c:	d001      	beq.n	2d51a2 <_ZN25CCustomBatchGridSceneNodeD1Ev+0xee>
  2d519e:	f7ac f93b 	bl	281418 <_ZdaPv>
  2d51a2:	4643      	mov	r3, r8
  2d51a4:	58f4      	ldr	r4, [r6, r3]
  2d51a6:	1c28      	adds	r0, r5, #0
  2d51a8:	1c21      	adds	r1, r4, #0
  2d51aa:	3108      	adds	r1, #8
  2d51ac:	f11d fe98 	bl	3f2ee0 <_ZN6glitch5scene15CBatchSceneNodeD2Ev>
  2d51b0:	6be3      	ldr	r3, [r4, #60]
  2d51b2:	6c22      	ldr	r2, [r4, #64]
  2d51b4:	1c28      	adds	r0, r5, #0
  2d51b6:	602b      	str	r3, [r5, #0]
  2d51b8:	3b0c      	subs	r3, #12
  2d51ba:	681b      	ldr	r3, [r3, #0]
  2d51bc:	50ea      	str	r2, [r5, r3]
  2d51be:	4a0a      	ldr	r2, [pc, #40]	(2d51e8 <_ZN25CCustomBatchGridSceneNodeD1Ev+0x134>)
  2d51c0:	2384      	movs	r3, #132
  2d51c2:	009b      	lsls	r3, r3, #2
  2d51c4:	58b2      	ldr	r2, [r6, r2]
  2d51c6:	3208      	adds	r2, #8
  2d51c8:	50ea      	str	r2, [r5, r3]
  2d51ca:	bc04      	pop	{r2}
  2d51cc:	4690      	mov	r8, r2
  2d51ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d51d0:	f7ac f928 	bl	281424 <_ZdlPv>
  2d51d4:	e7a1      	b.n	2d511a <_ZN25CCustomBatchGridSceneNodeD1Ev+0x66>
  2d51d6:	46c0      	nop			(mov r8, r8)
  2d51d8:	0039eac4 	.word	0x0039eac4
  2d51dc:	00002c48 	.word	0x00002c48
  2d51e0:	00003530 	.word	0x00003530
  2d51e4:	00001890 	.word	0x00001890
  2d51e8:	00001f2c 	.word	0x00001f2c
