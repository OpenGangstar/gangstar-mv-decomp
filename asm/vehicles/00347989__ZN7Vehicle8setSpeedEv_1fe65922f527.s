/* _ZN7Vehicle8setSpeedEv
 * Vehicle::setSpeed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56095
 * Address: 0x00347989  Size: 0x3d4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56095
 * Status: analysis listing
 */

00347988 <_ZN7Vehicle8setSpeedEv>:
  347988:	b5f0      	push	{r4, r5, r6, r7, lr}
  34798a:	465f      	mov	r7, fp
  34798c:	4656      	mov	r6, sl
  34798e:	464d      	mov	r5, r9
  347990:	4644      	mov	r4, r8
  347992:	b4f0      	push	{r4, r5, r6, r7}
  347994:	4ba3      	ldr	r3, [pc, #652]	(347c24 <_ZN7Vehicle8setSpeedEv+0x29c>)
  347996:	4da4      	ldr	r5, [pc, #656]	(347c28 <_ZN7Vehicle8setSpeedEv+0x2a0>)
  347998:	b091      	sub	sp, #68
  34799a:	5cc3      	ldrb	r3, [r0, r3]
  34799c:	447d      	add	r5, pc
  34799e:	1c04      	adds	r4, r0, #0
  3479a0:	2b00      	cmp	r3, #0
  3479a2:	d000      	beq.n	3479a6 <_ZN7Vehicle8setSpeedEv+0x1e>
  3479a4:	e133      	b.n	347c0e <_ZN7Vehicle8setSpeedEv+0x286>
  3479a6:	6983      	ldr	r3, [r0, #24]
  3479a8:	49a0      	ldr	r1, [pc, #640]	(347c2c <_ZN7Vehicle8setSpeedEv+0x2a4>)
  3479aa:	6b1b      	ldr	r3, [r3, #48]
  3479ac:	586a      	ldr	r2, [r5, r1]
  3479ae:	4688      	mov	r8, r1
  3479b0:	8858      	ldrh	r0, [r3, #2]
  3479b2:	2103      	movs	r1, #3
  3479b4:	881e      	ldrh	r6, [r3, #0]
  3479b6:	6817      	ldr	r7, [r2, #0]
  3479b8:	f737 eb52 	blx	27f060 <_stack+0x1ff060>
  3479bc:	00b6      	lsls	r6, r6, #2
  3479be:	59f3      	ldr	r3, [r6, r7]
  3479c0:	0400      	lsls	r0, r0, #16
  3479c2:	0c00      	lsrs	r0, r0, #16
  3479c4:	5c1b      	ldrb	r3, [r3, r0]
  3479c6:	099b      	lsrs	r3, r3, #6
  3479c8:	9303      	str	r3, [sp, #12]
  3479ca:	2b00      	cmp	r3, #0
  3479cc:	d100      	bne.n	3479d0 <_ZN7Vehicle8setSpeedEv+0x48>
  3479ce:	e125      	b.n	347c1c <_ZN7Vehicle8setSpeedEv+0x294>
  3479d0:	6823      	ldr	r3, [r4, #0]
  3479d2:	af0d      	add	r7, sp, #52
  3479d4:	1c38      	adds	r0, r7, #0
  3479d6:	6e9b      	ldr	r3, [r3, #104]
  3479d8:	1c21      	adds	r1, r4, #0
  3479da:	4798      	blx	r3
  3479dc:	2388      	movs	r3, #136
  3479de:	005b      	lsls	r3, r3, #1
  3479e0:	58e3      	ldr	r3, [r4, r3]
  3479e2:	2b06      	cmp	r3, #6
  3479e4:	d010      	beq.n	347a08 <_ZN7Vehicle8setSpeedEv+0x80>
  3479e6:	2000      	movs	r0, #0
  3479e8:	f7fe fd78 	bl	3464dc <_ZN7Vehicle20getSpawnInitialSpeedEi>
  3479ec:	23c0      	movs	r3, #192
  3479ee:	005b      	lsls	r3, r3, #1
  3479f0:	58e3      	ldr	r3, [r4, r3]
  3479f2:	1c06      	adds	r6, r0, #0
  3479f4:	0099      	lsls	r1, r3, #2
  3479f6:	d400      	bmi.n	3479fa <_ZN7Vehicle8setSpeedEv+0x72>
  3479f8:	e1a7      	b.n	347d4a <_ZN7Vehicle8setSpeedEv+0x3c2>
  3479fa:	23a7      	movs	r3, #167
  3479fc:	009b      	lsls	r3, r3, #2
  3479fe:	58e6      	ldr	r6, [r4, r3]
  347a00:	23f5      	movs	r3, #245
  347a02:	009b      	lsls	r3, r3, #2
  347a04:	50e6      	str	r6, [r4, r3]
  347a06:	e003      	b.n	347a10 <_ZN7Vehicle8setSpeedEv+0x88>
  347a08:	23f5      	movs	r3, #245
  347a0a:	009b      	lsls	r3, r3, #2
  347a0c:	2600      	movs	r6, #0
  347a0e:	50e6      	str	r6, [r4, r3]
  347a10:	990d      	ldr	r1, [sp, #52]
  347a12:	1c30      	adds	r0, r6, #0
  347a14:	f737 ebba 	blx	27f18c <_stack+0x1ff18c>
  347a18:	6879      	ldr	r1, [r7, #4]
  347a1a:	4682      	mov	sl, r0
  347a1c:	1c30      	adds	r0, r6, #0
  347a1e:	f737 ebb6 	blx	27f18c <_stack+0x1ff18c>
  347a22:	2394      	movs	r3, #148
  347a24:	009b      	lsls	r3, r3, #2
  347a26:	58e2      	ldr	r2, [r4, r3]
  347a28:	4651      	mov	r1, sl
  347a2a:	6411      	str	r1, [r2, #64]
  347a2c:	6450      	str	r0, [r2, #68]
  347a2e:	58e3      	ldr	r3, [r4, r3]
  347a30:	6c19      	ldr	r1, [r3, #64]
  347a32:	6c5a      	ldr	r2, [r3, #68]
  347a34:	239a      	movs	r3, #154
  347a36:	005b      	lsls	r3, r3, #1
  347a38:	50e1      	str	r1, [r4, r3]
  347a3a:	239c      	movs	r3, #156
  347a3c:	005b      	lsls	r3, r3, #1
  347a3e:	50e2      	str	r2, [r4, r3]
  347a40:	69a3      	ldr	r3, [r4, #24]
  347a42:	2b00      	cmp	r3, #0
  347a44:	d100      	bne.n	347a48 <_ZN7Vehicle8setSpeedEv+0xc0>
  347a46:	e0e2      	b.n	347c0e <_ZN7Vehicle8setSpeedEv+0x286>
  347a48:	6b1b      	ldr	r3, [r3, #48]
  347a4a:	4642      	mov	r2, r8
  347a4c:	2103      	movs	r1, #3
  347a4e:	881f      	ldrh	r7, [r3, #0]
  347a50:	885b      	ldrh	r3, [r3, #2]
  347a52:	00bf      	lsls	r7, r7, #2
  347a54:	469a      	mov	sl, r3
  347a56:	58ab      	ldr	r3, [r5, r2]
  347a58:	4650      	mov	r0, sl
  347a5a:	681e      	ldr	r6, [r3, #0]
  347a5c:	f737 eb00 	blx	27f060 <_stack+0x1ff060>
  347a60:	59f3      	ldr	r3, [r6, r7]
  347a62:	0400      	lsls	r0, r0, #16
  347a64:	0c00      	lsrs	r0, r0, #16
  347a66:	5c18      	ldrb	r0, [r3, r0]
  347a68:	2303      	movs	r3, #3
  347a6a:	1102      	asrs	r2, r0, #4
  347a6c:	401a      	ands	r2, r3
  347a6e:	4690      	mov	r8, r2
  347a70:	d100      	bne.n	347a74 <_ZN7Vehicle8setSpeedEv+0xec>
  347a72:	e0e3      	b.n	347c3c <_ZN7Vehicle8setSpeedEv+0x2b4>
  347a74:	4640      	mov	r0, r8
  347a76:	2103      	movs	r1, #3
  347a78:	f737 e95a 	blx	27ed30 <_stack+0x1fed30>
  347a7c:	ae0a      	add	r6, sp, #40
  347a7e:	2300      	movs	r3, #0
  347a80:	930a      	str	r3, [sp, #40]
  347a82:	6073      	str	r3, [r6, #4]
  347a84:	60b3      	str	r3, [r6, #8]
  347a86:	4643      	mov	r3, r8
  347a88:	4689      	mov	r9, r1
  347a8a:	2b00      	cmp	r3, #0
  347a8c:	d100      	bne.n	347a90 <_ZN7Vehicle8setSpeedEv+0x108>
  347a8e:	e0e6      	b.n	347c5e <_ZN7Vehicle8setSpeedEv+0x2d6>
  347a90:	4b67      	ldr	r3, [pc, #412]	(347c30 <_ZN7Vehicle8setSpeedEv+0x2a8>)
  347a92:	4648      	mov	r0, r9
  347a94:	3001      	adds	r0, #1
  347a96:	58eb      	ldr	r3, [r5, r3]
  347a98:	4698      	mov	r8, r3
  347a9a:	4b66      	ldr	r3, [pc, #408]	(347c34 <_ZN7Vehicle8setSpeedEv+0x2ac>)
  347a9c:	58ed      	ldr	r5, [r5, r3]
  347a9e:	682b      	ldr	r3, [r5, #0]
  347aa0:	59db      	ldr	r3, [r3, r7]
  347aa2:	9302      	str	r3, [sp, #8]
  347aa4:	9a02      	ldr	r2, [sp, #8]
  347aa6:	464b      	mov	r3, r9
  347aa8:	4453      	add	r3, sl
  347aaa:	005b      	lsls	r3, r3, #1
  347aac:	5a9b      	ldrh	r3, [r3, r2]
  347aae:	005a      	lsls	r2, r3, #1
  347ab0:	18d3      	adds	r3, r2, r3
  347ab2:	4642      	mov	r2, r8
  347ab4:	6811      	ldr	r1, [r2, #0]
  347ab6:	005b      	lsls	r3, r3, #1
  347ab8:	18c9      	adds	r1, r1, r3
  347aba:	468b      	mov	fp, r1
  347abc:	2103      	movs	r1, #3
  347abe:	f737 e938 	blx	27ed30 <_stack+0x1fed30>
  347ac2:	9a02      	ldr	r2, [sp, #8]
  347ac4:	4451      	add	r1, sl
  347ac6:	0049      	lsls	r1, r1, #1
  347ac8:	5a53      	ldrh	r3, [r2, r1]
  347aca:	4689      	mov	r9, r1
  347acc:	005a      	lsls	r2, r3, #1
  347ace:	18d3      	adds	r3, r2, r3
  347ad0:	4642      	mov	r2, r8
  347ad2:	6811      	ldr	r1, [r2, #0]
  347ad4:	005b      	lsls	r3, r3, #1
  347ad6:	18c9      	adds	r1, r1, r3
  347ad8:	465b      	mov	r3, fp
  347ada:	468a      	mov	sl, r1
  347adc:	2102      	movs	r1, #2
  347ade:	5e58      	ldrsh	r0, [r3, r1]
  347ae0:	0080      	lsls	r0, r0, #2
  347ae2:	f737 e956 	blx	27ed90 <_stack+0x1fed90>
  347ae6:	4652      	mov	r2, sl
  347ae8:	9001      	str	r0, [sp, #4]
  347aea:	2302      	movs	r3, #2
  347aec:	5ed0      	ldrsh	r0, [r2, r3]
  347aee:	0080      	lsls	r0, r0, #2
  347af0:	f737 e94e 	blx	27ed90 <_stack+0x1fed90>
  347af4:	1c01      	adds	r1, r0, #0
  347af6:	9801      	ldr	r0, [sp, #4]
  347af8:	f736 eed4 	blx	27e8a4 <_stack+0x1fe8a4>
  347afc:	4659      	mov	r1, fp
  347afe:	9001      	str	r0, [sp, #4]
  347b00:	2204      	movs	r2, #4
  347b02:	5e88      	ldrsh	r0, [r1, r2]
  347b04:	f737 e944 	blx	27ed90 <_stack+0x1fed90>
  347b08:	4653      	mov	r3, sl
  347b0a:	9002      	str	r0, [sp, #8]
  347b0c:	2104      	movs	r1, #4
  347b0e:	5e58      	ldrsh	r0, [r3, r1]
  347b10:	f737 e93e 	blx	27ed90 <_stack+0x1fed90>
  347b14:	1c01      	adds	r1, r0, #0
  347b16:	9802      	ldr	r0, [sp, #8]
  347b18:	f736 eec4 	blx	27e8a4 <_stack+0x1fe8a4>
  347b1c:	465a      	mov	r2, fp
  347b1e:	9002      	str	r0, [sp, #8]
  347b20:	2300      	movs	r3, #0
  347b22:	5ed0      	ldrsh	r0, [r2, r3]
  347b24:	0080      	lsls	r0, r0, #2
  347b26:	f737 e934 	blx	27ed90 <_stack+0x1fed90>
  347b2a:	4651      	mov	r1, sl
  347b2c:	4683      	mov	fp, r0
  347b2e:	2200      	movs	r2, #0
  347b30:	5e88      	ldrsh	r0, [r1, r2]
  347b32:	0080      	lsls	r0, r0, #2
  347b34:	f737 e92c 	blx	27ed90 <_stack+0x1fed90>
  347b38:	1c01      	adds	r1, r0, #0
  347b3a:	4658      	mov	r0, fp
  347b3c:	f736 eeb2 	blx	27e8a4 <_stack+0x1fe8a4>
  347b40:	9b01      	ldr	r3, [sp, #4]
  347b42:	9902      	ldr	r1, [sp, #8]
  347b44:	aa07      	add	r2, sp, #28
  347b46:	6073      	str	r3, [r6, #4]
  347b48:	60b1      	str	r1, [r6, #8]
  347b4a:	6823      	ldr	r3, [r4, #0]
  347b4c:	900a      	str	r0, [sp, #40]
  347b4e:	1c21      	adds	r1, r4, #0
  347b50:	1c10      	adds	r0, r2, #0
  347b52:	6ddb      	ldr	r3, [r3, #92]
  347b54:	4692      	mov	sl, r2
  347b56:	4798      	blx	r3
  347b58:	682b      	ldr	r3, [r5, #0]
  347b5a:	4649      	mov	r1, r9
  347b5c:	4642      	mov	r2, r8
  347b5e:	59db      	ldr	r3, [r3, r7]
  347b60:	5a5b      	ldrh	r3, [r3, r1]
  347b62:	005d      	lsls	r5, r3, #1
  347b64:	18eb      	adds	r3, r5, r3
  347b66:	6815      	ldr	r5, [r2, #0]
  347b68:	005b      	lsls	r3, r3, #1
  347b6a:	18ed      	adds	r5, r5, r3
  347b6c:	2300      	movs	r3, #0
  347b6e:	5ee8      	ldrsh	r0, [r5, r3]
  347b70:	0080      	lsls	r0, r0, #2
  347b72:	f737 e90e 	blx	27ed90 <_stack+0x1fed90>
  347b76:	1c01      	adds	r1, r0, #0
  347b78:	9807      	ldr	r0, [sp, #28]
  347b7a:	f736 ee94 	blx	27e8a4 <_stack+0x1fe8a4>
  347b7e:	4681      	mov	r9, r0
  347b80:	2102      	movs	r1, #2
  347b82:	5e68      	ldrsh	r0, [r5, r1]
  347b84:	0080      	lsls	r0, r0, #2
  347b86:	f737 e904 	blx	27ed90 <_stack+0x1fed90>
  347b8a:	4652      	mov	r2, sl
  347b8c:	1c01      	adds	r1, r0, #0
  347b8e:	6850      	ldr	r0, [r2, #4]
  347b90:	f736 ee88 	blx	27e8a4 <_stack+0x1fe8a4>
  347b94:	4683      	mov	fp, r0
  347b96:	2304      	movs	r3, #4
  347b98:	5ee8      	ldrsh	r0, [r5, r3]
  347b9a:	f737 e8fa 	blx	27ed90 <_stack+0x1fed90>
  347b9e:	4652      	mov	r2, sl
  347ba0:	1c01      	adds	r1, r0, #0
  347ba2:	6890      	ldr	r0, [r2, #8]
  347ba4:	f736 ee7e 	blx	27e8a4 <_stack+0x1fe8a4>
  347ba8:	4680      	mov	r8, r0
  347baa:	1c30      	adds	r0, r6, #0
  347bac:	f748 f964 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  347bb0:	69a3      	ldr	r3, [r4, #24]
  347bb2:	990a      	ldr	r1, [sp, #40]
  347bb4:	4648      	mov	r0, r9
  347bb6:	6b1f      	ldr	r7, [r3, #48]
  347bb8:	f737 eae8 	blx	27f18c <_stack+0x1ff18c>
  347bbc:	6871      	ldr	r1, [r6, #4]
  347bbe:	1c05      	adds	r5, r0, #0
  347bc0:	4658      	mov	r0, fp
  347bc2:	f737 eae4 	blx	27f18c <_stack+0x1ff18c>
  347bc6:	1c01      	adds	r1, r0, #0
  347bc8:	1c28      	adds	r0, r5, #0
  347bca:	f737 ea08 	blx	27efdc <_stack+0x1fefdc>
  347bce:	68b1      	ldr	r1, [r6, #8]
  347bd0:	1c05      	adds	r5, r0, #0
  347bd2:	4640      	mov	r0, r8
  347bd4:	f737 eada 	blx	27f18c <_stack+0x1ff18c>
  347bd8:	1c01      	adds	r1, r0, #0
  347bda:	1c28      	adds	r0, r5, #0
  347bdc:	f737 e9fe 	blx	27efdc <_stack+0x1fefdc>
  347be0:	4915      	ldr	r1, [pc, #84]	(347c38 <_ZN7Vehicle8setSpeedEv+0x2b0>)
  347be2:	f737 ea68 	blx	27f0b4 <_stack+0x1ff0b4>
  347be6:	21fe      	movs	r1, #254
  347be8:	0589      	lsls	r1, r1, #22
  347bea:	f737 e9f8 	blx	27efdc <_stack+0x1fefdc>
  347bee:	f02f e91e 	blx	376e2c <__aeabi_f2uiz>
  347bf2:	2356      	movs	r3, #86
  347bf4:	52f8      	strh	r0, [r7, r3]
  347bf6:	69a2      	ldr	r2, [r4, #24]
  347bf8:	6b12      	ldr	r2, [r2, #48]
  347bfa:	5ad3      	ldrh	r3, [r2, r3]
  347bfc:	2b00      	cmp	r3, #0
  347bfe:	d100      	bne.n	347c02 <_ZN7Vehicle8setSpeedEv+0x27a>
  347c00:	2301      	movs	r3, #1
  347c02:	9903      	ldr	r1, [sp, #12]
  347c04:	428b      	cmp	r3, r1
  347c06:	dd00      	ble.n	347c0a <_ZN7Vehicle8setSpeedEv+0x282>
  347c08:	1c0b      	adds	r3, r1, #0
  347c0a:	2156      	movs	r1, #86
  347c0c:	5253      	strh	r3, [r2, r1]
  347c0e:	b011      	add	sp, #68
  347c10:	bc3c      	pop	{r2, r3, r4, r5}
  347c12:	4690      	mov	r8, r2
  347c14:	4699      	mov	r9, r3
  347c16:	46a2      	mov	sl, r4
  347c18:	46ab      	mov	fp, r5
  347c1a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  347c1c:	2201      	movs	r2, #1
  347c1e:	9203      	str	r2, [sp, #12]
  347c20:	e6d6      	b.n	3479d0 <_ZN7Vehicle8setSpeedEv+0x48>
  347c22:	46c0      	nop			(mov r8, r8)
  347c24:	000003fb 	.word	0x000003fb
  347c28:	0032c1e8 	.word	0x0032c1e8
  347c2c:	00001f88 	.word	0x00001f88
  347c30:	0000250c 	.word	0x0000250c
  347c34:	000024c4 	.word	0x000024c4
  347c38:	43fa0000 	.word	0x43fa0000
  347c3c:	4018      	ands	r0, r3
  347c3e:	3001      	adds	r0, #1
  347c40:	2103      	movs	r1, #3
  347c42:	f737 e876 	blx	27ed30 <_stack+0x1fed30>
  347c46:	4689      	mov	r9, r1
  347c48:	2900      	cmp	r1, #0
  347c4a:	dbe0      	blt.n	347c0e <_ZN7Vehicle8setSpeedEv+0x286>
  347c4c:	2300      	movs	r3, #0
  347c4e:	ae0a      	add	r6, sp, #40
  347c50:	930a      	str	r3, [sp, #40]
  347c52:	6073      	str	r3, [r6, #4]
  347c54:	60b3      	str	r3, [r6, #8]
  347c56:	4643      	mov	r3, r8
  347c58:	2b00      	cmp	r3, #0
  347c5a:	d000      	beq.n	347c5e <_ZN7Vehicle8setSpeedEv+0x2d6>
  347c5c:	e718      	b.n	347a90 <_ZN7Vehicle8setSpeedEv+0x108>
  347c5e:	4b3d      	ldr	r3, [pc, #244]	(347d54 <_ZN7Vehicle8setSpeedEv+0x3cc>)
  347c60:	4648      	mov	r0, r9
  347c62:	3001      	adds	r0, #1
  347c64:	58eb      	ldr	r3, [r5, r3]
  347c66:	2103      	movs	r1, #3
  347c68:	4698      	mov	r8, r3
  347c6a:	4b3b      	ldr	r3, [pc, #236]	(347d58 <_ZN7Vehicle8setSpeedEv+0x3d0>)
  347c6c:	58ed      	ldr	r5, [r5, r3]
  347c6e:	682b      	ldr	r3, [r5, #0]
  347c70:	59db      	ldr	r3, [r3, r7]
  347c72:	9302      	str	r3, [sp, #8]
  347c74:	f737 e85c 	blx	27ed30 <_stack+0x1fed30>
  347c78:	9a02      	ldr	r2, [sp, #8]
  347c7a:	4451      	add	r1, sl
  347c7c:	0049      	lsls	r1, r1, #1
  347c7e:	5a8b      	ldrh	r3, [r1, r2]
  347c80:	005a      	lsls	r2, r3, #1
  347c82:	18d3      	adds	r3, r2, r3
  347c84:	4642      	mov	r2, r8
  347c86:	6811      	ldr	r1, [r2, #0]
  347c88:	005b      	lsls	r3, r3, #1
  347c8a:	9a02      	ldr	r2, [sp, #8]
  347c8c:	18c9      	adds	r1, r1, r3
  347c8e:	464b      	mov	r3, r9
  347c90:	4453      	add	r3, sl
  347c92:	005b      	lsls	r3, r3, #1
  347c94:	4699      	mov	r9, r3
  347c96:	5ad3      	ldrh	r3, [r2, r3]
  347c98:	468b      	mov	fp, r1
  347c9a:	005a      	lsls	r2, r3, #1
  347c9c:	18d3      	adds	r3, r2, r3
  347c9e:	4642      	mov	r2, r8
  347ca0:	6811      	ldr	r1, [r2, #0]
  347ca2:	005b      	lsls	r3, r3, #1
  347ca4:	18c9      	adds	r1, r1, r3
  347ca6:	465b      	mov	r3, fp
  347ca8:	468a      	mov	sl, r1
  347caa:	2102      	movs	r1, #2
  347cac:	5e58      	ldrsh	r0, [r3, r1]
  347cae:	0080      	lsls	r0, r0, #2
  347cb0:	f737 e86e 	blx	27ed90 <_stack+0x1fed90>
  347cb4:	4652      	mov	r2, sl
  347cb6:	9001      	str	r0, [sp, #4]
  347cb8:	2302      	movs	r3, #2
  347cba:	5ed0      	ldrsh	r0, [r2, r3]
  347cbc:	0080      	lsls	r0, r0, #2
  347cbe:	f737 e868 	blx	27ed90 <_stack+0x1fed90>
  347cc2:	1c01      	adds	r1, r0, #0
  347cc4:	9801      	ldr	r0, [sp, #4]
  347cc6:	f736 edee 	blx	27e8a4 <_stack+0x1fe8a4>
  347cca:	4659      	mov	r1, fp
  347ccc:	9001      	str	r0, [sp, #4]
  347cce:	2204      	movs	r2, #4
  347cd0:	5e88      	ldrsh	r0, [r1, r2]
  347cd2:	f737 e85e 	blx	27ed90 <_stack+0x1fed90>
  347cd6:	4653      	mov	r3, sl
  347cd8:	9002      	str	r0, [sp, #8]
  347cda:	2104      	movs	r1, #4
  347cdc:	5e58      	ldrsh	r0, [r3, r1]
  347cde:	f737 e858 	blx	27ed90 <_stack+0x1fed90>
  347ce2:	1c01      	adds	r1, r0, #0
  347ce4:	9802      	ldr	r0, [sp, #8]
  347ce6:	f736 edde 	blx	27e8a4 <_stack+0x1fe8a4>
  347cea:	465a      	mov	r2, fp
  347cec:	9002      	str	r0, [sp, #8]
  347cee:	2300      	movs	r3, #0
  347cf0:	5ed0      	ldrsh	r0, [r2, r3]
  347cf2:	0080      	lsls	r0, r0, #2
  347cf4:	f737 e84c 	blx	27ed90 <_stack+0x1fed90>
  347cf8:	4651      	mov	r1, sl
  347cfa:	4683      	mov	fp, r0
  347cfc:	2200      	movs	r2, #0
  347cfe:	5e88      	ldrsh	r0, [r1, r2]
  347d00:	0080      	lsls	r0, r0, #2
  347d02:	f737 e846 	blx	27ed90 <_stack+0x1fed90>
  347d06:	1c01      	adds	r1, r0, #0
  347d08:	4658      	mov	r0, fp
  347d0a:	f736 edcc 	blx	27e8a4 <_stack+0x1fe8a4>
  347d0e:	9b01      	ldr	r3, [sp, #4]
  347d10:	9902      	ldr	r1, [sp, #8]
  347d12:	aa04      	add	r2, sp, #16
  347d14:	6073      	str	r3, [r6, #4]
  347d16:	60b1      	str	r1, [r6, #8]
  347d18:	6823      	ldr	r3, [r4, #0]
  347d1a:	900a      	str	r0, [sp, #40]
  347d1c:	1c21      	adds	r1, r4, #0
  347d1e:	1c10      	adds	r0, r2, #0
  347d20:	6ddb      	ldr	r3, [r3, #92]
  347d22:	4692      	mov	sl, r2
  347d24:	4798      	blx	r3
  347d26:	682b      	ldr	r3, [r5, #0]
  347d28:	4649      	mov	r1, r9
  347d2a:	4642      	mov	r2, r8
  347d2c:	59db      	ldr	r3, [r3, r7]
  347d2e:	5a5b      	ldrh	r3, [r3, r1]
  347d30:	005d      	lsls	r5, r3, #1
  347d32:	18eb      	adds	r3, r5, r3
  347d34:	6815      	ldr	r5, [r2, #0]
  347d36:	005b      	lsls	r3, r3, #1
  347d38:	18ed      	adds	r5, r5, r3
  347d3a:	2300      	movs	r3, #0
  347d3c:	5ee8      	ldrsh	r0, [r5, r3]
  347d3e:	0080      	lsls	r0, r0, #2
  347d40:	f737 e826 	blx	27ed90 <_stack+0x1fed90>
  347d44:	1c01      	adds	r1, r0, #0
  347d46:	9804      	ldr	r0, [sp, #16]
  347d48:	e717      	b.n	347b7a <_ZN7Vehicle8setSpeedEv+0x1f2>
  347d4a:	23a7      	movs	r3, #167
  347d4c:	009b      	lsls	r3, r3, #2
  347d4e:	50e0      	str	r0, [r4, r3]
  347d50:	e656      	b.n	347a00 <_ZN7Vehicle8setSpeedEv+0x78>
  347d52:	46c0      	nop			(mov r8, r8)
  347d54:	0000250c 	.word	0x0000250c
  347d58:	000024c4 	.word	0x000024c4
