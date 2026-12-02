/* _ZN10MenuWidgetC1EPKc
 * MenuWidget::MenuWidget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48767
 * Address: 0x0035f4a9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48767
 * Status: analysis listing
 */

0035f4a8 <_ZN10MenuWidgetC1EPKc>:
  35f4a8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35f4aa:	4b10      	ldr	r3, [pc, #64]	(35f4ec <_ZN10MenuWidgetC1EPKc+0x44>)
  35f4ac:	4a10      	ldr	r2, [pc, #64]	(35f4f0 <_ZN10MenuWidgetC1EPKc+0x48>)
  35f4ae:	2500      	movs	r5, #0
  35f4b0:	447b      	add	r3, pc
  35f4b2:	589a      	ldr	r2, [r3, r2]
  35f4b4:	6045      	str	r5, [r0, #4]
  35f4b6:	1c04      	adds	r4, r0, #0
  35f4b8:	3208      	adds	r2, #8
  35f4ba:	6002      	str	r2, [r0, #0]
  35f4bc:	1c0f      	adds	r7, r1, #0
  35f4be:	f7f6 fd0d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35f4c2:	26b4      	movs	r6, #180
  35f4c4:	5983      	ldr	r3, [r0, r6]
  35f4c6:	60e5      	str	r5, [r4, #12]
  35f4c8:	7425      	strb	r5, [r4, #16]
  35f4ca:	60a3      	str	r3, [r4, #8]
  35f4cc:	2301      	movs	r3, #1
  35f4ce:	7463      	strb	r3, [r4, #17]
  35f4d0:	f7f6 fd04 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35f4d4:	1c39      	adds	r1, r7, #0
  35f4d6:	5980      	ldr	r0, [r0, r6]
  35f4d8:	f052 f9ca 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  35f4dc:	6060      	str	r0, [r4, #4]
  35f4de:	2800      	cmp	r0, #0
  35f4e0:	d002      	beq.n	35f4e8 <_ZN10MenuWidgetC1EPKc+0x40>
  35f4e2:	7c22      	ldrb	r2, [r4, #16]
  35f4e4:	23ab      	movs	r3, #171
  35f4e6:	54c2      	strb	r2, [r0, r3]
  35f4e8:	1c20      	adds	r0, r4, #0
  35f4ea:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35f4ec:	003146d4 	.word	0x003146d4
  35f4f0:	000024cc 	.word	0x000024cc
