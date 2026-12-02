/* _ZN9MenuState8GotFocusEv
 * MenuState::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61313
 * Address: 0x0035a50d  Size: 0x10c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61313
 * Status: analysis listing
 */

0035a50c <_ZN9MenuState8GotFocusEv>:
  35a50c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35a50e:	465f      	mov	r7, fp
  35a510:	4656      	mov	r6, sl
  35a512:	464d      	mov	r5, r9
  35a514:	4644      	mov	r4, r8
  35a516:	b4f0      	push	{r4, r5, r6, r7}
  35a518:	1c07      	adds	r7, r0, #0
  35a51a:	6e05      	ldr	r5, [r0, #96]
  35a51c:	f7fb fcde 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a520:	4680      	mov	r8, r0
  35a522:	f7fa fa63 	bl	3549ec <_ZNK11MenuManager15areAnimsEnabledEv>
  35a526:	21f6      	movs	r1, #246
  35a528:	23f4      	movs	r3, #244
  35a52a:	004a      	lsls	r2, r1, #1
  35a52c:	0059      	lsls	r1, r3, #1
  35a52e:	4683      	mov	fp, r0
  35a530:	2400      	movs	r4, #0
  35a532:	4692      	mov	sl, r2
  35a534:	4689      	mov	r9, r1
  35a536:	4642      	mov	r2, r8
  35a538:	4452      	add	r2, sl
  35a53a:	6813      	ldr	r3, [r2, #0]
  35a53c:	2600      	movs	r6, #0
  35a53e:	42a3      	cmp	r3, r4
  35a540:	dd04      	ble.n	35a54c <_ZN9MenuState8GotFocusEv+0x40>
  35a542:	4641      	mov	r1, r8
  35a544:	4449      	add	r1, r9
  35a546:	680b      	ldr	r3, [r1, #0]
  35a548:	00a2      	lsls	r2, r4, #2
  35a54a:	58d6      	ldr	r6, [r2, r3]
  35a54c:	1c30      	adds	r0, r6, #0
  35a54e:	f003 fd65 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  35a552:	2800      	cmp	r0, #0
  35a554:	d018      	beq.n	35a588 <_ZN9MenuState8GotFocusEv+0x7c>
  35a556:	2d00      	cmp	r5, #0
  35a558:	dd0c      	ble.n	35a574 <_ZN9MenuState8GotFocusEv+0x68>
  35a55a:	6df9      	ldr	r1, [r7, #92]
  35a55c:	2300      	movs	r3, #0
  35a55e:	680a      	ldr	r2, [r1, #0]
  35a560:	4294      	cmp	r4, r2
  35a562:	d104      	bne.n	35a56e <_ZN9MenuState8GotFocusEv+0x62>
  35a564:	e047      	b.n	35a5f6 <_ZN9MenuState8GotFocusEv+0xea>
  35a566:	009a      	lsls	r2, r3, #2
  35a568:	5852      	ldr	r2, [r2, r1]
  35a56a:	4294      	cmp	r4, r2
  35a56c:	d043      	beq.n	35a5f6 <_ZN9MenuState8GotFocusEv+0xea>
  35a56e:	3301      	adds	r3, #1
  35a570:	42ab      	cmp	r3, r5
  35a572:	dbf8      	blt.n	35a566 <_ZN9MenuState8GotFocusEv+0x5a>
  35a574:	683b      	ldr	r3, [r7, #0]
  35a576:	1c38      	adds	r0, r7, #0
  35a578:	6c1b      	ldr	r3, [r3, #64]
  35a57a:	4798      	blx	r3
  35a57c:	2800      	cmp	r0, #0
  35a57e:	d03f      	beq.n	35a600 <_ZN9MenuState8GotFocusEv+0xf4>
  35a580:	6833      	ldr	r3, [r6, #0]
  35a582:	1c30      	adds	r0, r6, #0
  35a584:	691b      	ldr	r3, [r3, #16]
  35a586:	4798      	blx	r3
  35a588:	3401      	adds	r4, #1
  35a58a:	2c23      	cmp	r4, #35
  35a58c:	d1d3      	bne.n	35a536 <_ZN9MenuState8GotFocusEv+0x2a>
  35a58e:	2d00      	cmp	r5, #0
  35a590:	dd2b      	ble.n	35a5ea <_ZN9MenuState8GotFocusEv+0xde>
  35a592:	22f6      	movs	r2, #246
  35a594:	21f4      	movs	r1, #244
  35a596:	0053      	lsls	r3, r2, #1
  35a598:	004a      	lsls	r2, r1, #1
  35a59a:	2400      	movs	r4, #0
  35a59c:	469a      	mov	sl, r3
  35a59e:	4691      	mov	r9, r2
  35a5a0:	e00c      	b.n	35a5bc <_ZN9MenuState8GotFocusEv+0xb0>
  35a5a2:	4641      	mov	r1, r8
  35a5a4:	4449      	add	r1, r9
  35a5a6:	680a      	ldr	r2, [r1, #0]
  35a5a8:	009b      	lsls	r3, r3, #2
  35a5aa:	589e      	ldr	r6, [r3, r2]
  35a5ac:	1c30      	adds	r0, r6, #0
  35a5ae:	f003 fd35 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  35a5b2:	2800      	cmp	r0, #0
  35a5b4:	d012      	beq.n	35a5dc <_ZN9MenuState8GotFocusEv+0xd0>
  35a5b6:	3401      	adds	r4, #1
  35a5b8:	42ac      	cmp	r4, r5
  35a5ba:	da16      	bge.n	35a5ea <_ZN9MenuState8GotFocusEv+0xde>
  35a5bc:	6dfb      	ldr	r3, [r7, #92]
  35a5be:	00a2      	lsls	r2, r4, #2
  35a5c0:	58d3      	ldr	r3, [r2, r3]
  35a5c2:	2b00      	cmp	r3, #0
  35a5c4:	db04      	blt.n	35a5d0 <_ZN9MenuState8GotFocusEv+0xc4>
  35a5c6:	4641      	mov	r1, r8
  35a5c8:	4451      	add	r1, sl
  35a5ca:	680a      	ldr	r2, [r1, #0]
  35a5cc:	4293      	cmp	r3, r2
  35a5ce:	dbe8      	blt.n	35a5a2 <_ZN9MenuState8GotFocusEv+0x96>
  35a5d0:	2600      	movs	r6, #0
  35a5d2:	1c30      	adds	r0, r6, #0
  35a5d4:	f003 fd22 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  35a5d8:	2800      	cmp	r0, #0
  35a5da:	d1ec      	bne.n	35a5b6 <_ZN9MenuState8GotFocusEv+0xaa>
  35a5dc:	6833      	ldr	r3, [r6, #0]
  35a5de:	1c30      	adds	r0, r6, #0
  35a5e0:	3401      	adds	r4, #1
  35a5e2:	685b      	ldr	r3, [r3, #4]
  35a5e4:	4798      	blx	r3
  35a5e6:	42ac      	cmp	r4, r5
  35a5e8:	dbe8      	blt.n	35a5bc <_ZN9MenuState8GotFocusEv+0xb0>
  35a5ea:	bc3c      	pop	{r2, r3, r4, r5}
  35a5ec:	4690      	mov	r8, r2
  35a5ee:	4699      	mov	r9, r3
  35a5f0:	46a2      	mov	sl, r4
  35a5f2:	46ab      	mov	fp, r5
  35a5f4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35a5f6:	6833      	ldr	r3, [r6, #0]
  35a5f8:	1c30      	adds	r0, r6, #0
  35a5fa:	68db      	ldr	r3, [r3, #12]
  35a5fc:	4798      	blx	r3
  35a5fe:	e7c3      	b.n	35a588 <_ZN9MenuState8GotFocusEv+0x7c>
  35a600:	6833      	ldr	r3, [r6, #0]
  35a602:	1c30      	adds	r0, r6, #0
  35a604:	681b      	ldr	r3, [r3, #0]
  35a606:	4798      	blx	r3
  35a608:	2800      	cmp	r0, #0
  35a60a:	d0bd      	beq.n	35a588 <_ZN9MenuState8GotFocusEv+0x7c>
  35a60c:	6833      	ldr	r3, [r6, #0]
  35a60e:	1c30      	adds	r0, r6, #0
  35a610:	4659      	mov	r1, fp
  35a612:	689b      	ldr	r3, [r3, #8]
  35a614:	4798      	blx	r3
  35a616:	e7b7      	b.n	35a588 <_ZN9MenuState8GotFocusEv+0x7c>
