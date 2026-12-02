/* _ZN21CustomSkyBoxSceneNodeD1Ev
 * CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62555
 * Address: 0x002de161  Size: 0x160
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62555
 * Status: analysis listing
 */

002de160 <_ZN21CustomSkyBoxSceneNodeD1Ev>:
  2de160:	b5f0      	push	{r4, r5, r6, r7, lr}
  2de162:	4657      	mov	r7, sl
  2de164:	464e      	mov	r6, r9
  2de166:	4645      	mov	r5, r8
  2de168:	b4e0      	push	{r5, r6, r7}
  2de16a:	494c      	ldr	r1, [pc, #304]	(2de29c <_ZN21CustomSkyBoxSceneNodeD1Ev+0x13c>)
  2de16c:	4b4c      	ldr	r3, [pc, #304]	(2de2a0 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x140>)
  2de16e:	4682      	mov	sl, r0
  2de170:	4689      	mov	r9, r1
  2de172:	44f9      	add	r9, pc
  2de174:	464a      	mov	r2, r9
  2de176:	58d3      	ldr	r3, [r2, r3]
  2de178:	4656      	mov	r6, sl
  2de17a:	3635      	adds	r6, #53
  2de17c:	1c1a      	adds	r2, r3, #0
  2de17e:	321c      	adds	r2, #28
  2de180:	6002      	str	r2, [r0, #0]
  2de182:	4a48      	ldr	r2, [pc, #288]	(2de2a4 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x144>)
  2de184:	3329      	adds	r3, #41
  2de186:	33ff      	adds	r3, #255
  2de188:	2500      	movs	r5, #0
  2de18a:	2780      	movs	r7, #128
  2de18c:	5083      	str	r3, [r0, r2]
  2de18e:	36ff      	adds	r6, #255
  2de190:	46a8      	mov	r8, r5
  2de192:	007f      	lsls	r7, r7, #1
  2de194:	e009      	b.n	2de1aa <_ZN21CustomSkyBoxSceneNodeD1Ev+0x4a>
  2de196:	f2c8 f8d5 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2de19a:	1c20      	adds	r0, r4, #0
  2de19c:	f7a3 f942 	bl	281424 <_ZdlPv>
  2de1a0:	4643      	mov	r3, r8
  2de1a2:	3501      	adds	r5, #1
  2de1a4:	c608      	stmia	r6!, {r3}
  2de1a6:	42bd      	cmp	r5, r7
  2de1a8:	d00e      	beq.n	2de1c8 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x68>
  2de1aa:	6834      	ldr	r4, [r6, #0]
  2de1ac:	2c00      	cmp	r4, #0
  2de1ae:	d0f7      	beq.n	2de1a0 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x40>
  2de1b0:	6820      	ldr	r0, [r4, #0]
  2de1b2:	2800      	cmp	r0, #0
  2de1b4:	d0f1      	beq.n	2de19a <_ZN21CustomSkyBoxSceneNodeD1Ev+0x3a>
  2de1b6:	68a1      	ldr	r1, [r4, #8]
  2de1b8:	1a09      	subs	r1, r1, r0
  2de1ba:	1089      	asrs	r1, r1, #2
  2de1bc:	0089      	lsls	r1, r1, #2
  2de1be:	2980      	cmp	r1, #128
  2de1c0:	d9e9      	bls.n	2de196 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x36>
  2de1c2:	f7a3 f92f 	bl	281424 <_ZdlPv>
  2de1c6:	e7e8      	b.n	2de19a <_ZN21CustomSkyBoxSceneNodeD1Ev+0x3a>
  2de1c8:	2496      	movs	r4, #150
  2de1ca:	0064      	lsls	r4, r4, #1
  2de1cc:	4651      	mov	r1, sl
  2de1ce:	590b      	ldr	r3, [r1, r4]
  2de1d0:	2b00      	cmp	r3, #0
  2de1d2:	d00e      	beq.n	2de1f2 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x92>
  2de1d4:	1d18      	adds	r0, r3, #4
  2de1d6:	685b      	ldr	r3, [r3, #4]
  2de1d8:	6e9b      	ldr	r3, [r3, #104]
  2de1da:	4798      	blx	r3
  2de1dc:	4652      	mov	r2, sl
  2de1de:	5913      	ldr	r3, [r2, r4]
  2de1e0:	681a      	ldr	r2, [r3, #0]
  2de1e2:	3a10      	subs	r2, #16
  2de1e4:	6810      	ldr	r0, [r2, #0]
  2de1e6:	1818      	adds	r0, r3, r0
  2de1e8:	f7a3 ff80 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2de1ec:	4641      	mov	r1, r8
  2de1ee:	4653      	mov	r3, sl
  2de1f0:	5119      	str	r1, [r3, r4]
  2de1f2:	2498      	movs	r4, #152
  2de1f4:	0064      	lsls	r4, r4, #1
  2de1f6:	4652      	mov	r2, sl
  2de1f8:	5913      	ldr	r3, [r2, r4]
  2de1fa:	2b00      	cmp	r3, #0
  2de1fc:	d00e      	beq.n	2de21c <_ZN21CustomSkyBoxSceneNodeD1Ev+0xbc>
  2de1fe:	1d18      	adds	r0, r3, #4
  2de200:	685b      	ldr	r3, [r3, #4]
  2de202:	6e9b      	ldr	r3, [r3, #104]
  2de204:	4798      	blx	r3
  2de206:	4651      	mov	r1, sl
  2de208:	590b      	ldr	r3, [r1, r4]
  2de20a:	681a      	ldr	r2, [r3, #0]
  2de20c:	3a10      	subs	r2, #16
  2de20e:	6810      	ldr	r0, [r2, #0]
  2de210:	1818      	adds	r0, r3, r0
  2de212:	f7a3 ff6b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2de216:	2300      	movs	r3, #0
  2de218:	4652      	mov	r2, sl
  2de21a:	5113      	str	r3, [r2, r4]
  2de21c:	23b1      	movs	r3, #177
  2de21e:	00db      	lsls	r3, r3, #3
  2de220:	4652      	mov	r2, sl
  2de222:	58d1      	ldr	r1, [r2, r3]
  2de224:	4a20      	ldr	r2, [pc, #128]	(2de2a8 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x148>)
  2de226:	1c13      	adds	r3, r2, #0
  2de228:	4453      	add	r3, sl
  2de22a:	4299      	cmp	r1, r3
  2de22c:	d009      	beq.n	2de242 <_ZN21CustomSkyBoxSceneNodeD1Ev+0xe2>
  2de22e:	4b1f      	ldr	r3, [pc, #124]	(2de2ac <_ZN21CustomSkyBoxSceneNodeD1Ev+0x14c>)
  2de230:	4652      	mov	r2, sl
  2de232:	58d0      	ldr	r0, [r2, r3]
  2de234:	2800      	cmp	r0, #0
  2de236:	d004      	beq.n	2de242 <_ZN21CustomSkyBoxSceneNodeD1Ev+0xe2>
  2de238:	1a09      	subs	r1, r1, r0
  2de23a:	2980      	cmp	r1, #128
  2de23c:	d82b      	bhi.n	2de296 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x136>
  2de23e:	f2c8 f881 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2de242:	4b1b      	ldr	r3, [pc, #108]	(2de2b0 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x150>)
  2de244:	4c1b      	ldr	r4, [pc, #108]	(2de2b4 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x154>)
  2de246:	1c18      	adds	r0, r3, #0
  2de248:	4450      	add	r0, sl
  2de24a:	f7a5 fcbb 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2de24e:	21ab      	movs	r1, #171
  2de250:	00c9      	lsls	r1, r1, #3
  2de252:	1c08      	adds	r0, r1, #0
  2de254:	4450      	add	r0, sl
  2de256:	f7a5 fcb5 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2de25a:	4a17      	ldr	r2, [pc, #92]	(2de2b8 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x158>)
  2de25c:	1c10      	adds	r0, r2, #0
  2de25e:	4450      	add	r0, sl
  2de260:	f7ff fc5c 	bl	2ddb1c <_ZNSt6vectorIN6glitch4core8vector2dIfEESaIS3_EED1Ev>
  2de264:	464b      	mov	r3, r9
  2de266:	591c      	ldr	r4, [r3, r4]
  2de268:	4650      	mov	r0, sl
  2de26a:	1d21      	adds	r1, r4, #4
  2de26c:	f10c fbe4 	bl	3eaa38 <_ZN6glitch5scene10ISceneNodeD2Ev>
  2de270:	69a3      	ldr	r3, [r4, #24]
  2de272:	4651      	mov	r1, sl
  2de274:	69e2      	ldr	r2, [r4, #28]
  2de276:	600b      	str	r3, [r1, #0]
  2de278:	3b0c      	subs	r3, #12
  2de27a:	681b      	ldr	r3, [r3, #0]
  2de27c:	4650      	mov	r0, sl
  2de27e:	50ca      	str	r2, [r1, r3]
  2de280:	4b0e      	ldr	r3, [pc, #56]	(2de2bc <_ZN21CustomSkyBoxSceneNodeD1Ev+0x15c>)
  2de282:	464a      	mov	r2, r9
  2de284:	58d3      	ldr	r3, [r2, r3]
  2de286:	4a07      	ldr	r2, [pc, #28]	(2de2a4 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x144>)
  2de288:	3308      	adds	r3, #8
  2de28a:	508b      	str	r3, [r1, r2]
  2de28c:	bc1c      	pop	{r2, r3, r4}
  2de28e:	4690      	mov	r8, r2
  2de290:	4699      	mov	r9, r3
  2de292:	46a2      	mov	sl, r4
  2de294:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2de296:	f7a3 f8c5 	bl	281424 <_ZdlPv>
  2de29a:	e7d2      	b.n	2de242 <_ZN21CustomSkyBoxSceneNodeD1Ev+0xe2>
  2de29c:	00395a12 	.word	0x00395a12
  2de2a0:	00000d8c 	.word	0x00000d8c
  2de2a4:	0000058c 	.word	0x0000058c
  2de2a8:	00000584 	.word	0x00000584
  2de2ac:	00000574 	.word	0x00000574
  2de2b0:	0000055c 	.word	0x0000055c
  2de2b4:	000014fc 	.word	0x000014fc
  2de2b8:	00000534 	.word	0x00000534
  2de2bc:	00001f2c 	.word	0x00001f2c
