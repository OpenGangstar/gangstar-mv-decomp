/* _ZN5Menus14ConfirmPaymentC1EPKc
 * Menus::ConfirmPayment::ConfirmPayment(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69390
 * Address: 0x0035cf3d  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69390
 * Status: analysis listing
 */

0035cf3c <_ZN5Menus14ConfirmPaymentC1EPKc>:
  35cf3c:	b530      	push	{r4, r5, lr}
  35cf3e:	b085      	sub	sp, #20
  35cf40:	4d16      	ldr	r5, [pc, #88]	(35cf9c <_ZN5Menus14ConfirmPaymentC1EPKc+0x60>)
  35cf42:	1c04      	adds	r4, r0, #0
  35cf44:	f7ff ffb2 	bl	35ceac <_ZN5Menus7ConfirmC2EPKc>
  35cf48:	4b15      	ldr	r3, [pc, #84]	(35cfa0 <_ZN5Menus14ConfirmPaymentC1EPKc+0x64>)
  35cf4a:	447d      	add	r5, pc
  35cf4c:	6e20      	ldr	r0, [r4, #96]
  35cf4e:	58eb      	ldr	r3, [r5, r3]
  35cf50:	1c25      	adds	r5, r4, #0
  35cf52:	355c      	adds	r5, #92
  35cf54:	3308      	adds	r3, #8
  35cf56:	6023      	str	r3, [r4, #0]
  35cf58:	2800      	cmp	r0, #0
  35cf5a:	dd0d      	ble.n	35cf78 <_ZN5Menus14ConfirmPaymentC1EPKc+0x3c>
  35cf5c:	6de3      	ldr	r3, [r4, #92]
  35cf5e:	2100      	movs	r1, #0
  35cf60:	681a      	ldr	r2, [r3, #0]
  35cf62:	2a15      	cmp	r2, #21
  35cf64:	d016      	beq.n	35cf94 <_ZN5Menus14ConfirmPaymentC1EPKc+0x58>
  35cf66:	3304      	adds	r3, #4
  35cf68:	2100      	movs	r1, #0
  35cf6a:	e002      	b.n	35cf72 <_ZN5Menus14ConfirmPaymentC1EPKc+0x36>
  35cf6c:	cb04      	ldmia	r3!, {r2}
  35cf6e:	2a15      	cmp	r2, #21
  35cf70:	d010      	beq.n	35cf94 <_ZN5Menus14ConfirmPaymentC1EPKc+0x58>
  35cf72:	3101      	adds	r1, #1
  35cf74:	4281      	cmp	r1, r0
  35cf76:	dbf9      	blt.n	35cf6c <_ZN5Menus14ConfirmPaymentC1EPKc+0x30>
  35cf78:	231e      	movs	r3, #30
  35cf7a:	a901      	add	r1, sp, #4
  35cf7c:	9301      	str	r3, [sp, #4]
  35cf7e:	2310      	movs	r3, #16
  35cf80:	604b      	str	r3, [r1, #4]
  35cf82:	2320      	movs	r3, #32
  35cf84:	1c28      	adds	r0, r5, #0
  35cf86:	608b      	str	r3, [r1, #8]
  35cf88:	2203      	movs	r2, #3
  35cf8a:	f7ff febf 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35cf8e:	b005      	add	sp, #20
  35cf90:	1c20      	adds	r0, r4, #0
  35cf92:	bd30      	pop	{r4, r5, pc}
  35cf94:	1c28      	adds	r0, r5, #0
  35cf96:	f7fb ff5d 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35cf9a:	e7ed      	b.n	35cf78 <_ZN5Menus14ConfirmPaymentC1EPKc+0x3c>
  35cf9c:	00316c3a 	.word	0x00316c3a
  35cfa0:	0000160c 	.word	0x0000160c
