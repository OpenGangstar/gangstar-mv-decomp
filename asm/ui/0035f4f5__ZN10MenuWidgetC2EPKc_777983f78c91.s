/* _ZN10MenuWidgetC2EPKc
 * MenuWidget::MenuWidget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57277
 * Address: 0x0035f4f5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57277
 * Status: analysis listing
 */

0035f4f4 <_ZN10MenuWidgetC2EPKc>:
  35f4f4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35f4f6:	4b10      	ldr	r3, [pc, #64]	(35f538 <_ZN10MenuWidgetC2EPKc+0x44>)
  35f4f8:	4a10      	ldr	r2, [pc, #64]	(35f53c <_ZN10MenuWidgetC2EPKc+0x48>)
  35f4fa:	2500      	movs	r5, #0
  35f4fc:	447b      	add	r3, pc
  35f4fe:	589a      	ldr	r2, [r3, r2]
  35f500:	6045      	str	r5, [r0, #4]
  35f502:	1c04      	adds	r4, r0, #0
  35f504:	3208      	adds	r2, #8
  35f506:	6002      	str	r2, [r0, #0]
  35f508:	1c0f      	adds	r7, r1, #0
  35f50a:	f7f6 fce7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35f50e:	26b4      	movs	r6, #180
  35f510:	5983      	ldr	r3, [r0, r6]
  35f512:	60e5      	str	r5, [r4, #12]
  35f514:	7425      	strb	r5, [r4, #16]
  35f516:	60a3      	str	r3, [r4, #8]
  35f518:	2301      	movs	r3, #1
  35f51a:	7463      	strb	r3, [r4, #17]
  35f51c:	f7f6 fcde 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35f520:	1c39      	adds	r1, r7, #0
  35f522:	5980      	ldr	r0, [r0, r6]
  35f524:	f052 f9a4 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  35f528:	6060      	str	r0, [r4, #4]
  35f52a:	2800      	cmp	r0, #0
  35f52c:	d002      	beq.n	35f534 <_ZN10MenuWidgetC2EPKc+0x40>
  35f52e:	7c22      	ldrb	r2, [r4, #16]
  35f530:	23ab      	movs	r3, #171
  35f532:	54c2      	strb	r2, [r0, r3]
  35f534:	1c20      	adds	r0, r4, #0
  35f536:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35f538:	00314688 	.word	0x00314688
  35f53c:	000024cc 	.word	0x000024cc
