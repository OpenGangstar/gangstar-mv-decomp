/* _ZN16SceneNodeManagerC2Ev
 * SceneNodeManager::SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68207
 * Address: 0x002b32e5  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68207
 * Status: analysis listing
 */

002b32e4 <_ZN16SceneNodeManagerC2Ev>:
  2b32e4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b32e6:	2300      	movs	r3, #0
  2b32e8:	6043      	str	r3, [r0, #4]
  2b32ea:	7003      	strb	r3, [r0, #0]
  2b32ec:	6103      	str	r3, [r0, #16]
  2b32ee:	6183      	str	r3, [r0, #24]
  2b32f0:	61c3      	str	r3, [r0, #28]
  2b32f2:	6203      	str	r3, [r0, #32]
  2b32f4:	2285      	movs	r2, #133
  2b32f6:	23fa      	movs	r3, #250
  2b32f8:	00d2      	lsls	r2, r2, #3
  2b32fa:	009b      	lsls	r3, r3, #2
  2b32fc:	5083      	str	r3, [r0, r2]
  2b32fe:	4a15      	ldr	r2, [pc, #84]	(2b3354 <_ZN16SceneNodeManagerC2Ev+0x70>)
  2b3300:	1c07      	adds	r7, r0, #0
  2b3302:	2680      	movs	r6, #128
  2b3304:	60b8      	str	r0, [r7, #8]
  2b3306:	60f8      	str	r0, [r7, #12]
  2b3308:	5083      	str	r3, [r0, r2]
  2b330a:	1c04      	adds	r4, r0, #0
  2b330c:	2500      	movs	r5, #0
  2b330e:	0076      	lsls	r6, r6, #1
  2b3310:	1c28      	adds	r0, r5, #0
  2b3312:	2108      	movs	r1, #8
  2b3314:	f7ff ffd2 	bl	2b32bc <_Z10crcReflectjc>
  2b3318:	0600      	lsls	r0, r0, #24
  2b331a:	6260      	str	r0, [r4, #36]
  2b331c:	2300      	movs	r3, #0
  2b331e:	e004      	b.n	2b332a <_ZN16SceneNodeManagerC2Ev+0x46>
  2b3320:	1c10      	adds	r0, r2, #0
  2b3322:	3301      	adds	r3, #1
  2b3324:	4048      	eors	r0, r1
  2b3326:	2b08      	cmp	r3, #8
  2b3328:	d009      	beq.n	2b333e <_ZN16SceneNodeManagerC2Ev+0x5a>
  2b332a:	0041      	lsls	r1, r0, #1
  2b332c:	2200      	movs	r2, #0
  2b332e:	2800      	cmp	r0, #0
  2b3330:	daf6      	bge.n	2b3320 <_ZN16SceneNodeManagerC2Ev+0x3c>
  2b3332:	4a09      	ldr	r2, [pc, #36]	(2b3358 <_ZN16SceneNodeManagerC2Ev+0x74>)
  2b3334:	3301      	adds	r3, #1
  2b3336:	1c10      	adds	r0, r2, #0
  2b3338:	4048      	eors	r0, r1
  2b333a:	2b08      	cmp	r3, #8
  2b333c:	d1f5      	bne.n	2b332a <_ZN16SceneNodeManagerC2Ev+0x46>
  2b333e:	6260      	str	r0, [r4, #36]
  2b3340:	2120      	movs	r1, #32
  2b3342:	f7ff ffbb 	bl	2b32bc <_Z10crcReflectjc>
  2b3346:	3501      	adds	r5, #1
  2b3348:	6260      	str	r0, [r4, #36]
  2b334a:	3404      	adds	r4, #4
  2b334c:	42b5      	cmp	r5, r6
  2b334e:	d1df      	bne.n	2b3310 <_ZN16SceneNodeManagerC2Ev+0x2c>
  2b3350:	1c38      	adds	r0, r7, #0
  2b3352:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b3354:	00000424 	.word	0x00000424
  2b3358:	04c11db7 	.word	0x04c11db7
