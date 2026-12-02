/* _ZN9Character9canRotateEfff
 * Character::canRotate(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60596
 * Address: 0x0030c99d  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60596
 * Status: analysis listing
 */

0030c99c <_ZN9Character9canRotateEfff>:
  30c99c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30c99e:	4657      	mov	r7, sl
  30c9a0:	464e      	mov	r6, r9
  30c9a2:	4645      	mov	r5, r8
  30c9a4:	b4e0      	push	{r5, r6, r7}
  30c9a6:	1c04      	adds	r4, r0, #0
  30c9a8:	4838      	ldr	r0, [pc, #224]	(30ca8c <_ZN9Character9canRotateEfff+0xf0>)
  30c9aa:	1c0e      	adds	r6, r1, #0
  30c9ac:	1c15      	adds	r5, r2, #0
  30c9ae:	4008      	ands	r0, r1
  30c9b0:	4937      	ldr	r1, [pc, #220]	(30ca90 <_ZN9Character9canRotateEfff+0xf4>)
  30c9b2:	4699      	mov	r9, r3
  30c9b4:	2700      	movs	r7, #0
  30c9b6:	f772 e914 	blx	27ebe0 <_stack+0x1febe0>
  30c9ba:	2800      	cmp	r0, #0
  30c9bc:	d000      	beq.n	30c9c0 <_ZN9Character9canRotateEfff+0x24>
  30c9be:	2701      	movs	r7, #1
  30c9c0:	063f      	lsls	r7, r7, #24
  30c9c2:	0e3f      	lsrs	r7, r7, #24
  30c9c4:	1c30      	adds	r0, r6, #0
  30c9c6:	2100      	movs	r1, #0
  30c9c8:	46b8      	mov	r8, r7
  30c9ca:	2700      	movs	r7, #0
  30c9cc:	f772 e908 	blx	27ebe0 <_stack+0x1febe0>
  30c9d0:	2800      	cmp	r0, #0
  30c9d2:	d000      	beq.n	30c9d6 <_ZN9Character9canRotateEfff+0x3a>
  30c9d4:	2701      	movs	r7, #1
  30c9d6:	063f      	lsls	r7, r7, #24
  30c9d8:	0e3f      	lsrs	r7, r7, #24
  30c9da:	46ba      	mov	sl, r7
  30c9dc:	4f2d      	ldr	r7, [pc, #180]	(30ca94 <_ZN9Character9canRotateEfff+0xf8>)
  30c9de:	2100      	movs	r1, #0
  30c9e0:	59e6      	ldr	r6, [r4, r7]
  30c9e2:	1c30      	adds	r0, r6, #0
  30c9e4:	f772 e8fc 	blx	27ebe0 <_stack+0x1febe0>
  30c9e8:	2800      	cmp	r0, #0
  30c9ea:	d00c      	beq.n	30ca06 <_ZN9Character9canRotateEfff+0x6a>
  30c9ec:	4b2a      	ldr	r3, [pc, #168]	(30ca98 <_ZN9Character9canRotateEfff+0xfc>)
  30c9ee:	51e5      	str	r5, [r4, r7]
  30c9f0:	1c2e      	adds	r6, r5, #0
  30c9f2:	5ce2      	ldrb	r2, [r4, r3]
  30c9f4:	3336      	adds	r3, #54
  30c9f6:	54e2      	strb	r2, [r4, r3]
  30c9f8:	23d5      	movs	r3, #213
  30c9fa:	00db      	lsls	r3, r3, #3
  30c9fc:	4642      	mov	r2, r8
  30c9fe:	54e2      	strb	r2, [r4, r3]
  30ca00:	4b26      	ldr	r3, [pc, #152]	(30ca9c <_ZN9Character9canRotateEfff+0x100>)
  30ca02:	4652      	mov	r2, sl
  30ca04:	54e2      	strb	r2, [r4, r3]
  30ca06:	1c29      	adds	r1, r5, #0
  30ca08:	1c30      	adds	r0, r6, #0
  30ca0a:	f771 ef4c 	blx	27e8a4 <_stack+0x1fe8a4>
  30ca0e:	4f1f      	ldr	r7, [pc, #124]	(30ca8c <_ZN9Character9canRotateEfff+0xf0>)
  30ca10:	1c31      	adds	r1, r6, #0
  30ca12:	4038      	ands	r0, r7
  30ca14:	1c07      	adds	r7, r0, #0
  30ca16:	1c28      	adds	r0, r5, #0
  30ca18:	f771 efb0 	blx	27e97c <_stack+0x1fe97c>
  30ca1c:	2800      	cmp	r0, #0
  30ca1e:	d005      	beq.n	30ca2c <_ZN9Character9canRotateEfff+0x90>
  30ca20:	4648      	mov	r0, r9
  30ca22:	1c39      	adds	r1, r7, #0
  30ca24:	f771 efaa 	blx	27e97c <_stack+0x1fe97c>
  30ca28:	2800      	cmp	r0, #0
  30ca2a:	d118      	bne.n	30ca5e <_ZN9Character9canRotateEfff+0xc2>
  30ca2c:	1c38      	adds	r0, r7, #0
  30ca2e:	2100      	movs	r1, #0
  30ca30:	f771 ef02 	blx	27e838 <_stack+0x1fe838>
  30ca34:	2800      	cmp	r0, #0
  30ca36:	d00a      	beq.n	30ca4e <_ZN9Character9canRotateEfff+0xb2>
  30ca38:	23d5      	movs	r3, #213
  30ca3a:	00db      	lsls	r3, r3, #3
  30ca3c:	5ce3      	ldrb	r3, [r4, r3]
  30ca3e:	4543      	cmp	r3, r8
  30ca40:	d01f      	beq.n	30ca82 <_ZN9Character9canRotateEfff+0xe6>
  30ca42:	4b17      	ldr	r3, [pc, #92]	(30caa0 <_ZN9Character9canRotateEfff+0x104>)
  30ca44:	5ce1      	ldrb	r1, [r4, r3]
  30ca46:	3b36      	subs	r3, #54
  30ca48:	5ce2      	ldrb	r2, [r4, r3]
  30ca4a:	428a      	cmp	r2, r1
  30ca4c:	d014      	beq.n	30ca78 <_ZN9Character9canRotateEfff+0xdc>
  30ca4e:	2000      	movs	r0, #0
  30ca50:	4b10      	ldr	r3, [pc, #64]	(30ca94 <_ZN9Character9canRotateEfff+0xf8>)
  30ca52:	50e5      	str	r5, [r4, r3]
  30ca54:	bc1c      	pop	{r2, r3, r4}
  30ca56:	4690      	mov	r8, r2
  30ca58:	4699      	mov	r9, r3
  30ca5a:	46a2      	mov	sl, r4
  30ca5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30ca5e:	4b0e      	ldr	r3, [pc, #56]	(30ca98 <_ZN9Character9canRotateEfff+0xfc>)
  30ca60:	2001      	movs	r0, #1
  30ca62:	5ce2      	ldrb	r2, [r4, r3]
  30ca64:	3336      	adds	r3, #54
  30ca66:	54e2      	strb	r2, [r4, r3]
  30ca68:	23d5      	movs	r3, #213
  30ca6a:	00db      	lsls	r3, r3, #3
  30ca6c:	4642      	mov	r2, r8
  30ca6e:	54e2      	strb	r2, [r4, r3]
  30ca70:	4b0a      	ldr	r3, [pc, #40]	(30ca9c <_ZN9Character9canRotateEfff+0x100>)
  30ca72:	4652      	mov	r2, sl
  30ca74:	54e2      	strb	r2, [r4, r3]
  30ca76:	e7eb      	b.n	30ca50 <_ZN9Character9canRotateEfff+0xb4>
  30ca78:	2101      	movs	r1, #1
  30ca7a:	404a      	eors	r2, r1
  30ca7c:	54e2      	strb	r2, [r4, r3]
  30ca7e:	2000      	movs	r0, #0
  30ca80:	e7e6      	b.n	30ca50 <_ZN9Character9canRotateEfff+0xb4>
  30ca82:	4b06      	ldr	r3, [pc, #24]	(30ca9c <_ZN9Character9canRotateEfff+0x100>)
  30ca84:	5ce3      	ldrb	r3, [r4, r3]
  30ca86:	4553      	cmp	r3, sl
  30ca88:	d1db      	bne.n	30ca42 <_ZN9Character9canRotateEfff+0xa6>
  30ca8a:	e7e0      	b.n	30ca4e <_ZN9Character9canRotateEfff+0xb2>
  30ca8c:	7fffffff 	.word	0x7fffffff
  30ca90:	3fc90fdb 	.word	0x3fc90fdb
  30ca94:	000006a4 	.word	0x000006a4
  30ca98:	00000674 	.word	0x00000674
  30ca9c:	000006a9 	.word	0x000006a9
  30caa0:	000006aa 	.word	0x000006aa
