/* _ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleEnterCarButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71346
 * Address: 0x002c2381  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71346
 * Status: analysis listing
 */

002c2380 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>:
  2c2380:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c2382:	4657      	mov	r7, sl
  2c2384:	4646      	mov	r6, r8
  2c2386:	b4c0      	push	{r6, r7}
  2c2388:	4c25      	ldr	r4, [pc, #148]	(2c2420 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0xa0>)
  2c238a:	688b      	ldr	r3, [r1, #8]
  2c238c:	1c05      	adds	r5, r0, #0
  2c238e:	447c      	add	r4, pc
  2c2390:	2b02      	cmp	r3, #2
  2c2392:	d003      	beq.n	2c239c <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x1c>
  2c2394:	bc0c      	pop	{r2, r3}
  2c2396:	4690      	mov	r8, r2
  2c2398:	469a      	mov	sl, r3
  2c239a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c239c:	6847      	ldr	r7, [r0, #4]
  2c239e:	2296      	movs	r2, #150
  2c23a0:	0052      	lsls	r2, r2, #1
  2c23a2:	683b      	ldr	r3, [r7, #0]
  2c23a4:	4690      	mov	r8, r2
  2c23a6:	589b      	ldr	r3, [r3, r2]
  2c23a8:	469a      	mov	sl, r3
  2c23aa:	4b1e      	ldr	r3, [pc, #120]	(2c2424 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0xa4>)
  2c23ac:	58e6      	ldr	r6, [r4, r3]
  2c23ae:	6833      	ldr	r3, [r6, #0]
  2c23b0:	1d18      	adds	r0, r3, #4
  2c23b2:	685b      	ldr	r3, [r3, #4]
  2c23b4:	6fdb      	ldr	r3, [r3, #124]
  2c23b6:	4798      	blx	r3
  2c23b8:	2101      	movs	r1, #1
  2c23ba:	1c02      	adds	r2, r0, #0
  2c23bc:	1c38      	adds	r0, r7, #0
  2c23be:	47d0      	blx	sl
  2c23c0:	2800      	cmp	r0, #0
  2c23c2:	d123      	bne.n	2c240c <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x8c>
  2c23c4:	686f      	ldr	r7, [r5, #4]
  2c23c6:	4642      	mov	r2, r8
  2c23c8:	683b      	ldr	r3, [r7, #0]
  2c23ca:	589b      	ldr	r3, [r3, r2]
  2c23cc:	4698      	mov	r8, r3
  2c23ce:	6833      	ldr	r3, [r6, #0]
  2c23d0:	1d18      	adds	r0, r3, #4
  2c23d2:	685b      	ldr	r3, [r3, #4]
  2c23d4:	6fdb      	ldr	r3, [r3, #124]
  2c23d6:	4798      	blx	r3
  2c23d8:	2100      	movs	r1, #0
  2c23da:	1c02      	adds	r2, r0, #0
  2c23dc:	1c38      	adds	r0, r7, #0
  2c23de:	47c0      	blx	r8
  2c23e0:	2800      	cmp	r0, #0
  2c23e2:	d109      	bne.n	2c23f8 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x78>
  2c23e4:	686a      	ldr	r2, [r5, #4]
  2c23e6:	23a0      	movs	r3, #160
  2c23e8:	009b      	lsls	r3, r3, #2
  2c23ea:	58d0      	ldr	r0, [r2, r3]
  2c23ec:	4b0e      	ldr	r3, [pc, #56]	(2c2428 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0xa8>)
  2c23ee:	58e3      	ldr	r3, [r4, r3]
  2c23f0:	8819      	ldrh	r1, [r3, #0]
  2c23f2:	f054 f999 	bl	316728 <_ZN9Character25teleportToNearestTriangleEt>
  2c23f6:	e7cd      	b.n	2c2394 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x14>
  2c23f8:	f08e fd38 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c23fc:	2100      	movs	r1, #0
  2c23fe:	f08e fbd9 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c2402:	6830      	ldr	r0, [r6, #0]
  2c2404:	2100      	movs	r1, #0
  2c2406:	f067 f851 	bl	3294ac <_ZN6Player11stopDrivingEb>
  2c240a:	e7c3      	b.n	2c2394 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x14>
  2c240c:	f08e fd2e 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c2410:	2100      	movs	r1, #0
  2c2412:	f08e fbcf 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c2416:	6830      	ldr	r0, [r6, #0]
  2c2418:	2101      	movs	r1, #1
  2c241a:	f067 f847 	bl	3294ac <_ZN6Player11stopDrivingEb>
  2c241e:	e7b9      	b.n	2c2394 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x14>
  2c2420:	003b17f6 	.word	0x003b17f6
  2c2424:	00002844 	.word	0x00002844
  2c2428:	00001b2c 	.word	0x00001b2c
