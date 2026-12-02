/* _ZN7Widgets5AboutC1Ev
 * Widgets::About::About()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64297
 * Address: 0x003601a1  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64297
 * Status: analysis listing
 */

003601a0 <_ZN7Widgets5AboutC1Ev>:
  3601a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3601a2:	465f      	mov	r7, fp
  3601a4:	4656      	mov	r6, sl
  3601a6:	464d      	mov	r5, r9
  3601a8:	4644      	mov	r4, r8
  3601aa:	b4f0      	push	{r4, r5, r6, r7}
  3601ac:	4a24      	ldr	r2, [pc, #144]	(360240 <_ZN7Widgets5AboutC1Ev+0xa0>)
  3601ae:	4b25      	ldr	r3, [pc, #148]	(360244 <_ZN7Widgets5AboutC1Ev+0xa4>)
  3601b0:	4925      	ldr	r1, [pc, #148]	(360248 <_ZN7Widgets5AboutC1Ev+0xa8>)
  3601b2:	4691      	mov	r9, r2
  3601b4:	44f9      	add	r9, pc
  3601b6:	469b      	mov	fp, r3
  3601b8:	464a      	mov	r2, r9
  3601ba:	445a      	add	r2, fp
  3601bc:	6813      	ldr	r3, [r2, #0]
  3601be:	b093      	sub	sp, #76
  3601c0:	4449      	add	r1, r9
  3601c2:	681b      	ldr	r3, [r3, #0]
  3601c4:	1c06      	adds	r6, r0, #0
  3601c6:	1c35      	adds	r5, r6, #0
  3601c8:	9311      	str	r3, [sp, #68]
  3601ca:	f7ff f993 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  3601ce:	4b1f      	ldr	r3, [pc, #124]	(36024c <_ZN7Widgets5AboutC1Ev+0xac>)
  3601d0:	464a      	mov	r2, r9
  3601d2:	2400      	movs	r4, #0
  3601d4:	58d3      	ldr	r3, [r2, r3]
  3601d6:	2201      	movs	r2, #1
  3601d8:	4252      	negs	r2, r2
  3601da:	3308      	adds	r3, #8
  3601dc:	6033      	str	r3, [r6, #0]
  3601de:	2300      	movs	r3, #0
  3601e0:	6173      	str	r3, [r6, #20]
  3601e2:	61f3      	str	r3, [r6, #28]
  3601e4:	6233      	str	r3, [r6, #32]
  3601e6:	62f3      	str	r3, [r6, #44]
  3601e8:	4b19      	ldr	r3, [pc, #100]	(360250 <_ZN7Widgets5AboutC1Ev+0xb0>)
  3601ea:	61b2      	str	r2, [r6, #24]
  3601ec:	3530      	adds	r5, #48
  3601ee:	469a      	mov	sl, r3
  3601f0:	af01      	add	r7, sp, #4
  3601f2:	44ca      	add	sl, r9
  3601f4:	46a0      	mov	r8, r4
  3601f6:	1c22      	adds	r2, r4, #0
  3601f8:	4651      	mov	r1, sl
  3601fa:	1c38      	adds	r0, r7, #0
  3601fc:	f71e ee70 	blx	27eee0 <_stack+0x1feee0>
  360200:	68b0      	ldr	r0, [r6, #8]
  360202:	1c39      	adds	r1, r7, #0
  360204:	f051 fb34 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  360208:	3401      	adds	r4, #1
  36020a:	4643      	mov	r3, r8
  36020c:	6028      	str	r0, [r5, #0]
  36020e:	632b      	str	r3, [r5, #48]
  360210:	3504      	adds	r5, #4
  360212:	2c0c      	cmp	r4, #12
  360214:	d1ef      	bne.n	3601f6 <_ZN7Widgets5AboutC1Ev+0x56>
  360216:	2390      	movs	r3, #144
  360218:	4642      	mov	r2, r8
  36021a:	50f2      	str	r2, [r6, r3]
  36021c:	464a      	mov	r2, r9
  36021e:	445a      	add	r2, fp
  360220:	6813      	ldr	r3, [r2, #0]
  360222:	9a11      	ldr	r2, [sp, #68]
  360224:	1c30      	adds	r0, r6, #0
  360226:	681b      	ldr	r3, [r3, #0]
  360228:	429a      	cmp	r2, r3
  36022a:	d106      	bne.n	36023a <_ZN7Widgets5AboutC1Ev+0x9a>
  36022c:	b013      	add	sp, #76
  36022e:	bc3c      	pop	{r2, r3, r4, r5}
  360230:	4690      	mov	r8, r2
  360232:	4699      	mov	r9, r3
  360234:	46a2      	mov	sl, r4
  360236:	46ab      	mov	fp, r5
  360238:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36023a:	f71e eb0a 	blx	27e850 <_stack+0x1fe850>
  36023e:	46c0      	nop			(mov r8, r8)
  360240:	003139d0 	.word	0x003139d0
  360244:	00002ec8 	.word	0x00002ec8
  360248:	fff5063c 	.word	0xfff5063c
  36024c:	00002270 	.word	0x00002270
  360250:	fff50648 	.word	0xfff50648
