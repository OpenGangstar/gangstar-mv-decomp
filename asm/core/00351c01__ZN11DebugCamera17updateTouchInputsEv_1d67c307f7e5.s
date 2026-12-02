/* _ZN11DebugCamera17updateTouchInputsEv
 * DebugCamera::updateTouchInputs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59091
 * Address: 0x00351c01  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59091
 * Status: analysis listing
 */

00351c00 <_ZN11DebugCamera17updateTouchInputsEv>:
  351c00:	b5f0      	push	{r4, r5, r6, r7, lr}
  351c02:	4657      	mov	r7, sl
  351c04:	464e      	mov	r6, r9
  351c06:	4645      	mov	r5, r8
  351c08:	b4e0      	push	{r5, r6, r7}
  351c0a:	4c59      	ldr	r4, [pc, #356]	(351d70 <_ZN11DebugCamera17updateTouchInputsEv+0x170>)
  351c0c:	b084      	sub	sp, #16
  351c0e:	4682      	mov	sl, r0
  351c10:	447c      	add	r4, pc
  351c12:	f004 f963 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  351c16:	f002 feb7 	bl	354988 <_ZNK11MenuManager15consumedCursorsEv>
  351c1a:	2800      	cmp	r0, #0
  351c1c:	d005      	beq.n	351c2a <_ZN11DebugCamera17updateTouchInputsEv+0x2a>
  351c1e:	b004      	add	sp, #16
  351c20:	bc1c      	pop	{r2, r3, r4}
  351c22:	4690      	mov	r8, r2
  351c24:	4699      	mov	r9, r3
  351c26:	46a2      	mov	sl, r4
  351c28:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351c2a:	4b52      	ldr	r3, [pc, #328]	(351d74 <_ZN11DebugCamera17updateTouchInputsEv+0x174>)
  351c2c:	af02      	add	r7, sp, #8
  351c2e:	1c38      	adds	r0, r7, #0
  351c30:	58e3      	ldr	r3, [r4, r3]
  351c32:	466c      	mov	r4, sp
  351c34:	681e      	ldr	r6, [r3, #0]
  351c36:	6833      	ldr	r3, [r6, #0]
  351c38:	1c31      	adds	r1, r6, #0
  351c3a:	6d5b      	ldr	r3, [r3, #84]
  351c3c:	4798      	blx	r3
  351c3e:	9400      	str	r4, [sp, #0]
  351c40:	9401      	str	r4, [sp, #4]
  351c42:	9d02      	ldr	r5, [sp, #8]
  351c44:	e015      	b.n	351c72 <_ZN11DebugCamera17updateTouchInputsEv+0x72>
  351c46:	6833      	ldr	r3, [r6, #0]
  351c48:	68a9      	ldr	r1, [r5, #8]
  351c4a:	1c30      	adds	r0, r6, #0
  351c4c:	6c5b      	ldr	r3, [r3, #68]
  351c4e:	4798      	blx	r3
  351c50:	6833      	ldr	r3, [r6, #0]
  351c52:	68a9      	ldr	r1, [r5, #8]
  351c54:	1c30      	adds	r0, r6, #0
  351c56:	6c1b      	ldr	r3, [r3, #64]
  351c58:	4798      	blx	r3
  351c5a:	4680      	mov	r8, r0
  351c5c:	200c      	movs	r0, #12
  351c5e:	f72f fd23 	bl	2816a8 <_Z11CustomAllocj>
  351c62:	4641      	mov	r1, r8
  351c64:	6081      	str	r1, [r0, #8]
  351c66:	6863      	ldr	r3, [r4, #4]
  351c68:	6004      	str	r4, [r0, #0]
  351c6a:	6018      	str	r0, [r3, #0]
  351c6c:	682d      	ldr	r5, [r5, #0]
  351c6e:	6043      	str	r3, [r0, #4]
  351c70:	6060      	str	r0, [r4, #4]
  351c72:	42bd      	cmp	r5, r7
  351c74:	d1e7      	bne.n	351c46 <_ZN11DebugCamera17updateTouchInputsEv+0x46>
  351c76:	9900      	ldr	r1, [sp, #0]
  351c78:	2200      	movs	r2, #0
  351c7a:	1c0d      	adds	r5, r1, #0
  351c7c:	42a1      	cmp	r1, r4
  351c7e:	d004      	beq.n	351c8a <_ZN11DebugCamera17updateTouchInputsEv+0x8a>
  351c80:	1c0b      	adds	r3, r1, #0
  351c82:	681b      	ldr	r3, [r3, #0]
  351c84:	3201      	adds	r2, #1
  351c86:	42a3      	cmp	r3, r4
  351c88:	d1fb      	bne.n	351c82 <_ZN11DebugCamera17updateTouchInputsEv+0x82>
  351c8a:	4650      	mov	r0, sl
  351c8c:	6b03      	ldr	r3, [r0, #48]
  351c8e:	4293      	cmp	r3, r2
  351c90:	d031      	beq.n	351cf6 <_ZN11DebugCamera17updateTouchInputsEv+0xf6>
  351c92:	42a1      	cmp	r1, r4
  351c94:	d062      	beq.n	351d5c <_ZN11DebugCamera17updateTouchInputsEv+0x15c>
  351c96:	2300      	movs	r3, #0
  351c98:	682d      	ldr	r5, [r5, #0]
  351c9a:	3301      	adds	r3, #1
  351c9c:	42a5      	cmp	r5, r4
  351c9e:	d1fb      	bne.n	351c98 <_ZN11DebugCamera17updateTouchInputsEv+0x98>
  351ca0:	4652      	mov	r2, sl
  351ca2:	6313      	str	r3, [r2, #48]
  351ca4:	2b01      	cmp	r3, #1
  351ca6:	d01b      	beq.n	351ce0 <_ZN11DebugCamera17updateTouchInputsEv+0xe0>
  351ca8:	2b02      	cmp	r3, #2
  351caa:	d02e      	beq.n	351d0a <_ZN11DebugCamera17updateTouchInputsEv+0x10a>
  351cac:	1c0d      	adds	r5, r1, #0
  351cae:	1c28      	adds	r0, r5, #0
  351cb0:	42a5      	cmp	r5, r4
  351cb2:	d101      	bne.n	351cb8 <_ZN11DebugCamera17updateTouchInputsEv+0xb8>
  351cb4:	e006      	b.n	351cc4 <_ZN11DebugCamera17updateTouchInputsEv+0xc4>
  351cb6:	1c30      	adds	r0, r6, #0
  351cb8:	6806      	ldr	r6, [r0, #0]
  351cba:	2100      	movs	r1, #0
  351cbc:	f72f fb7c 	bl	2813b8 <_Z10CustomFreePvi>
  351cc0:	42a6      	cmp	r6, r4
  351cc2:	d1f8      	bne.n	351cb6 <_ZN11DebugCamera17updateTouchInputsEv+0xb6>
  351cc4:	9802      	ldr	r0, [sp, #8]
  351cc6:	42b8      	cmp	r0, r7
  351cc8:	d0a9      	beq.n	351c1e <_ZN11DebugCamera17updateTouchInputsEv+0x1e>
  351cca:	9400      	str	r4, [sp, #0]
  351ccc:	6064      	str	r4, [r4, #4]
  351cce:	e000      	b.n	351cd2 <_ZN11DebugCamera17updateTouchInputsEv+0xd2>
  351cd0:	1c20      	adds	r0, r4, #0
  351cd2:	6804      	ldr	r4, [r0, #0]
  351cd4:	2100      	movs	r1, #0
  351cd6:	f72f fb6f 	bl	2813b8 <_Z10CustomFreePvi>
  351cda:	42bc      	cmp	r4, r7
  351cdc:	d1f8      	bne.n	351cd0 <_ZN11DebugCamera17updateTouchInputsEv+0xd0>
  351cde:	e79e      	b.n	351c1e <_ZN11DebugCamera17updateTouchInputsEv+0x1e>
  351ce0:	682b      	ldr	r3, [r5, #0]
  351ce2:	689b      	ldr	r3, [r3, #8]
  351ce4:	2006      	movs	r0, #6
  351ce6:	5e1a      	ldrsh	r2, [r3, r0]
  351ce8:	2104      	movs	r1, #4
  351cea:	5e5b      	ldrsh	r3, [r3, r1]
  351cec:	4650      	mov	r0, sl
  351cee:	63c2      	str	r2, [r0, #60]
  351cf0:	6383      	str	r3, [r0, #56]
  351cf2:	682d      	ldr	r5, [r5, #0]
  351cf4:	e7db      	b.n	351cae <_ZN11DebugCamera17updateTouchInputsEv+0xae>
  351cf6:	2a01      	cmp	r2, #1
  351cf8:	d034      	beq.n	351d64 <_ZN11DebugCamera17updateTouchInputsEv+0x164>
  351cfa:	2a02      	cmp	r2, #2
  351cfc:	d1d7      	bne.n	351cae <_ZN11DebugCamera17updateTouchInputsEv+0xae>
  351cfe:	4650      	mov	r0, sl
  351d00:	4669      	mov	r1, sp
  351d02:	f7ff fc3b 	bl	35157c <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>
  351d06:	9d00      	ldr	r5, [sp, #0]
  351d08:	e7d1      	b.n	351cae <_ZN11DebugCamera17updateTouchInputsEv+0xae>
  351d0a:	682b      	ldr	r3, [r5, #0]
  351d0c:	689e      	ldr	r6, [r3, #8]
  351d0e:	686b      	ldr	r3, [r5, #4]
  351d10:	2106      	movs	r1, #6
  351d12:	5e70      	ldrsh	r0, [r6, r1]
  351d14:	689b      	ldr	r3, [r3, #8]
  351d16:	4698      	mov	r8, r3
  351d18:	2206      	movs	r2, #6
  351d1a:	5e9b      	ldrsh	r3, [r3, r2]
  351d1c:	1ac0      	subs	r0, r0, r3
  351d1e:	f72d e838 	blx	27ed90 <_stack+0x1fed90>
  351d22:	4641      	mov	r1, r8
  351d24:	4681      	mov	r9, r0
  351d26:	2304      	movs	r3, #4
  351d28:	5ef0      	ldrsh	r0, [r6, r3]
  351d2a:	2204      	movs	r2, #4
  351d2c:	5e8b      	ldrsh	r3, [r1, r2]
  351d2e:	1ac0      	subs	r0, r0, r3
  351d30:	f72d e82e 	blx	27ed90 <_stack+0x1fed90>
  351d34:	1c01      	adds	r1, r0, #0
  351d36:	f72d ea2a 	blx	27f18c <_stack+0x1ff18c>
  351d3a:	4649      	mov	r1, r9
  351d3c:	1c06      	adds	r6, r0, #0
  351d3e:	4648      	mov	r0, r9
  351d40:	f72d ea24 	blx	27f18c <_stack+0x1ff18c>
  351d44:	1c01      	adds	r1, r0, #0
  351d46:	1c30      	adds	r0, r6, #0
  351d48:	f72d e948 	blx	27efdc <_stack+0x1fefdc>
  351d4c:	f72c ecb4 	blx	27e6b8 <_stack+0x1fe6b8>
  351d50:	f72c ee20 	blx	27e994 <_stack+0x1fe994>
  351d54:	4653      	mov	r3, sl
  351d56:	6358      	str	r0, [r3, #52]
  351d58:	682d      	ldr	r5, [r5, #0]
  351d5a:	e7a8      	b.n	351cae <_ZN11DebugCamera17updateTouchInputsEv+0xae>
  351d5c:	2300      	movs	r3, #0
  351d5e:	4650      	mov	r0, sl
  351d60:	6303      	str	r3, [r0, #48]
  351d62:	e7a3      	b.n	351cac <_ZN11DebugCamera17updateTouchInputsEv+0xac>
  351d64:	4650      	mov	r0, sl
  351d66:	4669      	mov	r1, sp
  351d68:	f7ff fe5e 	bl	351a28 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>
  351d6c:	9d00      	ldr	r5, [sp, #0]
  351d6e:	e79e      	b.n	351cae <_ZN11DebugCamera17updateTouchInputsEv+0xae>
  351d70:	00321f74 	.word	0x00321f74
  351d74:	00000554 	.word	0x00000554
