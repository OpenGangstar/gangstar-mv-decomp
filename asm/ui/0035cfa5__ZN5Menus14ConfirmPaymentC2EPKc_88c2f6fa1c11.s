/* _ZN5Menus14ConfirmPaymentC2EPKc
 * Menus::ConfirmPayment::ConfirmPayment(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65936
 * Address: 0x0035cfa5  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65936
 * Status: analysis listing
 */

0035cfa4 <_ZN5Menus14ConfirmPaymentC2EPKc>:
  35cfa4:	b530      	push	{r4, r5, lr}
  35cfa6:	b085      	sub	sp, #20
  35cfa8:	4d16      	ldr	r5, [pc, #88]	(35d004 <_ZN5Menus14ConfirmPaymentC2EPKc+0x60>)
  35cfaa:	1c04      	adds	r4, r0, #0
  35cfac:	f7ff ff7e 	bl	35ceac <_ZN5Menus7ConfirmC2EPKc>
  35cfb0:	4b15      	ldr	r3, [pc, #84]	(35d008 <_ZN5Menus14ConfirmPaymentC2EPKc+0x64>)
  35cfb2:	447d      	add	r5, pc
  35cfb4:	6e20      	ldr	r0, [r4, #96]
  35cfb6:	58eb      	ldr	r3, [r5, r3]
  35cfb8:	1c25      	adds	r5, r4, #0
  35cfba:	355c      	adds	r5, #92
  35cfbc:	3308      	adds	r3, #8
  35cfbe:	6023      	str	r3, [r4, #0]
  35cfc0:	2800      	cmp	r0, #0
  35cfc2:	dd0d      	ble.n	35cfe0 <_ZN5Menus14ConfirmPaymentC2EPKc+0x3c>
  35cfc4:	6de3      	ldr	r3, [r4, #92]
  35cfc6:	2100      	movs	r1, #0
  35cfc8:	681a      	ldr	r2, [r3, #0]
  35cfca:	2a15      	cmp	r2, #21
  35cfcc:	d016      	beq.n	35cffc <_ZN5Menus14ConfirmPaymentC2EPKc+0x58>
  35cfce:	3304      	adds	r3, #4
  35cfd0:	2100      	movs	r1, #0
  35cfd2:	e002      	b.n	35cfda <_ZN5Menus14ConfirmPaymentC2EPKc+0x36>
  35cfd4:	cb04      	ldmia	r3!, {r2}
  35cfd6:	2a15      	cmp	r2, #21
  35cfd8:	d010      	beq.n	35cffc <_ZN5Menus14ConfirmPaymentC2EPKc+0x58>
  35cfda:	3101      	adds	r1, #1
  35cfdc:	4281      	cmp	r1, r0
  35cfde:	dbf9      	blt.n	35cfd4 <_ZN5Menus14ConfirmPaymentC2EPKc+0x30>
  35cfe0:	231e      	movs	r3, #30
  35cfe2:	a901      	add	r1, sp, #4
  35cfe4:	9301      	str	r3, [sp, #4]
  35cfe6:	2310      	movs	r3, #16
  35cfe8:	604b      	str	r3, [r1, #4]
  35cfea:	2320      	movs	r3, #32
  35cfec:	1c28      	adds	r0, r5, #0
  35cfee:	608b      	str	r3, [r1, #8]
  35cff0:	2203      	movs	r2, #3
  35cff2:	f7ff fe8b 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35cff6:	b005      	add	sp, #20
  35cff8:	1c20      	adds	r0, r4, #0
  35cffa:	bd30      	pop	{r4, r5, pc}
  35cffc:	1c28      	adds	r0, r5, #0
  35cffe:	f7fb ff29 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35d002:	e7ed      	b.n	35cfe0 <_ZN5Menus14ConfirmPaymentC2EPKc+0x3c>
  35d004:	00316bd2 	.word	0x00316bd2
  35d008:	0000160c 	.word	0x0000160c
