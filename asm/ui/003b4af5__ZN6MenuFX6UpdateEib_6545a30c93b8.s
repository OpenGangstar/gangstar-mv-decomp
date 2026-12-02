/* _ZN6MenuFX6UpdateEib
 * MenuFX::Update(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65496
 * Address: 0x003b4af5  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65496
 * Status: analysis listing
 */

003b4af4 <_ZN6MenuFX6UpdateEib>:
  3b4af4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b4af6:	465f      	mov	r7, fp
  3b4af8:	4656      	mov	r6, sl
  3b4afa:	464d      	mov	r5, r9
  3b4afc:	4644      	mov	r4, r8
  3b4afe:	b4f0      	push	{r4, r5, r6, r7}
  3b4b00:	258c      	movs	r5, #140
  3b4b02:	1c04      	adds	r4, r0, #0
  3b4b04:	b083      	sub	sp, #12
  3b4b06:	006d      	lsls	r5, r5, #1
  3b4b08:	468b      	mov	fp, r1
  3b4b0a:	f7ff ff43 	bl	3b4994 <_ZN8RenderFX6UpdateEib>
  3b4b0e:	5963      	ldr	r3, [r4, r5]
  3b4b10:	2b00      	cmp	r3, #0
  3b4b12:	dd0a      	ble.n	3b4b2a <_ZN6MenuFX6UpdateEib+0x36>
  3b4b14:	228a      	movs	r2, #138
  3b4b16:	0052      	lsls	r2, r2, #1
  3b4b18:	58a2      	ldr	r2, [r4, r2]
  3b4b1a:	3b01      	subs	r3, #1
  3b4b1c:	009b      	lsls	r3, r3, #2
  3b4b1e:	5898      	ldr	r0, [r3, r2]
  3b4b20:	4659      	mov	r1, fp
  3b4b22:	6803      	ldr	r3, [r0, #0]
  3b4b24:	6a1b      	ldr	r3, [r3, #32]
  3b4b26:	4798      	blx	r3
  3b4b28:	5963      	ldr	r3, [r4, r5]
  3b4b2a:	3b02      	subs	r3, #2
  3b4b2c:	4698      	mov	r8, r3
  3b4b2e:	d437      	bmi.n	3b4ba0 <_ZN6MenuFX6UpdateEib+0xac>
  3b4b30:	4641      	mov	r1, r8
  3b4b32:	278a      	movs	r7, #138
  3b4b34:	2200      	movs	r2, #0
  3b4b36:	23ab      	movs	r3, #171
  3b4b38:	008e      	lsls	r6, r1, #2
  3b4b3a:	007f      	lsls	r7, r7, #1
  3b4b3c:	4691      	mov	r9, r2
  3b4b3e:	469a      	mov	sl, r3
  3b4b40:	1c25      	adds	r5, r4, #0
  3b4b42:	e008      	b.n	3b4b56 <_ZN6MenuFX6UpdateEib+0x62>
  3b4b44:	4652      	mov	r2, sl
  3b4b46:	5c9b      	ldrb	r3, [r3, r2]
  3b4b48:	2b00      	cmp	r3, #0
  3b4b4a:	d11d      	bne.n	3b4b88 <_ZN6MenuFX6UpdateEib+0x94>
  3b4b4c:	4643      	mov	r3, r8
  3b4b4e:	3e04      	subs	r6, #4
  3b4b50:	3b01      	subs	r3, #1
  3b4b52:	4698      	mov	r8, r3
  3b4b54:	d423      	bmi.n	3b4b9e <_ZN6MenuFX6UpdateEib+0xaa>
  3b4b56:	59eb      	ldr	r3, [r5, r7]
  3b4b58:	599c      	ldr	r4, [r3, r6]
  3b4b5a:	6ce3      	ldr	r3, [r4, #76]
  3b4b5c:	2b00      	cmp	r3, #0
  3b4b5e:	d0f1      	beq.n	3b4b44 <_ZN6MenuFX6UpdateEib+0x50>
  3b4b60:	6ca0      	ldr	r0, [r4, #72]
  3b4b62:	7902      	ldrb	r2, [r0, #4]
  3b4b64:	2a00      	cmp	r2, #0
  3b4b66:	d1ed      	bne.n	3b4b44 <_ZN6MenuFX6UpdateEib+0x50>
  3b4b68:	6803      	ldr	r3, [r0, #0]
  3b4b6a:	3b01      	subs	r3, #1
  3b4b6c:	6003      	str	r3, [r0, #0]
  3b4b6e:	2b00      	cmp	r3, #0
  3b4b70:	d102      	bne.n	3b4b78 <_ZN6MenuFX6UpdateEib+0x84>
  3b4b72:	2100      	movs	r1, #0
  3b4b74:	f7c2 fe76 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b4b78:	4649      	mov	r1, r9
  3b4b7a:	64a1      	str	r1, [r4, #72]
  3b4b7c:	64e1      	str	r1, [r4, #76]
  3b4b7e:	2300      	movs	r3, #0
  3b4b80:	4652      	mov	r2, sl
  3b4b82:	5c9b      	ldrb	r3, [r3, r2]
  3b4b84:	2b00      	cmp	r3, #0
  3b4b86:	d0e1      	beq.n	3b4b4c <_ZN6MenuFX6UpdateEib+0x58>
  3b4b88:	59eb      	ldr	r3, [r5, r7]
  3b4b8a:	4659      	mov	r1, fp
  3b4b8c:	5998      	ldr	r0, [r3, r6]
  3b4b8e:	3e04      	subs	r6, #4
  3b4b90:	6803      	ldr	r3, [r0, #0]
  3b4b92:	6a9b      	ldr	r3, [r3, #40]
  3b4b94:	4798      	blx	r3
  3b4b96:	4643      	mov	r3, r8
  3b4b98:	3b01      	subs	r3, #1
  3b4b9a:	4698      	mov	r8, r3
  3b4b9c:	d5db      	bpl.n	3b4b56 <_ZN6MenuFX6UpdateEib+0x62>
  3b4b9e:	1c2c      	adds	r4, r5, #0
  3b4ba0:	2384      	movs	r3, #132
  3b4ba2:	005b      	lsls	r3, r3, #1
  3b4ba4:	58e2      	ldr	r2, [r4, r3]
  3b4ba6:	2a00      	cmp	r2, #0
  3b4ba8:	dd5b      	ble.n	3b4c62 <_ZN6MenuFX6UpdateEib+0x16e>
  3b4baa:	2500      	movs	r5, #0
  3b4bac:	2782      	movs	r7, #130
  3b4bae:	219c      	movs	r1, #156
  3b4bb0:	22c4      	movs	r2, #196
  3b4bb2:	007f      	lsls	r7, r7, #1
  3b4bb4:	4689      	mov	r9, r1
  3b4bb6:	4693      	mov	fp, r2
  3b4bb8:	469a      	mov	sl, r3
  3b4bba:	1c2e      	adds	r6, r5, #0
  3b4bbc:	e004      	b.n	3b4bc8 <_ZN6MenuFX6UpdateEib+0xd4>
  3b4bbe:	4651      	mov	r1, sl
  3b4bc0:	5863      	ldr	r3, [r4, r1]
  3b4bc2:	3601      	adds	r6, #1
  3b4bc4:	429e      	cmp	r6, r3
  3b4bc6:	da4c      	bge.n	3b4c62 <_ZN6MenuFX6UpdateEib+0x16e>
  3b4bc8:	00b3      	lsls	r3, r6, #2
  3b4bca:	4698      	mov	r8, r3
  3b4bcc:	59e3      	ldr	r3, [r4, r7]
  3b4bce:	4641      	mov	r1, r8
  3b4bd0:	585d      	ldr	r5, [r3, r1]
  3b4bd2:	6dab      	ldr	r3, [r5, #88]
  3b4bd4:	2b02      	cmp	r3, #2
  3b4bd6:	d1f2      	bne.n	3b4bbe <_ZN6MenuFX6UpdateEib+0xca>
  3b4bd8:	6ce8      	ldr	r0, [r5, #76]
  3b4bda:	2800      	cmp	r0, #0
  3b4bdc:	d003      	beq.n	3b4be6 <_ZN6MenuFX6UpdateEib+0xf2>
  3b4bde:	6cab      	ldr	r3, [r5, #72]
  3b4be0:	791a      	ldrb	r2, [r3, #4]
  3b4be2:	2a00      	cmp	r2, #0
  3b4be4:	d044      	beq.n	3b4c70 <_ZN6MenuFX6UpdateEib+0x17c>
  3b4be6:	6803      	ldr	r3, [r0, #0]
  3b4be8:	2198      	movs	r1, #152
  3b4bea:	585b      	ldr	r3, [r3, r1]
  3b4bec:	4798      	blx	r3
  3b4bee:	2801      	cmp	r0, #1
  3b4bf0:	d1e5      	bne.n	3b4bbe <_ZN6MenuFX6UpdateEib+0xca>
  3b4bf2:	59e3      	ldr	r3, [r4, r7]
  3b4bf4:	4642      	mov	r2, r8
  3b4bf6:	589d      	ldr	r5, [r3, r2]
  3b4bf8:	6ceb      	ldr	r3, [r5, #76]
  3b4bfa:	2b00      	cmp	r3, #0
  3b4bfc:	d00c      	beq.n	3b4c18 <_ZN6MenuFX6UpdateEib+0x124>
  3b4bfe:	6caa      	ldr	r2, [r5, #72]
  3b4c00:	7912      	ldrb	r2, [r2, #4]
  3b4c02:	9201      	str	r2, [sp, #4]
  3b4c04:	2a00      	cmp	r2, #0
  3b4c06:	d107      	bne.n	3b4c18 <_ZN6MenuFX6UpdateEib+0x124>
  3b4c08:	1c28      	adds	r0, r5, #0
  3b4c0a:	3048      	adds	r0, #72
  3b4c0c:	2100      	movs	r1, #0
  3b4c0e:	f7c2 ff69 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b4c12:	9b01      	ldr	r3, [sp, #4]
  3b4c14:	64eb      	str	r3, [r5, #76]
  3b4c16:	2300      	movs	r3, #0
  3b4c18:	21ab      	movs	r1, #171
  3b4c1a:	5c5b      	ldrb	r3, [r3, r1]
  3b4c1c:	2b00      	cmp	r3, #0
  3b4c1e:	d0ce      	beq.n	3b4bbe <_ZN6MenuFX6UpdateEib+0xca>
  3b4c20:	6f63      	ldr	r3, [r4, #116]
  3b4c22:	2b00      	cmp	r3, #0
  3b4c24:	d1cb      	bne.n	3b4bbe <_ZN6MenuFX6UpdateEib+0xca>
  3b4c26:	464a      	mov	r2, r9
  3b4c28:	58a3      	ldr	r3, [r4, r2]
  3b4c2a:	2b00      	cmp	r3, #0
  3b4c2c:	d1c7      	bne.n	3b4bbe <_ZN6MenuFX6UpdateEib+0xca>
  3b4c2e:	4659      	mov	r1, fp
  3b4c30:	5863      	ldr	r3, [r4, r1]
  3b4c32:	2b00      	cmp	r3, #0
  3b4c34:	d1c3      	bne.n	3b4bbe <_ZN6MenuFX6UpdateEib+0xca>
  3b4c36:	22ec      	movs	r2, #236
  3b4c38:	58a3      	ldr	r3, [r4, r2]
  3b4c3a:	2b00      	cmp	r3, #0
  3b4c3c:	d1bf      	bne.n	3b4bbe <_ZN6MenuFX6UpdateEib+0xca>
  3b4c3e:	59e3      	ldr	r3, [r4, r7]
  3b4c40:	4642      	mov	r2, r8
  3b4c42:	589d      	ldr	r5, [r3, r2]
  3b4c44:	6ceb      	ldr	r3, [r5, #76]
  3b4c46:	2b00      	cmp	r3, #0
  3b4c48:	d003      	beq.n	3b4c52 <_ZN6MenuFX6UpdateEib+0x15e>
  3b4c4a:	6ca8      	ldr	r0, [r5, #72]
  3b4c4c:	7902      	ldrb	r2, [r0, #4]
  3b4c4e:	2a00      	cmp	r2, #0
  3b4c50:	d01c      	beq.n	3b4c8c <_ZN6MenuFX6UpdateEib+0x198>
  3b4c52:	21ab      	movs	r1, #171
  3b4c54:	2200      	movs	r2, #0
  3b4c56:	545a      	strb	r2, [r3, r1]
  3b4c58:	4651      	mov	r1, sl
  3b4c5a:	5863      	ldr	r3, [r4, r1]
  3b4c5c:	3601      	adds	r6, #1
  3b4c5e:	429e      	cmp	r6, r3
  3b4c60:	dbb2      	blt.n	3b4bc8 <_ZN6MenuFX6UpdateEib+0xd4>
  3b4c62:	b003      	add	sp, #12
  3b4c64:	bc3c      	pop	{r2, r3, r4, r5}
  3b4c66:	4690      	mov	r8, r2
  3b4c68:	4699      	mov	r9, r3
  3b4c6a:	46a2      	mov	sl, r4
  3b4c6c:	46ab      	mov	fp, r5
  3b4c6e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b4c70:	681a      	ldr	r2, [r3, #0]
  3b4c72:	3a01      	subs	r2, #1
  3b4c74:	601a      	str	r2, [r3, #0]
  3b4c76:	2a00      	cmp	r2, #0
  3b4c78:	d103      	bne.n	3b4c82 <_ZN6MenuFX6UpdateEib+0x18e>
  3b4c7a:	1c18      	adds	r0, r3, #0
  3b4c7c:	2100      	movs	r1, #0
  3b4c7e:	f7c2 fdf1 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b4c82:	2200      	movs	r2, #0
  3b4c84:	64aa      	str	r2, [r5, #72]
  3b4c86:	64ea      	str	r2, [r5, #76]
  3b4c88:	2000      	movs	r0, #0
  3b4c8a:	e7ac      	b.n	3b4be6 <_ZN6MenuFX6UpdateEib+0xf2>
  3b4c8c:	6803      	ldr	r3, [r0, #0]
  3b4c8e:	3b01      	subs	r3, #1
  3b4c90:	6003      	str	r3, [r0, #0]
  3b4c92:	2b00      	cmp	r3, #0
  3b4c94:	d102      	bne.n	3b4c9c <_ZN6MenuFX6UpdateEib+0x1a8>
  3b4c96:	2100      	movs	r1, #0
  3b4c98:	f7c2 fde4 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b4c9c:	2300      	movs	r3, #0
  3b4c9e:	64ab      	str	r3, [r5, #72]
  3b4ca0:	64eb      	str	r3, [r5, #76]
  3b4ca2:	e7d6      	b.n	3b4c52 <_ZN6MenuFX6UpdateEib+0x15e>
