/* _ZNK4Cash6draw2dEv
 * Cash::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52442
 * Address: 0x002b9e05  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52442
 * Status: analysis listing
 */

002b9e04 <_ZNK4Cash6draw2dEv>:
  2b9e04:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b9e06:	4647      	mov	r7, r8
  2b9e08:	b480      	push	{r7}
  2b9e0a:	4b30      	ldr	r3, [pc, #192]	(2b9ecc <_ZNK4Cash6draw2dEv+0xc8>)
  2b9e0c:	4a30      	ldr	r2, [pc, #192]	(2b9ed0 <_ZNK4Cash6draw2dEv+0xcc>)
  2b9e0e:	b084      	sub	sp, #16
  2b9e10:	447b      	add	r3, pc
  2b9e12:	589b      	ldr	r3, [r3, r2]
  2b9e14:	1c04      	adds	r4, r0, #0
  2b9e16:	681b      	ldr	r3, [r3, #0]
  2b9e18:	2b00      	cmp	r3, #0
  2b9e1a:	d02e      	beq.n	2b9e7a <_ZNK4Cash6draw2dEv+0x76>
  2b9e1c:	68c3      	ldr	r3, [r0, #12]
  2b9e1e:	07d9      	lsls	r1, r3, #31
  2b9e20:	d52b      	bpl.n	2b9e7a <_ZNK4Cash6draw2dEv+0x76>
  2b9e22:	f000 fdb3 	bl	2ba98c <_ZNK10HudElement8setAlphaEv>
  2b9e26:	2374      	movs	r3, #116
  2b9e28:	6ee2      	ldr	r2, [r4, #108]
  2b9e2a:	5ce5      	ldrb	r5, [r4, r3]
  2b9e2c:	9203      	str	r2, [sp, #12]
  2b9e2e:	2d00      	cmp	r5, #0
  2b9e30:	d127      	bne.n	2b9e82 <_ZNK4Cash6draw2dEv+0x7e>
  2b9e32:	6da1      	ldr	r1, [r4, #88]
  2b9e34:	6f23      	ldr	r3, [r4, #112]
  2b9e36:	1c20      	adds	r0, r4, #0
  2b9e38:	aa03      	add	r2, sp, #12
  2b9e3a:	f7ff ff1d 	bl	2b9c78 <_ZNK4Cash8drawCashEiRii>
  2b9e3e:	6ea6      	ldr	r6, [r4, #104]
  2b9e40:	1c72      	adds	r2, r6, #1
  2b9e42:	d017      	beq.n	2b9e74 <_ZNK4Cash6draw2dEv+0x70>
  2b9e44:	6ae7      	ldr	r7, [r4, #44]
  2b9e46:	1c31      	adds	r1, r6, #0
  2b9e48:	1c38      	adds	r0, r7, #0
  2b9e4a:	f0a9 fc0b 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9e4e:	6840      	ldr	r0, [r0, #4]
  2b9e50:	1c31      	adds	r1, r6, #0
  2b9e52:	4680      	mov	r8, r0
  2b9e54:	1c38      	adds	r0, r7, #0
  2b9e56:	f0a9 fc05 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9e5a:	9a03      	ldr	r2, [sp, #12]
  2b9e5c:	6803      	ldr	r3, [r0, #0]
  2b9e5e:	4641      	mov	r1, r8
  2b9e60:	3201      	adds	r2, #1
  2b9e62:	1a5b      	subs	r3, r3, r1
  2b9e64:	18d2      	adds	r2, r2, r3
  2b9e66:	6ae0      	ldr	r0, [r4, #44]
  2b9e68:	6ea1      	ldr	r1, [r4, #104]
  2b9e6a:	6f23      	ldr	r3, [r4, #112]
  2b9e6c:	9203      	str	r2, [sp, #12]
  2b9e6e:	9500      	str	r5, [sp, #0]
  2b9e70:	f0aa fca8 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2b9e74:	1c20      	adds	r0, r4, #0
  2b9e76:	f000 fd47 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2b9e7a:	b004      	add	sp, #16
  2b9e7c:	bc04      	pop	{r2}
  2b9e7e:	4690      	mov	r8, r2
  2b9e80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b9e82:	6ea1      	ldr	r1, [r4, #104]
  2b9e84:	1c4b      	adds	r3, r1, #1
  2b9e86:	d016      	beq.n	2b9eb6 <_ZNK4Cash6draw2dEv+0xb2>
  2b9e88:	6f23      	ldr	r3, [r4, #112]
  2b9e8a:	6ae0      	ldr	r0, [r4, #44]
  2b9e8c:	2500      	movs	r5, #0
  2b9e8e:	9500      	str	r5, [sp, #0]
  2b9e90:	f0aa fc98 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2b9e94:	6ae6      	ldr	r6, [r4, #44]
  2b9e96:	6ea5      	ldr	r5, [r4, #104]
  2b9e98:	1c30      	adds	r0, r6, #0
  2b9e9a:	1c29      	adds	r1, r5, #0
  2b9e9c:	f0a9 fbe2 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9ea0:	1c29      	adds	r1, r5, #0
  2b9ea2:	6847      	ldr	r7, [r0, #4]
  2b9ea4:	1c30      	adds	r0, r6, #0
  2b9ea6:	f0a9 fbdd 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2b9eaa:	9b03      	ldr	r3, [sp, #12]
  2b9eac:	18ff      	adds	r7, r7, r3
  2b9eae:	6803      	ldr	r3, [r0, #0]
  2b9eb0:	3701      	adds	r7, #1
  2b9eb2:	1aff      	subs	r7, r7, r3
  2b9eb4:	9703      	str	r7, [sp, #12]
  2b9eb6:	1c20      	adds	r0, r4, #0
  2b9eb8:	6da1      	ldr	r1, [r4, #88]
  2b9eba:	6f23      	ldr	r3, [r4, #112]
  2b9ebc:	aa03      	add	r2, sp, #12
  2b9ebe:	f7ff fedb 	bl	2b9c78 <_ZNK4Cash8drawCashEiRii>
  2b9ec2:	1c20      	adds	r0, r4, #0
  2b9ec4:	f000 fd20 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2b9ec8:	e7d7      	b.n	2b9e7a <_ZNK4Cash6draw2dEv+0x76>
  2b9eca:	46c0      	nop			(mov r8, r8)
  2b9ecc:	003b9d74 	.word	0x003b9d74
  2b9ed0:	00002844 	.word	0x00002844
