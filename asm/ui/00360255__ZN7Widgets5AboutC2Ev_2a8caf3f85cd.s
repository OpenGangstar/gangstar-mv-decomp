/* _ZN7Widgets5AboutC2Ev
 * Widgets::About::About()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69269
 * Address: 0x00360255  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69269
 * Status: analysis listing
 */

00360254 <_ZN7Widgets5AboutC2Ev>:
  360254:	b5f0      	push	{r4, r5, r6, r7, lr}
  360256:	465f      	mov	r7, fp
  360258:	4656      	mov	r6, sl
  36025a:	464d      	mov	r5, r9
  36025c:	4644      	mov	r4, r8
  36025e:	b4f0      	push	{r4, r5, r6, r7}
  360260:	4a24      	ldr	r2, [pc, #144]	(3602f4 <_ZN7Widgets5AboutC2Ev+0xa0>)
  360262:	4b25      	ldr	r3, [pc, #148]	(3602f8 <_ZN7Widgets5AboutC2Ev+0xa4>)
  360264:	4925      	ldr	r1, [pc, #148]	(3602fc <_ZN7Widgets5AboutC2Ev+0xa8>)
  360266:	4691      	mov	r9, r2
  360268:	44f9      	add	r9, pc
  36026a:	469b      	mov	fp, r3
  36026c:	464a      	mov	r2, r9
  36026e:	445a      	add	r2, fp
  360270:	6813      	ldr	r3, [r2, #0]
  360272:	b093      	sub	sp, #76
  360274:	4449      	add	r1, r9
  360276:	681b      	ldr	r3, [r3, #0]
  360278:	1c06      	adds	r6, r0, #0
  36027a:	1c35      	adds	r5, r6, #0
  36027c:	9311      	str	r3, [sp, #68]
  36027e:	f7ff f939 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  360282:	4b1f      	ldr	r3, [pc, #124]	(360300 <_ZN7Widgets5AboutC2Ev+0xac>)
  360284:	464a      	mov	r2, r9
  360286:	2400      	movs	r4, #0
  360288:	58d3      	ldr	r3, [r2, r3]
  36028a:	2201      	movs	r2, #1
  36028c:	4252      	negs	r2, r2
  36028e:	3308      	adds	r3, #8
  360290:	6033      	str	r3, [r6, #0]
  360292:	2300      	movs	r3, #0
  360294:	6173      	str	r3, [r6, #20]
  360296:	61f3      	str	r3, [r6, #28]
  360298:	6233      	str	r3, [r6, #32]
  36029a:	62f3      	str	r3, [r6, #44]
  36029c:	4b19      	ldr	r3, [pc, #100]	(360304 <_ZN7Widgets5AboutC2Ev+0xb0>)
  36029e:	61b2      	str	r2, [r6, #24]
  3602a0:	3530      	adds	r5, #48
  3602a2:	469a      	mov	sl, r3
  3602a4:	af01      	add	r7, sp, #4
  3602a6:	44ca      	add	sl, r9
  3602a8:	46a0      	mov	r8, r4
  3602aa:	1c22      	adds	r2, r4, #0
  3602ac:	4651      	mov	r1, sl
  3602ae:	1c38      	adds	r0, r7, #0
  3602b0:	f71e ee16 	blx	27eee0 <_stack+0x1feee0>
  3602b4:	68b0      	ldr	r0, [r6, #8]
  3602b6:	1c39      	adds	r1, r7, #0
  3602b8:	f051 fada 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3602bc:	3401      	adds	r4, #1
  3602be:	4643      	mov	r3, r8
  3602c0:	6028      	str	r0, [r5, #0]
  3602c2:	632b      	str	r3, [r5, #48]
  3602c4:	3504      	adds	r5, #4
  3602c6:	2c0c      	cmp	r4, #12
  3602c8:	d1ef      	bne.n	3602aa <_ZN7Widgets5AboutC2Ev+0x56>
  3602ca:	2390      	movs	r3, #144
  3602cc:	4642      	mov	r2, r8
  3602ce:	50f2      	str	r2, [r6, r3]
  3602d0:	464a      	mov	r2, r9
  3602d2:	445a      	add	r2, fp
  3602d4:	6813      	ldr	r3, [r2, #0]
  3602d6:	9a11      	ldr	r2, [sp, #68]
  3602d8:	1c30      	adds	r0, r6, #0
  3602da:	681b      	ldr	r3, [r3, #0]
  3602dc:	429a      	cmp	r2, r3
  3602de:	d106      	bne.n	3602ee <_ZN7Widgets5AboutC2Ev+0x9a>
  3602e0:	b013      	add	sp, #76
  3602e2:	bc3c      	pop	{r2, r3, r4, r5}
  3602e4:	4690      	mov	r8, r2
  3602e6:	4699      	mov	r9, r3
  3602e8:	46a2      	mov	sl, r4
  3602ea:	46ab      	mov	fp, r5
  3602ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3602ee:	f71e eab0 	blx	27e850 <_stack+0x1fe850>
  3602f2:	46c0      	nop			(mov r8, r8)
  3602f4:	0031391c 	.word	0x0031391c
  3602f8:	00002ec8 	.word	0x00002ec8
  3602fc:	fff5063c 	.word	0xfff5063c
  360300:	00002270 	.word	0x00002270
  360304:	fff50648 	.word	0xfff50648
