/* _ZN7Widgets5About6UpdateEb
 * Widgets::About::Update(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48128
 * Address: 0x0035e191  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48128
 * Status: analysis listing
 */

0035e190 <_ZN7Widgets5About6UpdateEb>:
  35e190:	b570      	push	{r4, r5, r6, lr}
  35e192:	1c04      	adds	r4, r0, #0
  35e194:	6ac0      	ldr	r0, [r0, #44]
  35e196:	2398      	movs	r3, #152
  35e198:	1c0d      	adds	r5, r1, #0
  35e19a:	6802      	ldr	r2, [r0, #0]
  35e19c:	58d3      	ldr	r3, [r2, r3]
  35e19e:	4798      	blx	r3
  35e1a0:	2800      	cmp	r0, #0
  35e1a2:	d10d      	bne.n	35e1c0 <_ZN7Widgets5About6UpdateEb+0x30>
  35e1a4:	2d00      	cmp	r5, #0
  35e1a6:	d10c      	bne.n	35e1c2 <_ZN7Widgets5About6UpdateEb+0x32>
  35e1a8:	6823      	ldr	r3, [r4, #0]
  35e1aa:	1c20      	adds	r0, r4, #0
  35e1ac:	699b      	ldr	r3, [r3, #24]
  35e1ae:	4798      	blx	r3
  35e1b0:	6960      	ldr	r0, [r4, #20]
  35e1b2:	6a63      	ldr	r3, [r4, #36]
  35e1b4:	6aa1      	ldr	r1, [r4, #40]
  35e1b6:	3001      	adds	r0, #1
  35e1b8:	1ac9      	subs	r1, r1, r3
  35e1ba:	f720 edba 	blx	27ed30 <_stack+0x1fed30>
  35e1be:	6161      	str	r1, [r4, #20]
  35e1c0:	bd70      	pop	{r4, r5, r6, pc}
  35e1c2:	6960      	ldr	r0, [r4, #20]
  35e1c4:	6a63      	ldr	r3, [r4, #36]
  35e1c6:	6aa1      	ldr	r1, [r4, #40]
  35e1c8:	3001      	adds	r0, #1
  35e1ca:	1ac9      	subs	r1, r1, r3
  35e1cc:	f720 edb0 	blx	27ed30 <_stack+0x1fed30>
  35e1d0:	6161      	str	r1, [r4, #20]
  35e1d2:	e7e9      	b.n	35e1a8 <_ZN7Widgets5About6UpdateEb+0x18>
