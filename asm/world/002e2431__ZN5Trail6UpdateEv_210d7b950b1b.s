/* _ZN5Trail6UpdateEv
 * Trail::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49460
 * Address: 0x002e2431  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49460
 * Status: analysis listing
 */

002e2430 <_ZN5Trail6UpdateEv>:
  2e2430:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e2432:	4657      	mov	r7, sl
  2e2434:	4646      	mov	r6, r8
  2e2436:	b4c0      	push	{r6, r7}
  2e2438:	2300      	movs	r3, #0
  2e243a:	62c3      	str	r3, [r0, #44]
  2e243c:	6903      	ldr	r3, [r0, #16]
  2e243e:	b083      	sub	sp, #12
  2e2440:	1c04      	adds	r4, r0, #0
  2e2442:	2b00      	cmp	r3, #0
  2e2444:	dd27      	ble.n	2e2496 <_ZN5Trail6UpdateEv+0x66>
  2e2446:	6a42      	ldr	r2, [r0, #36]
  2e2448:	6993      	ldr	r3, [r2, #24]
  2e244a:	3b01      	subs	r3, #1
  2e244c:	43d9      	mvns	r1, r3
  2e244e:	17c9      	asrs	r1, r1, #31
  2e2450:	400b      	ands	r3, r1
  2e2452:	6193      	str	r3, [r2, #24]
  2e2454:	6a43      	ldr	r3, [r0, #36]
  2e2456:	699a      	ldr	r2, [r3, #24]
  2e2458:	2a00      	cmp	r2, #0
  2e245a:	dd62      	ble.n	2e2522 <_ZN5Trail6UpdateEv+0xf2>
  2e245c:	221c      	movs	r2, #28
  2e245e:	2100      	movs	r1, #0
  2e2460:	e00c      	b.n	2e247c <_ZN5Trail6UpdateEv+0x4c>
  2e2462:	1898      	adds	r0, r3, r2
  2e2464:	6983      	ldr	r3, [r0, #24]
  2e2466:	3b01      	subs	r3, #1
  2e2468:	43dd      	mvns	r5, r3
  2e246a:	17ed      	asrs	r5, r5, #31
  2e246c:	402b      	ands	r3, r5
  2e246e:	6183      	str	r3, [r0, #24]
  2e2470:	6a63      	ldr	r3, [r4, #36]
  2e2472:	1898      	adds	r0, r3, r2
  2e2474:	6980      	ldr	r0, [r0, #24]
  2e2476:	321c      	adds	r2, #28
  2e2478:	2800      	cmp	r0, #0
  2e247a:	dd52      	ble.n	2e2522 <_ZN5Trail6UpdateEv+0xf2>
  2e247c:	6ae0      	ldr	r0, [r4, #44]
  2e247e:	6925      	ldr	r5, [r4, #16]
  2e2480:	3101      	adds	r1, #1
  2e2482:	3001      	adds	r0, #1
  2e2484:	62e0      	str	r0, [r4, #44]
  2e2486:	428d      	cmp	r5, r1
  2e2488:	dceb      	bgt.n	2e2462 <_ZN5Trail6UpdateEv+0x32>
  2e248a:	3801      	subs	r0, #1
  2e248c:	0043      	lsls	r3, r0, #1
  2e248e:	1818      	adds	r0, r3, r0
  2e2490:	0040      	lsls	r0, r0, #1
  2e2492:	2800      	cmp	r0, #0
  2e2494:	dc09      	bgt.n	2e24aa <_ZN5Trail6UpdateEv+0x7a>
  2e2496:	2100      	movs	r1, #0
  2e2498:	6d60      	ldr	r0, [r4, #84]
  2e249a:	6803      	ldr	r3, [r0, #0]
  2e249c:	6c9b      	ldr	r3, [r3, #72]
  2e249e:	4798      	blx	r3
  2e24a0:	b003      	add	sp, #12
  2e24a2:	bc0c      	pop	{r2, r3}
  2e24a4:	4690      	mov	r8, r2
  2e24a6:	469a      	mov	sl, r3
  2e24a8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e24aa:	6d23      	ldr	r3, [r4, #80]
  2e24ac:	69e2      	ldr	r2, [r4, #28]
  2e24ae:	2100      	movs	r1, #0
  2e24b0:	6158      	str	r0, [r3, #20]
  2e24b2:	6199      	str	r1, [r3, #24]
  2e24b4:	61da      	str	r2, [r3, #28]
  2e24b6:	6ce0      	ldr	r0, [r4, #76]
  2e24b8:	9000      	str	r0, [sp, #0]
  2e24ba:	2800      	cmp	r0, #0
  2e24bc:	d003      	beq.n	2e24c6 <_ZN5Trail6UpdateEv+0x96>
  2e24be:	6843      	ldr	r3, [r0, #4]
  2e24c0:	3301      	adds	r3, #1
  2e24c2:	6043      	str	r3, [r0, #4]
  2e24c4:	6ce0      	ldr	r0, [r4, #76]
  2e24c6:	2105      	movs	r1, #5
  2e24c8:	f149 f832 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2e24cc:	6923      	ldr	r3, [r4, #16]
  2e24ce:	9001      	str	r0, [sp, #4]
  2e24d0:	2b00      	cmp	r3, #0
  2e24d2:	dd21      	ble.n	2e2518 <_ZN5Trail6UpdateEv+0xe8>
  2e24d4:	1c05      	adds	r5, r0, #0
  2e24d6:	351b      	adds	r5, #27
  2e24d8:	2600      	movs	r6, #0
  2e24da:	2700      	movs	r7, #0
  2e24dc:	6a63      	ldr	r3, [r4, #36]
  2e24de:	3701      	adds	r7, #1
  2e24e0:	199b      	adds	r3, r3, r6
  2e24e2:	6998      	ldr	r0, [r3, #24]
  2e24e4:	f79c ec54 	blx	27ed90 <_stack+0x1fed90>
  2e24e8:	4680      	mov	r8, r0
  2e24ea:	6860      	ldr	r0, [r4, #4]
  2e24ec:	f79c ec50 	blx	27ed90 <_stack+0x1fed90>
  2e24f0:	1c01      	adds	r1, r0, #0
  2e24f2:	4640      	mov	r0, r8
  2e24f4:	f79c edde 	blx	27f0b4 <_stack+0x1ff0b4>
  2e24f8:	490e      	ldr	r1, [pc, #56]	(2e2534 <_ZN5Trail6UpdateEv+0x104>)
  2e24fa:	f79c ee48 	blx	27f18c <_stack+0x1ff18c>
  2e24fe:	f79c ea4a 	blx	27e994 <_stack+0x1fe994>
  2e2502:	1c2b      	adds	r3, r5, #0
  2e2504:	0600      	lsls	r0, r0, #24
  2e2506:	0e00      	lsrs	r0, r0, #24
  2e2508:	3324      	adds	r3, #36
  2e250a:	7028      	strb	r0, [r5, #0]
  2e250c:	7018      	strb	r0, [r3, #0]
  2e250e:	6923      	ldr	r3, [r4, #16]
  2e2510:	361c      	adds	r6, #28
  2e2512:	3548      	adds	r5, #72
  2e2514:	42bb      	cmp	r3, r7
  2e2516:	dce1      	bgt.n	2e24dc <_ZN5Trail6UpdateEv+0xac>
  2e2518:	4668      	mov	r0, sp
  2e251a:	f7ff fcb7 	bl	2e1e8c <_ZN6glitch5video15SMapBufferWriteD1Ev>
  2e251e:	2101      	movs	r1, #1
  2e2520:	e7ba      	b.n	2e2498 <_ZN5Trail6UpdateEv+0x68>
  2e2522:	6ae0      	ldr	r0, [r4, #44]
  2e2524:	3801      	subs	r0, #1
  2e2526:	0043      	lsls	r3, r0, #1
  2e2528:	1818      	adds	r0, r3, r0
  2e252a:	0040      	lsls	r0, r0, #1
  2e252c:	2800      	cmp	r0, #0
  2e252e:	ddb2      	ble.n	2e2496 <_ZN5Trail6UpdateEv+0x66>
  2e2530:	e7bb      	b.n	2e24aa <_ZN5Trail6UpdateEv+0x7a>
  2e2532:	46c0      	nop			(mov r8, r8)
  2e2534:	43400000 	.word	0x43400000
