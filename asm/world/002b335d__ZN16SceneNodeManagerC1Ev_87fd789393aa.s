/* _ZN16SceneNodeManagerC1Ev
 * SceneNodeManager::SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63498
 * Address: 0x002b335d  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63498
 * Status: analysis listing
 */

002b335c <_ZN16SceneNodeManagerC1Ev>:
  2b335c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b335e:	2300      	movs	r3, #0
  2b3360:	6043      	str	r3, [r0, #4]
  2b3362:	7003      	strb	r3, [r0, #0]
  2b3364:	6103      	str	r3, [r0, #16]
  2b3366:	6183      	str	r3, [r0, #24]
  2b3368:	61c3      	str	r3, [r0, #28]
  2b336a:	6203      	str	r3, [r0, #32]
  2b336c:	2285      	movs	r2, #133
  2b336e:	23fa      	movs	r3, #250
  2b3370:	00d2      	lsls	r2, r2, #3
  2b3372:	009b      	lsls	r3, r3, #2
  2b3374:	5083      	str	r3, [r0, r2]
  2b3376:	4a15      	ldr	r2, [pc, #84]	(2b33cc <_ZN16SceneNodeManagerC1Ev+0x70>)
  2b3378:	1c07      	adds	r7, r0, #0
  2b337a:	2680      	movs	r6, #128
  2b337c:	60b8      	str	r0, [r7, #8]
  2b337e:	60f8      	str	r0, [r7, #12]
  2b3380:	5083      	str	r3, [r0, r2]
  2b3382:	1c04      	adds	r4, r0, #0
  2b3384:	2500      	movs	r5, #0
  2b3386:	0076      	lsls	r6, r6, #1
  2b3388:	1c28      	adds	r0, r5, #0
  2b338a:	2108      	movs	r1, #8
  2b338c:	f7ff ff96 	bl	2b32bc <_Z10crcReflectjc>
  2b3390:	0600      	lsls	r0, r0, #24
  2b3392:	6260      	str	r0, [r4, #36]
  2b3394:	2300      	movs	r3, #0
  2b3396:	e004      	b.n	2b33a2 <_ZN16SceneNodeManagerC1Ev+0x46>
  2b3398:	1c10      	adds	r0, r2, #0
  2b339a:	3301      	adds	r3, #1
  2b339c:	4048      	eors	r0, r1
  2b339e:	2b08      	cmp	r3, #8
  2b33a0:	d009      	beq.n	2b33b6 <_ZN16SceneNodeManagerC1Ev+0x5a>
  2b33a2:	0041      	lsls	r1, r0, #1
  2b33a4:	2200      	movs	r2, #0
  2b33a6:	2800      	cmp	r0, #0
  2b33a8:	daf6      	bge.n	2b3398 <_ZN16SceneNodeManagerC1Ev+0x3c>
  2b33aa:	4a09      	ldr	r2, [pc, #36]	(2b33d0 <_ZN16SceneNodeManagerC1Ev+0x74>)
  2b33ac:	3301      	adds	r3, #1
  2b33ae:	1c10      	adds	r0, r2, #0
  2b33b0:	4048      	eors	r0, r1
  2b33b2:	2b08      	cmp	r3, #8
  2b33b4:	d1f5      	bne.n	2b33a2 <_ZN16SceneNodeManagerC1Ev+0x46>
  2b33b6:	6260      	str	r0, [r4, #36]
  2b33b8:	2120      	movs	r1, #32
  2b33ba:	f7ff ff7f 	bl	2b32bc <_Z10crcReflectjc>
  2b33be:	3501      	adds	r5, #1
  2b33c0:	6260      	str	r0, [r4, #36]
  2b33c2:	3404      	adds	r4, #4
  2b33c4:	42b5      	cmp	r5, r6
  2b33c6:	d1df      	bne.n	2b3388 <_ZN16SceneNodeManagerC1Ev+0x2c>
  2b33c8:	1c38      	adds	r0, r7, #0
  2b33ca:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b33cc:	00000424 	.word	0x00000424
  2b33d0:	04c11db7 	.word	0x04c11db7
