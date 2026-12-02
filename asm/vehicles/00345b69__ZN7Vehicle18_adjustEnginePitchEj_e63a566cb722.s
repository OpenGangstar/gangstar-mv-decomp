/* _ZN7Vehicle18_adjustEnginePitchEj
 * Vehicle::_adjustEnginePitch(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67297
 * Address: 0x00345b69  Size: 0x254
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67297
 * Status: analysis listing
 */

00345b68 <_ZN7Vehicle18_adjustEnginePitchEj>:
  345b68:	b5f0      	push	{r4, r5, r6, r7, lr}
  345b6a:	465f      	mov	r7, fp
  345b6c:	4656      	mov	r6, sl
  345b6e:	464d      	mov	r5, r9
  345b70:	4644      	mov	r4, r8
  345b72:	b4f0      	push	{r4, r5, r6, r7}
  345b74:	b085      	sub	sp, #20
  345b76:	238c      	movs	r3, #140
  345b78:	9100      	str	r1, [sp, #0]
  345b7a:	005b      	lsls	r3, r3, #1
  345b7c:	58c3      	ldr	r3, [r0, r3]
  345b7e:	4d8c      	ldr	r5, [pc, #560]	(345db0 <_ZN7Vehicle18_adjustEnginePitchEj+0x248>)
  345b80:	4a8c      	ldr	r2, [pc, #560]	(345db4 <_ZN7Vehicle18_adjustEnginePitchEj+0x24c>)
  345b82:	4698      	mov	r8, r3
  345b84:	005b      	lsls	r3, r3, #1
  345b86:	447d      	add	r5, pc
  345b88:	469b      	mov	fp, r3
  345b8a:	4443      	add	r3, r8
  345b8c:	18ae      	adds	r6, r5, r2
  345b8e:	4691      	mov	r9, r2
  345b90:	1c5a      	adds	r2, r3, #1
  345b92:	00d2      	lsls	r2, r2, #3
  345b94:	00db      	lsls	r3, r3, #3
  345b96:	9201      	str	r2, [sp, #4]
  345b98:	18f7      	adds	r7, r6, r3
  345b9a:	6879      	ldr	r1, [r7, #4]
  345b9c:	1c04      	adds	r4, r0, #0
  345b9e:	5990      	ldr	r0, [r2, r6]
  345ba0:	469a      	mov	sl, r3
  345ba2:	f738 ee80 	blx	27e8a4 <_stack+0x1fe8a4>
  345ba6:	9002      	str	r0, [sp, #8]
  345ba8:	9800      	ldr	r0, [sp, #0]
  345baa:	f738 ee3a 	blx	27e820 <_stack+0x1fe820>
  345bae:	23fe      	movs	r3, #254
  345bb0:	005b      	lsls	r3, r3, #1
  345bb2:	9000      	str	r0, [sp, #0]
  345bb4:	4652      	mov	r2, sl
  345bb6:	58e1      	ldr	r1, [r4, r3]
  345bb8:	5993      	ldr	r3, [r2, r6]
  345bba:	2b01      	cmp	r3, #1
  345bbc:	d800      	bhi.n	345bc0 <_ZN7Vehicle18_adjustEnginePitchEj+0x58>
  345bbe:	e0b6      	b.n	345d2e <_ZN7Vehicle18_adjustEnginePitchEj+0x1c6>
  345bc0:	9800      	ldr	r0, [sp, #0]
  345bc2:	f739 ea78 	blx	27f0b4 <_stack+0x1ff0b4>
  345bc6:	23ca      	movs	r3, #202
  345bc8:	005b      	lsls	r3, r3, #1
  345bca:	58e3      	ldr	r3, [r4, r3]
  345bcc:	9003      	str	r0, [sp, #12]
  345bce:	469a      	mov	sl, r3
  345bd0:	3301      	adds	r3, #1
  345bd2:	d100      	bne.n	345bd6 <_ZN7Vehicle18_adjustEnginePitchEj+0x6e>
  345bd4:	e079      	b.n	345cca <_ZN7Vehicle18_adjustEnginePitchEj+0x162>
  345bd6:	4652      	mov	r2, sl
  345bd8:	2a01      	cmp	r2, #1
  345bda:	d100      	bne.n	345bde <_ZN7Vehicle18_adjustEnginePitchEj+0x76>
  345bdc:	e075      	b.n	345cca <_ZN7Vehicle18_adjustEnginePitchEj+0x162>
  345bde:	693b      	ldr	r3, [r7, #16]
  345be0:	9803      	ldr	r0, [sp, #12]
  345be2:	4699      	mov	r9, r3
  345be4:	4653      	mov	r3, sl
  345be6:	3b02      	subs	r3, #2
  345be8:	009b      	lsls	r3, r3, #2
  345bea:	464a      	mov	r2, r9
  345bec:	589d      	ldr	r5, [r3, r2]
  345bee:	1c29      	adds	r1, r5, #0
  345bf0:	f738 ee58 	blx	27e8a4 <_stack+0x1fe8a4>
  345bf4:	4653      	mov	r3, sl
  345bf6:	3b01      	subs	r3, #1
  345bf8:	464a      	mov	r2, r9
  345bfa:	009b      	lsls	r3, r3, #2
  345bfc:	4680      	mov	r8, r0
  345bfe:	1c29      	adds	r1, r5, #0
  345c00:	5898      	ldr	r0, [r3, r2]
  345c02:	f738 ee50 	blx	27e8a4 <_stack+0x1fe8a4>
  345c06:	1c01      	adds	r1, r0, #0
  345c08:	4640      	mov	r0, r8
  345c0a:	f739 ea54 	blx	27f0b4 <_stack+0x1ff0b4>
  345c0e:	238e      	movs	r3, #142
  345c10:	005b      	lsls	r3, r3, #1
  345c12:	50e0      	str	r0, [r4, r3]
  345c14:	9b01      	ldr	r3, [sp, #4]
  345c16:	4680      	mov	r8, r0
  345c18:	6879      	ldr	r1, [r7, #4]
  345c1a:	18f6      	adds	r6, r6, r3
  345c1c:	6875      	ldr	r5, [r6, #4]
  345c1e:	27fe      	movs	r7, #254
  345c20:	05bf      	lsls	r7, r7, #22
  345c22:	1c28      	adds	r0, r5, #0
  345c24:	f739 e9da 	blx	27efdc <_stack+0x1fefdc>
  345c28:	1c29      	adds	r1, r5, #0
  345c2a:	1c06      	adds	r6, r0, #0
  345c2c:	9802      	ldr	r0, [sp, #8]
  345c2e:	f738 ee3a 	blx	27e8a4 <_stack+0x1fe8a4>
  345c32:	1c01      	adds	r1, r0, #0
  345c34:	4640      	mov	r0, r8
  345c36:	f739 eaaa 	blx	27f18c <_stack+0x1ff18c>
  345c3a:	1c01      	adds	r1, r0, #0
  345c3c:	1c30      	adds	r0, r6, #0
  345c3e:	f739 e9ce 	blx	27efdc <_stack+0x1fefdc>
  345c42:	4680      	mov	r8, r0
  345c44:	238e      	movs	r3, #142
  345c46:	005b      	lsls	r3, r3, #1
  345c48:	58e5      	ldr	r5, [r4, r3]
  345c4a:	2100      	movs	r1, #0
  345c4c:	1c28      	adds	r0, r5, #0
  345c4e:	f738 efc8 	blx	27ebe0 <_stack+0x1febe0>
  345c52:	2800      	cmp	r0, #0
  345c54:	d061      	beq.n	345d1a <_ZN7Vehicle18_adjustEnginePitchEj+0x1b2>
  345c56:	2500      	movs	r5, #0
  345c58:	238e      	movs	r3, #142
  345c5a:	005b      	lsls	r3, r3, #1
  345c5c:	50e5      	str	r5, [r4, r3]
  345c5e:	4956      	ldr	r1, [pc, #344]	(345db8 <_ZN7Vehicle18_adjustEnginePitchEj+0x250>)
  345c60:	9800      	ldr	r0, [sp, #0]
  345c62:	f739 ea94 	blx	27f18c <_stack+0x1ff18c>
  345c66:	f739 e83a 	blx	27ecdc <_stack+0x1fecdc>
  345c6a:	23fe      	movs	r3, #254
  345c6c:	005b      	lsls	r3, r3, #1
  345c6e:	1c05      	adds	r5, r0, #0
  345c70:	1c0e      	adds	r6, r1, #0
  345c72:	4640      	mov	r0, r8
  345c74:	58e1      	ldr	r1, [r4, r3]
  345c76:	f739 ea8a 	blx	27f18c <_stack+0x1ff18c>
  345c7a:	f739 e830 	blx	27ecdc <_stack+0x1fecdc>
  345c7e:	4b49      	ldr	r3, [pc, #292]	(345da4 <_ZN7Vehicle18_adjustEnginePitchEj+0x23c>)
  345c80:	4a47      	ldr	r2, [pc, #284]	(345da0 <_ZN7Vehicle18_adjustEnginePitchEj+0x238>)
  345c82:	f739 e916 	blx	27eeb0 <_stack+0x1feeb0>
  345c86:	4a48      	ldr	r2, [pc, #288]	(345da8 <_ZN7Vehicle18_adjustEnginePitchEj+0x240>)
  345c88:	4b48      	ldr	r3, [pc, #288]	(345dac <_ZN7Vehicle18_adjustEnginePitchEj+0x244>)
  345c8a:	f739 e912 	blx	27eeb0 <_stack+0x1feeb0>
  345c8e:	1c02      	adds	r2, r0, #0
  345c90:	1c0b      	adds	r3, r1, #0
  345c92:	1c28      	adds	r0, r5, #0
  345c94:	1c31      	adds	r1, r6, #0
  345c96:	f739 e966 	blx	27ef64 <_stack+0x1fef64>
  345c9a:	f738 ef84 	blx	27eba4 <_stack+0x1feba4>
  345c9e:	25fc      	movs	r5, #252
  345ca0:	006d      	lsls	r5, r5, #1
  345ca2:	2600      	movs	r6, #0
  345ca4:	5160      	str	r0, [r4, r5]
  345ca6:	1c31      	adds	r1, r6, #0
  345ca8:	f738 ef9a 	blx	27ebe0 <_stack+0x1febe0>
  345cac:	2800      	cmp	r0, #0
  345cae:	d000      	beq.n	345cb2 <_ZN7Vehicle18_adjustEnginePitchEj+0x14a>
  345cb0:	5166      	str	r6, [r4, r5]
  345cb2:	20fe      	movs	r0, #254
  345cb4:	1c39      	adds	r1, r7, #0
  345cb6:	0580      	lsls	r0, r0, #22
  345cb8:	f738 edf4 	blx	27e8a4 <_stack+0x1fe8a4>
  345cbc:	b005      	add	sp, #20
  345cbe:	bc3c      	pop	{r2, r3, r4, r5}
  345cc0:	4690      	mov	r8, r2
  345cc2:	4699      	mov	r9, r3
  345cc4:	46a2      	mov	sl, r4
  345cc6:	46ab      	mov	fp, r5
  345cc8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  345cca:	465e      	mov	r6, fp
  345ccc:	4446      	add	r6, r8
  345cce:	44a9      	add	r9, r5
  345cd0:	00f5      	lsls	r5, r6, #3
  345cd2:	444d      	add	r5, r9
  345cd4:	692b      	ldr	r3, [r5, #16]
  345cd6:	9803      	ldr	r0, [sp, #12]
  345cd8:	6819      	ldr	r1, [r3, #0]
  345cda:	f739 e9ec 	blx	27f0b4 <_stack+0x1ff0b4>
  345cde:	238e      	movs	r3, #142
  345ce0:	005b      	lsls	r3, r3, #1
  345ce2:	1c07      	adds	r7, r0, #0
  345ce4:	50e0      	str	r0, [r4, r3]
  345ce6:	1c39      	adds	r1, r7, #0
  345ce8:	9802      	ldr	r0, [sp, #8]
  345cea:	f739 ea50 	blx	27f18c <_stack+0x1ff18c>
  345cee:	6869      	ldr	r1, [r5, #4]
  345cf0:	f739 e974 	blx	27efdc <_stack+0x1fefdc>
  345cf4:	23ca      	movs	r3, #202
  345cf6:	005b      	lsls	r3, r3, #1
  345cf8:	58e3      	ldr	r3, [r4, r3]
  345cfa:	4680      	mov	r8, r0
  345cfc:	3301      	adds	r3, #1
  345cfe:	d1a1      	bne.n	345c44 <_ZN7Vehicle18_adjustEnginePitchEj+0xdc>
  345d00:	692b      	ldr	r3, [r5, #16]
  345d02:	9903      	ldr	r1, [sp, #12]
  345d04:	6818      	ldr	r0, [r3, #0]
  345d06:	f738 ef6c 	blx	27ebe0 <_stack+0x1febe0>
  345d0a:	2800      	cmp	r0, #0
  345d0c:	d09a      	beq.n	345c44 <_ZN7Vehicle18_adjustEnginePitchEj+0xdc>
  345d0e:	3601      	adds	r6, #1
  345d10:	00f6      	lsls	r6, r6, #3
  345d12:	464a      	mov	r2, r9
  345d14:	58b6      	ldr	r6, [r6, r2]
  345d16:	46b0      	mov	r8, r6
  345d18:	e794      	b.n	345c44 <_ZN7Vehicle18_adjustEnginePitchEj+0xdc>
  345d1a:	21fe      	movs	r1, #254
  345d1c:	1c28      	adds	r0, r5, #0
  345d1e:	0589      	lsls	r1, r1, #22
  345d20:	f738 ef5e 	blx	27ebe0 <_stack+0x1febe0>
  345d24:	2800      	cmp	r0, #0
  345d26:	d197      	bne.n	345c58 <_ZN7Vehicle18_adjustEnginePitchEj+0xf0>
  345d28:	25fe      	movs	r5, #254
  345d2a:	05ad      	lsls	r5, r5, #22
  345d2c:	e794      	b.n	345c58 <_ZN7Vehicle18_adjustEnginePitchEj+0xf0>
  345d2e:	239a      	movs	r3, #154
  345d30:	005b      	lsls	r3, r3, #1
  345d32:	58e1      	ldr	r1, [r4, r3]
  345d34:	239c      	movs	r3, #156
  345d36:	005b      	lsls	r3, r3, #1
  345d38:	58e5      	ldr	r5, [r4, r3]
  345d3a:	239e      	movs	r3, #158
  345d3c:	005b      	lsls	r3, r3, #1
  345d3e:	58e6      	ldr	r6, [r4, r3]
  345d40:	23a8      	movs	r3, #168
  345d42:	009b      	lsls	r3, r3, #2
  345d44:	58e3      	ldr	r3, [r4, r3]
  345d46:	1c08      	adds	r0, r1, #0
  345d48:	4698      	mov	r8, r3
  345d4a:	f739 ea20 	blx	27f18c <_stack+0x1ff18c>
  345d4e:	1c29      	adds	r1, r5, #0
  345d50:	4682      	mov	sl, r0
  345d52:	1c28      	adds	r0, r5, #0
  345d54:	f739 ea1a 	blx	27f18c <_stack+0x1ff18c>
  345d58:	1c01      	adds	r1, r0, #0
  345d5a:	4650      	mov	r0, sl
  345d5c:	f739 e93e 	blx	27efdc <_stack+0x1fefdc>
  345d60:	1c31      	adds	r1, r6, #0
  345d62:	1c05      	adds	r5, r0, #0
  345d64:	1c30      	adds	r0, r6, #0
  345d66:	f739 ea12 	blx	27f18c <_stack+0x1ff18c>
  345d6a:	1c01      	adds	r1, r0, #0
  345d6c:	1c28      	adds	r0, r5, #0
  345d6e:	f739 e936 	blx	27efdc <_stack+0x1fefdc>
  345d72:	4641      	mov	r1, r8
  345d74:	1c05      	adds	r5, r0, #0
  345d76:	4640      	mov	r0, r8
  345d78:	f739 ea08 	blx	27f18c <_stack+0x1ff18c>
  345d7c:	1c01      	adds	r1, r0, #0
  345d7e:	1c28      	adds	r0, r5, #0
  345d80:	f739 e998 	blx	27f0b4 <_stack+0x1ff0b4>
  345d84:	238e      	movs	r3, #142
  345d86:	005b      	lsls	r3, r3, #1
  345d88:	1c01      	adds	r1, r0, #0
  345d8a:	50e0      	str	r0, [r4, r3]
  345d8c:	9802      	ldr	r0, [sp, #8]
  345d8e:	f739 e9fe 	blx	27f18c <_stack+0x1ff18c>
  345d92:	6879      	ldr	r1, [r7, #4]
  345d94:	f739 e922 	blx	27efdc <_stack+0x1fefdc>
  345d98:	2700      	movs	r7, #0
  345d9a:	4680      	mov	r8, r0
  345d9c:	e752      	b.n	345c44 <_ZN7Vehicle18_adjustEnginePitchEj+0xdc>
  345d9e:	46c0      	nop			(mov r8, r8)
  345da0:	00000000 	.word	0x00000000
  345da4:	3fe80000 	.word	0x3fe80000
  345da8:	a0000000 	.word	0xa0000000
  345dac:	3fe99999 	.word	0x3fe99999
  345db0:	0032dffe 	.word	0x0032dffe
  345db4:	00434190 	.word	0x00434190
  345db8:	3e4ccccd 	.word	0x3e4ccccd
