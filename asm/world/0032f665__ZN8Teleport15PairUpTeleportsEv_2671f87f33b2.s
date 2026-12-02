/* _ZN8Teleport15PairUpTeleportsEv
 * Teleport::PairUpTeleports()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51776
 * Address: 0x0032f665  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51776
 * Status: analysis listing
 */

0032f664 <_ZN8Teleport15PairUpTeleportsEv>:
  32f664:	b5f0      	push	{r4, r5, r6, r7, lr}
  32f666:	465f      	mov	r7, fp
  32f668:	4656      	mov	r6, sl
  32f66a:	464d      	mov	r5, r9
  32f66c:	4644      	mov	r4, r8
  32f66e:	b4f0      	push	{r4, r5, r6, r7}
  32f670:	4925      	ldr	r1, [pc, #148]	(32f708 <_ZN8Teleport15PairUpTeleportsEv+0xa4>)
  32f672:	4a26      	ldr	r2, [pc, #152]	(32f70c <_ZN8Teleport15PairUpTeleportsEv+0xa8>)
  32f674:	b083      	sub	sp, #12
  32f676:	4479      	add	r1, pc
  32f678:	9201      	str	r2, [sp, #4]
  32f67a:	588a      	ldr	r2, [r1, r2]
  32f67c:	9100      	str	r1, [sp, #0]
  32f67e:	6813      	ldr	r3, [r2, #0]
  32f680:	6854      	ldr	r4, [r2, #4]
  32f682:	42a3      	cmp	r3, r4
  32f684:	d039      	beq.n	32f6fa <_ZN8Teleport15PairUpTeleportsEv+0x96>
  32f686:	469b      	mov	fp, r3
  32f688:	42a3      	cmp	r3, r4
  32f68a:	d02d      	beq.n	32f6e8 <_ZN8Teleport15PairUpTeleportsEv+0x84>
  32f68c:	1c1c      	adds	r4, r3, #0
  32f68e:	9901      	ldr	r1, [sp, #4]
  32f690:	9b00      	ldr	r3, [sp, #0]
  32f692:	585e      	ldr	r6, [r3, r1]
  32f694:	e003      	b.n	32f69e <_ZN8Teleport15PairUpTeleportsEv+0x3a>
  32f696:	6873      	ldr	r3, [r6, #4]
  32f698:	3404      	adds	r4, #4
  32f69a:	429c      	cmp	r4, r3
  32f69c:	d024      	beq.n	32f6e8 <_ZN8Teleport15PairUpTeleportsEv+0x84>
  32f69e:	465a      	mov	r2, fp
  32f6a0:	6815      	ldr	r5, [r2, #0]
  32f6a2:	6827      	ldr	r7, [r4, #0]
  32f6a4:	69eb      	ldr	r3, [r5, #28]
  32f6a6:	69f9      	ldr	r1, [r7, #28]
  32f6a8:	1c18      	adds	r0, r3, #0
  32f6aa:	4689      	mov	r9, r1
  32f6ac:	469a      	mov	sl, r3
  32f6ae:	f74e eef0 	blx	27e490 <_stack+0x1fe490>
  32f6b2:	4680      	mov	r8, r0
  32f6b4:	4648      	mov	r0, r9
  32f6b6:	f74e eeec 	blx	27e490 <_stack+0x1fe490>
  32f6ba:	4580      	cmp	r8, r0
  32f6bc:	d1eb      	bne.n	32f696 <_ZN8Teleport15PairUpTeleportsEv+0x32>
  32f6be:	4642      	mov	r2, r8
  32f6c0:	3a03      	subs	r2, #3
  32f6c2:	4650      	mov	r0, sl
  32f6c4:	4649      	mov	r1, r9
  32f6c6:	f74f ea08 	blx	27ead8 <_stack+0x1fead8>
  32f6ca:	2800      	cmp	r0, #0
  32f6cc:	d1e3      	bne.n	32f696 <_ZN8Teleport15PairUpTeleportsEv+0x32>
  32f6ce:	4642      	mov	r2, r8
  32f6d0:	3a02      	subs	r2, #2
  32f6d2:	4650      	mov	r0, sl
  32f6d4:	4649      	mov	r1, r9
  32f6d6:	f74f ea00 	blx	27ead8 <_stack+0x1fead8>
  32f6da:	2800      	cmp	r0, #0
  32f6dc:	d0db      	beq.n	32f696 <_ZN8Teleport15PairUpTeleportsEv+0x32>
  32f6de:	666f      	str	r7, [r5, #100]
  32f6e0:	6873      	ldr	r3, [r6, #4]
  32f6e2:	3404      	adds	r4, #4
  32f6e4:	429c      	cmp	r4, r3
  32f6e6:	d1da      	bne.n	32f69e <_ZN8Teleport15PairUpTeleportsEv+0x3a>
  32f6e8:	2204      	movs	r2, #4
  32f6ea:	4493      	add	fp, r2
  32f6ec:	45a3      	cmp	fp, r4
  32f6ee:	d004      	beq.n	32f6fa <_ZN8Teleport15PairUpTeleportsEv+0x96>
  32f6f0:	9900      	ldr	r1, [sp, #0]
  32f6f2:	9a01      	ldr	r2, [sp, #4]
  32f6f4:	588b      	ldr	r3, [r1, r2]
  32f6f6:	681b      	ldr	r3, [r3, #0]
  32f6f8:	e7c6      	b.n	32f688 <_ZN8Teleport15PairUpTeleportsEv+0x24>
  32f6fa:	b003      	add	sp, #12
  32f6fc:	bc3c      	pop	{r2, r3, r4, r5}
  32f6fe:	4690      	mov	r8, r2
  32f700:	4699      	mov	r9, r3
  32f702:	46a2      	mov	sl, r4
  32f704:	46ab      	mov	fp, r5
  32f706:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32f708:	0034450e 	.word	0x0034450e
  32f70c:	00002c38 	.word	0x00002c38
