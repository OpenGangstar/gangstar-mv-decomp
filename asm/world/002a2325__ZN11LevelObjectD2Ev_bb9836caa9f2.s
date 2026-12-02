/* _ZN11LevelObjectD2Ev
 * LevelObject::~LevelObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55981
 * Address: 0x002a2325  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55981
 * Status: analysis listing
 */

002a2324 <_ZN11LevelObjectD2Ev>:
  2a2324:	b570      	push	{r4, r5, r6, lr}
  2a2326:	4d1e      	ldr	r5, [pc, #120]	(2a23a0 <_ZN11LevelObjectD2Ev+0x7c>)
  2a2328:	4b1e      	ldr	r3, [pc, #120]	(2a23a4 <_ZN11LevelObjectD2Ev+0x80>)
  2a232a:	1c04      	adds	r4, r0, #0
  2a232c:	447d      	add	r5, pc
  2a232e:	58eb      	ldr	r3, [r5, r3]
  2a2330:	2625      	movs	r6, #37
  2a2332:	3308      	adds	r3, #8
  2a2334:	6003      	str	r3, [r0, #0]
  2a2336:	f7e0 f867 	bl	282408 <_ZN11Application11GetInstanceEv>
  2a233a:	5da3      	ldrb	r3, [r4, r6]
  2a233c:	2bff      	cmp	r3, #255
  2a233e:	d008      	beq.n	2a2352 <_ZN11LevelObjectD2Ev+0x2e>
  2a2340:	6963      	ldr	r3, [r4, #20]
  2a2342:	2b00      	cmp	r3, #0
  2a2344:	d005      	beq.n	2a2352 <_ZN11LevelObjectD2Ev+0x2e>
  2a2346:	f011 faef 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a234a:	5da1      	ldrb	r1, [r4, r6]
  2a234c:	6962      	ldr	r2, [r4, #20]
  2a234e:	f011 f87f 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  2a2352:	6920      	ldr	r0, [r4, #16]
  2a2354:	2800      	cmp	r0, #0
  2a2356:	d009      	beq.n	2a236c <_ZN11LevelObjectD2Ev+0x48>
  2a2358:	4b13      	ldr	r3, [pc, #76]	(2a23a8 <_ZN11LevelObjectD2Ev+0x84>)
  2a235a:	58ea      	ldr	r2, [r5, r3]
  2a235c:	2324      	movs	r3, #36
  2a235e:	5ce3      	ldrb	r3, [r4, r3]
  2a2360:	5cd3      	ldrb	r3, [r2, r3]
  2a2362:	2bff      	cmp	r3, #255
  2a2364:	d015      	beq.n	2a2392 <_ZN11LevelObjectD2Ev+0x6e>
  2a2366:	1c20      	adds	r0, r4, #0
  2a2368:	f7ff fd44 	bl	2a1df4 <_ZN11LevelObject13dropSceneNodeEv>
  2a236c:	69e0      	ldr	r0, [r4, #28]
  2a236e:	2800      	cmp	r0, #0
  2a2370:	d001      	beq.n	2a2376 <_ZN11LevelObjectD2Ev+0x52>
  2a2372:	f7df f851 	bl	281418 <_ZdaPv>
  2a2376:	69a5      	ldr	r5, [r4, #24]
  2a2378:	2600      	movs	r6, #0
  2a237a:	61e6      	str	r6, [r4, #28]
  2a237c:	2d00      	cmp	r5, #0
  2a237e:	d006      	beq.n	2a238e <_ZN11LevelObjectD2Ev+0x6a>
  2a2380:	1c28      	adds	r0, r5, #0
  2a2382:	f009 ffbb 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2a2386:	1c28      	adds	r0, r5, #0
  2a2388:	f7df f84c 	bl	281424 <_ZdlPv>
  2a238c:	61a6      	str	r6, [r4, #24]
  2a238e:	1c20      	adds	r0, r4, #0
  2a2390:	bd70      	pop	{r4, r5, r6, pc}
  2a2392:	6803      	ldr	r3, [r0, #0]
  2a2394:	6e9b      	ldr	r3, [r3, #104]
  2a2396:	4798      	blx	r3
  2a2398:	6920      	ldr	r0, [r4, #16]
  2a239a:	f069 fe7b 	bl	30c094 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE>
  2a239e:	e7e5      	b.n	2a236c <_ZN11LevelObjectD2Ev+0x48>
  2a23a0:	003d1858 	.word	0x003d1858
  2a23a4:	000034e0 	.word	0x000034e0
  2a23a8:	00001e74 	.word	0x00001e74
