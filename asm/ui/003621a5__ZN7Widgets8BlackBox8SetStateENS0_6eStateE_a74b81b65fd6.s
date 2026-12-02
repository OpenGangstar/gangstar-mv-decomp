/* _ZN7Widgets8BlackBox8SetStateENS0_6eStateE
 * Widgets::BlackBox::SetState(Widgets::BlackBox::eState)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48141
 * Address: 0x003621a5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48141
 * Status: analysis listing
 */

003621a4 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE>:
  3621a4:	b570      	push	{r4, r5, r6, lr}
  3621a6:	4c0f      	ldr	r4, [pc, #60]	(3621e4 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE+0x40>)
  3621a8:	1c05      	adds	r5, r0, #0
  3621aa:	1c0e      	adds	r6, r1, #0
  3621ac:	447c      	add	r4, pc
  3621ae:	f7fb ff35 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  3621b2:	2800      	cmp	r0, #0
  3621b4:	d00c      	beq.n	3621d0 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE+0x2c>
  3621b6:	696b      	ldr	r3, [r5, #20]
  3621b8:	42b3      	cmp	r3, r6
  3621ba:	d009      	beq.n	3621d0 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE+0x2c>
  3621bc:	616e      	str	r6, [r5, #20]
  3621be:	2e01      	cmp	r6, #1
  3621c0:	d007      	beq.n	3621d2 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE+0x2e>
  3621c2:	4a09      	ldr	r2, [pc, #36]	(3621e8 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE+0x44>)
  3621c4:	68a8      	ldr	r0, [r5, #8]
  3621c6:	6869      	ldr	r1, [r5, #4]
  3621c8:	18a2      	adds	r2, r4, r2
  3621ca:	2300      	movs	r3, #0
  3621cc:	f051 fa70 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3621d0:	bd70      	pop	{r4, r5, r6, pc}
  3621d2:	4a06      	ldr	r2, [pc, #24]	(3621ec <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE+0x48>)
  3621d4:	68a8      	ldr	r0, [r5, #8]
  3621d6:	6869      	ldr	r1, [r5, #4]
  3621d8:	18a2      	adds	r2, r4, r2
  3621da:	2300      	movs	r3, #0
  3621dc:	f051 fa68 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3621e0:	e7f6      	b.n	3621d0 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE+0x2c>
  3621e2:	46c0      	nop			(mov r8, r8)
  3621e4:	003119d8 	.word	0x003119d8
  3621e8:	fff50fa4 	.word	0xfff50fa4
  3621ec:	fff50fac 	.word	0xfff50fac
