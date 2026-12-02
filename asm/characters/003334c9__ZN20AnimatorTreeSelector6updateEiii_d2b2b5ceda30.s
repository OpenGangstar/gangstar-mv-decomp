/* _ZN20AnimatorTreeSelector6updateEiii
 * AnimatorTreeSelector::update(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67538
 * Address: 0x003334c9  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67538
 * Status: analysis listing
 */

003334c8 <_ZN20AnimatorTreeSelector6updateEiii>:
  3334c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3334ca:	4647      	mov	r7, r8
  3334cc:	b480      	push	{r7}
  3334ce:	1c0d      	adds	r5, r1, #0
  3334d0:	6841      	ldr	r1, [r0, #4]
  3334d2:	1c04      	adds	r4, r0, #0
  3334d4:	2900      	cmp	r1, #0
  3334d6:	d04b      	beq.n	333570 <_ZN20AnimatorTreeSelector6updateEiii+0xa8>
  3334d8:	6a41      	ldr	r1, [r0, #36]
  3334da:	2900      	cmp	r1, #0
  3334dc:	d005      	beq.n	3334ea <_ZN20AnimatorTreeSelector6updateEiii+0x22>
  3334de:	1c10      	adds	r0, r2, #0
  3334e0:	1c19      	adds	r1, r3, #0
  3334e2:	f7fc fc1d 	bl	32fd20 <_ZN16AnimationManager16isSynchronizableEii>
  3334e6:	2800      	cmp	r0, #0
  3334e8:	d122      	bne.n	333530 <_ZN20AnimatorTreeSelector6updateEiii+0x68>
  3334ea:	6c66      	ldr	r6, [r4, #68]
  3334ec:	2e00      	cmp	r6, #0
  3334ee:	d03f      	beq.n	333570 <_ZN20AnimatorTreeSelector6updateEiii+0xa8>
  3334f0:	6ce0      	ldr	r0, [r4, #76]
  3334f2:	2800      	cmp	r0, #0
  3334f4:	dd3c      	ble.n	333570 <_ZN20AnimatorTreeSelector6updateEiii+0xa8>
  3334f6:	1b40      	subs	r0, r0, r5
  3334f8:	64e0      	str	r0, [r4, #76]
  3334fa:	2800      	cmp	r0, #0
  3334fc:	dd3a      	ble.n	333574 <_ZN20AnimatorTreeSelector6updateEiii+0xac>
  3334fe:	f74b ec48 	blx	27ed90 <_stack+0x1fed90>
  333502:	1c05      	adds	r5, r0, #0
  333504:	6d20      	ldr	r0, [r4, #80]
  333506:	f74b ec44 	blx	27ed90 <_stack+0x1fed90>
  33350a:	1c01      	adds	r1, r0, #0
  33350c:	1c28      	adds	r0, r5, #0
  33350e:	f74b edd2 	blx	27f0b4 <_stack+0x1ff0b4>
  333512:	1c05      	adds	r5, r0, #0
  333514:	20fe      	movs	r0, #254
  333516:	0580      	lsls	r0, r0, #22
  333518:	1c29      	adds	r1, r5, #0
  33351a:	f74b e9c4 	blx	27e8a4 <_stack+0x1fe8a4>
  33351e:	6b76      	ldr	r6, [r6, #52]
  333520:	6030      	str	r0, [r6, #0]
  333522:	6c63      	ldr	r3, [r4, #68]
  333524:	2001      	movs	r0, #1
  333526:	6b5b      	ldr	r3, [r3, #52]
  333528:	605d      	str	r5, [r3, #4]
  33352a:	bc04      	pop	{r2}
  33352c:	4690      	mov	r8, r2
  33352e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  333530:	6a20      	ldr	r0, [r4, #32]
  333532:	6803      	ldr	r3, [r0, #0]
  333534:	6c5b      	ldr	r3, [r3, #68]
  333536:	4798      	blx	r3
  333538:	6803      	ldr	r3, [r0, #0]
  33353a:	6adb      	ldr	r3, [r3, #44]
  33353c:	4798      	blx	r3
  33353e:	4680      	mov	r8, r0
  333540:	6a20      	ldr	r0, [r4, #32]
  333542:	6803      	ldr	r3, [r0, #0]
  333544:	6c5b      	ldr	r3, [r3, #68]
  333546:	4798      	blx	r3
  333548:	6847      	ldr	r7, [r0, #4]
  33354a:	6a60      	ldr	r0, [r4, #36]
  33354c:	6803      	ldr	r3, [r0, #0]
  33354e:	6c5b      	ldr	r3, [r3, #68]
  333550:	4798      	blx	r3
  333552:	6803      	ldr	r3, [r0, #0]
  333554:	6adb      	ldr	r3, [r3, #44]
  333556:	4798      	blx	r3
  333558:	1c06      	adds	r6, r0, #0
  33355a:	6a60      	ldr	r0, [r4, #36]
  33355c:	19f6      	adds	r6, r6, r7
  33355e:	6803      	ldr	r3, [r0, #0]
  333560:	6c5b      	ldr	r3, [r3, #68]
  333562:	4798      	blx	r3
  333564:	6803      	ldr	r3, [r0, #0]
  333566:	4642      	mov	r2, r8
  333568:	1ab1      	subs	r1, r6, r2
  33356a:	68db      	ldr	r3, [r3, #12]
  33356c:	4798      	blx	r3
  33356e:	e7bc      	b.n	3334ea <_ZN20AnimatorTreeSelector6updateEiii+0x22>
  333570:	2000      	movs	r0, #0
  333572:	e7da      	b.n	33352a <_ZN20AnimatorTreeSelector6updateEiii+0x62>
  333574:	2300      	movs	r3, #0
  333576:	1c20      	adds	r0, r4, #0
  333578:	6523      	str	r3, [r4, #80]
  33357a:	64e3      	str	r3, [r4, #76]
  33357c:	2100      	movs	r1, #0
  33357e:	2201      	movs	r2, #1
  333580:	f7ff fe76 	bl	333270 <_ZN20AnimatorTreeSelector10selectTreeEbb>
  333584:	2001      	movs	r0, #1
  333586:	e7d0      	b.n	33352a <_ZN20AnimatorTreeSelector6updateEiii+0x62>
