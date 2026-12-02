/* _ZN7Widgets9MapLegend18UpdateLocalizationEv
 * Widgets::MapLegend::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62200
 * Address: 0x0035e7a5  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62200
 * Status: analysis listing
 */

0035e7a4 <_ZN7Widgets9MapLegend18UpdateLocalizationEv>:
  35e7a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  35e7a6:	465f      	mov	r7, fp
  35e7a8:	4656      	mov	r6, sl
  35e7aa:	464d      	mov	r5, r9
  35e7ac:	4644      	mov	r4, r8
  35e7ae:	b4f0      	push	{r4, r5, r6, r7}
  35e7b0:	4926      	ldr	r1, [pc, #152]	(35e84c <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0xa8>)
  35e7b2:	4a27      	ldr	r2, [pc, #156]	(35e850 <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0xac>)
  35e7b4:	b0a5      	sub	sp, #148
  35e7b6:	4688      	mov	r8, r1
  35e7b8:	44f8      	add	r8, pc
  35e7ba:	4641      	mov	r1, r8
  35e7bc:	588b      	ldr	r3, [r1, r2]
  35e7be:	1c06      	adds	r6, r0, #0
  35e7c0:	9201      	str	r2, [sp, #4]
  35e7c2:	681b      	ldr	r3, [r3, #0]
  35e7c4:	1c35      	adds	r5, r6, #0
  35e7c6:	2400      	movs	r4, #0
  35e7c8:	9323      	str	r3, [sp, #140]
  35e7ca:	f7ff fc2f 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  35e7ce:	f7f7 fb85 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35e7d2:	f723 fe19 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e7d6:	4b1f      	ldr	r3, [pc, #124]	(35e854 <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0xb0>)
  35e7d8:	af03      	add	r7, sp, #12
  35e7da:	58c3      	ldr	r3, [r0, r3]
  35e7dc:	4699      	mov	r9, r3
  35e7de:	4b1e      	ldr	r3, [pc, #120]	(35e858 <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0xb4>)
  35e7e0:	469b      	mov	fp, r3
  35e7e2:	44c3      	add	fp, r8
  35e7e4:	696b      	ldr	r3, [r5, #20]
  35e7e6:	3301      	adds	r3, #1
  35e7e8:	d010      	beq.n	35e80c <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0x68>
  35e7ea:	1c22      	adds	r2, r4, #0
  35e7ec:	4659      	mov	r1, fp
  35e7ee:	1c38      	adds	r0, r7, #0
  35e7f0:	f720 eb76 	blx	27eee0 <_stack+0x1feee0>
  35e7f4:	68b3      	ldr	r3, [r6, #8]
  35e7f6:	6969      	ldr	r1, [r5, #20]
  35e7f8:	4648      	mov	r0, r9
  35e7fa:	469a      	mov	sl, r3
  35e7fc:	f008 f8b8 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e800:	1c39      	adds	r1, r7, #0
  35e802:	1c02      	adds	r2, r0, #0
  35e804:	2301      	movs	r3, #1
  35e806:	4650      	mov	r0, sl
  35e808:	f053 f8e6 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e80c:	3401      	adds	r4, #1
  35e80e:	3504      	adds	r5, #4
  35e810:	2c08      	cmp	r4, #8
  35e812:	d1e7      	bne.n	35e7e4 <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0x40>
  35e814:	4911      	ldr	r1, [pc, #68]	(35e85c <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0xb8>)
  35e816:	4648      	mov	r0, r9
  35e818:	68b4      	ldr	r4, [r6, #8]
  35e81a:	f008 f8a9 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e81e:	4910      	ldr	r1, [pc, #64]	(35e860 <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0xbc>)
  35e820:	1c02      	adds	r2, r0, #0
  35e822:	2301      	movs	r3, #1
  35e824:	4441      	add	r1, r8
  35e826:	1c20      	adds	r0, r4, #0
  35e828:	f053 f8d6 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e82c:	9a01      	ldr	r2, [sp, #4]
  35e82e:	4641      	mov	r1, r8
  35e830:	588b      	ldr	r3, [r1, r2]
  35e832:	9a23      	ldr	r2, [sp, #140]
  35e834:	681b      	ldr	r3, [r3, #0]
  35e836:	429a      	cmp	r2, r3
  35e838:	d106      	bne.n	35e848 <_ZN7Widgets9MapLegend18UpdateLocalizationEv+0xa4>
  35e83a:	b025      	add	sp, #148
  35e83c:	bc3c      	pop	{r2, r3, r4, r5}
  35e83e:	4690      	mov	r8, r2
  35e840:	4699      	mov	r9, r3
  35e842:	46a2      	mov	sl, r4
  35e844:	46ab      	mov	fp, r5
  35e846:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35e848:	f720 e802 	blx	27e850 <_stack+0x1fe850>
  35e84c:	003153cc 	.word	0x003153cc
  35e850:	00002ec8 	.word	0x00002ec8
  35e854:	000179e0 	.word	0x000179e0
  35e858:	fff5023c 	.word	0xfff5023c
  35e85c:	0000105c 	.word	0x0000105c
  35e860:	fff50258 	.word	0xfff50258
