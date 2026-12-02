/* _ZN7Message6updateEd
 * Message::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69490
 * Address: 0x002bb589  Size: 0x16a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69490
 * Status: analysis listing
 */

002bb588 <_ZN7Message6updateEd>:
  2bb588:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bb58a:	4647      	mov	r7, r8
  2bb58c:	b480      	push	{r7}
  2bb58e:	1c15      	adds	r5, r2, #0
  2bb590:	1c1e      	adds	r6, r3, #0
  2bb592:	1c04      	adds	r4, r0, #0
  2bb594:	f04d fbf8 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2bb598:	f04b fbde 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2bb59c:	2800      	cmp	r0, #0
  2bb59e:	d158      	bne.n	2bb652 <_ZN7Message6updateEd+0xca>
  2bb5a0:	2794      	movs	r7, #148
  2bb5a2:	5de3      	ldrb	r3, [r4, r7]
  2bb5a4:	2b00      	cmp	r3, #0
  2bb5a6:	d013      	beq.n	2bb5d0 <_ZN7Message6updateEd+0x48>
  2bb5a8:	2395      	movs	r3, #149
  2bb5aa:	5ce3      	ldrb	r3, [r4, r3]
  2bb5ac:	4698      	mov	r8, r3
  2bb5ae:	2b00      	cmp	r3, #0
  2bb5b0:	d10b      	bne.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb5b2:	6ea0      	ldr	r0, [r4, #104]
  2bb5b4:	f7c3 edcc 	blx	27f150 <_stack+0x1ff150>
  2bb5b8:	1c2a      	adds	r2, r5, #0
  2bb5ba:	1c33      	adds	r3, r6, #0
  2bb5bc:	f7c3 ea2c 	blx	27ea18 <_stack+0x1fea18>
  2bb5c0:	f7c3 ec40 	blx	27ee44 <_stack+0x1fee44>
  2bb5c4:	66a0      	str	r0, [r4, #104]
  2bb5c6:	2800      	cmp	r0, #0
  2bb5c8:	dd54      	ble.n	2bb674 <_ZN7Message6updateEd+0xec>
  2bb5ca:	bc04      	pop	{r2}
  2bb5cc:	4690      	mov	r8, r2
  2bb5ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bb5d0:	6ee7      	ldr	r7, [r4, #108]
  2bb5d2:	1c7b      	adds	r3, r7, #1
  2bb5d4:	d042      	beq.n	2bb65c <_ZN7Message6updateEd+0xd4>
  2bb5d6:	6da7      	ldr	r7, [r4, #88]
  2bb5d8:	1c31      	adds	r1, r6, #0
  2bb5da:	1c28      	adds	r0, r5, #0
  2bb5dc:	683a      	ldr	r2, [r7, #0]
  2bb5de:	4690      	mov	r8, r2
  2bb5e0:	f7c3 ec30 	blx	27ee44 <_stack+0x1fee44>
  2bb5e4:	4642      	mov	r2, r8
  2bb5e6:	6813      	ldr	r3, [r2, #0]
  2bb5e8:	1c01      	adds	r1, r0, #0
  2bb5ea:	1c38      	adds	r0, r7, #0
  2bb5ec:	4798      	blx	r3
  2bb5ee:	6ee2      	ldr	r2, [r4, #108]
  2bb5f0:	6de3      	ldr	r3, [r4, #92]
  2bb5f2:	429a      	cmp	r2, r3
  2bb5f4:	d045      	beq.n	2bb682 <_ZN7Message6updateEd+0xfa>
  2bb5f6:	6e23      	ldr	r3, [r4, #96]
  2bb5f8:	2b00      	cmp	r3, #0
  2bb5fa:	d0e6      	beq.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb5fc:	6f23      	ldr	r3, [r4, #112]
  2bb5fe:	1c9a      	adds	r2, r3, #2
  2bb600:	d05e      	beq.n	2bb6c0 <_ZN7Message6updateEd+0x138>
  2bb602:	3301      	adds	r3, #1
  2bb604:	d007      	beq.n	2bb616 <_ZN7Message6updateEd+0x8e>
  2bb606:	f09a fc69 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb60a:	2201      	movs	r2, #1
  2bb60c:	6e61      	ldr	r1, [r4, #100]
  2bb60e:	4252      	negs	r2, r2
  2bb610:	2300      	movs	r3, #0
  2bb612:	f099 fe2f 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2bb616:	1c31      	adds	r1, r6, #0
  2bb618:	1c28      	adds	r0, r5, #0
  2bb61a:	f7c3 eac4 	blx	27eba4 <_stack+0x1feba4>
  2bb61e:	6da7      	ldr	r7, [r4, #88]
  2bb620:	1c01      	adds	r1, r0, #0
  2bb622:	1c38      	adds	r0, r7, #0
  2bb624:	f0a7 fd8c 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  2bb628:	2800      	cmp	r0, #0
  2bb62a:	d01f      	beq.n	2bb66c <_ZN7Message6updateEd+0xe4>
  2bb62c:	2101      	movs	r1, #1
  2bb62e:	1c20      	adds	r0, r4, #0
  2bb630:	4249      	negs	r1, r1
  2bb632:	f7ff fee7 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb636:	2396      	movs	r3, #150
  2bb638:	5ce2      	ldrb	r2, [r4, r3]
  2bb63a:	2a00      	cmp	r2, #0
  2bb63c:	d0c5      	beq.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb63e:	6f21      	ldr	r1, [r4, #112]
  2bb640:	2200      	movs	r2, #0
  2bb642:	54e2      	strb	r2, [r4, r3]
  2bb644:	1c4b      	adds	r3, r1, #1
  2bb646:	d037      	beq.n	2bb6b8 <_ZN7Message6updateEd+0x130>
  2bb648:	6de1      	ldr	r1, [r4, #92]
  2bb64a:	1c20      	adds	r0, r4, #0
  2bb64c:	f7ff feda 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb650:	e7bb      	b.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb652:	1c20      	adds	r0, r4, #0
  2bb654:	2101      	movs	r1, #1
  2bb656:	f7ff fedd 	bl	2bb414 <_ZN7Message12clearMessageEb>
  2bb65a:	e7a1      	b.n	2bb5a0 <_ZN7Message6updateEd+0x18>
  2bb65c:	f09a fc3e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb660:	6e61      	ldr	r1, [r4, #100]
  2bb662:	1c3a      	adds	r2, r7, #0
  2bb664:	2300      	movs	r3, #0
  2bb666:	f099 fe05 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2bb66a:	e7ae      	b.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb66c:	6ee3      	ldr	r3, [r4, #108]
  2bb66e:	3303      	adds	r3, #3
  2bb670:	d1e1      	bne.n	2bb636 <_ZN7Message6updateEd+0xae>
  2bb672:	e7db      	b.n	2bb62c <_ZN7Message6updateEd+0xa4>
  2bb674:	6e21      	ldr	r1, [r4, #96]
  2bb676:	1c20      	adds	r0, r4, #0
  2bb678:	f7ff fec4 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb67c:	4642      	mov	r2, r8
  2bb67e:	55e2      	strb	r2, [r4, r7]
  2bb680:	e7a3      	b.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb682:	1c31      	adds	r1, r6, #0
  2bb684:	1c28      	adds	r0, r5, #0
  2bb686:	f7c3 ea8e 	blx	27eba4 <_stack+0x1feba4>
  2bb68a:	6da7      	ldr	r7, [r4, #88]
  2bb68c:	1c01      	adds	r1, r0, #0
  2bb68e:	1c38      	adds	r0, r7, #0
  2bb690:	f0a7 fd56 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  2bb694:	2800      	cmp	r0, #0
  2bb696:	d01e      	beq.n	2bb6d6 <_ZN7Message6updateEd+0x14e>
  2bb698:	6f23      	ldr	r3, [r4, #112]
  2bb69a:	1c9a      	adds	r2, r3, #2
  2bb69c:	d020      	beq.n	2bb6e0 <_ZN7Message6updateEd+0x158>
  2bb69e:	3301      	adds	r3, #1
  2bb6a0:	d006      	beq.n	2bb6b0 <_ZN7Message6updateEd+0x128>
  2bb6a2:	f09a fc1b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb6a6:	6e61      	ldr	r1, [r4, #100]
  2bb6a8:	6f22      	ldr	r2, [r4, #112]
  2bb6aa:	2300      	movs	r3, #0
  2bb6ac:	f099 fde2 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2bb6b0:	2201      	movs	r2, #1
  2bb6b2:	2394      	movs	r3, #148
  2bb6b4:	54e2      	strb	r2, [r4, r3]
  2bb6b6:	e788      	b.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb6b8:	1c20      	adds	r0, r4, #0
  2bb6ba:	f7ff fea3 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb6be:	e784      	b.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb6c0:	f09a fc0c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb6c4:	2300      	movs	r3, #0
  2bb6c6:	6e61      	ldr	r1, [r4, #100]
  2bb6c8:	2200      	movs	r2, #0
  2bb6ca:	f099 fb9d 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2bb6ce:	2301      	movs	r3, #1
  2bb6d0:	425b      	negs	r3, r3
  2bb6d2:	6723      	str	r3, [r4, #112]
  2bb6d4:	e79f      	b.n	2bb616 <_ZN7Message6updateEd+0x8e>
  2bb6d6:	6ee3      	ldr	r3, [r4, #108]
  2bb6d8:	3302      	adds	r3, #2
  2bb6da:	d000      	beq.n	2bb6de <_ZN7Message6updateEd+0x156>
  2bb6dc:	e775      	b.n	2bb5ca <_ZN7Message6updateEd+0x42>
  2bb6de:	e7db      	b.n	2bb698 <_ZN7Message6updateEd+0x110>
  2bb6e0:	f09a fbfc 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb6e4:	1c22      	adds	r2, r4, #0
  2bb6e6:	6e61      	ldr	r1, [r4, #100]
  2bb6e8:	3274      	adds	r2, #116
  2bb6ea:	2300      	movs	r3, #0
  2bb6ec:	f099 fb8c 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2bb6f0:	e7de      	b.n	2bb6b0 <_ZN7Message6updateEd+0x128>
