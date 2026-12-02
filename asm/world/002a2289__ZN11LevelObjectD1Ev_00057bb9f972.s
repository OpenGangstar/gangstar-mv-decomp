/* _ZN11LevelObjectD1Ev
 * LevelObject::~LevelObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50566
 * Address: 0x002a2289  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50566
 * Status: analysis listing
 */

002a2288 <_ZN11LevelObjectD1Ev>:
  2a2288:	b570      	push	{r4, r5, r6, lr}
  2a228a:	4d1e      	ldr	r5, [pc, #120]	(2a2304 <_ZN11LevelObjectD1Ev+0x7c>)
  2a228c:	4b1e      	ldr	r3, [pc, #120]	(2a2308 <_ZN11LevelObjectD1Ev+0x80>)
  2a228e:	1c04      	adds	r4, r0, #0
  2a2290:	447d      	add	r5, pc
  2a2292:	58eb      	ldr	r3, [r5, r3]
  2a2294:	2625      	movs	r6, #37
  2a2296:	3308      	adds	r3, #8
  2a2298:	6003      	str	r3, [r0, #0]
  2a229a:	f7e0 f8b5 	bl	282408 <_ZN11Application11GetInstanceEv>
  2a229e:	5da3      	ldrb	r3, [r4, r6]
  2a22a0:	2bff      	cmp	r3, #255
  2a22a2:	d008      	beq.n	2a22b6 <_ZN11LevelObjectD1Ev+0x2e>
  2a22a4:	6963      	ldr	r3, [r4, #20]
  2a22a6:	2b00      	cmp	r3, #0
  2a22a8:	d005      	beq.n	2a22b6 <_ZN11LevelObjectD1Ev+0x2e>
  2a22aa:	f011 fb3d 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a22ae:	5da1      	ldrb	r1, [r4, r6]
  2a22b0:	6962      	ldr	r2, [r4, #20]
  2a22b2:	f011 f8cd 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  2a22b6:	6920      	ldr	r0, [r4, #16]
  2a22b8:	2800      	cmp	r0, #0
  2a22ba:	d009      	beq.n	2a22d0 <_ZN11LevelObjectD1Ev+0x48>
  2a22bc:	4b13      	ldr	r3, [pc, #76]	(2a230c <_ZN11LevelObjectD1Ev+0x84>)
  2a22be:	58ea      	ldr	r2, [r5, r3]
  2a22c0:	2324      	movs	r3, #36
  2a22c2:	5ce3      	ldrb	r3, [r4, r3]
  2a22c4:	5cd3      	ldrb	r3, [r2, r3]
  2a22c6:	2bff      	cmp	r3, #255
  2a22c8:	d015      	beq.n	2a22f6 <_ZN11LevelObjectD1Ev+0x6e>
  2a22ca:	1c20      	adds	r0, r4, #0
  2a22cc:	f7ff fd92 	bl	2a1df4 <_ZN11LevelObject13dropSceneNodeEv>
  2a22d0:	69e0      	ldr	r0, [r4, #28]
  2a22d2:	2800      	cmp	r0, #0
  2a22d4:	d001      	beq.n	2a22da <_ZN11LevelObjectD1Ev+0x52>
  2a22d6:	f7df f89f 	bl	281418 <_ZdaPv>
  2a22da:	69a5      	ldr	r5, [r4, #24]
  2a22dc:	2600      	movs	r6, #0
  2a22de:	61e6      	str	r6, [r4, #28]
  2a22e0:	2d00      	cmp	r5, #0
  2a22e2:	d006      	beq.n	2a22f2 <_ZN11LevelObjectD1Ev+0x6a>
  2a22e4:	1c28      	adds	r0, r5, #0
  2a22e6:	f00a f809 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  2a22ea:	1c28      	adds	r0, r5, #0
  2a22ec:	f7df f89a 	bl	281424 <_ZdlPv>
  2a22f0:	61a6      	str	r6, [r4, #24]
  2a22f2:	1c20      	adds	r0, r4, #0
  2a22f4:	bd70      	pop	{r4, r5, r6, pc}
  2a22f6:	6803      	ldr	r3, [r0, #0]
  2a22f8:	6e9b      	ldr	r3, [r3, #104]
  2a22fa:	4798      	blx	r3
  2a22fc:	6920      	ldr	r0, [r4, #16]
  2a22fe:	f069 fec9 	bl	30c094 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE>
  2a2302:	e7e5      	b.n	2a22d0 <_ZN11LevelObjectD1Ev+0x48>
  2a2304:	003d18f4 	.word	0x003d18f4
  2a2308:	000034e0 	.word	0x000034e0
  2a230c:	00001e74 	.word	0x00001e74
