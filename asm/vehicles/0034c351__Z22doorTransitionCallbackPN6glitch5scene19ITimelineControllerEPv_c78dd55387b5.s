/* _Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv
 * doorTransitionCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67788
 * Address: 0x0034c351  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:doorTransitionCallback
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67788
 * Status: analysis listing
 */

0034c350 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv>:
  34c350:	b5f0      	push	{r4, r5, r6, r7, lr}
  34c352:	4647      	mov	r7, r8
  34c354:	b480      	push	{r7}
  34c356:	23a3      	movs	r3, #163
  34c358:	009b      	lsls	r3, r3, #2
  34c35a:	4d29      	ldr	r5, [pc, #164]	(34c400 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xb0>)
  34c35c:	1c07      	adds	r7, r0, #0
  34c35e:	58c8      	ldr	r0, [r1, r3]
  34c360:	447d      	add	r5, pc
  34c362:	1c0c      	adds	r4, r1, #0
  34c364:	2800      	cmp	r0, #0
  34c366:	d027      	beq.n	34c3b8 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x68>
  34c368:	26a4      	movs	r6, #164
  34c36a:	00b6      	lsls	r6, r6, #2
  34c36c:	598b      	ldr	r3, [r1, r6]
  34c36e:	2b00      	cmp	r3, #0
  34c370:	d022      	beq.n	34c3b8 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x68>
  34c372:	6803      	ldr	r3, [r0, #0]
  34c374:	6c5b      	ldr	r3, [r3, #68]
  34c376:	4798      	blx	r3
  34c378:	4680      	mov	r8, r0
  34c37a:	59a0      	ldr	r0, [r4, r6]
  34c37c:	6803      	ldr	r3, [r0, #0]
  34c37e:	6c5b      	ldr	r3, [r3, #68]
  34c380:	4798      	blx	r3
  34c382:	4643      	mov	r3, r8
  34c384:	491f      	ldr	r1, [pc, #124]	(34c404 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xb4>)
  34c386:	1bdf      	subs	r7, r3, r7
  34c388:	427e      	negs	r6, r7
  34c38a:	417e      	adcs	r6, r7
  34c38c:	1869      	adds	r1, r5, r1
  34c38e:	1c20      	adds	r0, r4, #0
  34c390:	1c32      	adds	r2, r6, #0
  34c392:	f7fa f85d 	bl	346450 <_ZNK7Vehicle10isDoorAnimEPKcb>
  34c396:	2800      	cmp	r0, #0
  34c398:	d011      	beq.n	34c3be <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x6e>
  34c39a:	2e00      	cmp	r6, #0
  34c39c:	d024      	beq.n	34c3e8 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x98>
  34c39e:	23fd      	movs	r3, #253
  34c3a0:	009b      	lsls	r3, r3, #2
  34c3a2:	2201      	movs	r2, #1
  34c3a4:	54e2      	strb	r2, [r4, r3]
  34c3a6:	4b18      	ldr	r3, [pc, #96]	(34c408 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xb8>)
  34c3a8:	2200      	movs	r2, #0
  34c3aa:	54e2      	strb	r2, [r4, r3]
  34c3ac:	23fe      	movs	r3, #254
  34c3ae:	009b      	lsls	r3, r3, #2
  34c3b0:	54e2      	strb	r2, [r4, r3]
  34c3b2:	1c20      	adds	r0, r4, #0
  34c3b4:	f7ff ff94 	bl	34c2e0 <_ZN7Vehicle12onDoorClosedEv>
  34c3b8:	bc04      	pop	{r2}
  34c3ba:	4690      	mov	r8, r2
  34c3bc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34c3be:	4913      	ldr	r1, [pc, #76]	(34c40c <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xbc>)
  34c3c0:	1c20      	adds	r0, r4, #0
  34c3c2:	1c32      	adds	r2, r6, #0
  34c3c4:	1869      	adds	r1, r5, r1
  34c3c6:	f7fa f843 	bl	346450 <_ZNK7Vehicle10isDoorAnimEPKcb>
  34c3ca:	1e07      	subs	r7, r0, #0
  34c3cc:	d1e5      	bne.n	34c39a <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x4a>
  34c3ce:	4910      	ldr	r1, [pc, #64]	(34c410 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xc0>)
  34c3d0:	1c20      	adds	r0, r4, #0
  34c3d2:	1c32      	adds	r2, r6, #0
  34c3d4:	1869      	adds	r1, r5, r1
  34c3d6:	f7fa f83b 	bl	346450 <_ZNK7Vehicle10isDoorAnimEPKcb>
  34c3da:	2800      	cmp	r0, #0
  34c3dc:	d0ec      	beq.n	34c3b8 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x68>
  34c3de:	2e00      	cmp	r6, #0
  34c3e0:	d10a      	bne.n	34c3f8 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xa8>
  34c3e2:	4b0c      	ldr	r3, [pc, #48]	(34c414 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xc4>)
  34c3e4:	54e6      	strb	r6, [r4, r3]
  34c3e6:	e7e7      	b.n	34c3b8 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x68>
  34c3e8:	4b0a      	ldr	r3, [pc, #40]	(34c414 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xc4>)
  34c3ea:	2201      	movs	r2, #1
  34c3ec:	54e2      	strb	r2, [r4, r3]
  34c3ee:	3302      	adds	r3, #2
  34c3f0:	54e6      	strb	r6, [r4, r3]
  34c3f2:	3302      	adds	r3, #2
  34c3f4:	54e6      	strb	r6, [r4, r3]
  34c3f6:	e7dc      	b.n	34c3b2 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x62>
  34c3f8:	23fd      	movs	r3, #253
  34c3fa:	009b      	lsls	r3, r3, #2
  34c3fc:	54e7      	strb	r7, [r4, r3]
  34c3fe:	e7db      	b.n	34c3b8 <_Z22doorTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x68>
  34c400:	00327824 	.word	0x00327824
  34c404:	fff4ecbc 	.word	0xfff4ecbc
  34c408:	000003f6 	.word	0x000003f6
  34c40c:	fff4edf0 	.word	0xfff4edf0
  34c410:	fff4ed94 	.word	0xfff4ed94
  34c414:	000003f5 	.word	0x000003f5
