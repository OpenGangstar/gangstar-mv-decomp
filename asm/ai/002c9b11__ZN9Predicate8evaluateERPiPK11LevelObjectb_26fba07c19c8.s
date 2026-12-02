/* _ZN9Predicate8evaluateERPiPK11LevelObjectb
 * Predicate::evaluate(int*&, LevelObject const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48732
 * Address: 0x002c9b11  Size: 0x34c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Predicate
 * Source file candidate: Predicate.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48732
 * Status: analysis listing
 */

002c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>:
  2c9b10:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c9b12:	4657      	mov	r7, sl
  2c9b14:	4646      	mov	r6, r8
  2c9b16:	b4c0      	push	{r6, r7}
  2c9b18:	4bce      	ldr	r3, [pc, #824]	(2c9e54 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x344>)
  2c9b1a:	4fcf      	ldr	r7, [pc, #828]	(2c9e58 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x348>)
  2c9b1c:	1c16      	adds	r6, r2, #0
  2c9b1e:	2200      	movs	r2, #0
  2c9b20:	447b      	add	r3, pc
  2c9b22:	4690      	mov	r8, r2
  2c9b24:	2201      	movs	r2, #1
  2c9b26:	1c04      	adds	r4, r0, #0
  2c9b28:	1c0d      	adds	r5, r1, #0
  2c9b2a:	4692      	mov	sl, r2
  2c9b2c:	19df      	adds	r7, r3, r7
  2c9b2e:	6823      	ldr	r3, [r4, #0]
  2c9b30:	cb02      	ldmia	r3!, {r1}
  2c9b32:	6023      	str	r3, [r4, #0]
  2c9b34:	2900      	cmp	r1, #0
  2c9b36:	db20      	blt.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9b38:	2916      	cmp	r1, #22
  2c9b3a:	dd00      	ble.n	2c9b3e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x2e>
  2c9b3c:	e169      	b.n	2c9e12 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x302>
  2c9b3e:	2916      	cmp	r1, #22
  2c9b40:	d901      	bls.n	2c9b46 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x36>
  2c9b42:	2000      	movs	r0, #0
  2c9b44:	e01b      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9b46:	0089      	lsls	r1, r1, #2
  2c9b48:	587a      	ldr	r2, [r7, r1]
  2c9b4a:	19d2      	adds	r2, r2, r7
  2c9b4c:	4697      	mov	pc, r2
  2c9b4e:	1c29      	adds	r1, r5, #0
  2c9b50:	1c32      	adds	r2, r6, #0
  2c9b52:	1c20      	adds	r0, r4, #0
  2c9b54:	f7ff ffdc 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9b58:	1c29      	adds	r1, r5, #0
  2c9b5a:	1c07      	adds	r7, r0, #0
  2c9b5c:	1c32      	adds	r2, r6, #0
  2c9b5e:	1c20      	adds	r0, r4, #0
  2c9b60:	f7ff ffd6 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9b64:	2800      	cmp	r0, #0
  2c9b66:	d102      	bne.n	2c9b6e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x5e>
  2c9b68:	2101      	movs	r1, #1
  2c9b6a:	2f00      	cmp	r7, #0
  2c9b6c:	d105      	bne.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9b6e:	1e43      	subs	r3, r0, #1
  2c9b70:	4198      	sbcs	r0, r3
  2c9b72:	1c01      	adds	r1, r0, #0
  2c9b74:	427b      	negs	r3, r7
  2c9b76:	417b      	adcs	r3, r7
  2c9b78:	4019      	ands	r1, r3
  2c9b7a:	4650      	mov	r0, sl
  2c9b7c:	4348      	muls	r0, r1
  2c9b7e:	4440      	add	r0, r8
  2c9b80:	bc0c      	pop	{r2, r3}
  2c9b82:	4690      	mov	r8, r2
  2c9b84:	469a      	mov	sl, r3
  2c9b86:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c9b88:	cb02      	ldmia	r3!, {r1}
  2c9b8a:	3917      	subs	r1, #23
  2c9b8c:	6023      	str	r3, [r4, #0]
  2c9b8e:	2e00      	cmp	r6, #0
  2c9b90:	d1f3      	bne.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9b92:	682b      	ldr	r3, [r5, #0]
  2c9b94:	1c28      	adds	r0, r5, #0
  2c9b96:	6b5b      	ldr	r3, [r3, #52]
  2c9b98:	4798      	blx	r3
  2c9b9a:	1c03      	adds	r3, r0, #0
  2c9b9c:	4650      	mov	r0, sl
  2c9b9e:	4358      	muls	r0, r3
  2c9ba0:	e7ed      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9ba2:	1c20      	adds	r0, r4, #0
  2c9ba4:	1c29      	adds	r1, r5, #0
  2c9ba6:	1c32      	adds	r2, r6, #0
  2c9ba8:	f7ff ffb2 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9bac:	2802      	cmp	r0, #2
  2c9bae:	d100      	bne.n	2c9bb2 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xa2>
  2c9bb0:	e144      	b.n	2c9e3c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x32c>
  2c9bb2:	2802      	cmp	r0, #2
  2c9bb4:	dd00      	ble.n	2c9bb8 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xa8>
  2c9bb6:	e12e      	b.n	2c9e16 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x306>
  2c9bb8:	2801      	cmp	r0, #1
  2c9bba:	d1b8      	bne.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9bbc:	682b      	ldr	r3, [r5, #0]
  2c9bbe:	1c28      	adds	r0, r5, #0
  2c9bc0:	699b      	ldr	r3, [r3, #24]
  2c9bc2:	4798      	blx	r3
  2c9bc4:	1c05      	adds	r5, r0, #0
  2c9bc6:	e7b2      	b.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9bc8:	1c20      	adds	r0, r4, #0
  2c9bca:	1c29      	adds	r1, r5, #0
  2c9bcc:	1c32      	adds	r2, r6, #0
  2c9bce:	f7ff ff9f 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9bd2:	1c04      	adds	r4, r0, #0
  2c9bd4:	2e00      	cmp	r6, #0
  2c9bd6:	d100      	bne.n	2c9bda <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xca>
  2c9bd8:	e128      	b.n	2c9e2c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x31c>
  2c9bda:	4650      	mov	r0, sl
  2c9bdc:	4360      	muls	r0, r4
  2c9bde:	e7ce      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9be0:	1c29      	adds	r1, r5, #0
  2c9be2:	1c32      	adds	r2, r6, #0
  2c9be4:	1c20      	adds	r0, r4, #0
  2c9be6:	f7ff ff93 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9bea:	1c29      	adds	r1, r5, #0
  2c9bec:	1c07      	adds	r7, r0, #0
  2c9bee:	1c32      	adds	r2, r6, #0
  2c9bf0:	1c20      	adds	r0, r4, #0
  2c9bf2:	f7ff ff8d 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9bf6:	1c01      	adds	r1, r0, #0
  2c9bf8:	1c38      	adds	r0, r7, #0
  2c9bfa:	f7b5 e89a 	blx	27ed30 <_stack+0x1fed30>
  2c9bfe:	4650      	mov	r0, sl
  2c9c00:	4348      	muls	r0, r1
  2c9c02:	e7bc      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9c04:	1c32      	adds	r2, r6, #0
  2c9c06:	1c20      	adds	r0, r4, #0
  2c9c08:	1c29      	adds	r1, r5, #0
  2c9c0a:	f7ff ff81 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c0e:	4240      	negs	r0, r0
  2c9c10:	1c02      	adds	r2, r0, #0
  2c9c12:	4650      	mov	r0, sl
  2c9c14:	4350      	muls	r0, r2
  2c9c16:	e7b2      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9c18:	1c29      	adds	r1, r5, #0
  2c9c1a:	1c32      	adds	r2, r6, #0
  2c9c1c:	1c20      	adds	r0, r4, #0
  2c9c1e:	f7ff ff77 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c22:	1c29      	adds	r1, r5, #0
  2c9c24:	1c07      	adds	r7, r0, #0
  2c9c26:	1c32      	adds	r2, r6, #0
  2c9c28:	1c20      	adds	r0, r4, #0
  2c9c2a:	f7ff ff71 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c2e:	1c01      	adds	r1, r0, #0
  2c9c30:	1c38      	adds	r0, r7, #0
  2c9c32:	f7b4 ede4 	blx	27e7fc <_stack+0x1fe7fc>
  2c9c36:	1c03      	adds	r3, r0, #0
  2c9c38:	4650      	mov	r0, sl
  2c9c3a:	4358      	muls	r0, r3
  2c9c3c:	e79f      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9c3e:	1c32      	adds	r2, r6, #0
  2c9c40:	1c20      	adds	r0, r4, #0
  2c9c42:	1c29      	adds	r1, r5, #0
  2c9c44:	f7ff ff64 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c48:	4652      	mov	r2, sl
  2c9c4a:	4342      	muls	r2, r0
  2c9c4c:	4692      	mov	sl, r2
  2c9c4e:	e76e      	b.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9c50:	1c29      	adds	r1, r5, #0
  2c9c52:	1c32      	adds	r2, r6, #0
  2c9c54:	1c20      	adds	r0, r4, #0
  2c9c56:	f7ff ff5b 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c5a:	1c29      	adds	r1, r5, #0
  2c9c5c:	1c07      	adds	r7, r0, #0
  2c9c5e:	1c32      	adds	r2, r6, #0
  2c9c60:	1c20      	adds	r0, r4, #0
  2c9c62:	f7ff ff55 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c66:	1a38      	subs	r0, r7, r0
  2c9c68:	1c03      	adds	r3, r0, #0
  2c9c6a:	4650      	mov	r0, sl
  2c9c6c:	4358      	muls	r0, r3
  2c9c6e:	e786      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9c70:	1c32      	adds	r2, r6, #0
  2c9c72:	1c20      	adds	r0, r4, #0
  2c9c74:	1c29      	adds	r1, r5, #0
  2c9c76:	f7ff ff4b 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c7a:	1c02      	adds	r2, r0, #0
  2c9c7c:	4650      	mov	r0, sl
  2c9c7e:	4350      	muls	r0, r2
  2c9c80:	4480      	add	r8, r0
  2c9c82:	e754      	b.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9c84:	1c29      	adds	r1, r5, #0
  2c9c86:	1c32      	adds	r2, r6, #0
  2c9c88:	1c20      	adds	r0, r4, #0
  2c9c8a:	f7ff ff41 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c8e:	1c29      	adds	r1, r5, #0
  2c9c90:	1c07      	adds	r7, r0, #0
  2c9c92:	1c32      	adds	r2, r6, #0
  2c9c94:	1c20      	adds	r0, r4, #0
  2c9c96:	f7ff ff3b 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9c9a:	2101      	movs	r1, #1
  2c9c9c:	4287      	cmp	r7, r0
  2c9c9e:	dd00      	ble.n	2c9ca2 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x192>
  2c9ca0:	e76b      	b.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9ca2:	2100      	movs	r1, #0
  2c9ca4:	e769      	b.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9ca6:	1c29      	adds	r1, r5, #0
  2c9ca8:	1c32      	adds	r2, r6, #0
  2c9caa:	1c20      	adds	r0, r4, #0
  2c9cac:	f7ff ff30 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9cb0:	1c29      	adds	r1, r5, #0
  2c9cb2:	1c07      	adds	r7, r0, #0
  2c9cb4:	1c32      	adds	r2, r6, #0
  2c9cb6:	1c20      	adds	r0, r4, #0
  2c9cb8:	f7ff ff2a 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9cbc:	17f9      	asrs	r1, r7, #31
  2c9cbe:	0fc3      	lsrs	r3, r0, #31
  2c9cc0:	4287      	cmp	r7, r0
  2c9cc2:	4159      	adcs	r1, r3
  2c9cc4:	4650      	mov	r0, sl
  2c9cc6:	4348      	muls	r0, r1
  2c9cc8:	e759      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9cca:	1c29      	adds	r1, r5, #0
  2c9ccc:	1c32      	adds	r2, r6, #0
  2c9cce:	1c20      	adds	r0, r4, #0
  2c9cd0:	f7ff ff1e 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9cd4:	1c29      	adds	r1, r5, #0
  2c9cd6:	1c07      	adds	r7, r0, #0
  2c9cd8:	1c32      	adds	r2, r6, #0
  2c9cda:	1c20      	adds	r0, r4, #0
  2c9cdc:	f7ff ff18 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9ce0:	1a38      	subs	r0, r7, r0
  2c9ce2:	4247      	negs	r7, r0
  2c9ce4:	4178      	adcs	r0, r7
  2c9ce6:	1c03      	adds	r3, r0, #0
  2c9ce8:	4650      	mov	r0, sl
  2c9cea:	4358      	muls	r0, r3
  2c9cec:	e747      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9cee:	1c29      	adds	r1, r5, #0
  2c9cf0:	1c32      	adds	r2, r6, #0
  2c9cf2:	1c20      	adds	r0, r4, #0
  2c9cf4:	f7ff ff0c 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9cf8:	1c29      	adds	r1, r5, #0
  2c9cfa:	1c07      	adds	r7, r0, #0
  2c9cfc:	1c32      	adds	r2, r6, #0
  2c9cfe:	1c20      	adds	r0, r4, #0
  2c9d00:	f7ff ff06 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d04:	0ff9      	lsrs	r1, r7, #31
  2c9d06:	17c3      	asrs	r3, r0, #31
  2c9d08:	42b8      	cmp	r0, r7
  2c9d0a:	4159      	adcs	r1, r3
  2c9d0c:	4650      	mov	r0, sl
  2c9d0e:	4348      	muls	r0, r1
  2c9d10:	e735      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9d12:	1c29      	adds	r1, r5, #0
  2c9d14:	1c32      	adds	r2, r6, #0
  2c9d16:	1c20      	adds	r0, r4, #0
  2c9d18:	f7ff fefa 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d1c:	1c29      	adds	r1, r5, #0
  2c9d1e:	1c07      	adds	r7, r0, #0
  2c9d20:	1c32      	adds	r2, r6, #0
  2c9d22:	1c20      	adds	r0, r4, #0
  2c9d24:	f7ff fef4 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d28:	2101      	movs	r1, #1
  2c9d2a:	4287      	cmp	r7, r0
  2c9d2c:	da00      	bge.n	2c9d30 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x220>
  2c9d2e:	e724      	b.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9d30:	2100      	movs	r1, #0
  2c9d32:	e722      	b.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9d34:	1c32      	adds	r2, r6, #0
  2c9d36:	1c20      	adds	r0, r4, #0
  2c9d38:	1c29      	adds	r1, r5, #0
  2c9d3a:	f7ff fee9 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d3e:	43c0      	mvns	r0, r0
  2c9d40:	1c02      	adds	r2, r0, #0
  2c9d42:	4650      	mov	r0, sl
  2c9d44:	4350      	muls	r0, r2
  2c9d46:	e71a      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9d48:	1c29      	adds	r1, r5, #0
  2c9d4a:	1c32      	adds	r2, r6, #0
  2c9d4c:	1c20      	adds	r0, r4, #0
  2c9d4e:	f7ff fedf 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d52:	1c29      	adds	r1, r5, #0
  2c9d54:	1c07      	adds	r7, r0, #0
  2c9d56:	1c32      	adds	r2, r6, #0
  2c9d58:	1c20      	adds	r0, r4, #0
  2c9d5a:	f7ff fed9 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d5e:	4047      	eors	r7, r0
  2c9d60:	4650      	mov	r0, sl
  2c9d62:	4378      	muls	r0, r7
  2c9d64:	e70b      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9d66:	1c29      	adds	r1, r5, #0
  2c9d68:	1c32      	adds	r2, r6, #0
  2c9d6a:	1c20      	adds	r0, r4, #0
  2c9d6c:	f7ff fed0 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d70:	1c29      	adds	r1, r5, #0
  2c9d72:	1c07      	adds	r7, r0, #0
  2c9d74:	1c32      	adds	r2, r6, #0
  2c9d76:	1c20      	adds	r0, r4, #0
  2c9d78:	f7ff feca 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d7c:	4307      	orrs	r7, r0
  2c9d7e:	4650      	mov	r0, sl
  2c9d80:	4378      	muls	r0, r7
  2c9d82:	e6fc      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9d84:	1c29      	adds	r1, r5, #0
  2c9d86:	1c32      	adds	r2, r6, #0
  2c9d88:	1c20      	adds	r0, r4, #0
  2c9d8a:	f7ff fec1 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d8e:	1c29      	adds	r1, r5, #0
  2c9d90:	1c07      	adds	r7, r0, #0
  2c9d92:	1c32      	adds	r2, r6, #0
  2c9d94:	1c20      	adds	r0, r4, #0
  2c9d96:	f7ff febb 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9d9a:	4007      	ands	r7, r0
  2c9d9c:	4650      	mov	r0, sl
  2c9d9e:	4378      	muls	r0, r7
  2c9da0:	e6ed      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9da2:	1c20      	adds	r0, r4, #0
  2c9da4:	1c29      	adds	r1, r5, #0
  2c9da6:	1c32      	adds	r2, r6, #0
  2c9da8:	f7ff feb2 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9dac:	4243      	negs	r3, r0
  2c9dae:	4158      	adcs	r0, r3
  2c9db0:	1c03      	adds	r3, r0, #0
  2c9db2:	4650      	mov	r0, sl
  2c9db4:	4358      	muls	r0, r3
  2c9db6:	e6e2      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9db8:	1c32      	adds	r2, r6, #0
  2c9dba:	1c20      	adds	r0, r4, #0
  2c9dbc:	1c29      	adds	r1, r5, #0
  2c9dbe:	f7ff fea7 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9dc2:	2201      	movs	r2, #1
  2c9dc4:	1c07      	adds	r7, r0, #0
  2c9dc6:	2e00      	cmp	r6, #0
  2c9dc8:	d102      	bne.n	2c9dd0 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x2c0>
  2c9dca:	1c02      	adds	r2, r0, #0
  2c9dcc:	1e53      	subs	r3, r2, #1
  2c9dce:	419a      	sbcs	r2, r3
  2c9dd0:	1c20      	adds	r0, r4, #0
  2c9dd2:	1c29      	adds	r1, r5, #0
  2c9dd4:	f7ff fe9c 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9dd8:	4307      	orrs	r7, r0
  2c9dda:	1e7b      	subs	r3, r7, #1
  2c9ddc:	419f      	sbcs	r7, r3
  2c9dde:	4650      	mov	r0, sl
  2c9de0:	4378      	muls	r0, r7
  2c9de2:	e6cc      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9de4:	1c32      	adds	r2, r6, #0
  2c9de6:	1c20      	adds	r0, r4, #0
  2c9de8:	1c29      	adds	r1, r5, #0
  2c9dea:	f7ff fe91 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9dee:	2201      	movs	r2, #1
  2c9df0:	1c07      	adds	r7, r0, #0
  2c9df2:	2e00      	cmp	r6, #0
  2c9df4:	d101      	bne.n	2c9dfa <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x2ea>
  2c9df6:	4242      	negs	r2, r0
  2c9df8:	4142      	adcs	r2, r0
  2c9dfa:	1c20      	adds	r0, r4, #0
  2c9dfc:	1c29      	adds	r1, r5, #0
  2c9dfe:	f7ff fe87 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c9e02:	1e7b      	subs	r3, r7, #1
  2c9e04:	419f      	sbcs	r7, r3
  2c9e06:	1e43      	subs	r3, r0, #1
  2c9e08:	4198      	sbcs	r0, r3
  2c9e0a:	4007      	ands	r7, r0
  2c9e0c:	4650      	mov	r0, sl
  2c9e0e:	4378      	muls	r0, r7
  2c9e10:	e6b5      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9e12:	3917      	subs	r1, #23
  2c9e14:	e6b1      	b.n	2c9b7a <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6a>
  2c9e16:	2803      	cmp	r0, #3
  2c9e18:	d016      	beq.n	2c9e48 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x338>
  2c9e1a:	2804      	cmp	r0, #4
  2c9e1c:	d000      	beq.n	2c9e20 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x310>
  2c9e1e:	e686      	b.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9e20:	682b      	ldr	r3, [r5, #0]
  2c9e22:	1c28      	adds	r0, r5, #0
  2c9e24:	6b1b      	ldr	r3, [r3, #48]
  2c9e26:	4798      	blx	r3
  2c9e28:	1c05      	adds	r5, r0, #0
  2c9e2a:	e680      	b.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9e2c:	f7b5 e9cc 	blx	27f1c8 <_stack+0x1ff1c8>
  2c9e30:	1c21      	adds	r1, r4, #0
  2c9e32:	f7b4 ef7e 	blx	27ed30 <_stack+0x1fed30>
  2c9e36:	4650      	mov	r0, sl
  2c9e38:	4348      	muls	r0, r1
  2c9e3a:	e6a0      	b.n	2c9b7e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x6e>
  2c9e3c:	682b      	ldr	r3, [r5, #0]
  2c9e3e:	1c28      	adds	r0, r5, #0
  2c9e40:	6a1b      	ldr	r3, [r3, #32]
  2c9e42:	4798      	blx	r3
  2c9e44:	1c05      	adds	r5, r0, #0
  2c9e46:	e672      	b.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9e48:	682b      	ldr	r3, [r5, #0]
  2c9e4a:	1c28      	adds	r0, r5, #0
  2c9e4c:	6a9b      	ldr	r3, [r3, #40]
  2c9e4e:	4798      	blx	r3
  2c9e50:	1c05      	adds	r5, r0, #0
  2c9e52:	e66c      	b.n	2c9b2e <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e>
  2c9e54:	003aa064 	.word	0x003aa064
  2c9e58:	fff46d54 	.word	0xfff46d54
