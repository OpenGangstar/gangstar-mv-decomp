/* _ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE
 * Widgets::BlockingTutorial::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68612
 * Address: 0x0036281d  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68612
 * Status: analysis listing
 */

0036281c <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE>:
  36281c:	b570      	push	{r4, r5, r6, lr}
  36281e:	b082      	sub	sp, #8
  362820:	1c0d      	adds	r5, r1, #0
  362822:	1c06      	adds	r6, r0, #0
  362824:	f7ff fed0 	bl	3625c8 <_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE>
  362828:	2324      	movs	r3, #36
  36282a:	4c12      	ldr	r4, [pc, #72]	(362874 <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE+0x58>)
  36282c:	5ceb      	ldrb	r3, [r5, r3]
  36282e:	447c      	add	r4, pc
  362830:	2b00      	cmp	r3, #0
  362832:	d102      	bne.n	36283a <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE+0x1e>
  362834:	68ab      	ldr	r3, [r5, #8]
  362836:	2b06      	cmp	r3, #6
  362838:	d001      	beq.n	36283e <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE+0x22>
  36283a:	b002      	add	sp, #8
  36283c:	bd70      	pop	{r4, r5, r6, pc}
  36283e:	490e      	ldr	r1, [pc, #56]	(362878 <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE+0x5c>)
  362840:	6868      	ldr	r0, [r5, #4]
  362842:	1861      	adds	r1, r4, r1
  362844:	f71c e80a 	blx	27e85c <_stack+0x1fe85c>
  362848:	1e04      	subs	r4, r0, #0
  36284a:	d1f6      	bne.n	36283a <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE+0x1e>
  36284c:	f722 fba6 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362850:	2160      	movs	r1, #96
  362852:	2200      	movs	r2, #0
  362854:	2300      	movs	r3, #0
  362856:	9400      	str	r4, [sp, #0]
  362858:	f00c f868 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  36285c:	68f0      	ldr	r0, [r6, #12]
  36285e:	2800      	cmp	r0, #0
  362860:	d004      	beq.n	36286c <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE+0x50>
  362862:	6803      	ldr	r3, [r0, #0]
  362864:	1c31      	adds	r1, r6, #0
  362866:	2201      	movs	r2, #1
  362868:	6bdb      	ldr	r3, [r3, #60]
  36286a:	4798      	blx	r3
  36286c:	2201      	movs	r2, #1
  36286e:	2324      	movs	r3, #36
  362870:	54ea      	strb	r2, [r5, r3]
  362872:	e7e2      	b.n	36283a <_ZN7Widgets16BlockingTutorial7OnEventERN8RenderFX5EventE+0x1e>
  362874:	00311356 	.word	0x00311356
  362878:	fff50814 	.word	0xfff50814
