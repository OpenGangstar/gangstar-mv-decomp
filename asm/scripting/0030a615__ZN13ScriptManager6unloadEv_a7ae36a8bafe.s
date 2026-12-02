/* _ZN13ScriptManager6unloadEv
 * ScriptManager::unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70362
 * Address: 0x0030a615  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70362
 * Status: analysis listing
 */

0030a614 <_ZN13ScriptManager6unloadEv>:
  30a614:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30a616:	465f      	mov	r7, fp
  30a618:	4656      	mov	r6, sl
  30a61a:	464d      	mov	r5, r9
  30a61c:	4644      	mov	r4, r8
  30a61e:	b4f0      	push	{r4, r5, r6, r7}
  30a620:	4933      	ldr	r1, [pc, #204]	(30a6f0 <_ZN13ScriptManager6unloadEv+0xdc>)
  30a622:	4682      	mov	sl, r0
  30a624:	4689      	mov	r9, r1
  30a626:	f7fd f847 	bl	3076b8 <_ZN13ScriptManager10clearPropsEv>
  30a62a:	4652      	mov	r2, sl
  30a62c:	2101      	movs	r1, #1
  30a62e:	6a90      	ldr	r0, [r2, #40]
  30a630:	4249      	negs	r1, r1
  30a632:	f058 fd5b 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  30a636:	4653      	mov	r3, sl
  30a638:	2101      	movs	r1, #1
  30a63a:	6a58      	ldr	r0, [r3, #36]
  30a63c:	4249      	negs	r1, r1
  30a63e:	f058 fd55 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  30a642:	20ba      	movs	r0, #186
  30a644:	0080      	lsls	r0, r0, #2
  30a646:	2100      	movs	r1, #0
  30a648:	1c06      	adds	r6, r0, #0
  30a64a:	4456      	add	r6, sl
  30a64c:	468b      	mov	fp, r1
  30a64e:	4688      	mov	r8, r1
  30a650:	44f9      	add	r9, pc
  30a652:	6830      	ldr	r0, [r6, #0]
  30a654:	2800      	cmp	r0, #0
  30a656:	d01d      	beq.n	30a694 <_ZN13ScriptManager6unloadEv+0x80>
  30a658:	6933      	ldr	r3, [r6, #16]
  30a65a:	2b00      	cmp	r3, #0
  30a65c:	dd16      	ble.n	30a68c <_ZN13ScriptManager6unloadEv+0x78>
  30a65e:	2700      	movs	r7, #0
  30a660:	e000      	b.n	30a664 <_ZN13ScriptManager6unloadEv+0x50>
  30a662:	6830      	ldr	r0, [r6, #0]
  30a664:	00bd      	lsls	r5, r7, #2
  30a666:	1945      	adds	r5, r0, r5
  30a668:	682c      	ldr	r4, [r5, #0]
  30a66a:	2c00      	cmp	r4, #0
  30a66c:	d005      	beq.n	30a67a <_ZN13ScriptManager6unloadEv+0x66>
  30a66e:	1c20      	adds	r0, r4, #0
  30a670:	f7dd fd00 	bl	2e8074 <_ZN6ScriptD1Ev>
  30a674:	1c20      	adds	r0, r4, #0
  30a676:	f776 fed5 	bl	281424 <_ZdlPv>
  30a67a:	4642      	mov	r2, r8
  30a67c:	602a      	str	r2, [r5, #0]
  30a67e:	6933      	ldr	r3, [r6, #16]
  30a680:	3701      	adds	r7, #1
  30a682:	42bb      	cmp	r3, r7
  30a684:	dced      	bgt.n	30a662 <_ZN13ScriptManager6unloadEv+0x4e>
  30a686:	6830      	ldr	r0, [r6, #0]
  30a688:	2800      	cmp	r0, #0
  30a68a:	d001      	beq.n	30a690 <_ZN13ScriptManager6unloadEv+0x7c>
  30a68c:	f776 fec4 	bl	281418 <_ZdaPv>
  30a690:	4643      	mov	r3, r8
  30a692:	6033      	str	r3, [r6, #0]
  30a694:	2101      	movs	r1, #1
  30a696:	448b      	add	fp, r1
  30a698:	4640      	mov	r0, r8
  30a69a:	465a      	mov	r2, fp
  30a69c:	60b0      	str	r0, [r6, #8]
  30a69e:	6130      	str	r0, [r6, #16]
  30a6a0:	3604      	adds	r6, #4
  30a6a2:	2a02      	cmp	r2, #2
  30a6a4:	d1d5      	bne.n	30a652 <_ZN13ScriptManager6unloadEv+0x3e>
  30a6a6:	23ed      	movs	r3, #237
  30a6a8:	009b      	lsls	r3, r3, #2
  30a6aa:	4651      	mov	r1, sl
  30a6ac:	58c8      	ldr	r0, [r1, r3]
  30a6ae:	2800      	cmp	r0, #0
  30a6b0:	d001      	beq.n	30a6b6 <_ZN13ScriptManager6unloadEv+0xa2>
  30a6b2:	f776 feb1 	bl	281418 <_ZdaPv>
  30a6b6:	22ed      	movs	r2, #237
  30a6b8:	2300      	movs	r3, #0
  30a6ba:	4650      	mov	r0, sl
  30a6bc:	0092      	lsls	r2, r2, #2
  30a6be:	5083      	str	r3, [r0, r2]
  30a6c0:	4a0c      	ldr	r2, [pc, #48]	(30a6f4 <_ZN13ScriptManager6unloadEv+0xe0>)
  30a6c2:	4649      	mov	r1, r9
  30a6c4:	4648      	mov	r0, r9
  30a6c6:	588a      	ldr	r2, [r1, r2]
  30a6c8:	6013      	str	r3, [r2, #0]
  30a6ca:	4a0b      	ldr	r2, [pc, #44]	(30a6f8 <_ZN13ScriptManager6unloadEv+0xe4>)
  30a6cc:	5889      	ldr	r1, [r1, r2]
  30a6ce:	4a0b      	ldr	r2, [pc, #44]	(30a6fc <_ZN13ScriptManager6unloadEv+0xe8>)
  30a6d0:	600a      	str	r2, [r1, #0]
  30a6d2:	490b      	ldr	r1, [pc, #44]	(30a700 <_ZN13ScriptManager6unloadEv+0xec>)
  30a6d4:	5841      	ldr	r1, [r0, r1]
  30a6d6:	600a      	str	r2, [r1, #0]
  30a6d8:	4a0a      	ldr	r2, [pc, #40]	(30a704 <_ZN13ScriptManager6unloadEv+0xf0>)
  30a6da:	5882      	ldr	r2, [r0, r2]
  30a6dc:	6013      	str	r3, [r2, #0]
  30a6de:	4a0a      	ldr	r2, [pc, #40]	(30a708 <_ZN13ScriptManager6unloadEv+0xf4>)
  30a6e0:	5882      	ldr	r2, [r0, r2]
  30a6e2:	6013      	str	r3, [r2, #0]
  30a6e4:	bc3c      	pop	{r2, r3, r4, r5}
  30a6e6:	4690      	mov	r8, r2
  30a6e8:	4699      	mov	r9, r3
  30a6ea:	46a2      	mov	sl, r4
  30a6ec:	46ab      	mov	fp, r5
  30a6ee:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30a6f0:	00369534 	.word	0x00369534
  30a6f4:	000009d4 	.word	0x000009d4
  30a6f8:	0000103c 	.word	0x0000103c
  30a6fc:	fffffc19 	.word	0xfffffc19
  30a700:	00000a9c 	.word	0x00000a9c
  30a704:	00002568 	.word	0x00002568
  30a708:	00003130 	.word	0x00003130
