/* _ZN13VirtualButton12processTouchEl
 * VirtualButton::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69692
 * Address: 0x002bfb25  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69692
 * Status: analysis listing
 */

002bfb24 <_ZN13VirtualButton12processTouchEl>:
  2bfb24:	b570      	push	{r4, r5, r6, lr}
  2bfb26:	4b19      	ldr	r3, [pc, #100]	(2bfb8c <_ZN13VirtualButton12processTouchEl+0x68>)
  2bfb28:	68c2      	ldr	r2, [r0, #12]
  2bfb2a:	2501      	movs	r5, #1
  2bfb2c:	447b      	add	r3, pc
  2bfb2e:	b088      	sub	sp, #32
  2bfb30:	1c04      	adds	r4, r0, #0
  2bfb32:	422a      	tst	r2, r5
  2bfb34:	d017      	beq.n	2bfb66 <_ZN13VirtualButton12processTouchEl+0x42>
  2bfb36:	2102      	movs	r1, #2
  2bfb38:	400a      	ands	r2, r1
  2bfb3a:	d116      	bne.n	2bfb6a <_ZN13VirtualButton12processTouchEl+0x46>
  2bfb3c:	250d      	movs	r5, #13
  2bfb3e:	4914      	ldr	r1, [pc, #80]	(2bfb90 <_ZN13VirtualButton12processTouchEl+0x6c>)
  2bfb40:	9501      	str	r5, [sp, #4]
  2bfb42:	4d14      	ldr	r5, [pc, #80]	(2bfb94 <_ZN13VirtualButton12processTouchEl+0x70>)
  2bfb44:	5859      	ldr	r1, [r3, r1]
  2bfb46:	6da6      	ldr	r6, [r4, #88]
  2bfb48:	595d      	ldr	r5, [r3, r5]
  2bfb4a:	6808      	ldr	r0, [r1, #0]
  2bfb4c:	4669      	mov	r1, sp
  2bfb4e:	3508      	adds	r5, #8
  2bfb50:	9500      	str	r5, [sp, #0]
  2bfb52:	9202      	str	r2, [sp, #8]
  2bfb54:	9603      	str	r6, [sp, #12]
  2bfb56:	f0b1 fa51 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2bfb5a:	68e3      	ldr	r3, [r4, #12]
  2bfb5c:	07da      	lsls	r2, r3, #31
  2bfb5e:	d502      	bpl.n	2bfb66 <_ZN13VirtualButton12processTouchEl+0x42>
  2bfb60:	2202      	movs	r2, #2
  2bfb62:	4313      	orrs	r3, r2
  2bfb64:	60e3      	str	r3, [r4, #12]
  2bfb66:	b008      	add	sp, #32
  2bfb68:	bd70      	pop	{r4, r5, r6, pc}
  2bfb6a:	4a09      	ldr	r2, [pc, #36]	(2bfb90 <_ZN13VirtualButton12processTouchEl+0x6c>)
  2bfb6c:	a904      	add	r1, sp, #16
  2bfb6e:	6da6      	ldr	r6, [r4, #88]
  2bfb70:	589a      	ldr	r2, [r3, r2]
  2bfb72:	608d      	str	r5, [r1, #8]
  2bfb74:	6810      	ldr	r0, [r2, #0]
  2bfb76:	220d      	movs	r2, #13
  2bfb78:	604a      	str	r2, [r1, #4]
  2bfb7a:	4a06      	ldr	r2, [pc, #24]	(2bfb94 <_ZN13VirtualButton12processTouchEl+0x70>)
  2bfb7c:	589a      	ldr	r2, [r3, r2]
  2bfb7e:	3208      	adds	r2, #8
  2bfb80:	9204      	str	r2, [sp, #16]
  2bfb82:	60ce      	str	r6, [r1, #12]
  2bfb84:	f0b1 fa3a 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2bfb88:	e7e7      	b.n	2bfb5a <_ZN13VirtualButton12processTouchEl+0x36>
  2bfb8a:	46c0      	nop			(mov r8, r8)
  2bfb8c:	003b4058 	.word	0x003b4058
  2bfb90:	00000504 	.word	0x00000504
  2bfb94:	00001724 	.word	0x00001724
