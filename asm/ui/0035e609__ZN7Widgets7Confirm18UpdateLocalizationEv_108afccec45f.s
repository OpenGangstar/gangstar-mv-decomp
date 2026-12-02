/* _ZN7Widgets7Confirm18UpdateLocalizationEv
 * Widgets::Confirm::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60036
 * Address: 0x0035e609  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60036
 * Status: analysis listing
 */

0035e608 <_ZN7Widgets7Confirm18UpdateLocalizationEv>:
  35e608:	b5f0      	push	{r4, r5, r6, r7, lr}
  35e60a:	4657      	mov	r7, sl
  35e60c:	4646      	mov	r6, r8
  35e60e:	b4c0      	push	{r6, r7}
  35e610:	4c35      	ldr	r4, [pc, #212]	(35e6e8 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xe0>)
  35e612:	4a36      	ldr	r2, [pc, #216]	(35e6ec <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xe4>)
  35e614:	b0a3      	sub	sp, #140
  35e616:	447c      	add	r4, pc
  35e618:	58a3      	ldr	r3, [r4, r2]
  35e61a:	1c05      	adds	r5, r0, #0
  35e61c:	4690      	mov	r8, r2
  35e61e:	681b      	ldr	r3, [r3, #0]
  35e620:	ae01      	add	r6, sp, #4
  35e622:	9321      	str	r3, [sp, #132]
  35e624:	f723 fef0 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e628:	4b31      	ldr	r3, [pc, #196]	(35e6f0 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xe8>)
  35e62a:	58c7      	ldr	r7, [r0, r3]
  35e62c:	696b      	ldr	r3, [r5, #20]
  35e62e:	3301      	adds	r3, #1
  35e630:	d018      	beq.n	35e664 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0x5c>
  35e632:	686b      	ldr	r3, [r5, #4]
  35e634:	2244      	movs	r2, #68
  35e636:	5699      	ldrsb	r1, [r3, r2]
  35e638:	1c1a      	adds	r2, r3, #0
  35e63a:	3245      	adds	r2, #69
  35e63c:	3101      	adds	r1, #1
  35e63e:	d04e      	beq.n	35e6de <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xd6>
  35e640:	492c      	ldr	r1, [pc, #176]	(35e6f4 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xec>)
  35e642:	ae01      	add	r6, sp, #4
  35e644:	1c30      	adds	r0, r6, #0
  35e646:	1861      	adds	r1, r4, r1
  35e648:	f720 ec4a 	blx	27eee0 <_stack+0x1feee0>
  35e64c:	68ab      	ldr	r3, [r5, #8]
  35e64e:	6969      	ldr	r1, [r5, #20]
  35e650:	1c38      	adds	r0, r7, #0
  35e652:	469a      	mov	sl, r3
  35e654:	f008 f98c 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e658:	1c31      	adds	r1, r6, #0
  35e65a:	1c02      	adds	r2, r0, #0
  35e65c:	2301      	movs	r3, #1
  35e65e:	4650      	mov	r0, sl
  35e660:	f053 f9ba 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e664:	686b      	ldr	r3, [r5, #4]
  35e666:	2244      	movs	r2, #68
  35e668:	5699      	ldrsb	r1, [r3, r2]
  35e66a:	1c1a      	adds	r2, r3, #0
  35e66c:	3245      	adds	r2, #69
  35e66e:	3101      	adds	r1, #1
  35e670:	d033      	beq.n	35e6da <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xd2>
  35e672:	4921      	ldr	r1, [pc, #132]	(35e6f8 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xf0>)
  35e674:	1c30      	adds	r0, r6, #0
  35e676:	1861      	adds	r1, r4, r1
  35e678:	f720 ec32 	blx	27eee0 <_stack+0x1feee0>
  35e67c:	68aa      	ldr	r2, [r5, #8]
  35e67e:	491f      	ldr	r1, [pc, #124]	(35e6fc <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xf4>)
  35e680:	1c38      	adds	r0, r7, #0
  35e682:	4692      	mov	sl, r2
  35e684:	f008 f974 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e688:	1c31      	adds	r1, r6, #0
  35e68a:	1c02      	adds	r2, r0, #0
  35e68c:	2301      	movs	r3, #1
  35e68e:	4650      	mov	r0, sl
  35e690:	f053 f9a2 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e694:	686b      	ldr	r3, [r5, #4]
  35e696:	2244      	movs	r2, #68
  35e698:	5699      	ldrsb	r1, [r3, r2]
  35e69a:	1c1a      	adds	r2, r3, #0
  35e69c:	3245      	adds	r2, #69
  35e69e:	3101      	adds	r1, #1
  35e6a0:	d100      	bne.n	35e6a4 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0x9c>
  35e6a2:	6d1a      	ldr	r2, [r3, #80]
  35e6a4:	4916      	ldr	r1, [pc, #88]	(35e700 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xf8>)
  35e6a6:	1c30      	adds	r0, r6, #0
  35e6a8:	1861      	adds	r1, r4, r1
  35e6aa:	f720 ec1a 	blx	27eee0 <_stack+0x1feee0>
  35e6ae:	4915      	ldr	r1, [pc, #84]	(35e704 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xfc>)
  35e6b0:	1c38      	adds	r0, r7, #0
  35e6b2:	68ad      	ldr	r5, [r5, #8]
  35e6b4:	f008 f95c 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e6b8:	2301      	movs	r3, #1
  35e6ba:	1c02      	adds	r2, r0, #0
  35e6bc:	1c31      	adds	r1, r6, #0
  35e6be:	1c28      	adds	r0, r5, #0
  35e6c0:	f053 f98a 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e6c4:	4642      	mov	r2, r8
  35e6c6:	58a3      	ldr	r3, [r4, r2]
  35e6c8:	9a21      	ldr	r2, [sp, #132]
  35e6ca:	681b      	ldr	r3, [r3, #0]
  35e6cc:	429a      	cmp	r2, r3
  35e6ce:	d108      	bne.n	35e6e2 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0xda>
  35e6d0:	b023      	add	sp, #140
  35e6d2:	bc0c      	pop	{r2, r3}
  35e6d4:	4690      	mov	r8, r2
  35e6d6:	469a      	mov	sl, r3
  35e6d8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35e6da:	6d1a      	ldr	r2, [r3, #80]
  35e6dc:	e7c9      	b.n	35e672 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0x6a>
  35e6de:	6d1a      	ldr	r2, [r3, #80]
  35e6e0:	e7ae      	b.n	35e640 <_ZN7Widgets7Confirm18UpdateLocalizationEv+0x38>
  35e6e2:	f720 e8b6 	blx	27e850 <_stack+0x1fe850>
  35e6e6:	46c0      	nop			(mov r8, r8)
  35e6e8:	0031556e 	.word	0x0031556e
  35e6ec:	00002ec8 	.word	0x00002ec8
  35e6f0:	000179e0 	.word	0x000179e0
  35e6f4:	fff501b0 	.word	0xfff501b0
  35e6f8:	fff501c0 	.word	0xfff501c0
  35e6fc:	0000102e 	.word	0x0000102e
  35e700:	fff501d0 	.word	0xfff501d0
  35e704:	0000102f 	.word	0x0000102f
