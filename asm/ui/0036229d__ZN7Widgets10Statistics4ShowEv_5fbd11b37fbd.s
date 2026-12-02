/* _ZN7Widgets10Statistics4ShowEv
 * Widgets::Statistics::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70892
 * Address: 0x0036229d  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70892
 * Status: analysis listing
 */

0036229c <_ZN7Widgets10Statistics4ShowEv>:
  36229c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36229e:	4647      	mov	r7, r8
  3622a0:	b480      	push	{r7}
  3622a2:	4f1f      	ldr	r7, [pc, #124]	(362320 <_ZN7Widgets10Statistics4ShowEv+0x84>)
  3622a4:	1c05      	adds	r5, r0, #0
  3622a6:	f7ff ffe3 	bl	362270 <_ZN10MenuWidget4ShowEv>
  3622aa:	4a1e      	ldr	r2, [pc, #120]	(362324 <_ZN7Widgets10Statistics4ShowEv+0x88>)
  3622ac:	447f      	add	r7, pc
  3622ae:	2300      	movs	r3, #0
  3622b0:	58ba      	ldr	r2, [r7, r2]
  3622b2:	616b      	str	r3, [r5, #20]
  3622b4:	6816      	ldr	r6, [r2, #0]
  3622b6:	662b      	str	r3, [r5, #96]
  3622b8:	2e00      	cmp	r6, #0
  3622ba:	dd18      	ble.n	3622ee <_ZN7Widgets10Statistics4ShowEv+0x52>
  3622bc:	4b1a      	ldr	r3, [pc, #104]	(362328 <_ZN7Widgets10Statistics4ShowEv+0x8c>)
  3622be:	2400      	movs	r4, #0
  3622c0:	58fb      	ldr	r3, [r7, r3]
  3622c2:	2701      	movs	r7, #1
  3622c4:	681b      	ldr	r3, [r3, #0]
  3622c6:	4698      	mov	r8, r3
  3622c8:	4640      	mov	r0, r8
  3622ca:	1c21      	adds	r1, r4, #0
  3622cc:	f76a fcb2 	bl	2ccc34 <_ZNK18AchievementManager13getStatFromIDEi>
  3622d0:	6803      	ldr	r3, [r0, #0]
  3622d2:	423b      	tst	r3, r7
  3622d4:	d007      	beq.n	3622e6 <_ZN7Widgets10Statistics4ShowEv+0x4a>
  3622d6:	6e2b      	ldr	r3, [r5, #96]
  3622d8:	1c1a      	adds	r2, r3, #0
  3622da:	3218      	adds	r2, #24
  3622dc:	0092      	lsls	r2, r2, #2
  3622de:	18aa      	adds	r2, r5, r2
  3622e0:	3301      	adds	r3, #1
  3622e2:	6054      	str	r4, [r2, #4]
  3622e4:	662b      	str	r3, [r5, #96]
  3622e6:	3401      	adds	r4, #1
  3622e8:	42b4      	cmp	r4, r6
  3622ea:	dbed      	blt.n	3622c8 <_ZN7Widgets10Statistics4ShowEv+0x2c>
  3622ec:	6e2b      	ldr	r3, [r5, #96]
  3622ee:	616b      	str	r3, [r5, #20]
  3622f0:	682b      	ldr	r3, [r5, #0]
  3622f2:	1c28      	adds	r0, r5, #0
  3622f4:	699b      	ldr	r3, [r3, #24]
  3622f6:	4798      	blx	r3
  3622f8:	6e2b      	ldr	r3, [r5, #96]
  3622fa:	2100      	movs	r1, #0
  3622fc:	2b00      	cmp	r3, #0
  3622fe:	d004      	beq.n	36230a <_ZN7Widgets10Statistics4ShowEv+0x6e>
  362300:	6968      	ldr	r0, [r5, #20]
  362302:	1d19      	adds	r1, r3, #4
  362304:	3001      	adds	r0, #1
  362306:	f71c ed14 	blx	27ed30 <_stack+0x1fed30>
  36230a:	6169      	str	r1, [r5, #20]
  36230c:	68a8      	ldr	r0, [r5, #8]
  36230e:	6a69      	ldr	r1, [r5, #36]
  362310:	2200      	movs	r2, #0
  362312:	2301      	movs	r3, #1
  362314:	f04e fb7a 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362318:	bc04      	pop	{r2}
  36231a:	4690      	mov	r8, r2
  36231c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36231e:	46c0      	nop			(mov r8, r8)
  362320:	003118d8 	.word	0x003118d8
  362324:	00003500 	.word	0x00003500
  362328:	00000950 	.word	0x00000950
