/* _ZN7Widgets14ConfirmPaymentC2Ev
 * Widgets::ConfirmPayment::ConfirmPayment()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70758
 * Address: 0x0035fd2d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70758
 * Status: analysis listing
 */

0035fd2c <_ZN7Widgets14ConfirmPaymentC2Ev>:
  35fd2c:	b570      	push	{r4, r5, r6, lr}
  35fd2e:	4c07      	ldr	r4, [pc, #28]	(35fd4c <_ZN7Widgets14ConfirmPaymentC2Ev+0x20>)
  35fd30:	4907      	ldr	r1, [pc, #28]	(35fd50 <_ZN7Widgets14ConfirmPaymentC2Ev+0x24>)
  35fd32:	1c05      	adds	r5, r0, #0
  35fd34:	447c      	add	r4, pc
  35fd36:	1861      	adds	r1, r4, r1
  35fd38:	f7ff ffd2 	bl	35fce0 <_ZN7Widgets7ConfirmC2EPKc>
  35fd3c:	4b05      	ldr	r3, [pc, #20]	(35fd54 <_ZN7Widgets14ConfirmPaymentC2Ev+0x28>)
  35fd3e:	1c28      	adds	r0, r5, #0
  35fd40:	58e3      	ldr	r3, [r4, r3]
  35fd42:	3308      	adds	r3, #8
  35fd44:	602b      	str	r3, [r5, #0]
  35fd46:	2300      	movs	r3, #0
  35fd48:	61eb      	str	r3, [r5, #28]
  35fd4a:	bd70      	pop	{r4, r5, r6, pc}
  35fd4c:	00313e50 	.word	0x00313e50
  35fd50:	fff4f830 	.word	0xfff4f830
  35fd54:	00001a10 	.word	0x00001a10
