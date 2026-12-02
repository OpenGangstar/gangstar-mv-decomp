/* _ZN5Wheel12processTouchEl
 * Wheel::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55572
 * Address: 0x002c0a35  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55572
 * Status: analysis listing
 */

002c0a34 <_ZN5Wheel12processTouchEl>:
  2c0a34:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0a36:	4657      	mov	r7, sl
  2c0a38:	4646      	mov	r6, r8
  2c0a3a:	b4c0      	push	{r6, r7}
  2c0a3c:	4c30      	ldr	r4, [pc, #192]	(2c0b00 <_ZN5Wheel12processTouchEl+0xcc>)
  2c0a3e:	68c3      	ldr	r3, [r0, #12]
  2c0a40:	2701      	movs	r7, #1
  2c0a42:	447c      	add	r4, pc
  2c0a44:	b087      	sub	sp, #28
  2c0a46:	1c05      	adds	r5, r0, #0
  2c0a48:	4688      	mov	r8, r1
  2c0a4a:	423b      	tst	r3, r7
  2c0a4c:	d104      	bne.n	2c0a58 <_ZN5Wheel12processTouchEl+0x24>
  2c0a4e:	b007      	add	sp, #28
  2c0a50:	bc0c      	pop	{r2, r3}
  2c0a52:	4690      	mov	r8, r2
  2c0a54:	469a      	mov	sl, r3
  2c0a56:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c0a58:	4b2a      	ldr	r3, [pc, #168]	(2c0b04 <_ZN5Wheel12processTouchEl+0xd0>)
  2c0a5a:	58e3      	ldr	r3, [r4, r3]
  2c0a5c:	681e      	ldr	r6, [r3, #0]
  2c0a5e:	6833      	ldr	r3, [r6, #0]
  2c0a60:	1c30      	adds	r0, r6, #0
  2c0a62:	6c1b      	ldr	r3, [r3, #64]
  2c0a64:	4798      	blx	r3
  2c0a66:	4682      	mov	sl, r0
  2c0a68:	2800      	cmp	r0, #0
  2c0a6a:	d0f0      	beq.n	2c0a4e <_ZN5Wheel12processTouchEl+0x1a>
  2c0a6c:	6833      	ldr	r3, [r6, #0]
  2c0a6e:	a804      	add	r0, sp, #16
  2c0a70:	1c31      	adds	r1, r6, #0
  2c0a72:	6cdb      	ldr	r3, [r3, #76]
  2c0a74:	4642      	mov	r2, r8
  2c0a76:	4798      	blx	r3
  2c0a78:	6833      	ldr	r3, [r6, #0]
  2c0a7a:	1c30      	adds	r0, r6, #0
  2c0a7c:	4641      	mov	r1, r8
  2c0a7e:	6c5b      	ldr	r3, [r3, #68]
  2c0a80:	4798      	blx	r3
  2c0a82:	2800      	cmp	r0, #0
  2c0a84:	d0e3      	beq.n	2c0a4e <_ZN5Wheel12processTouchEl+0x1a>
  2c0a86:	4651      	mov	r1, sl
  2c0a88:	2304      	movs	r3, #4
  2c0a8a:	5eca      	ldrsh	r2, [r1, r3]
  2c0a8c:	2104      	movs	r1, #4
  2c0a8e:	5e43      	ldrsh	r3, [r0, r1]
  2c0a90:	1ad0      	subs	r0, r2, r3
  2c0a92:	2800      	cmp	r0, #0
  2c0a94:	d0db      	beq.n	2c0a4e <_ZN5Wheel12processTouchEl+0x1a>
  2c0a96:	2800      	cmp	r0, #0
  2c0a98:	dd2d      	ble.n	2c0af6 <_ZN5Wheel12processTouchEl+0xc2>
  2c0a9a:	2358      	movs	r3, #88
  2c0a9c:	54ef      	strb	r7, [r5, r3]
  2c0a9e:	f7be e978 	blx	27ed90 <_stack+0x1fed90>
  2c0aa2:	1c06      	adds	r6, r0, #0
  2c0aa4:	6ea8      	ldr	r0, [r5, #104]
  2c0aa6:	f7bd eebc 	blx	27e820 <_stack+0x1fe820>
  2c0aaa:	1c01      	adds	r1, r0, #0
  2c0aac:	1c30      	adds	r0, r6, #0
  2c0aae:	f7be eb02 	blx	27f0b4 <_stack+0x1ff0b4>
  2c0ab2:	27fe      	movs	r7, #254
  2c0ab4:	05bf      	lsls	r7, r7, #22
  2c0ab6:	65e8      	str	r0, [r5, #92]
  2c0ab8:	1c39      	adds	r1, r7, #0
  2c0aba:	1c06      	adds	r6, r0, #0
  2c0abc:	f7bd eebc 	blx	27e838 <_stack+0x1fe838>
  2c0ac0:	2800      	cmp	r0, #0
  2c0ac2:	d001      	beq.n	2c0ac8 <_ZN5Wheel12processTouchEl+0x94>
  2c0ac4:	65ef      	str	r7, [r5, #92]
  2c0ac6:	1c3e      	adds	r6, r7, #0
  2c0ac8:	4b0f      	ldr	r3, [pc, #60]	(2c0b08 <_ZN5Wheel12processTouchEl+0xd4>)
  2c0aca:	4669      	mov	r1, sp
  2c0acc:	58e3      	ldr	r3, [r4, r3]
  2c0ace:	6818      	ldr	r0, [r3, #0]
  2c0ad0:	2358      	movs	r3, #88
  2c0ad2:	5cea      	ldrb	r2, [r5, r3]
  2c0ad4:	230e      	movs	r3, #14
  2c0ad6:	9301      	str	r3, [sp, #4]
  2c0ad8:	4b0c      	ldr	r3, [pc, #48]	(2c0b0c <_ZN5Wheel12processTouchEl+0xd8>)
  2c0ada:	720a      	strb	r2, [r1, #8]
  2c0adc:	60ce      	str	r6, [r1, #12]
  2c0ade:	58e3      	ldr	r3, [r4, r3]
  2c0ae0:	3308      	adds	r3, #8
  2c0ae2:	9300      	str	r3, [sp, #0]
  2c0ae4:	f0b0 fa8a 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2c0ae8:	68ea      	ldr	r2, [r5, #12]
  2c0aea:	07d3      	lsls	r3, r2, #31
  2c0aec:	d5af      	bpl.n	2c0a4e <_ZN5Wheel12processTouchEl+0x1a>
  2c0aee:	2302      	movs	r3, #2
  2c0af0:	4313      	orrs	r3, r2
  2c0af2:	60eb      	str	r3, [r5, #12]
  2c0af4:	e7ab      	b.n	2c0a4e <_ZN5Wheel12processTouchEl+0x1a>
  2c0af6:	2200      	movs	r2, #0
  2c0af8:	2358      	movs	r3, #88
  2c0afa:	54ea      	strb	r2, [r5, r3]
  2c0afc:	4240      	negs	r0, r0
  2c0afe:	e7ce      	b.n	2c0a9e <_ZN5Wheel12processTouchEl+0x6a>
  2c0b00:	003b3142 	.word	0x003b3142
  2c0b04:	00000554 	.word	0x00000554
  2c0b08:	00000504 	.word	0x00000504
  2c0b0c:	00002d78 	.word	0x00002d78
