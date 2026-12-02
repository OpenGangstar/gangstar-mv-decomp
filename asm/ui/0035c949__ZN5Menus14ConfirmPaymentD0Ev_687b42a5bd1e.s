/* _ZN5Menus14ConfirmPaymentD0Ev
 * Menus::ConfirmPayment::~ConfirmPayment()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71384
 * Address: 0x0035c949  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71384
 * Status: analysis listing
 */

0035c948 <_ZN5Menus14ConfirmPaymentD0Ev>:
  35c948:	b510      	push	{r4, lr}
  35c94a:	4b07      	ldr	r3, [pc, #28]	(35c968 <_ZN5Menus14ConfirmPaymentD0Ev+0x20>)
  35c94c:	4a07      	ldr	r2, [pc, #28]	(35c96c <_ZN5Menus14ConfirmPaymentD0Ev+0x24>)
  35c94e:	1c04      	adds	r4, r0, #0
  35c950:	447b      	add	r3, pc
  35c952:	589a      	ldr	r2, [r3, r2]
  35c954:	3208      	adds	r2, #8
  35c956:	6002      	str	r2, [r0, #0]
  35c958:	f7ff fc1a 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c95c:	1c20      	adds	r0, r4, #0
  35c95e:	f724 fd61 	bl	281424 <_ZdlPv>
  35c962:	1c20      	adds	r0, r4, #0
  35c964:	bd10      	pop	{r4, pc}
  35c966:	46c0      	nop			(mov r8, r8)
  35c968:	00317234 	.word	0x00317234
  35c96c:	000020dc 	.word	0x000020dc
