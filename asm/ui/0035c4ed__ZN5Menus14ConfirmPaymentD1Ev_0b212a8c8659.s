/* _ZN5Menus14ConfirmPaymentD1Ev
 * Menus::ConfirmPayment::~ConfirmPayment()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71148
 * Address: 0x0035c4ed  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71148
 * Status: analysis listing
 */

0035c4ec <_ZN5Menus14ConfirmPaymentD1Ev>:
  35c4ec:	b510      	push	{r4, lr}
  35c4ee:	4b05      	ldr	r3, [pc, #20]	(35c504 <_ZN5Menus14ConfirmPaymentD1Ev+0x18>)
  35c4f0:	4a05      	ldr	r2, [pc, #20]	(35c508 <_ZN5Menus14ConfirmPaymentD1Ev+0x1c>)
  35c4f2:	1c04      	adds	r4, r0, #0
  35c4f4:	447b      	add	r3, pc
  35c4f6:	589a      	ldr	r2, [r3, r2]
  35c4f8:	3208      	adds	r2, #8
  35c4fa:	6002      	str	r2, [r0, #0]
  35c4fc:	f7ff fe48 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c500:	1c20      	adds	r0, r4, #0
  35c502:	bd10      	pop	{r4, pc}
  35c504:	00317690 	.word	0x00317690
  35c508:	000020dc 	.word	0x000020dc
