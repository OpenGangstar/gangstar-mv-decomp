/* _ZN17CharacterAnimator12updateMotionEbbi
 * CharacterAnimator::updateMotion(bool, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62235
 * Address: 0x00334c21  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62235
 * Status: analysis listing
 */

00334c20 <_ZN17CharacterAnimator12updateMotionEbbi>:
  334c20:	b5f0      	push	{r4, r5, r6, r7, lr}
  334c22:	465f      	mov	r7, fp
  334c24:	4656      	mov	r6, sl
  334c26:	464d      	mov	r5, r9
  334c28:	4644      	mov	r4, r8
  334c2a:	b4f0      	push	{r4, r5, r6, r7}
  334c2c:	4698      	mov	r8, r3
  334c2e:	23af      	movs	r3, #175
  334c30:	009b      	lsls	r3, r3, #2
  334c32:	1c04      	adds	r4, r0, #0
  334c34:	58c0      	ldr	r0, [r0, r3]
  334c36:	4691      	mov	r9, r2
  334c38:	23a0      	movs	r3, #160
  334c3a:	6802      	ldr	r2, [r0, #0]
  334c3c:	b085      	sub	sp, #20
  334c3e:	468a      	mov	sl, r1
  334c40:	58d3      	ldr	r3, [r2, r3]
  334c42:	4798      	blx	r3
  334c44:	6883      	ldr	r3, [r0, #8]
  334c46:	4e32      	ldr	r6, [pc, #200]	(334d10 <_ZN17CharacterAnimator12updateMotionEbbi+0xf0>)
  334c48:	6807      	ldr	r7, [r0, #0]
  334c4a:	6842      	ldr	r2, [r0, #4]
  334c4c:	ad01      	add	r5, sp, #4
  334c4e:	60ab      	str	r3, [r5, #8]
  334c50:	4653      	mov	r3, sl
  334c52:	447e      	add	r6, pc
  334c54:	9701      	str	r7, [sp, #4]
  334c56:	606a      	str	r2, [r5, #4]
  334c58:	2b00      	cmp	r3, #0
  334c5a:	d019      	beq.n	334c90 <_ZN17CharacterAnimator12updateMotionEbbi+0x70>
  334c5c:	23e7      	movs	r3, #231
  334c5e:	009b      	lsls	r3, r3, #2
  334c60:	58e1      	ldr	r1, [r4, r3]
  334c62:	1c10      	adds	r0, r2, #0
  334c64:	f749 ee1e 	blx	27e8a4 <_stack+0x1fe8a4>
  334c68:	22e3      	movs	r2, #227
  334c6a:	0093      	lsls	r3, r2, #2
  334c6c:	469a      	mov	sl, r3
  334c6e:	23e6      	movs	r3, #230
  334c70:	009b      	lsls	r3, r3, #2
  334c72:	4683      	mov	fp, r0
  334c74:	58e1      	ldr	r1, [r4, r3]
  334c76:	1c38      	adds	r0, r7, #0
  334c78:	f749 ee14 	blx	27e8a4 <_stack+0x1fe8a4>
  334c7c:	4652      	mov	r2, sl
  334c7e:	23e4      	movs	r3, #228
  334c80:	009b      	lsls	r3, r3, #2
  334c82:	50a0      	str	r0, [r4, r2]
  334c84:	465a      	mov	r2, fp
  334c86:	50e2      	str	r2, [r4, r3]
  334c88:	23e5      	movs	r3, #229
  334c8a:	009b      	lsls	r3, r3, #2
  334c8c:	2200      	movs	r2, #0
  334c8e:	50e2      	str	r2, [r4, r3]
  334c90:	464b      	mov	r3, r9
  334c92:	2b00      	cmp	r3, #0
  334c94:	d00b      	beq.n	334cae <_ZN17CharacterAnimator12updateMotionEbbi+0x8e>
  334c96:	9a01      	ldr	r2, [sp, #4]
  334c98:	23e6      	movs	r3, #230
  334c9a:	009b      	lsls	r3, r3, #2
  334c9c:	50e2      	str	r2, [r4, r3]
  334c9e:	686a      	ldr	r2, [r5, #4]
  334ca0:	23e7      	movs	r3, #231
  334ca2:	009b      	lsls	r3, r3, #2
  334ca4:	50e2      	str	r2, [r4, r3]
  334ca6:	68aa      	ldr	r2, [r5, #8]
  334ca8:	23e8      	movs	r3, #232
  334caa:	009b      	lsls	r3, r3, #2
  334cac:	50e2      	str	r2, [r4, r3]
  334cae:	4642      	mov	r2, r8
  334cb0:	2a07      	cmp	r2, #7
  334cb2:	d809      	bhi.n	334cc8 <_ZN17CharacterAnimator12updateMotionEbbi+0xa8>
  334cb4:	0093      	lsls	r3, r2, #2
  334cb6:	4a17      	ldr	r2, [pc, #92]	(334d14 <_ZN17CharacterAnimator12updateMotionEbbi+0xf4>)
  334cb8:	18b6      	adds	r6, r6, r2
  334cba:	58f3      	ldr	r3, [r6, r3]
  334cbc:	199e      	adds	r6, r3, r6
  334cbe:	46b7      	mov	pc, r6
  334cc0:	2300      	movs	r3, #0
  334cc2:	9301      	str	r3, [sp, #4]
  334cc4:	606b      	str	r3, [r5, #4]
  334cc6:	60ab      	str	r3, [r5, #8]
  334cc8:	23af      	movs	r3, #175
  334cca:	009b      	lsls	r3, r3, #2
  334ccc:	58e0      	ldr	r0, [r4, r3]
  334cce:	23a4      	movs	r3, #164
  334cd0:	1c29      	adds	r1, r5, #0
  334cd2:	6802      	ldr	r2, [r0, #0]
  334cd4:	58d3      	ldr	r3, [r2, r3]
  334cd6:	4798      	blx	r3
  334cd8:	b005      	add	sp, #20
  334cda:	bc3c      	pop	{r2, r3, r4, r5}
  334cdc:	4690      	mov	r8, r2
  334cde:	4699      	mov	r9, r3
  334ce0:	46a2      	mov	sl, r4
  334ce2:	46ab      	mov	fp, r5
  334ce4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  334ce6:	2300      	movs	r3, #0
  334ce8:	606b      	str	r3, [r5, #4]
  334cea:	60ab      	str	r3, [r5, #8]
  334cec:	e7ec      	b.n	334cc8 <_ZN17CharacterAnimator12updateMotionEbbi+0xa8>
  334cee:	2300      	movs	r3, #0
  334cf0:	9301      	str	r3, [sp, #4]
  334cf2:	e7e9      	b.n	334cc8 <_ZN17CharacterAnimator12updateMotionEbbi+0xa8>
  334cf4:	2300      	movs	r3, #0
  334cf6:	606b      	str	r3, [r5, #4]
  334cf8:	e7e6      	b.n	334cc8 <_ZN17CharacterAnimator12updateMotionEbbi+0xa8>
  334cfa:	2300      	movs	r3, #0
  334cfc:	60ab      	str	r3, [r5, #8]
  334cfe:	e7e3      	b.n	334cc8 <_ZN17CharacterAnimator12updateMotionEbbi+0xa8>
  334d00:	2300      	movs	r3, #0
  334d02:	9301      	str	r3, [sp, #4]
  334d04:	606b      	str	r3, [r5, #4]
  334d06:	e7df      	b.n	334cc8 <_ZN17CharacterAnimator12updateMotionEbbi+0xa8>
  334d08:	2300      	movs	r3, #0
  334d0a:	9301      	str	r3, [sp, #4]
  334d0c:	60ab      	str	r3, [r5, #8]
  334d0e:	e7db      	b.n	334cc8 <_ZN17CharacterAnimator12updateMotionEbbi+0xa8>
  334d10:	0033ef32 	.word	0x0033ef32
  334d14:	fff4aa1c 	.word	0xfff4aa1c
