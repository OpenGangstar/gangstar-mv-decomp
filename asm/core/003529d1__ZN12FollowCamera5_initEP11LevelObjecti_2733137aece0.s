/* _ZN12FollowCamera5_initEP11LevelObjecti
 * FollowCamera::_init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48432
 * Address: 0x003529d1  Size: 0x2a8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48432
 * Status: analysis listing
 */

003529d0 <_ZN12FollowCamera5_initEP11LevelObjecti>:
  3529d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3529d2:	465f      	mov	r7, fp
  3529d4:	4656      	mov	r6, sl
  3529d6:	464d      	mov	r5, r9
  3529d8:	4644      	mov	r4, r8
  3529da:	b4f0      	push	{r4, r5, r6, r7}
  3529dc:	1c04      	adds	r4, r0, #0
  3529de:	b0a5      	sub	sp, #148
  3529e0:	1c17      	adds	r7, r2, #0
  3529e2:	2200      	movs	r2, #0
  3529e4:	4e9d      	ldr	r6, [pc, #628]	(352c5c <_ZN12FollowCamera5_initEP11LevelObjecti+0x28c>)
  3529e6:	f7fd fb45 	bl	350074 <_ZN6Camera4initEP11LevelObjecti>
  3529ea:	6861      	ldr	r1, [r4, #4]
  3529ec:	447e      	add	r6, pc
  3529ee:	2900      	cmp	r1, #0
  3529f0:	d100      	bne.n	3529f4 <_ZN12FollowCamera5_initEP11LevelObjecti+0x24>
  3529f2:	e096      	b.n	352b22 <_ZN12FollowCamera5_initEP11LevelObjecti+0x152>
  3529f4:	680b      	ldr	r3, [r1, #0]
  3529f6:	ad21      	add	r5, sp, #132
  3529f8:	1c28      	adds	r0, r5, #0
  3529fa:	6ddb      	ldr	r3, [r3, #92]
  3529fc:	4798      	blx	r3
  3529fe:	1c29      	adds	r1, r5, #0
  352a00:	1c20      	adds	r0, r4, #0
  352a02:	f7fd fac1 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  352a06:	6861      	ldr	r1, [r4, #4]
  352a08:	ad1e      	add	r5, sp, #120
  352a0a:	1c28      	adds	r0, r5, #0
  352a0c:	680b      	ldr	r3, [r1, #0]
  352a0e:	6ddb      	ldr	r3, [r3, #92]
  352a10:	4798      	blx	r3
  352a12:	1c29      	adds	r1, r5, #0
  352a14:	1c20      	adds	r0, r4, #0
  352a16:	f7fd fb19 	bl	35004c <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE>
  352a1a:	4991      	ldr	r1, [pc, #580]	(352c60 <_ZN12FollowCamera5_initEP11LevelObjecti+0x290>)
  352a1c:	6320      	str	r0, [r4, #48]
  352a1e:	69e0      	ldr	r0, [r4, #28]
  352a20:	f72c eadc 	blx	27efdc <_stack+0x1fefdc>
  352a24:	ad1b      	add	r5, sp, #108
  352a26:	2300      	movs	r3, #0
  352a28:	61e0      	str	r0, [r4, #28]
  352a2a:	931b      	str	r3, [sp, #108]
  352a2c:	606b      	str	r3, [r5, #4]
  352a2e:	60ab      	str	r3, [r5, #8]
  352a30:	2f05      	cmp	r7, #5
  352a32:	d800      	bhi.n	352a36 <_ZN12FollowCamera5_initEP11LevelObjecti+0x66>
  352a34:	e07c      	b.n	352b30 <_ZN12FollowCamera5_initEP11LevelObjecti+0x160>
  352a36:	6861      	ldr	r1, [r4, #4]
  352a38:	680b      	ldr	r3, [r1, #0]
  352a3a:	ae0c      	add	r6, sp, #48
  352a3c:	1c30      	adds	r0, r6, #0
  352a3e:	6ddb      	ldr	r3, [r3, #92]
  352a40:	4798      	blx	r3
  352a42:	6868      	ldr	r0, [r5, #4]
  352a44:	4987      	ldr	r1, [pc, #540]	(352c64 <_ZN12FollowCamera5_initEP11LevelObjecti+0x294>)
  352a46:	f72c eba2 	blx	27f18c <_stack+0x1ff18c>
  352a4a:	1c01      	adds	r1, r0, #0
  352a4c:	6870      	ldr	r0, [r6, #4]
  352a4e:	f72b ef2a 	blx	27e8a4 <_stack+0x1fe8a4>
  352a52:	4984      	ldr	r1, [pc, #528]	(352c64 <_ZN12FollowCamera5_initEP11LevelObjecti+0x294>)
  352a54:	1c07      	adds	r7, r0, #0
  352a56:	68a8      	ldr	r0, [r5, #8]
  352a58:	f72c eb98 	blx	27f18c <_stack+0x1ff18c>
  352a5c:	1c01      	adds	r1, r0, #0
  352a5e:	68b0      	ldr	r0, [r6, #8]
  352a60:	f72b ef20 	blx	27e8a4 <_stack+0x1fe8a4>
  352a64:	497f      	ldr	r1, [pc, #508]	(352c64 <_ZN12FollowCamera5_initEP11LevelObjecti+0x294>)
  352a66:	1c06      	adds	r6, r0, #0
  352a68:	981b      	ldr	r0, [sp, #108]
  352a6a:	f72c eb90 	blx	27f18c <_stack+0x1ff18c>
  352a6e:	1c01      	adds	r1, r0, #0
  352a70:	980c      	ldr	r0, [sp, #48]
  352a72:	f72b ef18 	blx	27e8a4 <_stack+0x1fe8a4>
  352a76:	ad09      	add	r5, sp, #36
  352a78:	1c29      	adds	r1, r5, #0
  352a7a:	9009      	str	r0, [sp, #36]
  352a7c:	1c20      	adds	r0, r4, #0
  352a7e:	606f      	str	r7, [r5, #4]
  352a80:	60ae      	str	r6, [r5, #8]
  352a82:	f7fd fa79 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  352a86:	6861      	ldr	r1, [r4, #4]
  352a88:	ad06      	add	r5, sp, #24
  352a8a:	1c28      	adds	r0, r5, #0
  352a8c:	680b      	ldr	r3, [r1, #0]
  352a8e:	6ddb      	ldr	r3, [r3, #92]
  352a90:	4798      	blx	r3
  352a92:	68a8      	ldr	r0, [r5, #8]
  352a94:	4974      	ldr	r1, [pc, #464]	(352c68 <_ZN12FollowCamera5_initEP11LevelObjecti+0x298>)
  352a96:	f72c eaa2 	blx	27efdc <_stack+0x1fefdc>
  352a9a:	6866      	ldr	r6, [r4, #4]
  352a9c:	6120      	str	r0, [r4, #16]
  352a9e:	2394      	movs	r3, #148
  352aa0:	6832      	ldr	r2, [r6, #0]
  352aa2:	005b      	lsls	r3, r3, #1
  352aa4:	ad03      	add	r5, sp, #12
  352aa6:	58d3      	ldr	r3, [r2, r3]
  352aa8:	1c28      	adds	r0, r5, #0
  352aaa:	1c21      	adds	r1, r4, #0
  352aac:	469b      	mov	fp, r3
  352aae:	6823      	ldr	r3, [r4, #0]
  352ab0:	695b      	ldr	r3, [r3, #20]
  352ab2:	4798      	blx	r3
  352ab4:	68af      	ldr	r7, [r5, #8]
  352ab6:	6868      	ldr	r0, [r5, #4]
  352ab8:	9903      	ldr	r1, [sp, #12]
  352aba:	2280      	movs	r2, #128
  352abc:	0612      	lsls	r2, r2, #24
  352abe:	4680      	mov	r8, r0
  352ac0:	4689      	mov	r9, r1
  352ac2:	1c38      	adds	r0, r7, #0
  352ac4:	2100      	movs	r1, #0
  352ac6:	4692      	mov	sl, r2
  352ac8:	f72c eb60 	blx	27f18c <_stack+0x1ff18c>
  352acc:	44c2      	add	sl, r8
  352ace:	1c01      	adds	r1, r0, #0
  352ad0:	4650      	mov	r0, sl
  352ad2:	f72c ea84 	blx	27efdc <_stack+0x1fefdc>
  352ad6:	2380      	movs	r3, #128
  352ad8:	061b      	lsls	r3, r3, #24
  352ada:	9000      	str	r0, [sp, #0]
  352adc:	2100      	movs	r1, #0
  352ade:	18f8      	adds	r0, r7, r3
  352ae0:	f72c eb54 	blx	27f18c <_stack+0x1ff18c>
  352ae4:	4649      	mov	r1, r9
  352ae6:	f72c ea7a 	blx	27efdc <_stack+0x1fefdc>
  352aea:	2180      	movs	r1, #128
  352aec:	466d      	mov	r5, sp
  352aee:	0609      	lsls	r1, r1, #24
  352af0:	6068      	str	r0, [r5, #4]
  352af2:	1c08      	adds	r0, r1, #0
  352af4:	4448      	add	r0, r9
  352af6:	2100      	movs	r1, #0
  352af8:	f72c eb48 	blx	27f18c <_stack+0x1ff18c>
  352afc:	2100      	movs	r1, #0
  352afe:	1c07      	adds	r7, r0, #0
  352b00:	4640      	mov	r0, r8
  352b02:	f72c eb44 	blx	27f18c <_stack+0x1ff18c>
  352b06:	1c01      	adds	r1, r0, #0
  352b08:	1c38      	adds	r0, r7, #0
  352b0a:	f72c ea68 	blx	27efdc <_stack+0x1fefdc>
  352b0e:	4669      	mov	r1, sp
  352b10:	60a8      	str	r0, [r5, #8]
  352b12:	1c30      	adds	r0, r6, #0
  352b14:	47d8      	blx	fp
  352b16:	6860      	ldr	r0, [r4, #4]
  352b18:	2394      	movs	r3, #148
  352b1a:	6802      	ldr	r2, [r0, #0]
  352b1c:	58d3      	ldr	r3, [r2, r3]
  352b1e:	4798      	blx	r3
  352b20:	6320      	str	r0, [r4, #48]
  352b22:	b025      	add	sp, #148
  352b24:	bc3c      	pop	{r2, r3, r4, r5}
  352b26:	4690      	mov	r8, r2
  352b28:	4699      	mov	r9, r3
  352b2a:	46a2      	mov	sl, r4
  352b2c:	46ab      	mov	fp, r5
  352b2e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  352b30:	4b4e      	ldr	r3, [pc, #312]	(352c6c <_ZN12FollowCamera5_initEP11LevelObjecti+0x29c>)
  352b32:	00bf      	lsls	r7, r7, #2
  352b34:	18f6      	adds	r6, r6, r3
  352b36:	59f3      	ldr	r3, [r6, r7]
  352b38:	199e      	adds	r6, r3, r6
  352b3a:	46b7      	mov	pc, r6
  352b3c:	6861      	ldr	r1, [r4, #4]
  352b3e:	23fe      	movs	r3, #254
  352b40:	009b      	lsls	r3, r3, #2
  352b42:	58c8      	ldr	r0, [r1, r3]
  352b44:	2280      	movs	r2, #128
  352b46:	23ff      	movs	r3, #255
  352b48:	0612      	lsls	r2, r2, #24
  352b4a:	009b      	lsls	r3, r3, #2
  352b4c:	1880      	adds	r0, r0, r2
  352b4e:	58ca      	ldr	r2, [r1, r3]
  352b50:	2380      	movs	r3, #128
  352b52:	061b      	lsls	r3, r3, #24
  352b54:	18d2      	adds	r2, r2, r3
  352b56:	23fd      	movs	r3, #253
  352b58:	009b      	lsls	r3, r3, #2
  352b5a:	58cb      	ldr	r3, [r1, r3]
  352b5c:	2680      	movs	r6, #128
  352b5e:	0636      	lsls	r6, r6, #24
  352b60:	199b      	adds	r3, r3, r6
  352b62:	931b      	str	r3, [sp, #108]
  352b64:	6068      	str	r0, [r5, #4]
  352b66:	60aa      	str	r2, [r5, #8]
  352b68:	e766      	b.n	352a38 <_ZN12FollowCamera5_initEP11LevelObjecti+0x68>
  352b6a:	6861      	ldr	r1, [r4, #4]
  352b6c:	ae0f      	add	r6, sp, #60
  352b6e:	1c30      	adds	r0, r6, #0
  352b70:	680b      	ldr	r3, [r1, #0]
  352b72:	6e5b      	ldr	r3, [r3, #100]
  352b74:	4798      	blx	r3
  352b76:	9b0f      	ldr	r3, [sp, #60]
  352b78:	931b      	str	r3, [sp, #108]
  352b7a:	6873      	ldr	r3, [r6, #4]
  352b7c:	6861      	ldr	r1, [r4, #4]
  352b7e:	606b      	str	r3, [r5, #4]
  352b80:	68b3      	ldr	r3, [r6, #8]
  352b82:	60ab      	str	r3, [r5, #8]
  352b84:	e758      	b.n	352a38 <_ZN12FollowCamera5_initEP11LevelObjecti+0x68>
  352b86:	6861      	ldr	r1, [r4, #4]
  352b88:	ae12      	add	r6, sp, #72
  352b8a:	1c30      	adds	r0, r6, #0
  352b8c:	680b      	ldr	r3, [r1, #0]
  352b8e:	6e5b      	ldr	r3, [r3, #100]
  352b90:	4798      	blx	r3
  352b92:	6872      	ldr	r2, [r6, #4]
  352b94:	68b3      	ldr	r3, [r6, #8]
  352b96:	2180      	movs	r1, #128
  352b98:	0609      	lsls	r1, r1, #24
  352b9a:	1852      	adds	r2, r2, r1
  352b9c:	185b      	adds	r3, r3, r1
  352b9e:	9912      	ldr	r1, [sp, #72]
  352ba0:	2680      	movs	r6, #128
  352ba2:	0636      	lsls	r6, r6, #24
  352ba4:	1989      	adds	r1, r1, r6
  352ba6:	911b      	str	r1, [sp, #108]
  352ba8:	606a      	str	r2, [r5, #4]
  352baa:	60ab      	str	r3, [r5, #8]
  352bac:	6861      	ldr	r1, [r4, #4]
  352bae:	e743      	b.n	352a38 <_ZN12FollowCamera5_initEP11LevelObjecti+0x68>
  352bb0:	6861      	ldr	r1, [r4, #4]
  352bb2:	ae15      	add	r6, sp, #84
  352bb4:	1c30      	adds	r0, r6, #0
  352bb6:	680b      	ldr	r3, [r1, #0]
  352bb8:	6e9b      	ldr	r3, [r3, #104]
  352bba:	4798      	blx	r3
  352bbc:	6872      	ldr	r2, [r6, #4]
  352bbe:	68b3      	ldr	r3, [r6, #8]
  352bc0:	9915      	ldr	r1, [sp, #84]
  352bc2:	2080      	movs	r0, #128
  352bc4:	0600      	lsls	r0, r0, #24
  352bc6:	1809      	adds	r1, r1, r0
  352bc8:	1812      	adds	r2, r2, r0
  352bca:	181b      	adds	r3, r3, r0
  352bcc:	911b      	str	r1, [sp, #108]
  352bce:	606a      	str	r2, [r5, #4]
  352bd0:	60ab      	str	r3, [r5, #8]
  352bd2:	6861      	ldr	r1, [r4, #4]
  352bd4:	e730      	b.n	352a38 <_ZN12FollowCamera5_initEP11LevelObjecti+0x68>
  352bd6:	6861      	ldr	r1, [r4, #4]
  352bd8:	ae18      	add	r6, sp, #96
  352bda:	1c30      	adds	r0, r6, #0
  352bdc:	680b      	ldr	r3, [r1, #0]
  352bde:	6e9b      	ldr	r3, [r3, #104]
  352be0:	4798      	blx	r3
  352be2:	9b18      	ldr	r3, [sp, #96]
  352be4:	e7c8      	b.n	352b78 <_ZN12FollowCamera5_initEP11LevelObjecti+0x1a8>
  352be6:	6863      	ldr	r3, [r4, #4]
  352be8:	22fe      	movs	r2, #254
  352bea:	0092      	lsls	r2, r2, #2
  352bec:	589a      	ldr	r2, [r3, r2]
  352bee:	2080      	movs	r0, #128
  352bf0:	0600      	lsls	r0, r0, #24
  352bf2:	4690      	mov	r8, r2
  352bf4:	22fd      	movs	r2, #253
  352bf6:	0092      	lsls	r2, r2, #2
  352bf8:	589f      	ldr	r7, [r3, r2]
  352bfa:	4a1d      	ldr	r2, [pc, #116]	(352c70 <_ZN12FollowCamera5_initEP11LevelObjecti+0x2a0>)
  352bfc:	1838      	adds	r0, r7, r0
  352bfe:	5c9a      	ldrb	r2, [r3, r2]
  352c00:	1c07      	adds	r7, r0, #0
  352c02:	2a00      	cmp	r2, #0
  352c04:	d125      	bne.n	352c52 <_ZN12FollowCamera5_initEP11LevelObjecti+0x282>
  352c06:	26fe      	movs	r6, #254
  352c08:	2100      	movs	r1, #0
  352c0a:	05b6      	lsls	r6, r6, #22
  352c0c:	22ff      	movs	r2, #255
  352c0e:	0092      	lsls	r2, r2, #2
  352c10:	5898      	ldr	r0, [r3, r2]
  352c12:	2280      	movs	r2, #128
  352c14:	0612      	lsls	r2, r2, #24
  352c16:	1880      	adds	r0, r0, r2
  352c18:	f72c e9e0 	blx	27efdc <_stack+0x1fefdc>
  352c1c:	4641      	mov	r1, r8
  352c1e:	4682      	mov	sl, r0
  352c20:	1c30      	adds	r0, r6, #0
  352c22:	f72c eab4 	blx	27f18c <_stack+0x1ff18c>
  352c26:	1c01      	adds	r1, r0, #0
  352c28:	1c38      	adds	r0, r7, #0
  352c2a:	f72c e9d8 	blx	27efdc <_stack+0x1fefdc>
  352c2e:	1c39      	adds	r1, r7, #0
  352c30:	901b      	str	r0, [sp, #108]
  352c32:	1c30      	adds	r0, r6, #0
  352c34:	f72c eaaa 	blx	27f18c <_stack+0x1ff18c>
  352c38:	2380      	movs	r3, #128
  352c3a:	061b      	lsls	r3, r3, #24
  352c3c:	1c19      	adds	r1, r3, #0
  352c3e:	4441      	add	r1, r8
  352c40:	f72c e9cc 	blx	27efdc <_stack+0x1fefdc>
  352c44:	4656      	mov	r6, sl
  352c46:	6068      	str	r0, [r5, #4]
  352c48:	1c28      	adds	r0, r5, #0
  352c4a:	60ae      	str	r6, [r5, #8]
  352c4c:	f73d f914 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  352c50:	e6f1      	b.n	352a36 <_ZN12FollowCamera5_initEP11LevelObjecti+0x66>
  352c52:	2180      	movs	r1, #128
  352c54:	0609      	lsls	r1, r1, #24
  352c56:	4e07      	ldr	r6, [pc, #28]	(352c74 <_ZN12FollowCamera5_initEP11LevelObjecti+0x2a4>)
  352c58:	e7d8      	b.n	352c0c <_ZN12FollowCamera5_initEP11LevelObjecti+0x23c>
  352c5a:	46c0      	nop			(mov r8, r8)
  352c5c:	00321198 	.word	0x00321198
  352c60:	43340000 	.word	0x43340000
  352c64:	43e10000 	.word	0x43e10000
  352c68:	437a0000 	.word	0x437a0000
  352c6c:	fff4f13c 	.word	0xfff4f13c
  352c70:	000003d6 	.word	0x000003d6
  352c74:	bf800000 	.word	0xbf800000
