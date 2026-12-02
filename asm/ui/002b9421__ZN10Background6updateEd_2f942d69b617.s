/* _ZN10Background6updateEd
 * Background::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46626
 * Address: 0x002b9421  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: Background.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46626
 * Status: analysis listing
 */

002b9420 <_ZN10Background6updateEd>:
  2b9420:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b9422:	2558      	movs	r5, #88
  2b9424:	1c1f      	adds	r7, r3, #0
  2b9426:	5d43      	ldrb	r3, [r0, r5]
  2b9428:	1c04      	adds	r4, r0, #0
  2b942a:	1c16      	adds	r6, r2, #0
  2b942c:	2b00      	cmp	r3, #0
  2b942e:	d00e      	beq.n	2b944e <_ZN10Background6updateEd+0x2e>
  2b9430:	6dc0      	ldr	r0, [r0, #92]
  2b9432:	f7c5 ee8e 	blx	27f150 <_stack+0x1ff150>
  2b9436:	1c32      	adds	r2, r6, #0
  2b9438:	1c3b      	adds	r3, r7, #0
  2b943a:	f7c5 ed94 	blx	27ef64 <_stack+0x1fef64>
  2b943e:	f7c5 ed02 	blx	27ee44 <_stack+0x1fee44>
  2b9442:	65e0      	str	r0, [r4, #92]
  2b9444:	28fa      	cmp	r0, #250
  2b9446:	dd02      	ble.n	2b944e <_ZN10Background6updateEd+0x2e>
  2b9448:	2300      	movs	r3, #0
  2b944a:	65e3      	str	r3, [r4, #92]
  2b944c:	5563      	strb	r3, [r4, r5]
  2b944e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
