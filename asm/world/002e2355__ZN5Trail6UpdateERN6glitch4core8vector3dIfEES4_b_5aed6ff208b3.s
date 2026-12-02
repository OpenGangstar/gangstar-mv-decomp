/* _ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b
 * Trail::Update(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47104
 * Address: 0x002e2355  Size: 0xda
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47104
 * Status: analysis listing
 */

002e2354 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b>:
  2e2354:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e2356:	4657      	mov	r7, sl
  2e2358:	4646      	mov	r6, r8
  2e235a:	b4c0      	push	{r6, r7}
  2e235c:	1c16      	adds	r6, r2, #0
  2e235e:	6ac2      	ldr	r2, [r0, #44]
  2e2360:	1c04      	adds	r4, r0, #0
  2e2362:	1c0d      	adds	r5, r1, #0
  2e2364:	2a01      	cmp	r2, #1
  2e2366:	dd28      	ble.n	2e23ba <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0x66>
  2e2368:	6b62      	ldr	r2, [r4, #52]
  2e236a:	6808      	ldr	r0, [r1, #0]
  2e236c:	686f      	ldr	r7, [r5, #4]
  2e236e:	6b21      	ldr	r1, [r4, #48]
  2e2370:	4690      	mov	r8, r2
  2e2372:	2b00      	cmp	r3, #0
  2e2374:	d11d      	bne.n	2e23b2 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0x5e>
  2e2376:	f79c ea96 	blx	27e8a4 <_stack+0x1fe8a4>
  2e237a:	4641      	mov	r1, r8
  2e237c:	4682      	mov	sl, r0
  2e237e:	1c38      	adds	r0, r7, #0
  2e2380:	f79c ea90 	blx	27e8a4 <_stack+0x1fe8a4>
  2e2384:	4651      	mov	r1, sl
  2e2386:	1c07      	adds	r7, r0, #0
  2e2388:	4650      	mov	r0, sl
  2e238a:	f79c ef00 	blx	27f18c <_stack+0x1ff18c>
  2e238e:	1c39      	adds	r1, r7, #0
  2e2390:	4680      	mov	r8, r0
  2e2392:	1c38      	adds	r0, r7, #0
  2e2394:	f79c eefa 	blx	27f18c <_stack+0x1ff18c>
  2e2398:	1c01      	adds	r1, r0, #0
  2e239a:	4640      	mov	r0, r8
  2e239c:	f79c ee1e 	blx	27efdc <_stack+0x1fefdc>
  2e23a0:	2100      	movs	r1, #0
  2e23a2:	f79c ee1c 	blx	27efdc <_stack+0x1fefdc>
  2e23a6:	1c01      	adds	r1, r0, #0
  2e23a8:	6be0      	ldr	r0, [r4, #60]
  2e23aa:	f79c ec1a 	blx	27ebe0 <_stack+0x1febe0>
  2e23ae:	2800      	cmp	r0, #0
  2e23b0:	d025      	beq.n	2e23fe <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0xaa>
  2e23b2:	2744      	movs	r7, #68
  2e23b4:	5de3      	ldrb	r3, [r4, r7]
  2e23b6:	2b00      	cmp	r3, #0
  2e23b8:	d10a      	bne.n	2e23d0 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0x7c>
  2e23ba:	1c20      	adds	r0, r4, #0
  2e23bc:	1c29      	adds	r1, r5, #0
  2e23be:	1c32      	adds	r2, r6, #0
  2e23c0:	2300      	movs	r3, #0
  2e23c2:	f7ff ff09 	bl	2e21d8 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  2e23c6:	2001      	movs	r0, #1
  2e23c8:	bc0c      	pop	{r2, r3}
  2e23ca:	4690      	mov	r8, r2
  2e23cc:	469a      	mov	sl, r3
  2e23ce:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e23d0:	1c21      	adds	r1, r4, #0
  2e23d2:	3130      	adds	r1, #48
  2e23d4:	1c20      	adds	r0, r4, #0
  2e23d6:	1c32      	adds	r2, r6, #0
  2e23d8:	2301      	movs	r3, #1
  2e23da:	f7ff fefd 	bl	2e21d8 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  2e23de:	1c20      	adds	r0, r4, #0
  2e23e0:	1c29      	adds	r1, r5, #0
  2e23e2:	1c32      	adds	r2, r6, #0
  2e23e4:	2301      	movs	r3, #1
  2e23e6:	f7ff fef7 	bl	2e21d8 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  2e23ea:	1c20      	adds	r0, r4, #0
  2e23ec:	2300      	movs	r3, #0
  2e23ee:	1c29      	adds	r1, r5, #0
  2e23f0:	1c32      	adds	r2, r6, #0
  2e23f2:	f7ff fef1 	bl	2e21d8 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  2e23f6:	2300      	movs	r3, #0
  2e23f8:	55e3      	strb	r3, [r4, r7]
  2e23fa:	2001      	movs	r0, #1
  2e23fc:	e7e4      	b.n	2e23c8 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0x74>
  2e23fe:	6a63      	ldr	r3, [r4, #36]
  2e2400:	6862      	ldr	r2, [r4, #4]
  2e2402:	1c20      	adds	r0, r4, #0
  2e2404:	2100      	movs	r1, #0
  2e2406:	619a      	str	r2, [r3, #24]
  2e2408:	6a63      	ldr	r3, [r4, #36]
  2e240a:	682a      	ldr	r2, [r5, #0]
  2e240c:	601a      	str	r2, [r3, #0]
  2e240e:	686a      	ldr	r2, [r5, #4]
  2e2410:	605a      	str	r2, [r3, #4]
  2e2412:	68aa      	ldr	r2, [r5, #8]
  2e2414:	609a      	str	r2, [r3, #8]
  2e2416:	6a63      	ldr	r3, [r4, #36]
  2e2418:	6832      	ldr	r2, [r6, #0]
  2e241a:	60da      	str	r2, [r3, #12]
  2e241c:	6872      	ldr	r2, [r6, #4]
  2e241e:	611a      	str	r2, [r3, #16]
  2e2420:	68b2      	ldr	r2, [r6, #8]
  2e2422:	615a      	str	r2, [r3, #20]
  2e2424:	2200      	movs	r2, #0
  2e2426:	f7ff fd53 	bl	2e1ed0 <_ZN5Trail10BuildPointEib>
  2e242a:	2000      	movs	r0, #0
  2e242c:	e7cc      	b.n	2e23c8 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0x74>
