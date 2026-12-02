/* _ZN7Widgets4Shop7SetItemEiiiPKci
 * Widgets::Shop::SetItem(int, int, int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62933
 * Address: 0x003603a9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62933
 * Status: analysis listing
 */

003603a8 <_ZN7Widgets4Shop7SetItemEiiiPKci>:
  3603a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3603aa:	4647      	mov	r7, r8
  3603ac:	b480      	push	{r7}
  3603ae:	4c18      	ldr	r4, [pc, #96]	(360410 <_ZN7Widgets4Shop7SetItemEiiiPKci+0x68>)
  3603b0:	4d18      	ldr	r5, [pc, #96]	(360414 <_ZN7Widgets4Shop7SetItemEiiiPKci+0x6c>)
  3603b2:	468c      	mov	ip, r1
  3603b4:	447c      	add	r4, pc
  3603b6:	5961      	ldr	r1, [r4, r5]
  3603b8:	b092      	sub	sp, #72
  3603ba:	1c06      	adds	r6, r0, #0
  3603bc:	6809      	ldr	r1, [r1, #0]
  3603be:	4660      	mov	r0, ip
  3603c0:	9f18      	ldr	r7, [sp, #96]
  3603c2:	9111      	str	r1, [sp, #68]
  3603c4:	2803      	cmp	r0, #3
  3603c6:	d817      	bhi.n	3603f8 <_ZN7Widgets4Shop7SetItemEiiiPKci+0x50>
  3603c8:	0041      	lsls	r1, r0, #1
  3603ca:	4461      	add	r1, ip
  3603cc:	0089      	lsls	r1, r1, #2
  3603ce:	1871      	adds	r1, r6, r1
  3603d0:	614a      	str	r2, [r1, #20]
  3603d2:	618b      	str	r3, [r1, #24]
  3603d4:	9b19      	ldr	r3, [sp, #100]
  3603d6:	61cb      	str	r3, [r1, #28]
  3603d8:	2f00      	cmp	r7, #0
  3603da:	d00d      	beq.n	3603f8 <_ZN7Widgets4Shop7SetItemEiiiPKci+0x50>
  3603dc:	a901      	add	r1, sp, #4
  3603de:	4688      	mov	r8, r1
  3603e0:	490d      	ldr	r1, [pc, #52]	(360418 <_ZN7Widgets4Shop7SetItemEiiiPKci+0x70>)
  3603e2:	4662      	mov	r2, ip
  3603e4:	4640      	mov	r0, r8
  3603e6:	1861      	adds	r1, r4, r1
  3603e8:	f71e ed7a 	blx	27eee0 <_stack+0x1feee0>
  3603ec:	68b0      	ldr	r0, [r6, #8]
  3603ee:	4641      	mov	r1, r8
  3603f0:	1c3a      	adds	r2, r7, #0
  3603f2:	2300      	movs	r3, #0
  3603f4:	f053 f9a4 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  3603f8:	5963      	ldr	r3, [r4, r5]
  3603fa:	9a11      	ldr	r2, [sp, #68]
  3603fc:	681b      	ldr	r3, [r3, #0]
  3603fe:	429a      	cmp	r2, r3
  360400:	d103      	bne.n	36040a <_ZN7Widgets4Shop7SetItemEiiiPKci+0x62>
  360402:	b012      	add	sp, #72
  360404:	bc04      	pop	{r2}
  360406:	4690      	mov	r8, r2
  360408:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36040a:	f71e ea22 	blx	27e850 <_stack+0x1fe850>
  36040e:	46c0      	nop			(mov r8, r8)
  360410:	003137d0 	.word	0x003137d0
  360414:	00002ec8 	.word	0x00002ec8
  360418:	fff50664 	.word	0xfff50664
