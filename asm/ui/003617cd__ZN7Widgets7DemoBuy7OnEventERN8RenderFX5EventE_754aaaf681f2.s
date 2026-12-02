/* _ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE
 * Widgets::DemoBuy::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70985
 * Address: 0x003617cd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70985
 * Status: analysis listing
 */

003617cc <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE>:
  3617cc:	b570      	push	{r4, r5, r6, lr}
  3617ce:	4c10      	ldr	r4, [pc, #64]	(361810 <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0x44>)
  3617d0:	688b      	ldr	r3, [r1, #8]
  3617d2:	1c0d      	adds	r5, r1, #0
  3617d4:	447c      	add	r4, pc
  3617d6:	2b06      	cmp	r3, #6
  3617d8:	d000      	beq.n	3617dc <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0x10>
  3617da:	bd70      	pop	{r4, r5, r6, pc}
  3617dc:	684e      	ldr	r6, [r1, #4]
  3617de:	490d      	ldr	r1, [pc, #52]	(361814 <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0x48>)
  3617e0:	1c30      	adds	r0, r6, #0
  3617e2:	1861      	adds	r1, r4, r1
  3617e4:	f71d e83a 	blx	27e85c <_stack+0x1fe85c>
  3617e8:	2800      	cmp	r0, #0
  3617ea:	d00c      	beq.n	361806 <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0x3a>
  3617ec:	490a      	ldr	r1, [pc, #40]	(361818 <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0x4c>)
  3617ee:	1c30      	adds	r0, r6, #0
  3617f0:	1861      	adds	r1, r4, r1
  3617f2:	f71d e834 	blx	27e85c <_stack+0x1fe85c>
  3617f6:	2800      	cmp	r0, #0
  3617f8:	d1ef      	bne.n	3617da <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0xe>
  3617fa:	f7f4 fb6f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3617fe:	2101      	movs	r1, #1
  361800:	f7f3 fd96 	bl	355330 <_ZN11MenuManager3popEb>
  361804:	e7e9      	b.n	3617da <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0xe>
  361806:	2201      	movs	r2, #1
  361808:	2324      	movs	r3, #36
  36180a:	54ea      	strb	r2, [r5, r3]
  36180c:	e7e5      	b.n	3617da <_ZN7Widgets7DemoBuy7OnEventERN8RenderFX5EventE+0xe>
  36180e:	46c0      	nop			(mov r8, r8)
  361810:	003123b0 	.word	0x003123b0
  361814:	fff50cfc 	.word	0xfff50cfc
  361818:	fff50d04 	.word	0xfff50d04
