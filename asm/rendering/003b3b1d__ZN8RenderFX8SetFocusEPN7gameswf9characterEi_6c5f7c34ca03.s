/* _ZN8RenderFX8SetFocusEPN7gameswf9characterEi
 * RenderFX::SetFocus(gameswf::character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62307
 * Address: 0x003b3b1d  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62307
 * Status: analysis listing
 */

003b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>:
  3b3b1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b3b1e:	465f      	mov	r7, fp
  3b3b20:	4656      	mov	r6, sl
  3b3b22:	464d      	mov	r5, r9
  3b3b24:	4644      	mov	r4, r8
  3b3b26:	b4f0      	push	{r4, r5, r6, r7}
  3b3b28:	4d51      	ldr	r5, [pc, #324]	(3b3c70 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x154>)
  3b3b2a:	1c0f      	adds	r7, r1, #0
  3b3b2c:	4951      	ldr	r1, [pc, #324]	(3b3c74 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x158>)
  3b3b2e:	447d      	add	r5, pc
  3b3b30:	4692      	mov	sl, r2
  3b3b32:	586b      	ldr	r3, [r5, r1]
  3b3b34:	0092      	lsls	r2, r2, #2
  3b3b36:	b0cf      	sub	sp, #316
  3b3b38:	681b      	ldr	r3, [r3, #0]
  3b3b3a:	1c06      	adds	r6, r0, #0
  3b3b3c:	4689      	mov	r9, r1
  3b3b3e:	934d      	str	r3, [sp, #308]
  3b3b40:	1c13      	adds	r3, r2, #0
  3b3b42:	4453      	add	r3, sl
  3b3b44:	00db      	lsls	r3, r3, #3
  3b3b46:	18c3      	adds	r3, r0, r3
  3b3b48:	6e9b      	ldr	r3, [r3, #104]
  3b3b4a:	4693      	mov	fp, r2
  3b3b4c:	4698      	mov	r8, r3
  3b3b4e:	4547      	cmp	r7, r8
  3b3b50:	d070      	beq.n	3b3c34 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x118>
  3b3b52:	23f8      	movs	r3, #248
  3b3b54:	58c2      	ldr	r2, [r0, r3]
  3b3b56:	2340      	movs	r3, #64
  3b3b58:	1c11      	adds	r1, r2, #0
  3b3b5a:	4019      	ands	r1, r3
  3b3b5c:	9101      	str	r1, [sp, #4]
  3b3b5e:	d135      	bne.n	3b3bcc <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0xb0>
  3b3b60:	4642      	mov	r2, r8
  3b3b62:	2a00      	cmp	r2, #0
  3b3b64:	d032      	beq.n	3b3bcc <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0xb0>
  3b3b66:	6813      	ldr	r3, [r2, #0]
  3b3b68:	4640      	mov	r0, r8
  3b3b6a:	2102      	movs	r1, #2
  3b3b6c:	689b      	ldr	r3, [r3, #8]
  3b3b6e:	4798      	blx	r3
  3b3b70:	2800      	cmp	r0, #0
  3b3b72:	d02b      	beq.n	3b3bcc <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0xb0>
  3b3b74:	23fa      	movs	r3, #250
  3b3b76:	4641      	mov	r1, r8
  3b3b78:	5ccb      	ldrb	r3, [r1, r3]
  3b3b7a:	2b00      	cmp	r3, #0
  3b3b7c:	d026      	beq.n	3b3bcc <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0xb0>
  3b3b7e:	4a3e      	ldr	r2, [pc, #248]	(3b3c78 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x15c>)
  3b3b80:	2300      	movs	r3, #0
  3b3b82:	1c30      	adds	r0, r6, #0
  3b3b84:	18aa      	adds	r2, r5, r2
  3b3b86:	f7ff fd93 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b3b8a:	ac03      	add	r4, sp, #12
  3b3b8c:	2300      	movs	r3, #0
  3b3b8e:	9a01      	ldr	r2, [sp, #4]
  3b3b90:	6123      	str	r3, [r4, #16]
  3b3b92:	60e3      	str	r3, [r4, #12]
  3b3b94:	6163      	str	r3, [r4, #20]
  3b3b96:	2301      	movs	r3, #1
  3b3b98:	60a3      	str	r3, [r4, #8]
  3b3b9a:	4643      	mov	r3, r8
  3b3b9c:	9303      	str	r3, [sp, #12]
  3b3b9e:	61a2      	str	r2, [r4, #24]
  3b3ba0:	2344      	movs	r3, #68
  3b3ba2:	4641      	mov	r1, r8
  3b3ba4:	56ca      	ldrsb	r2, [r1, r3]
  3b3ba6:	4643      	mov	r3, r8
  3b3ba8:	3345      	adds	r3, #69
  3b3baa:	3201      	adds	r2, #1
  3b3bac:	d101      	bne.n	3b3bb2 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x96>
  3b3bae:	4642      	mov	r2, r8
  3b3bb0:	6d13      	ldr	r3, [r2, #80]
  3b3bb2:	2225      	movs	r2, #37
  3b3bb4:	6063      	str	r3, [r4, #4]
  3b3bb6:	2300      	movs	r3, #0
  3b3bb8:	54a3      	strb	r3, [r4, r2]
  3b3bba:	2224      	movs	r2, #36
  3b3bbc:	61e3      	str	r3, [r4, #28]
  3b3bbe:	54a3      	strb	r3, [r4, r2]
  3b3bc0:	1c30      	adds	r0, r6, #0
  3b3bc2:	4653      	mov	r3, sl
  3b3bc4:	1c21      	adds	r1, r4, #0
  3b3bc6:	6223      	str	r3, [r4, #32]
  3b3bc8:	f7ff ff52 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b3bcc:	465b      	mov	r3, fp
  3b3bce:	4453      	add	r3, sl
  3b3bd0:	00db      	lsls	r3, r3, #3
  3b3bd2:	3368      	adds	r3, #104
  3b3bd4:	199b      	adds	r3, r3, r6
  3b3bd6:	1c18      	adds	r0, r3, #0
  3b3bd8:	1c39      	adds	r1, r7, #0
  3b3bda:	469b      	mov	fp, r3
  3b3bdc:	f7d9 f9c8 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b3be0:	23f8      	movs	r3, #248
  3b3be2:	58f2      	ldr	r2, [r6, r3]
  3b3be4:	2340      	movs	r3, #64
  3b3be6:	4013      	ands	r3, r2
  3b3be8:	d124      	bne.n	3b3c34 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x118>
  3b3bea:	2f00      	cmp	r7, #0
  3b3bec:	d022      	beq.n	3b3c34 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x118>
  3b3bee:	ac03      	add	r4, sp, #12
  3b3bf0:	2100      	movs	r1, #0
  3b3bf2:	61a3      	str	r3, [r4, #24]
  3b3bf4:	60a3      	str	r3, [r4, #8]
  3b3bf6:	6121      	str	r1, [r4, #16]
  3b3bf8:	2344      	movs	r3, #68
  3b3bfa:	60e1      	str	r1, [r4, #12]
  3b3bfc:	6161      	str	r1, [r4, #20]
  3b3bfe:	9703      	str	r7, [sp, #12]
  3b3c00:	56fa      	ldrsb	r2, [r7, r3]
  3b3c02:	1c3b      	adds	r3, r7, #0
  3b3c04:	3345      	adds	r3, #69
  3b3c06:	3201      	adds	r2, #1
  3b3c08:	d02d      	beq.n	3b3c66 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x14a>
  3b3c0a:	6063      	str	r3, [r4, #4]
  3b3c0c:	2225      	movs	r2, #37
  3b3c0e:	2300      	movs	r3, #0
  3b3c10:	54a3      	strb	r3, [r4, r2]
  3b3c12:	2224      	movs	r2, #36
  3b3c14:	54a3      	strb	r3, [r4, r2]
  3b3c16:	61e3      	str	r3, [r4, #28]
  3b3c18:	23fc      	movs	r3, #252
  3b3c1a:	58f0      	ldr	r0, [r6, r3]
  3b3c1c:	4652      	mov	r2, sl
  3b3c1e:	6222      	str	r2, [r4, #32]
  3b3c20:	6803      	ldr	r3, [r0, #0]
  3b3c22:	1c21      	adds	r1, r4, #0
  3b3c24:	689b      	ldr	r3, [r3, #8]
  3b3c26:	4798      	blx	r3
  3b3c28:	2800      	cmp	r0, #0
  3b3c2a:	d110      	bne.n	3b3c4e <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x132>
  3b3c2c:	4658      	mov	r0, fp
  3b3c2e:	2100      	movs	r1, #0
  3b3c30:	f7d9 f99e 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b3c34:	4649      	mov	r1, r9
  3b3c36:	586b      	ldr	r3, [r5, r1]
  3b3c38:	9a4d      	ldr	r2, [sp, #308]
  3b3c3a:	681b      	ldr	r3, [r3, #0]
  3b3c3c:	429a      	cmp	r2, r3
  3b3c3e:	d114      	bne.n	3b3c6a <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x14e>
  3b3c40:	b04f      	add	sp, #316
  3b3c42:	bc3c      	pop	{r2, r3, r4, r5}
  3b3c44:	4690      	mov	r8, r2
  3b3c46:	4699      	mov	r9, r3
  3b3c48:	46a2      	mov	sl, r4
  3b3c4a:	46ab      	mov	fp, r5
  3b3c4c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b3c4e:	4a0b      	ldr	r2, [pc, #44]	(3b3c7c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x160>)
  3b3c50:	1c39      	adds	r1, r7, #0
  3b3c52:	1c30      	adds	r0, r6, #0
  3b3c54:	18aa      	adds	r2, r5, r2
  3b3c56:	2300      	movs	r3, #0
  3b3c58:	f7ff fd2a 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b3c5c:	1c30      	adds	r0, r6, #0
  3b3c5e:	1c21      	adds	r1, r4, #0
  3b3c60:	f7ff ff06 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b3c64:	e7e6      	b.n	3b3c34 <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0x118>
  3b3c66:	6d3b      	ldr	r3, [r7, #80]
  3b3c68:	e7cf      	b.n	3b3c0a <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi+0xee>
  3b3c6a:	f6ca edf2 	blx	27e850 <_stack+0x1fe850>
  3b3c6e:	46c0      	nop			(mov r8, r8)
  3b3c70:	002c0056 	.word	0x002c0056
  3b3c74:	00002ec8 	.word	0x00002ec8
  3b3c78:	fff545d0 	.word	0xfff545d0
  3b3c7c:	fff5461c 	.word	0xfff5461c
