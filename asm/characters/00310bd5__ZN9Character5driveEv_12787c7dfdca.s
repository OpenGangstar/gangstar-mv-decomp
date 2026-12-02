/* _ZN9Character5driveEv
 * Character::drive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46256
 * Address: 0x00310bd5  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46256
 * Status: analysis listing
 */

00310bd4 <_ZN9Character5driveEv>:
  310bd4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  310bd6:	4a36      	ldr	r2, [pc, #216]	(310cb0 <_ZN9Character5driveEv+0xdc>)
  310bd8:	2301      	movs	r3, #1
  310bda:	25ab      	movs	r5, #171
  310bdc:	425b      	negs	r3, r3
  310bde:	00ed      	lsls	r5, r5, #3
  310be0:	5083      	str	r3, [r0, r2]
  310be2:	1c04      	adds	r4, r0, #0
  310be4:	5940      	ldr	r0, [r0, r5]
  310be6:	4f33      	ldr	r7, [pc, #204]	(310cb4 <_ZN9Character5driveEv+0xe0>)
  310be8:	6803      	ldr	r3, [r0, #0]
  310bea:	447f      	add	r7, pc
  310bec:	6fdb      	ldr	r3, [r3, #124]
  310bee:	4798      	blx	r3
  310bf0:	2800      	cmp	r0, #0
  310bf2:	d045      	beq.n	310c80 <_ZN9Character5driveEv+0xac>
  310bf4:	4e30      	ldr	r6, [pc, #192]	(310cb8 <_ZN9Character5driveEv+0xe4>)
  310bf6:	4b31      	ldr	r3, [pc, #196]	(310cbc <_ZN9Character5driveEv+0xe8>)
  310bf8:	1c20      	adds	r0, r4, #0
  310bfa:	59a2      	ldr	r2, [r4, r6]
  310bfc:	2100      	movs	r1, #0
  310bfe:	4013      	ands	r3, r2
  310c00:	51a3      	str	r3, [r4, r6]
  310c02:	23ce      	movs	r3, #206
  310c04:	2201      	movs	r2, #1
  310c06:	00db      	lsls	r3, r3, #3
  310c08:	50e2      	str	r2, [r4, r3]
  310c0a:	6823      	ldr	r3, [r4, #0]
  310c0c:	69db      	ldr	r3, [r3, #28]
  310c0e:	4798      	blx	r3
  310c10:	238c      	movs	r3, #140
  310c12:	00db      	lsls	r3, r3, #3
  310c14:	58e2      	ldr	r2, [r4, r3]
  310c16:	2102      	movs	r1, #2
  310c18:	5960      	ldr	r0, [r4, r5]
  310c1a:	438a      	bics	r2, r1
  310c1c:	50e2      	str	r2, [r4, r3]
  310c1e:	59a2      	ldr	r2, [r4, r6]
  310c20:	2380      	movs	r3, #128
  310c22:	00db      	lsls	r3, r3, #3
  310c24:	4313      	orrs	r3, r2
  310c26:	51a3      	str	r3, [r4, r6]
  310c28:	1c21      	adds	r1, r4, #0
  310c2a:	f035 fd35 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  310c2e:	1c20      	adds	r0, r4, #0
  310c30:	f7ff ffac 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  310c34:	6822      	ldr	r2, [r4, #0]
  310c36:	23a8      	movs	r3, #168
  310c38:	005b      	lsls	r3, r3, #1
  310c3a:	58d3      	ldr	r3, [r2, r3]
  310c3c:	1c20      	adds	r0, r4, #0
  310c3e:	4798      	blx	r3
  310c40:	5960      	ldr	r0, [r4, r5]
  310c42:	4b1f      	ldr	r3, [pc, #124]	(310cc0 <_ZN9Character5driveEv+0xec>)
  310c44:	5cc3      	ldrb	r3, [r0, r3]
  310c46:	2b00      	cmp	r3, #0
  310c48:	d116      	bne.n	310c78 <_ZN9Character5driveEv+0xa4>
  310c4a:	23a8      	movs	r3, #168
  310c4c:	009b      	lsls	r3, r3, #2
  310c4e:	58c2      	ldr	r2, [r0, r3]
  310c50:	23c0      	movs	r3, #192
  310c52:	005b      	lsls	r3, r3, #1
  310c54:	58c3      	ldr	r3, [r0, r3]
  310c56:	0099      	lsls	r1, r3, #2
  310c58:	d50a      	bpl.n	310c70 <_ZN9Character5driveEv+0x9c>
  310c5a:	1c20      	adds	r0, r4, #0
  310c5c:	f7ff ff96 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  310c60:	23ab      	movs	r3, #171
  310c62:	00db      	lsls	r3, r3, #3
  310c64:	58e0      	ldr	r0, [r4, r3]
  310c66:	f791 f81b 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  310c6a:	283e      	cmp	r0, #62
  310c6c:	d00a      	beq.n	310c84 <_ZN9Character5driveEv+0xb0>
  310c6e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  310c70:	23a7      	movs	r3, #167
  310c72:	009b      	lsls	r3, r3, #2
  310c74:	50c2      	str	r2, [r0, r3]
  310c76:	e7f0      	b.n	310c5a <_ZN9Character5driveEv+0x86>
  310c78:	f037 f8a4 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  310c7c:	5960      	ldr	r0, [r4, r5]
  310c7e:	e7e4      	b.n	310c4a <_ZN9Character5driveEv+0x76>
  310c80:	5160      	str	r0, [r4, r5]
  310c82:	e7f4      	b.n	310c6e <_ZN9Character5driveEv+0x9a>
  310c84:	4b0f      	ldr	r3, [pc, #60]	(310cc4 <_ZN9Character5driveEv+0xf0>)
  310c86:	58fb      	ldr	r3, [r7, r3]
  310c88:	681c      	ldr	r4, [r3, #0]
  310c8a:	4b0f      	ldr	r3, [pc, #60]	(310cc8 <_ZN9Character5driveEv+0xf4>)
  310c8c:	58fb      	ldr	r3, [r7, r3]
  310c8e:	6818      	ldr	r0, [r3, #0]
  310c90:	2390      	movs	r3, #144
  310c92:	6802      	ldr	r2, [r0, #0]
  310c94:	58d3      	ldr	r3, [r2, r3]
  310c96:	4798      	blx	r3
  310c98:	2301      	movs	r3, #1
  310c9a:	1c02      	adds	r2, r0, #0
  310c9c:	2104      	movs	r1, #4
  310c9e:	1c20      	adds	r0, r4, #0
  310ca0:	f7b7 f952 	bl	2c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>
  310ca4:	4b09      	ldr	r3, [pc, #36]	(310ccc <_ZN9Character5driveEv+0xf8>)
  310ca6:	2201      	movs	r2, #1
  310ca8:	58fb      	ldr	r3, [r7, r3]
  310caa:	701a      	strb	r2, [r3, #0]
  310cac:	e7df      	b.n	310c6e <_ZN9Character5driveEv+0x9a>
  310cae:	46c0      	nop			(mov r8, r8)
  310cb0:	0000043c 	.word	0x0000043c
  310cb4:	00362f9a 	.word	0x00362f9a
  310cb8:	00000584 	.word	0x00000584
  310cbc:	ffbfffff 	.word	0xffbfffff
  310cc0:	000003fb 	.word	0x000003fb
  310cc4:	00001224 	.word	0x00001224
  310cc8:	00002844 	.word	0x00002844
  310ccc:	0000084c 	.word	0x0000084c
