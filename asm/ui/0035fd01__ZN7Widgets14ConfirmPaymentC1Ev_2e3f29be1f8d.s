/* _ZN7Widgets14ConfirmPaymentC1Ev
 * Widgets::ConfirmPayment::ConfirmPayment()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63448
 * Address: 0x0035fd01  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63448
 * Status: analysis listing
 */

0035fd00 <_ZN7Widgets14ConfirmPaymentC1Ev>:
  35fd00:	b570      	push	{r4, r5, r6, lr}
  35fd02:	4c07      	ldr	r4, [pc, #28]	(35fd20 <_ZN7Widgets14ConfirmPaymentC1Ev+0x20>)
  35fd04:	4907      	ldr	r1, [pc, #28]	(35fd24 <_ZN7Widgets14ConfirmPaymentC1Ev+0x24>)
  35fd06:	1c05      	adds	r5, r0, #0
  35fd08:	447c      	add	r4, pc
  35fd0a:	1861      	adds	r1, r4, r1
  35fd0c:	f7ff ffe8 	bl	35fce0 <_ZN7Widgets7ConfirmC2EPKc>
  35fd10:	4b05      	ldr	r3, [pc, #20]	(35fd28 <_ZN7Widgets14ConfirmPaymentC1Ev+0x28>)
  35fd12:	1c28      	adds	r0, r5, #0
  35fd14:	58e3      	ldr	r3, [r4, r3]
  35fd16:	3308      	adds	r3, #8
  35fd18:	602b      	str	r3, [r5, #0]
  35fd1a:	2300      	movs	r3, #0
  35fd1c:	61eb      	str	r3, [r5, #28]
  35fd1e:	bd70      	pop	{r4, r5, r6, pc}
  35fd20:	00313e7c 	.word	0x00313e7c
  35fd24:	fff4f830 	.word	0xfff4f830
  35fd28:	00001a10 	.word	0x00001a10
