/* _ZN4Moto12playDriveSfxEj
 * Moto::playDriveSfx(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54786
 * Address: 0x00341a1d  Size: 0x204
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54786
 * Status: analysis listing
 */

00341a1c <_ZN4Moto12playDriveSfxEj>:
  341a1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  341a1e:	4657      	mov	r7, sl
  341a20:	4646      	mov	r6, r8
  341a22:	b4c0      	push	{r6, r7}
  341a24:	22c0      	movs	r2, #192
  341a26:	0052      	lsls	r2, r2, #1
  341a28:	4b78      	ldr	r3, [pc, #480]	(341c0c <_ZN4Moto12playDriveSfxEj+0x1f0>)
  341a2a:	5882      	ldr	r2, [r0, r2]
  341a2c:	b08b      	sub	sp, #44
  341a2e:	447b      	add	r3, pc
  341a30:	1c04      	adds	r4, r0, #0
  341a32:	1c0e      	adds	r6, r1, #0
  341a34:	06d1      	lsls	r1, r2, #27
  341a36:	d50c      	bpl.n	341a52 <_ZN4Moto12playDriveSfxEj+0x36>
  341a38:	22a0      	movs	r2, #160
  341a3a:	0092      	lsls	r2, r2, #2
  341a3c:	5881      	ldr	r1, [r0, r2]
  341a3e:	4a74      	ldr	r2, [pc, #464]	(341c10 <_ZN4Moto12playDriveSfxEj+0x1f4>)
  341a40:	589b      	ldr	r3, [r3, r2]
  341a42:	681a      	ldr	r2, [r3, #0]
  341a44:	1d13      	adds	r3, r2, #4
  341a46:	1e50      	subs	r0, r2, #1
  341a48:	4182      	sbcs	r2, r0
  341a4a:	4252      	negs	r2, r2
  341a4c:	4013      	ands	r3, r2
  341a4e:	428b      	cmp	r3, r1
  341a50:	d004      	beq.n	341a5c <_ZN4Moto12playDriveSfxEj+0x40>
  341a52:	b00b      	add	sp, #44
  341a54:	bc0c      	pop	{r2, r3}
  341a56:	4690      	mov	r8, r2
  341a58:	469a      	mov	sl, r3
  341a5a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  341a5c:	2399      	movs	r3, #153
  341a5e:	009b      	lsls	r3, r3, #2
  341a60:	58e0      	ldr	r0, [r4, r3]
  341a62:	2100      	movs	r1, #0
  341a64:	f73c eee8 	blx	27e838 <_stack+0x1fe838>
  341a68:	2800      	cmp	r0, #0
  341a6a:	d164      	bne.n	341b36 <_ZN4Moto12playDriveSfxEj+0x11a>
  341a6c:	2700      	movs	r7, #0
  341a6e:	f743 fa95 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  341a72:	4968      	ldr	r1, [pc, #416]	(341c14 <_ZN4Moto12playDriveSfxEj+0x1f8>)
  341a74:	f02d f9f2 	bl	36ee5c <_ZN12SoundManager14isSoundPlayingEi>
  341a78:	1e05      	subs	r5, r0, #0
  341a7a:	d102      	bne.n	341a82 <_ZN4Moto12playDriveSfxEj+0x66>
  341a7c:	23e4      	movs	r3, #228
  341a7e:	009b      	lsls	r3, r3, #2
  341a80:	54e5      	strb	r5, [r4, r3]
  341a82:	2f00      	cmp	r7, #0
  341a84:	d166      	bne.n	341b54 <_ZN4Moto12playDriveSfxEj+0x138>
  341a86:	2d00      	cmp	r5, #0
  341a88:	d16b      	bne.n	341b62 <_ZN4Moto12playDriveSfxEj+0x146>
  341a8a:	23c0      	movs	r3, #192
  341a8c:	005b      	lsls	r3, r3, #1
  341a8e:	58e3      	ldr	r3, [r4, r3]
  341a90:	0799      	lsls	r1, r3, #30
  341a92:	d55d      	bpl.n	341b50 <_ZN4Moto12playDriveSfxEj+0x134>
  341a94:	2388      	movs	r3, #136
  341a96:	58e3      	ldr	r3, [r4, r3]
  341a98:	2234      	movs	r2, #52
  341a9a:	5c9a      	ldrb	r2, [r3, r2]
  341a9c:	2a00      	cmp	r2, #0
  341a9e:	d103      	bne.n	341aa8 <_ZN4Moto12playDriveSfxEj+0x8c>
  341aa0:	227c      	movs	r2, #124
  341aa2:	5c9b      	ldrb	r3, [r3, r2]
  341aa4:	2b00      	cmp	r3, #0
  341aa6:	d053      	beq.n	341b50 <_ZN4Moto12playDriveSfxEj+0x134>
  341aa8:	6e67      	ldr	r7, [r4, #100]
  341aaa:	3f01      	subs	r7, #1
  341aac:	427b      	negs	r3, r7
  341aae:	415f      	adcs	r7, r3
  341ab0:	f743 fa74 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  341ab4:	218d      	movs	r1, #141
  341ab6:	0049      	lsls	r1, r1, #1
  341ab8:	f02d f9d0 	bl	36ee5c <_ZN12SoundManager14isSoundPlayingEi>
  341abc:	1e05      	subs	r5, r0, #0
  341abe:	d101      	bne.n	341ac4 <_ZN4Moto12playDriveSfxEj+0xa8>
  341ac0:	4b55      	ldr	r3, [pc, #340]	(341c18 <_ZN4Moto12playDriveSfxEj+0x1fc>)
  341ac2:	54e5      	strb	r5, [r4, r3]
  341ac4:	2f00      	cmp	r7, #0
  341ac6:	d15c      	bne.n	341b82 <_ZN4Moto12playDriveSfxEj+0x166>
  341ac8:	2d00      	cmp	r5, #0
  341aca:	d161      	bne.n	341b90 <_ZN4Moto12playDriveSfxEj+0x174>
  341acc:	1c20      	adds	r0, r4, #0
  341ace:	f004 fd23 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  341ad2:	2800      	cmp	r0, #0
  341ad4:	d036      	beq.n	341b44 <_ZN4Moto12playDriveSfxEj+0x128>
  341ad6:	23d4      	movs	r3, #212
  341ad8:	005b      	lsls	r3, r3, #1
  341ada:	5ce3      	ldrb	r3, [r4, r3]
  341adc:	2b00      	cmp	r3, #0
  341ade:	d131      	bne.n	341b44 <_ZN4Moto12playDriveSfxEj+0x128>
  341ae0:	2389      	movs	r3, #137
  341ae2:	009b      	lsls	r3, r3, #2
  341ae4:	2201      	movs	r2, #1
  341ae6:	54e2      	strb	r2, [r4, r3]
  341ae8:	1c20      	adds	r0, r4, #0
  341aea:	f004 fd47 	bl	34657c <_ZNK7Vehicle13hasAWheelDownEv>
  341aee:	2800      	cmp	r0, #0
  341af0:	d019      	beq.n	341b26 <_ZN4Moto12playDriveSfxEj+0x10a>
  341af2:	2389      	movs	r3, #137
  341af4:	009b      	lsls	r3, r3, #2
  341af6:	2500      	movs	r5, #0
  341af8:	54e5      	strb	r5, [r4, r3]
  341afa:	f743 fa4f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  341afe:	6822      	ldr	r2, [r4, #0]
  341b00:	23d4      	movs	r3, #212
  341b02:	4680      	mov	r8, r0
  341b04:	58d3      	ldr	r3, [r2, r3]
  341b06:	1c20      	adds	r0, r4, #0
  341b08:	4798      	blx	r3
  341b0a:	6823      	ldr	r3, [r4, #0]
  341b0c:	af07      	add	r7, sp, #28
  341b0e:	4682      	mov	sl, r0
  341b10:	6ddb      	ldr	r3, [r3, #92]
  341b12:	1c38      	adds	r0, r7, #0
  341b14:	1c21      	adds	r1, r4, #0
  341b16:	4798      	blx	r3
  341b18:	4640      	mov	r0, r8
  341b1a:	4651      	mov	r1, sl
  341b1c:	1c3a      	adds	r2, r7, #0
  341b1e:	2300      	movs	r3, #0
  341b20:	9500      	str	r5, [sp, #0]
  341b22:	f02c ff03 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  341b26:	2e01      	cmp	r6, #1
  341b28:	d800      	bhi.n	341b2c <_ZN4Moto12playDriveSfxEj+0x110>
  341b2a:	e792      	b.n	341a52 <_ZN4Moto12playDriveSfxEj+0x36>
  341b2c:	1c20      	adds	r0, r4, #0
  341b2e:	1c31      	adds	r1, r6, #0
  341b30:	f004 f81a 	bl	345b68 <_ZN7Vehicle18_adjustEnginePitchEj>
  341b34:	e78d      	b.n	341a52 <_ZN4Moto12playDriveSfxEj+0x36>
  341b36:	1c20      	adds	r0, r4, #0
  341b38:	f004 fd06 	bl	346548 <_ZNK7Vehicle20isCompletelyGroundedEv>
  341b3c:	2701      	movs	r7, #1
  341b3e:	2800      	cmp	r0, #0
  341b40:	d195      	bne.n	341a6e <_ZN4Moto12playDriveSfxEj+0x52>
  341b42:	e793      	b.n	341a6c <_ZN4Moto12playDriveSfxEj+0x50>
  341b44:	2389      	movs	r3, #137
  341b46:	009b      	lsls	r3, r3, #2
  341b48:	5ce3      	ldrb	r3, [r4, r3]
  341b4a:	2b00      	cmp	r3, #0
  341b4c:	d0eb      	beq.n	341b26 <_ZN4Moto12playDriveSfxEj+0x10a>
  341b4e:	e7cb      	b.n	341ae8 <_ZN4Moto12playDriveSfxEj+0xcc>
  341b50:	2700      	movs	r7, #0
  341b52:	e7ad      	b.n	341ab0 <_ZN4Moto12playDriveSfxEj+0x94>
  341b54:	2d00      	cmp	r5, #0
  341b56:	d02b      	beq.n	341bb0 <_ZN4Moto12playDriveSfxEj+0x194>
  341b58:	2389      	movs	r3, #137
  341b5a:	009b      	lsls	r3, r3, #2
  341b5c:	5ce3      	ldrb	r3, [r4, r3]
  341b5e:	2b00      	cmp	r3, #0
  341b60:	d093      	beq.n	341a8a <_ZN4Moto12playDriveSfxEj+0x6e>
  341b62:	23e4      	movs	r3, #228
  341b64:	009b      	lsls	r3, r3, #2
  341b66:	5ce2      	ldrb	r2, [r4, r3]
  341b68:	2a00      	cmp	r2, #0
  341b6a:	d18e      	bne.n	341a8a <_ZN4Moto12playDriveSfxEj+0x6e>
  341b6c:	2201      	movs	r2, #1
  341b6e:	54e2      	strb	r2, [r4, r3]
  341b70:	f743 fa14 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  341b74:	2201      	movs	r2, #1
  341b76:	4927      	ldr	r1, [pc, #156]	(341c14 <_ZN4Moto12playDriveSfxEj+0x1f8>)
  341b78:	4252      	negs	r2, r2
  341b7a:	4b28      	ldr	r3, [pc, #160]	(341c1c <_ZN4Moto12playDriveSfxEj+0x200>)
  341b7c:	f02d fd68 	bl	36f650 <_ZN12SoundManager4stopEiif>
  341b80:	e783      	b.n	341a8a <_ZN4Moto12playDriveSfxEj+0x6e>
  341b82:	2d00      	cmp	r5, #0
  341b84:	d02a      	beq.n	341bdc <_ZN4Moto12playDriveSfxEj+0x1c0>
  341b86:	2389      	movs	r3, #137
  341b88:	009b      	lsls	r3, r3, #2
  341b8a:	5ce3      	ldrb	r3, [r4, r3]
  341b8c:	2b00      	cmp	r3, #0
  341b8e:	d09d      	beq.n	341acc <_ZN4Moto12playDriveSfxEj+0xb0>
  341b90:	4b21      	ldr	r3, [pc, #132]	(341c18 <_ZN4Moto12playDriveSfxEj+0x1fc>)
  341b92:	5ce2      	ldrb	r2, [r4, r3]
  341b94:	2a00      	cmp	r2, #0
  341b96:	d199      	bne.n	341acc <_ZN4Moto12playDriveSfxEj+0xb0>
  341b98:	2201      	movs	r2, #1
  341b9a:	54e2      	strb	r2, [r4, r3]
  341b9c:	f743 f9fe 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  341ba0:	218d      	movs	r1, #141
  341ba2:	2201      	movs	r2, #1
  341ba4:	0049      	lsls	r1, r1, #1
  341ba6:	4252      	negs	r2, r2
  341ba8:	4b1c      	ldr	r3, [pc, #112]	(341c1c <_ZN4Moto12playDriveSfxEj+0x200>)
  341baa:	f02d fd51 	bl	36f650 <_ZN12SoundManager4stopEiif>
  341bae:	e78d      	b.n	341acc <_ZN4Moto12playDriveSfxEj+0xb0>
  341bb0:	f743 f9f4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  341bb4:	279f      	movs	r7, #159
  341bb6:	23fe      	movs	r3, #254
  341bb8:	2201      	movs	r2, #1
  341bba:	059b      	lsls	r3, r3, #22
  341bbc:	00bf      	lsls	r7, r7, #2
  341bbe:	55c2      	strb	r2, [r0, r7]
  341bc0:	4680      	mov	r8, r0
  341bc2:	9300      	str	r3, [sp, #0]
  341bc4:	9202      	str	r2, [sp, #8]
  341bc6:	9303      	str	r3, [sp, #12]
  341bc8:	2200      	movs	r2, #0
  341bca:	4912      	ldr	r1, [pc, #72]	(341c14 <_ZN4Moto12playDriveSfxEj+0x1f8>)
  341bcc:	2301      	movs	r3, #1
  341bce:	9501      	str	r5, [sp, #4]
  341bd0:	9504      	str	r5, [sp, #16]
  341bd2:	f02e fcc1 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  341bd6:	4642      	mov	r2, r8
  341bd8:	55d5      	strb	r5, [r2, r7]
  341bda:	e756      	b.n	341a8a <_ZN4Moto12playDriveSfxEj+0x6e>
  341bdc:	f743 f9de 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  341be0:	279f      	movs	r7, #159
  341be2:	23fe      	movs	r3, #254
  341be4:	2201      	movs	r2, #1
  341be6:	059b      	lsls	r3, r3, #22
  341be8:	00bf      	lsls	r7, r7, #2
  341bea:	218d      	movs	r1, #141
  341bec:	55c2      	strb	r2, [r0, r7]
  341bee:	4680      	mov	r8, r0
  341bf0:	9300      	str	r3, [sp, #0]
  341bf2:	9202      	str	r2, [sp, #8]
  341bf4:	9303      	str	r3, [sp, #12]
  341bf6:	2200      	movs	r2, #0
  341bf8:	0049      	lsls	r1, r1, #1
  341bfa:	2301      	movs	r3, #1
  341bfc:	9501      	str	r5, [sp, #4]
  341bfe:	9504      	str	r5, [sp, #16]
  341c00:	f02e fcaa 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  341c04:	4642      	mov	r2, r8
  341c06:	55d5      	strb	r5, [r2, r7]
  341c08:	e760      	b.n	341acc <_ZN4Moto12playDriveSfxEj+0xb0>
  341c0a:	46c0      	nop			(mov r8, r8)
  341c0c:	00332156 	.word	0x00332156
  341c10:	00002844 	.word	0x00002844
  341c14:	0000012b 	.word	0x0000012b
  341c18:	00000391 	.word	0x00000391
  341c1c:	43fa0000 	.word	0x43fa0000
