/* _ZN8GSSplash4ctorEPK12StateMachine
 * GSSplash::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52693
 * Address: 0x0029c1e9  Size: 0x1f4
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSplash
 * Source file candidate: GSSplash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52693
 * Status: analysis listing
 */

0029c1e8 <_ZN8GSSplash4ctorEPK12StateMachine>:
  29c1e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  29c1ea:	4657      	mov	r7, sl
  29c1ec:	464e      	mov	r6, r9
  29c1ee:	4645      	mov	r5, r8
  29c1f0:	b4e0      	push	{r5, r6, r7}
  29c1f2:	4c68      	ldr	r4, [pc, #416]	(29c394 <_ZN8GSSplash4ctorEPK12StateMachine+0x1ac>)
  29c1f4:	4b68      	ldr	r3, [pc, #416]	(29c398 <_ZN8GSSplash4ctorEPK12StateMachine+0x1b0>)
  29c1f6:	2201      	movs	r2, #1
  29c1f8:	447c      	add	r4, pc
  29c1fa:	58e3      	ldr	r3, [r4, r3]
  29c1fc:	4680      	mov	r8, r0
  29c1fe:	4f67      	ldr	r7, [pc, #412]	(29c39c <_ZN8GSSplash4ctorEPK12StateMachine+0x1b4>)
  29c200:	701a      	strb	r2, [r3, #0]
  29c202:	4b67      	ldr	r3, [pc, #412]	(29c3a0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1b8>)
  29c204:	2200      	movs	r2, #0
  29c206:	58e3      	ldr	r3, [r4, r3]
  29c208:	701a      	strb	r2, [r3, #0]
  29c20a:	4b66      	ldr	r3, [pc, #408]	(29c3a4 <_ZN8GSSplash4ctorEPK12StateMachine+0x1bc>)
  29c20c:	58e3      	ldr	r3, [r4, r3]
  29c20e:	6818      	ldr	r0, [r3, #0]
  29c210:	f0cb f814 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29c214:	f0b9 fe62 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c218:	f0b8 fdb6 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29c21c:	f7e6 f8f4 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c220:	f7e6 f8f2 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c224:	4b60      	ldr	r3, [pc, #384]	(29c3a8 <_ZN8GSSplash4ctorEPK12StateMachine+0x1c0>)
  29c226:	59e5      	ldr	r5, [r4, r7]
  29c228:	58c3      	ldr	r3, [r0, r3]
  29c22a:	691a      	ldr	r2, [r3, #16]
  29c22c:	23cc      	movs	r3, #204
  29c22e:	58d3      	ldr	r3, [r2, r3]
  29c230:	3b04      	subs	r3, #4
  29c232:	681b      	ldr	r3, [r3, #0]
  29c234:	69d9      	ldr	r1, [r3, #28]
  29c236:	695b      	ldr	r3, [r3, #20]
  29c238:	468a      	mov	sl, r1
  29c23a:	4699      	mov	r9, r3
  29c23c:	682b      	ldr	r3, [r5, #0]
  29c23e:	2b00      	cmp	r3, #0
  29c240:	d066      	beq.n	29c310 <_ZN8GSSplash4ctorEPK12StateMachine+0x128>
  29c242:	4b5a      	ldr	r3, [pc, #360]	(29c3ac <_ZN8GSSplash4ctorEPK12StateMachine+0x1c4>)
  29c244:	58e6      	ldr	r6, [r4, r3]
  29c246:	6835      	ldr	r5, [r6, #0]
  29c248:	2d00      	cmp	r5, #0
  29c24a:	d045      	beq.n	29c2d8 <_ZN8GSSplash4ctorEPK12StateMachine+0xf0>
  29c24c:	59e1      	ldr	r1, [r4, r7]
  29c24e:	2200      	movs	r2, #0
  29c250:	2321      	movs	r3, #33
  29c252:	54ea      	strb	r2, [r5, r3]
  29c254:	6809      	ldr	r1, [r1, #0]
  29c256:	54ca      	strb	r2, [r1, r3]
  29c258:	f7e6 f8d6 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c25c:	4b52      	ldr	r3, [pc, #328]	(29c3a8 <_ZN8GSSplash4ctorEPK12StateMachine+0x1c0>)
  29c25e:	58c3      	ldr	r3, [r0, r3]
  29c260:	6a18      	ldr	r0, [r3, #32]
  29c262:	6803      	ldr	r3, [r0, #0]
  29c264:	68db      	ldr	r3, [r3, #12]
  29c266:	4798      	blx	r3
  29c268:	4642      	mov	r2, r8
  29c26a:	6090      	str	r0, [r2, #8]
  29c26c:	f7e6 f8cc 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c270:	f7e9 f9c2 	bl	2855f8 <_ZN11Application16startSoundThreadEv>
  29c274:	f7e6 f8c8 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c278:	f7e9 f854 	bl	285324 <_ZN11Application15stopSoundThreadEv>
  29c27c:	f7e8 fe8e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29c280:	210d      	movs	r1, #13
  29c282:	2201      	movs	r2, #1
  29c284:	f0d2 fb66 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  29c288:	f7e6 f8be 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c28c:	4b48      	ldr	r3, [pc, #288]	(29c3b0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1c8>)
  29c28e:	58c3      	ldr	r3, [r0, r3]
  29c290:	685b      	ldr	r3, [r3, #4]
  29c292:	2b06      	cmp	r3, #6
  29c294:	d016      	beq.n	29c2c4 <_ZN8GSSplash4ctorEPK12StateMachine+0xdc>
  29c296:	f0b9 fe21 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c29a:	f0b8 fb69 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29c29e:	4b45      	ldr	r3, [pc, #276]	(29c3b4 <_ZN8GSSplash4ctorEPK12StateMachine+0x1cc>)
  29c2a0:	2200      	movs	r2, #0
  29c2a2:	18e4      	adds	r4, r4, r3
  29c2a4:	1c21      	adds	r1, r4, #0
  29c2a6:	f115 fb45 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29c2aa:	f0b9 fe17 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c2ae:	f0b8 fb5f 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29c2b2:	1c21      	adds	r1, r4, #0
  29c2b4:	2200      	movs	r2, #0
  29c2b6:	f115 fb3d 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29c2ba:	bc1c      	pop	{r2, r3, r4}
  29c2bc:	4690      	mov	r8, r2
  29c2be:	4699      	mov	r9, r3
  29c2c0:	46a2      	mov	sl, r4
  29c2c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29c2c4:	f0b9 fe0a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c2c8:	f0b8 fb52 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29c2cc:	493a      	ldr	r1, [pc, #232]	(29c3b8 <_ZN8GSSplash4ctorEPK12StateMachine+0x1d0>)
  29c2ce:	2201      	movs	r2, #1
  29c2d0:	1861      	adds	r1, r4, r1
  29c2d2:	f115 fb2f 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29c2d6:	e7de      	b.n	29c296 <_ZN8GSSplash4ctorEPK12StateMachine+0xae>
  29c2d8:	4653      	mov	r3, sl
  29c2da:	4649      	mov	r1, r9
  29c2dc:	1a5a      	subs	r2, r3, r1
  29c2de:	23f0      	movs	r3, #240
  29c2e0:	009b      	lsls	r3, r3, #2
  29c2e2:	429a      	cmp	r2, r3
  29c2e4:	d030      	beq.n	29c348 <_ZN8GSSplash4ctorEPK12StateMachine+0x160>
  29c2e6:	23c8      	movs	r3, #200
  29c2e8:	009b      	lsls	r3, r3, #2
  29c2ea:	429a      	cmp	r2, r3
  29c2ec:	d03f      	beq.n	29c36e <_ZN8GSSplash4ctorEPK12StateMachine+0x186>
  29c2ee:	4b33      	ldr	r3, [pc, #204]	(29c3bc <_ZN8GSSplash4ctorEPK12StateMachine+0x1d4>)
  29c2f0:	429a      	cmp	r2, r3
  29c2f2:	d01b      	beq.n	29c32c <_ZN8GSSplash4ctorEPK12StateMachine+0x144>
  29c2f4:	4932      	ldr	r1, [pc, #200]	(29c3c0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1d8>)
  29c2f6:	2246      	movs	r2, #70
  29c2f8:	2301      	movs	r3, #1
  29c2fa:	1861      	adds	r1, r4, r1
  29c2fc:	2034      	movs	r0, #52
  29c2fe:	f7e5 f90f 	bl	281520 <_Z11CustomAllocjPKcii>
  29c302:	4930      	ldr	r1, [pc, #192]	(29c3c4 <_ZN8GSSplash4ctorEPK12StateMachine+0x1dc>)
  29c304:	1c05      	adds	r5, r0, #0
  29c306:	1861      	adds	r1, r4, r1
  29c308:	f0c8 fc0e 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29c30c:	6035      	str	r5, [r6, #0]
  29c30e:	e79d      	b.n	29c24c <_ZN8GSSplash4ctorEPK12StateMachine+0x64>
  29c310:	492b      	ldr	r1, [pc, #172]	(29c3c0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1d8>)
  29c312:	2232      	movs	r2, #50
  29c314:	2301      	movs	r3, #1
  29c316:	1861      	adds	r1, r4, r1
  29c318:	2034      	movs	r0, #52
  29c31a:	f7e5 f901 	bl	281520 <_Z11CustomAllocjPKcii>
  29c31e:	492a      	ldr	r1, [pc, #168]	(29c3c8 <_ZN8GSSplash4ctorEPK12StateMachine+0x1e0>)
  29c320:	1c06      	adds	r6, r0, #0
  29c322:	1861      	adds	r1, r4, r1
  29c324:	f0c8 fc00 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29c328:	602e      	str	r6, [r5, #0]
  29c32a:	e78a      	b.n	29c242 <_ZN8GSSplash4ctorEPK12StateMachine+0x5a>
  29c32c:	4924      	ldr	r1, [pc, #144]	(29c3c0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1d8>)
  29c32e:	2241      	movs	r2, #65
  29c330:	2301      	movs	r3, #1
  29c332:	1861      	adds	r1, r4, r1
  29c334:	2034      	movs	r0, #52
  29c336:	f7e5 f8f3 	bl	281520 <_Z11CustomAllocjPKcii>
  29c33a:	4924      	ldr	r1, [pc, #144]	(29c3cc <_ZN8GSSplash4ctorEPK12StateMachine+0x1e4>)
  29c33c:	1c05      	adds	r5, r0, #0
  29c33e:	1861      	adds	r1, r4, r1
  29c340:	f0c8 fbf2 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29c344:	6035      	str	r5, [r6, #0]
  29c346:	e781      	b.n	29c24c <_ZN8GSSplash4ctorEPK12StateMachine+0x64>
  29c348:	491d      	ldr	r1, [pc, #116]	(29c3c0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1d8>)
  29c34a:	2237      	movs	r2, #55
  29c34c:	2301      	movs	r3, #1
  29c34e:	1861      	adds	r1, r4, r1
  29c350:	2034      	movs	r0, #52
  29c352:	f7e5 f8e5 	bl	281520 <_Z11CustomAllocjPKcii>
  29c356:	491e      	ldr	r1, [pc, #120]	(29c3d0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1e8>)
  29c358:	1c05      	adds	r5, r0, #0
  29c35a:	1861      	adds	r1, r4, r1
  29c35c:	f0c8 fbe4 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29c360:	4b1c      	ldr	r3, [pc, #112]	(29c3d4 <_ZN8GSSplash4ctorEPK12StateMachine+0x1ec>)
  29c362:	22fc      	movs	r2, #252
  29c364:	0592      	lsls	r2, r2, #22
  29c366:	58e3      	ldr	r3, [r4, r3]
  29c368:	6035      	str	r5, [r6, #0]
  29c36a:	601a      	str	r2, [r3, #0]
  29c36c:	e76e      	b.n	29c24c <_ZN8GSSplash4ctorEPK12StateMachine+0x64>
  29c36e:	4914      	ldr	r1, [pc, #80]	(29c3c0 <_ZN8GSSplash4ctorEPK12StateMachine+0x1d8>)
  29c370:	223c      	movs	r2, #60
  29c372:	2301      	movs	r3, #1
  29c374:	1861      	adds	r1, r4, r1
  29c376:	2034      	movs	r0, #52
  29c378:	f7e5 f8d2 	bl	281520 <_Z11CustomAllocjPKcii>
  29c37c:	4911      	ldr	r1, [pc, #68]	(29c3c4 <_ZN8GSSplash4ctorEPK12StateMachine+0x1dc>)
  29c37e:	1c05      	adds	r5, r0, #0
  29c380:	1861      	adds	r1, r4, r1
  29c382:	f0c8 fbd1 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29c386:	4b13      	ldr	r3, [pc, #76]	(29c3d4 <_ZN8GSSplash4ctorEPK12StateMachine+0x1ec>)
  29c388:	4a13      	ldr	r2, [pc, #76]	(29c3d8 <_ZN8GSSplash4ctorEPK12StateMachine+0x1f0>)
  29c38a:	6035      	str	r5, [r6, #0]
  29c38c:	58e3      	ldr	r3, [r4, r3]
  29c38e:	601a      	str	r2, [r3, #0]
  29c390:	e75c      	b.n	29c24c <_ZN8GSSplash4ctorEPK12StateMachine+0x64>
  29c392:	46c0      	nop			(mov r8, r8)
  29c394:	003d798c 	.word	0x003d798c
  29c398:	000025e0 	.word	0x000025e0
  29c39c:	00000f60 	.word	0x00000f60
  29c3a0:	00001718 	.word	0x00001718
  29c3a4:	00000554 	.word	0x00000554
  29c3a8:	000179bc 	.word	0x000179bc
  29c3ac:	000019ac 	.word	0x000019ac
  29c3b0:	000179e0 	.word	0x000179e0
  29c3b4:	fff451e8 	.word	0xfff451e8
  29c3b8:	fff452b0 	.word	0xfff452b0
  29c3bc:	00000356 	.word	0x00000356
  29c3c0:	fff453e4 	.word	0xfff453e4
  29c3c4:	fff45188 	.word	0xfff45188
  29c3c8:	fff451b0 	.word	0xfff451b0
  29c3cc:	fff4519c 	.word	0xfff4519c
  29c3d0:	fff4525c 	.word	0xfff4525c
  29c3d4:	0000174c 	.word	0x0000174c
  29c3d8:	3f266666 	.word	0x3f266666
