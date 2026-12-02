/* _ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration
 * DrivingControlHandler::handleAcceleration(EvAcceleration const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69784
 * Address: 0x002c1af1  Size: 0x2c8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69784
 * Status: analysis listing
 */

002c1af0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration>:
  2c1af0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c1af2:	465f      	mov	r7, fp
  2c1af4:	4656      	mov	r6, sl
  2c1af6:	464d      	mov	r5, r9
  2c1af8:	4644      	mov	r4, r8
  2c1afa:	b4f0      	push	{r4, r5, r6, r7}
  2c1afc:	680b      	ldr	r3, [r1, #0]
  2c1afe:	b083      	sub	sp, #12
  2c1b00:	4da1      	ldr	r5, [pc, #644]	(2c1d88 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x298>)
  2c1b02:	689b      	ldr	r3, [r3, #8]
  2c1b04:	1c04      	adds	r4, r0, #0
  2c1b06:	1c08      	adds	r0, r1, #0
  2c1b08:	1c0e      	adds	r6, r1, #0
  2c1b0a:	4798      	blx	r3
  2c1b0c:	4b9f      	ldr	r3, [pc, #636]	(2c1d8c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x29c>)
  2c1b0e:	447d      	add	r5, pc
  2c1b10:	68b1      	ldr	r1, [r6, #8]
  2c1b12:	58eb      	ldr	r3, [r5, r3]
  2c1b14:	68f7      	ldr	r7, [r6, #12]
  2c1b16:	6936      	ldr	r6, [r6, #16]
  2c1b18:	681a      	ldr	r2, [r3, #0]
  2c1b1a:	2380      	movs	r3, #128
  2c1b1c:	9601      	str	r6, [sp, #4]
  2c1b1e:	69d2      	ldr	r2, [r2, #28]
  2c1b20:	041b      	lsls	r3, r3, #16
  2c1b22:	4689      	mov	r9, r1
  2c1b24:	429a      	cmp	r2, r3
  2c1b26:	d100      	bne.n	2c1b2a <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x3a>
  2c1b28:	e0ef      	b.n	2c1d0a <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x21a>
  2c1b2a:	2700      	movs	r7, #0
  2c1b2c:	2600      	movs	r6, #0
  2c1b2e:	4648      	mov	r0, r9
  2c1b30:	1c31      	adds	r1, r6, #0
  2c1b32:	f7bc ed26 	blx	27e580 <_stack+0x1fe580>
  2c1b36:	2800      	cmp	r0, #0
  2c1b38:	d006      	beq.n	2c1b48 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x58>
  2c1b3a:	9801      	ldr	r0, [sp, #4]
  2c1b3c:	1c31      	adds	r1, r6, #0
  2c1b3e:	f7bc ed20 	blx	27e580 <_stack+0x1fe580>
  2c1b42:	2800      	cmp	r0, #0
  2c1b44:	d000      	beq.n	2c1b48 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x58>
  2c1b46:	e10d      	b.n	2c1d64 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x274>
  2c1b48:	4891      	ldr	r0, [pc, #580]	(2c1d90 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2a0>)
  2c1b4a:	4992      	ldr	r1, [pc, #584]	(2c1d94 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2a4>)
  2c1b4c:	4038      	ands	r0, r7
  2c1b4e:	f7bd eb1e 	blx	27f18c <_stack+0x1ff18c>
  2c1b52:	21fe      	movs	r1, #254
  2c1b54:	0589      	lsls	r1, r1, #22
  2c1b56:	1c06      	adds	r6, r0, #0
  2c1b58:	f7bc ee6e 	blx	27e838 <_stack+0x1fe838>
  2c1b5c:	2800      	cmp	r0, #0
  2c1b5e:	d000      	beq.n	2c1b62 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x72>
  2c1b60:	e0be      	b.n	2c1ce0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x1f0>
  2c1b62:	4a8d      	ldr	r2, [pc, #564]	(2c1d98 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2a8>)
  2c1b64:	58ab      	ldr	r3, [r5, r2]
  2c1b66:	4693      	mov	fp, r2
  2c1b68:	681b      	ldr	r3, [r3, #0]
  2c1b6a:	2b01      	cmp	r3, #1
  2c1b6c:	d100      	bne.n	2c1b70 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x80>
  2c1b6e:	e0c0      	b.n	2c1cf2 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x202>
  2c1b70:	2100      	movs	r1, #0
  2c1b72:	1c38      	adds	r0, r7, #0
  2c1b74:	4688      	mov	r8, r1
  2c1b76:	f7bc ee60 	blx	27e838 <_stack+0x1fe838>
  2c1b7a:	2800      	cmp	r0, #0
  2c1b7c:	d000      	beq.n	2c1b80 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x90>
  2c1b7e:	e0aa      	b.n	2c1cd6 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x1e6>
  2c1b80:	1c38      	adds	r0, r7, #0
  2c1b82:	4641      	mov	r1, r8
  2c1b84:	f7bd e82c 	blx	27ebe0 <_stack+0x1febe0>
  2c1b88:	2800      	cmp	r0, #0
  2c1b8a:	d100      	bne.n	2c1b8e <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x9e>
  2c1b8c:	e0e4      	b.n	2c1d58 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x268>
  2c1b8e:	6862      	ldr	r2, [r4, #4]
  2c1b90:	2180      	movs	r1, #128
  2c1b92:	23f9      	movs	r3, #249
  2c1b94:	0609      	lsls	r1, r1, #24
  2c1b96:	009b      	lsls	r3, r3, #2
  2c1b98:	1876      	adds	r6, r6, r1
  2c1b9a:	50d6      	str	r6, [r2, r3]
  2c1b9c:	465a      	mov	r2, fp
  2c1b9e:	58ab      	ldr	r3, [r5, r2]
  2c1ba0:	2180      	movs	r1, #128
  2c1ba2:	0609      	lsls	r1, r1, #24
  2c1ba4:	681b      	ldr	r3, [r3, #0]
  2c1ba6:	1c0e      	adds	r6, r1, #0
  2c1ba8:	444e      	add	r6, r9
  2c1baa:	2b01      	cmp	r3, #1
  2c1bac:	d000      	beq.n	2c1bb0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xc0>
  2c1bae:	464e      	mov	r6, r9
  2c1bb0:	1c30      	adds	r0, r6, #0
  2c1bb2:	497a      	ldr	r1, [pc, #488]	(2c1d9c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2ac>)
  2c1bb4:	f7bd e814 	blx	27ebe0 <_stack+0x1febe0>
  2c1bb8:	2800      	cmp	r0, #0
  2c1bba:	d100      	bne.n	2c1bbe <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xce>
  2c1bbc:	e09d      	b.n	2c1cfa <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x20a>
  2c1bbe:	1c30      	adds	r0, r6, #0
  2c1bc0:	4976      	ldr	r1, [pc, #472]	(2c1d9c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2ac>)
  2c1bc2:	f7bc ee70 	blx	27e8a4 <_stack+0x1fe8a4>
  2c1bc6:	4b72      	ldr	r3, [pc, #456]	(2c1d90 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2a0>)
  2c1bc8:	4975      	ldr	r1, [pc, #468]	(2c1da0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2b0>)
  2c1bca:	4018      	ands	r0, r3
  2c1bcc:	f7bd eade 	blx	27f18c <_stack+0x1ff18c>
  2c1bd0:	21fe      	movs	r1, #254
  2c1bd2:	1c06      	adds	r6, r0, #0
  2c1bd4:	1c30      	adds	r0, r6, #0
  2c1bd6:	0589      	lsls	r1, r1, #22
  2c1bd8:	f7bc ee2e 	blx	27e838 <_stack+0x1fe838>
  2c1bdc:	2800      	cmp	r0, #0
  2c1bde:	d100      	bne.n	2c1be2 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xf2>
  2c1be0:	e0b1      	b.n	2c1d46 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x256>
  2c1be2:	26fe      	movs	r6, #254
  2c1be4:	05b6      	lsls	r6, r6, #22
  2c1be6:	6862      	ldr	r2, [r4, #4]
  2c1be8:	23fa      	movs	r3, #250
  2c1bea:	009b      	lsls	r3, r3, #2
  2c1bec:	50d6      	str	r6, [r2, r3]
  2c1bee:	6862      	ldr	r2, [r4, #4]
  2c1bf0:	23a0      	movs	r3, #160
  2c1bf2:	009b      	lsls	r3, r3, #2
  2c1bf4:	58d2      	ldr	r2, [r2, r3]
  2c1bf6:	2a00      	cmp	r2, #0
  2c1bf8:	d002      	beq.n	2c1c00 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x110>
  2c1bfa:	2389      	movs	r3, #137
  2c1bfc:	00db      	lsls	r3, r3, #3
  2c1bfe:	50d6      	str	r6, [r2, r3]
  2c1c00:	4968      	ldr	r1, [pc, #416]	(2c1da4 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2b4>)
  2c1c02:	1c38      	adds	r0, r7, #0
  2c1c04:	f7bd eac2 	blx	27f18c <_stack+0x1ff18c>
  2c1c08:	4967      	ldr	r1, [pc, #412]	(2c1da8 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2b8>)
  2c1c0a:	1c06      	adds	r6, r0, #0
  2c1c0c:	68e0      	ldr	r0, [r4, #12]
  2c1c0e:	f7bd eabe 	blx	27f18c <_stack+0x1ff18c>
  2c1c12:	1c01      	adds	r1, r0, #0
  2c1c14:	1c30      	adds	r0, r6, #0
  2c1c16:	f7bd e9e2 	blx	27efdc <_stack+0x1fefdc>
  2c1c1a:	4962      	ldr	r1, [pc, #392]	(2c1da4 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2b4>)
  2c1c1c:	4682      	mov	sl, r0
  2c1c1e:	4648      	mov	r0, r9
  2c1c20:	f7bd eab4 	blx	27f18c <_stack+0x1ff18c>
  2c1c24:	4960      	ldr	r1, [pc, #384]	(2c1da8 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2b8>)
  2c1c26:	1c06      	adds	r6, r0, #0
  2c1c28:	6920      	ldr	r0, [r4, #16]
  2c1c2a:	f7bd eab0 	blx	27f18c <_stack+0x1ff18c>
  2c1c2e:	1c01      	adds	r1, r0, #0
  2c1c30:	1c30      	adds	r0, r6, #0
  2c1c32:	f7bd e9d4 	blx	27efdc <_stack+0x1fefdc>
  2c1c36:	495b      	ldr	r1, [pc, #364]	(2c1da4 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2b4>)
  2c1c38:	1c06      	adds	r6, r0, #0
  2c1c3a:	9801      	ldr	r0, [sp, #4]
  2c1c3c:	f7bd eaa6 	blx	27f18c <_stack+0x1ff18c>
  2c1c40:	4959      	ldr	r1, [pc, #356]	(2c1da8 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2b8>)
  2c1c42:	4680      	mov	r8, r0
  2c1c44:	6960      	ldr	r0, [r4, #20]
  2c1c46:	f7bd eaa2 	blx	27f18c <_stack+0x1ff18c>
  2c1c4a:	1c01      	adds	r1, r0, #0
  2c1c4c:	4640      	mov	r0, r8
  2c1c4e:	f7bd e9c6 	blx	27efdc <_stack+0x1fefdc>
  2c1c52:	4652      	mov	r2, sl
  2c1c54:	60e2      	str	r2, [r4, #12]
  2c1c56:	4680      	mov	r8, r0
  2c1c58:	6160      	str	r0, [r4, #20]
  2c1c5a:	6126      	str	r6, [r4, #16]
  2c1c5c:	4651      	mov	r1, sl
  2c1c5e:	1c38      	adds	r0, r7, #0
  2c1c60:	f7bc ee20 	blx	27e8a4 <_stack+0x1fe8a4>
  2c1c64:	1c31      	adds	r1, r6, #0
  2c1c66:	61a0      	str	r0, [r4, #24]
  2c1c68:	4648      	mov	r0, r9
  2c1c6a:	f7bc ee1c 	blx	27e8a4 <_stack+0x1fe8a4>
  2c1c6e:	61e0      	str	r0, [r4, #28]
  2c1c70:	9801      	ldr	r0, [sp, #4]
  2c1c72:	4641      	mov	r1, r8
  2c1c74:	f7bc ee16 	blx	27e8a4 <_stack+0x1fe8a4>
  2c1c78:	1c31      	adds	r1, r6, #0
  2c1c7a:	6220      	str	r0, [r4, #32]
  2c1c7c:	1c30      	adds	r0, r6, #0
  2c1c7e:	f7bd ea86 	blx	27f18c <_stack+0x1ff18c>
  2c1c82:	4641      	mov	r1, r8
  2c1c84:	1c04      	adds	r4, r0, #0
  2c1c86:	4640      	mov	r0, r8
  2c1c88:	f7bd ea80 	blx	27f18c <_stack+0x1ff18c>
  2c1c8c:	1c01      	adds	r1, r0, #0
  2c1c8e:	1c20      	adds	r0, r4, #0
  2c1c90:	f7bd e9a4 	blx	27efdc <_stack+0x1fefdc>
  2c1c94:	f7bc ed10 	blx	27e6b8 <_stack+0x1fe6b8>
  2c1c98:	1c01      	adds	r1, r0, #0
  2c1c9a:	4650      	mov	r0, sl
  2c1c9c:	f7bc ebbc 	blx	27e418 <_stack+0x1fe418>
  2c1ca0:	4659      	mov	r1, fp
  2c1ca2:	586b      	ldr	r3, [r5, r1]
  2c1ca4:	1c04      	adds	r4, r0, #0
  2c1ca6:	681b      	ldr	r3, [r3, #0]
  2c1ca8:	2b01      	cmp	r3, #1
  2c1caa:	d036      	beq.n	2c1d1a <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x22a>
  2c1cac:	f08f f8de 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c1cb0:	21fc      	movs	r1, #252
  2c1cb2:	1c05      	adds	r5, r0, #0
  2c1cb4:	0589      	lsls	r1, r1, #22
  2c1cb6:	1c20      	adds	r0, r4, #0
  2c1cb8:	f7bd ea68 	blx	27f18c <_stack+0x1ff18c>
  2c1cbc:	2380      	movs	r3, #128
  2c1cbe:	061b      	lsls	r3, r3, #24
  2c1cc0:	18c1      	adds	r1, r0, r3
  2c1cc2:	1c28      	adds	r0, r5, #0
  2c1cc4:	f08e ff76 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c1cc8:	b003      	add	sp, #12
  2c1cca:	bc3c      	pop	{r2, r3, r4, r5}
  2c1ccc:	4690      	mov	r8, r2
  2c1cce:	4699      	mov	r9, r3
  2c1cd0:	46a2      	mov	sl, r4
  2c1cd2:	46ab      	mov	fp, r5
  2c1cd4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c1cd6:	6862      	ldr	r2, [r4, #4]
  2c1cd8:	23f9      	movs	r3, #249
  2c1cda:	009b      	lsls	r3, r3, #2
  2c1cdc:	50d6      	str	r6, [r2, r3]
  2c1cde:	e75d      	b.n	2c1b9c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xac>
  2c1ce0:	4a2d      	ldr	r2, [pc, #180]	(2c1d98 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2a8>)
  2c1ce2:	26fe      	movs	r6, #254
  2c1ce4:	05b6      	lsls	r6, r6, #22
  2c1ce6:	58ab      	ldr	r3, [r5, r2]
  2c1ce8:	4693      	mov	fp, r2
  2c1cea:	681b      	ldr	r3, [r3, #0]
  2c1cec:	2b01      	cmp	r3, #1
  2c1cee:	d000      	beq.n	2c1cf2 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x202>
  2c1cf0:	e73e      	b.n	2c1b70 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x80>
  2c1cf2:	2380      	movs	r3, #128
  2c1cf4:	061b      	lsls	r3, r3, #24
  2c1cf6:	18f6      	adds	r6, r6, r3
  2c1cf8:	e73a      	b.n	2c1b70 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x80>
  2c1cfa:	1c30      	adds	r0, r6, #0
  2c1cfc:	492b      	ldr	r1, [pc, #172]	(2c1dac <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2bc>)
  2c1cfe:	f7bc ed9c 	blx	27e838 <_stack+0x1fe838>
  2c1d02:	2800      	cmp	r0, #0
  2c1d04:	d10d      	bne.n	2c1d22 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x232>
  2c1d06:	2600      	movs	r6, #0
  2c1d08:	e76d      	b.n	2c1be6 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xf6>
  2c1d0a:	1c38      	adds	r0, r7, #0
  2c1d0c:	2100      	movs	r1, #0
  2c1d0e:	f7bc ec38 	blx	27e580 <_stack+0x1fe580>
  2c1d12:	2800      	cmp	r0, #0
  2c1d14:	d100      	bne.n	2c1d18 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x228>
  2c1d16:	e717      	b.n	2c1b48 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x58>
  2c1d18:	e708      	b.n	2c1b2c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x3c>
  2c1d1a:	2280      	movs	r2, #128
  2c1d1c:	0612      	lsls	r2, r2, #24
  2c1d1e:	1884      	adds	r4, r0, r2
  2c1d20:	e7c4      	b.n	2c1cac <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x1bc>
  2c1d22:	1c30      	adds	r0, r6, #0
  2c1d24:	4921      	ldr	r1, [pc, #132]	(2c1dac <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2bc>)
  2c1d26:	f7bc edbe 	blx	27e8a4 <_stack+0x1fe8a4>
  2c1d2a:	4b19      	ldr	r3, [pc, #100]	(2c1d90 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2a0>)
  2c1d2c:	4920      	ldr	r1, [pc, #128]	(2c1db0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2c0>)
  2c1d2e:	4018      	ands	r0, r3
  2c1d30:	f7bd ea2c 	blx	27f18c <_stack+0x1ff18c>
  2c1d34:	21fe      	movs	r1, #254
  2c1d36:	1c06      	adds	r6, r0, #0
  2c1d38:	1c30      	adds	r0, r6, #0
  2c1d3a:	0589      	lsls	r1, r1, #22
  2c1d3c:	f7bc ed7c 	blx	27e838 <_stack+0x1fe838>
  2c1d40:	2800      	cmp	r0, #0
  2c1d42:	d000      	beq.n	2c1d46 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x256>
  2c1d44:	e74d      	b.n	2c1be2 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xf2>
  2c1d46:	1c30      	adds	r0, r6, #0
  2c1d48:	491a      	ldr	r1, [pc, #104]	(2c1db4 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2c4>)
  2c1d4a:	f7bc ef4a 	blx	27ebe0 <_stack+0x1febe0>
  2c1d4e:	2800      	cmp	r0, #0
  2c1d50:	d100      	bne.n	2c1d54 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x264>
  2c1d52:	e748      	b.n	2c1be6 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xf6>
  2c1d54:	4e17      	ldr	r6, [pc, #92]	(2c1db4 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2c4>)
  2c1d56:	e746      	b.n	2c1be6 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xf6>
  2c1d58:	6862      	ldr	r2, [r4, #4]
  2c1d5a:	23f9      	movs	r3, #249
  2c1d5c:	009b      	lsls	r3, r3, #2
  2c1d5e:	4641      	mov	r1, r8
  2c1d60:	50d1      	str	r1, [r2, r3]
  2c1d62:	e71b      	b.n	2c1b9c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xac>
  2c1d64:	6862      	ldr	r2, [r4, #4]
  2c1d66:	23fa      	movs	r3, #250
  2c1d68:	009b      	lsls	r3, r3, #2
  2c1d6a:	50d6      	str	r6, [r2, r3]
  2c1d6c:	6862      	ldr	r2, [r4, #4]
  2c1d6e:	23a0      	movs	r3, #160
  2c1d70:	009b      	lsls	r3, r3, #2
  2c1d72:	58d2      	ldr	r2, [r2, r3]
  2c1d74:	2389      	movs	r3, #137
  2c1d76:	00db      	lsls	r3, r3, #3
  2c1d78:	50d6      	str	r6, [r2, r3]
  2c1d7a:	f08f f877 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c1d7e:	1c31      	adds	r1, r6, #0
  2c1d80:	f08e ff18 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c1d84:	e7a0      	b.n	2c1cc8 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x1d8>
  2c1d86:	46c0      	nop			(mov r8, r8)
  2c1d88:	003b2076 	.word	0x003b2076
  2c1d8c:	000034a4 	.word	0x000034a4
  2c1d90:	7fffffff 	.word	0x7fffffff
  2c1d94:	3fe66666 	.word	0x3fe66666
  2c1d98:	00000984 	.word	0x00000984
  2c1d9c:	3e638e3a 	.word	0x3e638e3a
  2c1da0:	c08fffff 	.word	0xc08fffff
  2c1da4:	3e99999a 	.word	0x3e99999a
  2c1da8:	3f333333 	.word	0x3f333333
  2c1dac:	3f471c72 	.word	0x3f471c72
  2c1db0:	40900001 	.word	0x40900001
  2c1db4:	bf800000 	.word	0xbf800000
