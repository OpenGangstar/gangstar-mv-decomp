/* _ZNK4Cash8drawCashEiRii
 * Cash::drawCash(int, int&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63911
 * Address: 0x002b9c79  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63911
 * Status: analysis listing
 */

002b9c78 <_ZNK4Cash8drawCashEiRii>:
  2b9c78:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b9c7a:	465f      	mov	r7, fp
  2b9c7c:	4656      	mov	r6, sl
  2b9c7e:	464d      	mov	r5, r9
  2b9c80:	4644      	mov	r4, r8
  2b9c82:	b4f0      	push	{r4, r5, r6, r7}
  2b9c84:	b0a9      	sub	sp, #164
  2b9c86:	1c0c      	adds	r4, r1, #0
  2b9c88:	1c15      	adds	r5, r2, #0
  2b9c8a:	9304      	str	r3, [sp, #16]
  2b9c8c:	1c06      	adds	r6, r0, #0
  2b9c8e:	f7c8 fbbb 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b9c92:	4b56      	ldr	r3, [pc, #344]	(2b9dec <_ZNK4Cash8drawCashEiRii+0x174>)
  2b9c94:	1c21      	adds	r1, r4, #0
  2b9c96:	2200      	movs	r2, #0
  2b9c98:	58c0      	ldr	r0, [r0, r3]
  2b9c9a:	2301      	movs	r3, #1
  2b9c9c:	f0ac f96c 	bl	365f78 <_ZNK13StringManager12formatAmountEibb>
  2b9ca0:	4683      	mov	fp, r0
  2b9ca2:	f7c4 ebf6 	blx	27e490 <_stack+0x1fe490>
  2b9ca6:	4682      	mov	sl, r0
  2b9ca8:	2800      	cmp	r0, #0
  2b9caa:	dc00      	bgt.n	2b9cae <_ZNK4Cash8drawCashEiRii+0x36>
  2b9cac:	e09a      	b.n	2b9de4 <_ZNK4Cash8drawCashEiRii+0x16c>
  2b9cae:	2701      	movs	r7, #1
  2b9cb0:	427f      	negs	r7, r7
  2b9cb2:	2400      	movs	r4, #0
  2b9cb4:	1c3b      	adds	r3, r7, #0
  2b9cb6:	aa08      	add	r2, sp, #32
  2b9cb8:	46a9      	mov	r9, r5
  2b9cba:	9403      	str	r4, [sp, #12]
  2b9cbc:	1c17      	adds	r7, r2, #0
  2b9cbe:	1c25      	adds	r5, r4, #0
  2b9cc0:	4698      	mov	r8, r3
  2b9cc2:	e009      	b.n	2b9cd8 <_ZNK4Cash8drawCashEiRii+0x60>
  2b9cc4:	6b31      	ldr	r1, [r6, #48]
  2b9cc6:	0612      	lsls	r2, r2, #24
  2b9cc8:	1612      	asrs	r2, r2, #24
  2b9cca:	3930      	subs	r1, #48
  2b9ccc:	188a      	adds	r2, r1, r2
  2b9cce:	50fa      	str	r2, [r7, r3]
  2b9cd0:	3501      	adds	r5, #1
  2b9cd2:	3401      	adds	r4, #1
  2b9cd4:	45a2      	cmp	sl, r4
  2b9cd6:	dd19      	ble.n	2b9d0c <_ZNK4Cash8drawCashEiRii+0x94>
  2b9cd8:	4641      	mov	r1, r8
  2b9cda:	00ab      	lsls	r3, r5, #2
  2b9cdc:	50f9      	str	r1, [r7, r3]
  2b9cde:	4659      	mov	r1, fp
  2b9ce0:	5d0a      	ldrb	r2, [r1, r4]
  2b9ce2:	1c11      	adds	r1, r2, #0
  2b9ce4:	3930      	subs	r1, #48
  2b9ce6:	0609      	lsls	r1, r1, #24
  2b9ce8:	0e09      	lsrs	r1, r1, #24
  2b9cea:	2909      	cmp	r1, #9
  2b9cec:	d9ea      	bls.n	2b9cc4 <_ZNK4Cash8drawCashEiRii+0x4c>
  2b9cee:	0612      	lsls	r2, r2, #24
  2b9cf0:	1612      	asrs	r2, r2, #24
  2b9cf2:	2a24      	cmp	r2, #36
  2b9cf4:	d06d      	beq.n	2b9dd2 <_ZNK4Cash8drawCashEiRii+0x15a>
  2b9cf6:	2a24      	cmp	r2, #36
  2b9cf8:	dc4f      	bgt.n	2b9d9a <_ZNK4Cash8drawCashEiRii+0x122>
  2b9cfa:	2a20      	cmp	r2, #32
  2b9cfc:	d1e9      	bne.n	2b9cd2 <_ZNK4Cash8drawCashEiRii+0x5a>
  2b9cfe:	9b03      	ldr	r3, [sp, #12]
  2b9d00:	3401      	adds	r4, #1
  2b9d02:	3501      	adds	r5, #1
  2b9d04:	3308      	adds	r3, #8
  2b9d06:	9303      	str	r3, [sp, #12]
  2b9d08:	45a2      	cmp	sl, r4
  2b9d0a:	dce5      	bgt.n	2b9cd8 <_ZNK4Cash8drawCashEiRii+0x60>
  2b9d0c:	46a8      	mov	r8, r5
  2b9d0e:	464d      	mov	r5, r9
  2b9d10:	2374      	movs	r3, #116
  2b9d12:	5cf2      	ldrb	r2, [r6, r3]
  2b9d14:	2301      	movs	r3, #1
  2b9d16:	4053      	eors	r3, r2
  2b9d18:	061b      	lsls	r3, r3, #24
  2b9d1a:	2b00      	cmp	r3, #0
  2b9d1c:	d003      	beq.n	2b9d26 <_ZNK4Cash8drawCashEiRii+0xae>
  2b9d1e:	682b      	ldr	r3, [r5, #0]
  2b9d20:	9903      	ldr	r1, [sp, #12]
  2b9d22:	1a5b      	subs	r3, r3, r1
  2b9d24:	602b      	str	r3, [r5, #0]
  2b9d26:	4642      	mov	r2, r8
  2b9d28:	2a00      	cmp	r2, #0
  2b9d2a:	d02f      	beq.n	2b9d8c <_ZNK4Cash8drawCashEiRii+0x114>
  2b9d2c:	ab08      	add	r3, sp, #32
  2b9d2e:	2400      	movs	r4, #0
  2b9d30:	4699      	mov	r9, r3
  2b9d32:	46c2      	mov	sl, r8
  2b9d34:	1c37      	adds	r7, r6, #0
  2b9d36:	e01e      	b.n	2b9d76 <_ZNK4Cash8drawCashEiRii+0xfe>
  2b9d38:	2300      	movs	r3, #0
  2b9d3a:	6af8      	ldr	r0, [r7, #44]
  2b9d3c:	682a      	ldr	r2, [r5, #0]
  2b9d3e:	1c31      	adds	r1, r6, #0
  2b9d40:	9300      	str	r3, [sp, #0]
  2b9d42:	9b04      	ldr	r3, [sp, #16]
  2b9d44:	f0aa fd3e 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2b9d48:	6829      	ldr	r1, [r5, #0]
  2b9d4a:	3401      	adds	r4, #1
  2b9d4c:	9103      	str	r1, [sp, #12]
  2b9d4e:	6afa      	ldr	r2, [r7, #44]
  2b9d50:	1c31      	adds	r1, r6, #0
  2b9d52:	1c10      	adds	r0, r2, #0
  2b9d54:	4690      	mov	r8, r2
  2b9d56:	f0a9 fc85 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9d5a:	6840      	ldr	r0, [r0, #4]
  2b9d5c:	1c31      	adds	r1, r6, #0
  2b9d5e:	4683      	mov	fp, r0
  2b9d60:	4640      	mov	r0, r8
  2b9d62:	f0a9 fc7f 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9d66:	6803      	ldr	r3, [r0, #0]
  2b9d68:	9a03      	ldr	r2, [sp, #12]
  2b9d6a:	4659      	mov	r1, fp
  2b9d6c:	1acb      	subs	r3, r1, r3
  2b9d6e:	189b      	adds	r3, r3, r2
  2b9d70:	602b      	str	r3, [r5, #0]
  2b9d72:	45a2      	cmp	sl, r4
  2b9d74:	dd0a      	ble.n	2b9d8c <_ZNK4Cash8drawCashEiRii+0x114>
  2b9d76:	00a3      	lsls	r3, r4, #2
  2b9d78:	4649      	mov	r1, r9
  2b9d7a:	58ce      	ldr	r6, [r1, r3]
  2b9d7c:	1c72      	adds	r2, r6, #1
  2b9d7e:	d1db      	bne.n	2b9d38 <_ZNK4Cash8drawCashEiRii+0xc0>
  2b9d80:	682b      	ldr	r3, [r5, #0]
  2b9d82:	3401      	adds	r4, #1
  2b9d84:	3308      	adds	r3, #8
  2b9d86:	602b      	str	r3, [r5, #0]
  2b9d88:	45a2      	cmp	sl, r4
  2b9d8a:	dcf4      	bgt.n	2b9d76 <_ZNK4Cash8drawCashEiRii+0xfe>
  2b9d8c:	b029      	add	sp, #164
  2b9d8e:	bc3c      	pop	{r2, r3, r4, r5}
  2b9d90:	4690      	mov	r8, r2
  2b9d92:	4699      	mov	r9, r3
  2b9d94:	46a2      	mov	sl, r4
  2b9d96:	46ab      	mov	fp, r5
  2b9d98:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b9d9a:	2a2c      	cmp	r2, #44
  2b9d9c:	d017      	beq.n	2b9dce <_ZNK4Cash8drawCashEiRii+0x156>
  2b9d9e:	2a2e      	cmp	r2, #46
  2b9da0:	d197      	bne.n	2b9cd2 <_ZNK4Cash8drawCashEiRii+0x5a>
  2b9da2:	6e71      	ldr	r1, [r6, #100]
  2b9da4:	9105      	str	r1, [sp, #20]
  2b9da6:	50f9      	str	r1, [r7, r3]
  2b9da8:	6af2      	ldr	r2, [r6, #44]
  2b9daa:	3501      	adds	r5, #1
  2b9dac:	9206      	str	r2, [sp, #24]
  2b9dae:	1c10      	adds	r0, r2, #0
  2b9db0:	f0a9 fc58 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9db4:	6840      	ldr	r0, [r0, #4]
  2b9db6:	9905      	ldr	r1, [sp, #20]
  2b9db8:	9007      	str	r0, [sp, #28]
  2b9dba:	9806      	ldr	r0, [sp, #24]
  2b9dbc:	f0a9 fc52 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9dc0:	9907      	ldr	r1, [sp, #28]
  2b9dc2:	6803      	ldr	r3, [r0, #0]
  2b9dc4:	9a03      	ldr	r2, [sp, #12]
  2b9dc6:	1acb      	subs	r3, r1, r3
  2b9dc8:	18d2      	adds	r2, r2, r3
  2b9dca:	9203      	str	r2, [sp, #12]
  2b9dcc:	e781      	b.n	2b9cd2 <_ZNK4Cash8drawCashEiRii+0x5a>
  2b9dce:	6e31      	ldr	r1, [r6, #96]
  2b9dd0:	e7e8      	b.n	2b9da4 <_ZNK4Cash8drawCashEiRii+0x12c>
  2b9dd2:	6df2      	ldr	r2, [r6, #92]
  2b9dd4:	3501      	adds	r5, #1
  2b9dd6:	9205      	str	r2, [sp, #20]
  2b9dd8:	50fa      	str	r2, [r7, r3]
  2b9dda:	6af3      	ldr	r3, [r6, #44]
  2b9ddc:	1c11      	adds	r1, r2, #0
  2b9dde:	9306      	str	r3, [sp, #24]
  2b9de0:	1c18      	adds	r0, r3, #0
  2b9de2:	e7e5      	b.n	2b9db0 <_ZNK4Cash8drawCashEiRii+0x138>
  2b9de4:	2100      	movs	r1, #0
  2b9de6:	9103      	str	r1, [sp, #12]
  2b9de8:	4688      	mov	r8, r1
  2b9dea:	e791      	b.n	2b9d10 <_ZNK4Cash8drawCashEiRii+0x98>
  2b9dec:	000179e0 	.word	0x000179e0
