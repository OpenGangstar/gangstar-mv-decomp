/* _ZN7Widgets4Shop7OnEventERN8RenderFX5EventE
 * Widgets::Shop::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49720
 * Address: 0x0035e8c9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49720
 * Status: analysis listing
 */

0035e8c8 <_ZN7Widgets4Shop7OnEventERN8RenderFX5EventE>:
  35e8c8:	b570      	push	{r4, r5, r6, lr}
  35e8ca:	4b10      	ldr	r3, [pc, #64]	(35e90c <_ZN7Widgets4Shop7OnEventERN8RenderFX5EventE+0x44>)
  35e8cc:	688a      	ldr	r2, [r1, #8]
  35e8ce:	1c05      	adds	r5, r0, #0
  35e8d0:	447b      	add	r3, pc
  35e8d2:	1c0c      	adds	r4, r1, #0
  35e8d4:	2a06      	cmp	r2, #6
  35e8d6:	d000      	beq.n	35e8da <_ZN7Widgets4Shop7OnEventERN8RenderFX5EventE+0x12>
  35e8d8:	bd70      	pop	{r4, r5, r6, pc}
  35e8da:	684e      	ldr	r6, [r1, #4]
  35e8dc:	490c      	ldr	r1, [pc, #48]	(35e910 <_ZN7Widgets4Shop7OnEventERN8RenderFX5EventE+0x48>)
  35e8de:	1c30      	adds	r0, r6, #0
  35e8e0:	1859      	adds	r1, r3, r1
  35e8e2:	f720 eb94 	blx	27f00c <_stack+0x1ff00c>
  35e8e6:	2800      	cmp	r0, #0
  35e8e8:	d0f6      	beq.n	35e8d8 <_ZN7Widgets4Shop7OnEventERN8RenderFX5EventE+0x10>
  35e8ea:	2307      	movs	r3, #7
  35e8ec:	56f3      	ldrsb	r3, [r6, r3]
  35e8ee:	68e8      	ldr	r0, [r5, #12]
  35e8f0:	3b30      	subs	r3, #48
  35e8f2:	646b      	str	r3, [r5, #68]
  35e8f4:	2800      	cmp	r0, #0
  35e8f6:	d004      	beq.n	35e902 <_ZN7Widgets4Shop7OnEventERN8RenderFX5EventE+0x3a>
  35e8f8:	6803      	ldr	r3, [r0, #0]
  35e8fa:	1c29      	adds	r1, r5, #0
  35e8fc:	2201      	movs	r2, #1
  35e8fe:	6bdb      	ldr	r3, [r3, #60]
  35e900:	4798      	blx	r3
  35e902:	2201      	movs	r2, #1
  35e904:	2324      	movs	r3, #36
  35e906:	54e2      	strb	r2, [r4, r3]
  35e908:	e7e6      	b.n	35e8d8 <_ZN7Widgets4Shop7OnEventERN8RenderFX5EventE+0x10>
  35e90a:	46c0      	nop			(mov r8, r8)
  35e90c:	003152b4 	.word	0x003152b4
  35e910:	fff502b4 	.word	0xfff502b4
