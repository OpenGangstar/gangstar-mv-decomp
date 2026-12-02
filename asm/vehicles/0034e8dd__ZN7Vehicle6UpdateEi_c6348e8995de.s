/* _ZN7Vehicle6UpdateEi
 * Vehicle::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50651
 * Address: 0x0034e8dd  Size: 0x818
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50651
 * Status: analysis listing
 */

0034e8dc <_ZN7Vehicle6UpdateEi>:
  34e8dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  34e8de:	465f      	mov	r7, fp
  34e8e0:	4656      	mov	r6, sl
  34e8e2:	464d      	mov	r5, r9
  34e8e4:	4644      	mov	r4, r8
  34e8e6:	b4f0      	push	{r4, r5, r6, r7}
  34e8e8:	4b3e      	ldr	r3, [pc, #248]	(34e9e4 <_ZN7Vehicle6UpdateEi+0x108>)
  34e8ea:	4d3f      	ldr	r5, [pc, #252]	(34e9e8 <_ZN7Vehicle6UpdateEi+0x10c>)
  34e8ec:	b09b      	sub	sp, #108
  34e8ee:	5cc3      	ldrb	r3, [r0, r3]
  34e8f0:	447d      	add	r5, pc
  34e8f2:	1c04      	adds	r4, r0, #0
  34e8f4:	1c0f      	adds	r7, r1, #0
  34e8f6:	2b00      	cmp	r3, #0
  34e8f8:	d003      	beq.n	34e902 <_ZN7Vehicle6UpdateEi+0x26>
  34e8fa:	69c3      	ldr	r3, [r0, #28]
  34e8fc:	2b00      	cmp	r3, #0
  34e8fe:	d100      	bne.n	34e902 <_ZN7Vehicle6UpdateEi+0x26>
  34e900:	e20e      	b.n	34ed20 <_ZN7Vehicle6UpdateEi+0x444>
  34e902:	239c      	movs	r3, #156
  34e904:	009b      	lsls	r3, r3, #2
  34e906:	58e0      	ldr	r0, [r4, r3]
  34e908:	2800      	cmp	r0, #0
  34e90a:	d004      	beq.n	34e916 <_ZN7Vehicle6UpdateEi+0x3a>
  34e90c:	238e      	movs	r3, #142
  34e90e:	005b      	lsls	r3, r3, #1
  34e910:	58c3      	ldr	r3, [r0, r3]
  34e912:	07d9      	lsls	r1, r3, #31
  34e914:	d456      	bmi.n	34e9c4 <_ZN7Vehicle6UpdateEi+0xe8>
  34e916:	4b35      	ldr	r3, [pc, #212]	(34e9ec <_ZN7Vehicle6UpdateEi+0x110>)
  34e918:	ae05      	add	r6, sp, #20
  34e91a:	1c31      	adds	r1, r6, #0
  34e91c:	58e8      	ldr	r0, [r5, r3]
  34e91e:	f7d1 f91b 	bl	31fb58 <_ZNK7DayTime7getTimeERN3glf8CalendarE>
  34e922:	68b3      	ldr	r3, [r6, #8]
  34e924:	220b      	movs	r2, #11
  34e926:	2100      	movs	r1, #0
  34e928:	3b06      	subs	r3, #6
  34e92a:	429a      	cmp	r2, r3
  34e92c:	4149      	adcs	r1, r1
  34e92e:	1c20      	adds	r0, r4, #0
  34e930:	f7fd f874 	bl	34ba1c <_ZN7Vehicle15changeEnvMapTexEb>
  34e934:	4b2e      	ldr	r3, [pc, #184]	(34e9f0 <_ZN7Vehicle6UpdateEi+0x114>)
  34e936:	5ce3      	ldrb	r3, [r4, r3]
  34e938:	2b00      	cmp	r3, #0
  34e93a:	d15f      	bne.n	34e9fc <_ZN7Vehicle6UpdateEi+0x120>
  34e93c:	4b29      	ldr	r3, [pc, #164]	(34e9e4 <_ZN7Vehicle6UpdateEi+0x108>)
  34e93e:	5ce3      	ldrb	r3, [r4, r3]
  34e940:	2b00      	cmp	r3, #0
  34e942:	d100      	bne.n	34e946 <_ZN7Vehicle6UpdateEi+0x6a>
  34e944:	e1d5      	b.n	34ecf2 <_ZN7Vehicle6UpdateEi+0x416>
  34e946:	23c0      	movs	r3, #192
  34e948:	005b      	lsls	r3, r3, #1
  34e94a:	58e3      	ldr	r3, [r4, r3]
  34e94c:	0199      	lsls	r1, r3, #6
  34e94e:	d500      	bpl.n	34e952 <_ZN7Vehicle6UpdateEi+0x76>
  34e950:	e253      	b.n	34edfa <_ZN7Vehicle6UpdateEi+0x51e>
  34e952:	23af      	movs	r3, #175
  34e954:	009b      	lsls	r3, r3, #2
  34e956:	58e0      	ldr	r0, [r4, r3]
  34e958:	f09a fdcc 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34e95c:	6803      	ldr	r3, [r0, #0]
  34e95e:	6898      	ldr	r0, [r3, #8]
  34e960:	6803      	ldr	r3, [r0, #0]
  34e962:	6c5b      	ldr	r3, [r3, #68]
  34e964:	4798      	blx	r3
  34e966:	1e05      	subs	r5, r0, #0
  34e968:	d009      	beq.n	34e97e <_ZN7Vehicle6UpdateEi+0xa2>
  34e96a:	682b      	ldr	r3, [r5, #0]
  34e96c:	6929      	ldr	r1, [r5, #16]
  34e96e:	1c28      	adds	r0, r5, #0
  34e970:	68db      	ldr	r3, [r3, #12]
  34e972:	4798      	blx	r3
  34e974:	682b      	ldr	r3, [r5, #0]
  34e976:	1c28      	adds	r0, r5, #0
  34e978:	2100      	movs	r1, #0
  34e97a:	6c9b      	ldr	r3, [r3, #72]
  34e97c:	4798      	blx	r3
  34e97e:	23b2      	movs	r3, #178
  34e980:	009b      	lsls	r3, r3, #2
  34e982:	58e0      	ldr	r0, [r4, r3]
  34e984:	f09a fdb6 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34e988:	6803      	ldr	r3, [r0, #0]
  34e98a:	6898      	ldr	r0, [r3, #8]
  34e98c:	6803      	ldr	r3, [r0, #0]
  34e98e:	6c5b      	ldr	r3, [r3, #68]
  34e990:	4798      	blx	r3
  34e992:	1e05      	subs	r5, r0, #0
  34e994:	d009      	beq.n	34e9aa <_ZN7Vehicle6UpdateEi+0xce>
  34e996:	682b      	ldr	r3, [r5, #0]
  34e998:	6929      	ldr	r1, [r5, #16]
  34e99a:	1c28      	adds	r0, r5, #0
  34e99c:	68db      	ldr	r3, [r3, #12]
  34e99e:	4798      	blx	r3
  34e9a0:	682b      	ldr	r3, [r5, #0]
  34e9a2:	1c28      	adds	r0, r5, #0
  34e9a4:	2100      	movs	r1, #0
  34e9a6:	6c9b      	ldr	r3, [r3, #72]
  34e9a8:	4798      	blx	r3
  34e9aa:	25ad      	movs	r5, #173
  34e9ac:	00ad      	lsls	r5, r5, #2
  34e9ae:	5d63      	ldrb	r3, [r4, r5]
  34e9b0:	2b00      	cmp	r3, #0
  34e9b2:	d000      	beq.n	34e9b6 <_ZN7Vehicle6UpdateEi+0xda>
  34e9b4:	e211      	b.n	34edda <_ZN7Vehicle6UpdateEi+0x4fe>
  34e9b6:	b01b      	add	sp, #108
  34e9b8:	bc3c      	pop	{r2, r3, r4, r5}
  34e9ba:	4690      	mov	r8, r2
  34e9bc:	4699      	mov	r9, r3
  34e9be:	46a2      	mov	sl, r4
  34e9c0:	46ab      	mov	fp, r5
  34e9c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34e9c4:	4a0b      	ldr	r2, [pc, #44]	(34e9f4 <_ZN7Vehicle6UpdateEi+0x118>)
  34e9c6:	6803      	ldr	r3, [r0, #0]
  34e9c8:	2100      	movs	r1, #0
  34e9ca:	58aa      	ldr	r2, [r5, r2]
  34e9cc:	6c9b      	ldr	r3, [r3, #72]
  34e9ce:	7a12      	ldrb	r2, [r2, #8]
  34e9d0:	2a00      	cmp	r2, #0
  34e9d2:	d101      	bne.n	34e9d8 <_ZN7Vehicle6UpdateEi+0xfc>
  34e9d4:	4798      	blx	r3
  34e9d6:	e79e      	b.n	34e916 <_ZN7Vehicle6UpdateEi+0x3a>
  34e9d8:	4a07      	ldr	r2, [pc, #28]	(34e9f8 <_ZN7Vehicle6UpdateEi+0x11c>)
  34e9da:	58aa      	ldr	r2, [r5, r2]
  34e9dc:	7811      	ldrb	r1, [r2, #0]
  34e9de:	4798      	blx	r3
  34e9e0:	e799      	b.n	34e916 <_ZN7Vehicle6UpdateEi+0x3a>
  34e9e2:	46c0      	nop			(mov r8, r8)
  34e9e4:	00000385 	.word	0x00000385
  34e9e8:	00325294 	.word	0x00325294
  34e9ec:	000005c4 	.word	0x000005c4
  34e9f0:	00000386 	.word	0x00000386
  34e9f4:	00001354 	.word	0x00001354
  34e9f8:	000034ec 	.word	0x000034ec
  34e9fc:	6822      	ldr	r2, [r4, #0]
  34e9fe:	23b0      	movs	r3, #176
  34ea00:	005b      	lsls	r3, r3, #1
  34ea02:	58d3      	ldr	r3, [r2, r3]
  34ea04:	1c39      	adds	r1, r7, #0
  34ea06:	1c20      	adds	r0, r4, #0
  34ea08:	4798      	blx	r3
  34ea0a:	f733 fcfd 	bl	282408 <_ZN11Application11GetInstanceEv>
  34ea0e:	4ae1      	ldr	r2, [pc, #900]	(34ed94 <_ZN7Vehicle6UpdateEi+0x4b8>)
  34ea10:	2682      	movs	r6, #130
  34ea12:	0076      	lsls	r6, r6, #1
  34ea14:	5883      	ldr	r3, [r0, r2]
  34ea16:	4690      	mov	r8, r2
  34ea18:	6a18      	ldr	r0, [r3, #32]
  34ea1a:	6803      	ldr	r3, [r0, #0]
  34ea1c:	691b      	ldr	r3, [r3, #16]
  34ea1e:	4798      	blx	r3
  34ea20:	59a3      	ldr	r3, [r4, r6]
  34ea22:	1ac0      	subs	r0, r0, r3
  34ea24:	23fa      	movs	r3, #250
  34ea26:	009b      	lsls	r3, r3, #2
  34ea28:	4298      	cmp	r0, r3
  34ea2a:	d900      	bls.n	34ea2e <_ZN7Vehicle6UpdateEi+0x152>
  34ea2c:	e192      	b.n	34ed54 <_ZN7Vehicle6UpdateEi+0x478>
  34ea2e:	f733 fceb 	bl	282408 <_ZN11Application11GetInstanceEv>
  34ea32:	4bd8      	ldr	r3, [pc, #864]	(34ed94 <_ZN7Vehicle6UpdateEi+0x4b8>)
  34ea34:	58c3      	ldr	r3, [r0, r3]
  34ea36:	6a18      	ldr	r0, [r3, #32]
  34ea38:	6803      	ldr	r3, [r0, #0]
  34ea3a:	691b      	ldr	r3, [r3, #16]
  34ea3c:	4798      	blx	r3
  34ea3e:	2380      	movs	r3, #128
  34ea40:	005b      	lsls	r3, r3, #1
  34ea42:	58e3      	ldr	r3, [r4, r3]
  34ea44:	1ac0      	subs	r0, r0, r3
  34ea46:	4bd4      	ldr	r3, [pc, #848]	(34ed98 <_ZN7Vehicle6UpdateEi+0x4bc>)
  34ea48:	4298      	cmp	r0, r3
  34ea4a:	d902      	bls.n	34ea52 <_ZN7Vehicle6UpdateEi+0x176>
  34ea4c:	4bd3      	ldr	r3, [pc, #844]	(34ed9c <_ZN7Vehicle6UpdateEi+0x4c0>)
  34ea4e:	2200      	movs	r2, #0
  34ea50:	54e2      	strb	r2, [r4, r3]
  34ea52:	23e7      	movs	r3, #231
  34ea54:	009b      	lsls	r3, r3, #2
  34ea56:	58e3      	ldr	r3, [r4, r3]
  34ea58:	2b00      	cmp	r3, #0
  34ea5a:	dc00      	bgt.n	34ea5e <_ZN7Vehicle6UpdateEi+0x182>
  34ea5c:	e18d      	b.n	34ed7a <_ZN7Vehicle6UpdateEi+0x49e>
  34ea5e:	4ed0      	ldr	r6, [pc, #832]	(34eda0 <_ZN7Vehicle6UpdateEi+0x4c4>)
  34ea60:	69a3      	ldr	r3, [r4, #24]
  34ea62:	5da2      	ldrb	r2, [r4, r6]
  34ea64:	6b1b      	ldr	r3, [r3, #48]
  34ea66:	4690      	mov	r8, r2
  34ea68:	881a      	ldrh	r2, [r3, #0]
  34ea6a:	4bce      	ldr	r3, [pc, #824]	(34eda4 <_ZN7Vehicle6UpdateEi+0x4c8>)
  34ea6c:	58eb      	ldr	r3, [r5, r3]
  34ea6e:	681b      	ldr	r3, [r3, #0]
  34ea70:	429a      	cmp	r2, r3
  34ea72:	d100      	bne.n	34ea76 <_ZN7Vehicle6UpdateEi+0x19a>
  34ea74:	e2ce      	b.n	34f014 <_ZN7Vehicle6UpdateEi+0x738>
  34ea76:	2300      	movs	r3, #0
  34ea78:	55a3      	strb	r3, [r4, r6]
  34ea7a:	4598      	cmp	r8, r3
  34ea7c:	d002      	beq.n	34ea84 <_ZN7Vehicle6UpdateEi+0x1a8>
  34ea7e:	2b00      	cmp	r3, #0
  34ea80:	d000      	beq.n	34ea84 <_ZN7Vehicle6UpdateEi+0x1a8>
  34ea82:	e280      	b.n	34ef86 <_ZN7Vehicle6UpdateEi+0x6aa>
  34ea84:	69a0      	ldr	r0, [r4, #24]
  34ea86:	1c39      	adds	r1, r7, #0
  34ea88:	f754 fed2 	bl	2a3830 <_ZN16PhysicAttributes6UpdateEi>
  34ea8c:	6823      	ldr	r3, [r4, #0]
  34ea8e:	aa0e      	add	r2, sp, #56
  34ea90:	1c10      	adds	r0, r2, #0
  34ea92:	6ddb      	ldr	r3, [r3, #92]
  34ea94:	1c21      	adds	r1, r4, #0
  34ea96:	4691      	mov	r9, r2
  34ea98:	4798      	blx	r3
  34ea9a:	1c20      	adds	r0, r4, #0
  34ea9c:	f7fe fae4 	bl	34d068 <_ZN7Vehicle11getVelDirecEv>
  34eaa0:	6660      	str	r0, [r4, #100]
  34eaa2:	f733 fcb1 	bl	282408 <_ZN11Application11GetInstanceEv>
  34eaa6:	4bbb      	ldr	r3, [pc, #748]	(34ed94 <_ZN7Vehicle6UpdateEi+0x4b8>)
  34eaa8:	26c0      	movs	r6, #192
  34eaaa:	0076      	lsls	r6, r6, #1
  34eaac:	58c3      	ldr	r3, [r0, r3]
  34eaae:	6a18      	ldr	r0, [r3, #32]
  34eab0:	6803      	ldr	r3, [r0, #0]
  34eab2:	68db      	ldr	r3, [r3, #12]
  34eab4:	4798      	blx	r3
  34eab6:	59a3      	ldr	r3, [r4, r6]
  34eab8:	4680      	mov	r8, r0
  34eaba:	0398      	lsls	r0, r3, #14
  34eabc:	d500      	bpl.n	34eac0 <_ZN7Vehicle6UpdateEi+0x1e4>
  34eabe:	e1be      	b.n	34ee3e <_ZN7Vehicle6UpdateEi+0x562>
  34eac0:	23a0      	movs	r3, #160
  34eac2:	009b      	lsls	r3, r3, #2
  34eac4:	58e0      	ldr	r0, [r4, r3]
  34eac6:	2800      	cmp	r0, #0
  34eac8:	d020      	beq.n	34eb0c <_ZN7Vehicle6UpdateEi+0x230>
  34eaca:	f7bd fcd1 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  34eace:	2800      	cmp	r0, #0
  34ead0:	d01c      	beq.n	34eb0c <_ZN7Vehicle6UpdateEi+0x230>
  34ead2:	2399      	movs	r3, #153
  34ead4:	009b      	lsls	r3, r3, #2
  34ead6:	58e0      	ldr	r0, [r4, r3]
  34ead8:	2100      	movs	r1, #0
  34eada:	f730 e978 	blx	27edcc <_stack+0x1fedcc>
  34eade:	2800      	cmp	r0, #0
  34eae0:	d014      	beq.n	34eb0c <_ZN7Vehicle6UpdateEi+0x230>
  34eae2:	6e63      	ldr	r3, [r4, #100]
  34eae4:	3b01      	subs	r3, #1
  34eae6:	2b01      	cmp	r3, #1
  34eae8:	d903      	bls.n	34eaf2 <_ZN7Vehicle6UpdateEi+0x216>
  34eaea:	6ea3      	ldr	r3, [r4, #104]
  34eaec:	2b01      	cmp	r3, #1
  34eaee:	d100      	bne.n	34eaf2 <_ZN7Vehicle6UpdateEi+0x216>
  34eaf0:	e2d4      	b.n	34f09c <_ZN7Vehicle6UpdateEi+0x7c0>
  34eaf2:	23c0      	movs	r3, #192
  34eaf4:	005b      	lsls	r3, r3, #1
  34eaf6:	58e3      	ldr	r3, [r4, r3]
  34eaf8:	0699      	lsls	r1, r3, #26
  34eafa:	d507      	bpl.n	34eb0c <_ZN7Vehicle6UpdateEi+0x230>
  34eafc:	22c2      	movs	r2, #194
  34eafe:	0052      	lsls	r2, r2, #1
  34eb00:	58a2      	ldr	r2, [r4, r2]
  34eb02:	4640      	mov	r0, r8
  34eb04:	1a82      	subs	r2, r0, r2
  34eb06:	2ac7      	cmp	r2, #199
  34eb08:	d900      	bls.n	34eb0c <_ZN7Vehicle6UpdateEi+0x230>
  34eb0a:	e295      	b.n	34f038 <_ZN7Vehicle6UpdateEi+0x75c>
  34eb0c:	23da      	movs	r3, #218
  34eb0e:	005b      	lsls	r3, r3, #1
  34eb10:	58e2      	ldr	r2, [r4, r3]
  34eb12:	2100      	movs	r1, #0
  34eb14:	18ba      	adds	r2, r7, r2
  34eb16:	50e2      	str	r2, [r4, r3]
  34eb18:	23f7      	movs	r3, #247
  34eb1a:	009b      	lsls	r3, r3, #2
  34eb1c:	58e6      	ldr	r6, [r4, r3]
  34eb1e:	1c30      	adds	r0, r6, #0
  34eb20:	f72f ee8a 	blx	27e838 <_stack+0x1fe838>
  34eb24:	2800      	cmp	r0, #0
  34eb26:	d000      	beq.n	34eb2a <_ZN7Vehicle6UpdateEi+0x24e>
  34eb28:	e179      	b.n	34ee1e <_ZN7Vehicle6UpdateEi+0x542>
  34eb2a:	1c30      	adds	r0, r6, #0
  34eb2c:	2100      	movs	r1, #0
  34eb2e:	f730 e858 	blx	27ebe0 <_stack+0x1febe0>
  34eb32:	2800      	cmp	r0, #0
  34eb34:	d000      	beq.n	34eb38 <_ZN7Vehicle6UpdateEi+0x25c>
  34eb36:	e243      	b.n	34efc0 <_ZN7Vehicle6UpdateEi+0x6e4>
  34eb38:	23f8      	movs	r3, #248
  34eb3a:	009b      	lsls	r3, r3, #2
  34eb3c:	58e6      	ldr	r6, [r4, r3]
  34eb3e:	2100      	movs	r1, #0
  34eb40:	1c30      	adds	r0, r6, #0
  34eb42:	f72f ee7a 	blx	27e838 <_stack+0x1fe838>
  34eb46:	2800      	cmp	r0, #0
  34eb48:	d000      	beq.n	34eb4c <_ZN7Vehicle6UpdateEi+0x270>
  34eb4a:	e15f      	b.n	34ee0c <_ZN7Vehicle6UpdateEi+0x530>
  34eb4c:	1c30      	adds	r0, r6, #0
  34eb4e:	2100      	movs	r1, #0
  34eb50:	f730 e846 	blx	27ebe0 <_stack+0x1febe0>
  34eb54:	2800      	cmp	r0, #0
  34eb56:	d000      	beq.n	34eb5a <_ZN7Vehicle6UpdateEi+0x27e>
  34eb58:	e23c      	b.n	34efd4 <_ZN7Vehicle6UpdateEi+0x6f8>
  34eb5a:	23bc      	movs	r3, #188
  34eb5c:	5ce3      	ldrb	r3, [r4, r3]
  34eb5e:	2b00      	cmp	r3, #0
  34eb60:	d000      	beq.n	34eb64 <_ZN7Vehicle6UpdateEi+0x288>
  34eb62:	e0aa      	b.n	34ecba <_ZN7Vehicle6UpdateEi+0x3de>
  34eb64:	23fa      	movs	r3, #250
  34eb66:	009b      	lsls	r3, r3, #2
  34eb68:	58e6      	ldr	r6, [r4, r3]
  34eb6a:	2100      	movs	r1, #0
  34eb6c:	1c30      	adds	r0, r6, #0
  34eb6e:	f72f ed08 	blx	27e580 <_stack+0x1fe580>
  34eb72:	2800      	cmp	r0, #0
  34eb74:	d100      	bne.n	34eb78 <_ZN7Vehicle6UpdateEi+0x29c>
  34eb76:	e15a      	b.n	34ee2e <_ZN7Vehicle6UpdateEi+0x552>
  34eb78:	4a8b      	ldr	r2, [pc, #556]	(34eda8 <_ZN7Vehicle6UpdateEi+0x4cc>)
  34eb7a:	2300      	movs	r3, #0
  34eb7c:	2100      	movs	r1, #0
  34eb7e:	54a3      	strb	r3, [r4, r2]
  34eb80:	23d6      	movs	r3, #214
  34eb82:	005b      	lsls	r3, r3, #1
  34eb84:	50e1      	str	r1, [r4, r3]
  34eb86:	23c0      	movs	r3, #192
  34eb88:	005b      	lsls	r3, r3, #1
  34eb8a:	58e3      	ldr	r3, [r4, r3]
  34eb8c:	2101      	movs	r1, #1
  34eb8e:	420b      	tst	r3, r1
  34eb90:	d000      	beq.n	34eb94 <_ZN7Vehicle6UpdateEi+0x2b8>
  34eb92:	e149      	b.n	34ee28 <_ZN7Vehicle6UpdateEi+0x54c>
  34eb94:	0798      	lsls	r0, r3, #30
  34eb96:	d500      	bpl.n	34eb9a <_ZN7Vehicle6UpdateEi+0x2be>
  34eb98:	e219      	b.n	34efce <_ZN7Vehicle6UpdateEi+0x6f2>
  34eb9a:	0718      	lsls	r0, r3, #28
  34eb9c:	d500      	bpl.n	34eba0 <_ZN7Vehicle6UpdateEi+0x2c4>
  34eb9e:	e0f0      	b.n	34ed82 <_ZN7Vehicle6UpdateEi+0x4a6>
  34eba0:	54a1      	strb	r1, [r4, r2]
  34eba2:	239a      	movs	r3, #154
  34eba4:	005b      	lsls	r3, r3, #1
  34eba6:	58e1      	ldr	r1, [r4, r3]
  34eba8:	239c      	movs	r3, #156
  34ebaa:	005b      	lsls	r3, r3, #1
  34ebac:	58e6      	ldr	r6, [r4, r3]
  34ebae:	239e      	movs	r3, #158
  34ebb0:	005b      	lsls	r3, r3, #1
  34ebb2:	58e3      	ldr	r3, [r4, r3]
  34ebb4:	1c08      	adds	r0, r1, #0
  34ebb6:	4698      	mov	r8, r3
  34ebb8:	f730 eae8 	blx	27f18c <_stack+0x1ff18c>
  34ebbc:	1c31      	adds	r1, r6, #0
  34ebbe:	4682      	mov	sl, r0
  34ebc0:	1c30      	adds	r0, r6, #0
  34ebc2:	f730 eae4 	blx	27f18c <_stack+0x1ff18c>
  34ebc6:	1c01      	adds	r1, r0, #0
  34ebc8:	4650      	mov	r0, sl
  34ebca:	f730 ea08 	blx	27efdc <_stack+0x1fefdc>
  34ebce:	4641      	mov	r1, r8
  34ebd0:	1c06      	adds	r6, r0, #0
  34ebd2:	4640      	mov	r0, r8
  34ebd4:	f730 eada 	blx	27f18c <_stack+0x1ff18c>
  34ebd8:	1c01      	adds	r1, r0, #0
  34ebda:	1c30      	adds	r0, r6, #0
  34ebdc:	f730 e9fe 	blx	27efdc <_stack+0x1fefdc>
  34ebe0:	f730 e87c 	blx	27ecdc <_stack+0x1fecdc>
  34ebe4:	f72f eda4 	blx	27e730 <_stack+0x1fe730>
  34ebe8:	f72f efdc 	blx	27eba4 <_stack+0x1feba4>
  34ebec:	23c0      	movs	r3, #192
  34ebee:	005b      	lsls	r3, r3, #1
  34ebf0:	58e3      	ldr	r3, [r4, r3]
  34ebf2:	1c06      	adds	r6, r0, #0
  34ebf4:	0759      	lsls	r1, r3, #29
  34ebf6:	d400      	bmi.n	34ebfa <_ZN7Vehicle6UpdateEi+0x31e>
  34ebf8:	e183      	b.n	34ef02 <_ZN7Vehicle6UpdateEi+0x626>
  34ebfa:	23f5      	movs	r3, #245
  34ebfc:	009b      	lsls	r3, r3, #2
  34ebfe:	50e6      	str	r6, [r4, r3]
  34ec00:	1c30      	adds	r0, r6, #0
  34ec02:	496a      	ldr	r1, [pc, #424]	(34edac <_ZN7Vehicle6UpdateEi+0x4d0>)
  34ec04:	f730 ea56 	blx	27f0b4 <_stack+0x1ff0b4>
  34ec08:	4969      	ldr	r1, [pc, #420]	(34edb0 <_ZN7Vehicle6UpdateEi+0x4d4>)
  34ec0a:	f730 eac0 	blx	27f18c <_stack+0x1ff18c>
  34ec0e:	4b69      	ldr	r3, [pc, #420]	(34edb4 <_ZN7Vehicle6UpdateEi+0x4d8>)
  34ec10:	1c06      	adds	r6, r0, #0
  34ec12:	58eb      	ldr	r3, [r5, r3]
  34ec14:	6818      	ldr	r0, [r3, #0]
  34ec16:	6803      	ldr	r3, [r0, #0]
  34ec18:	6c5b      	ldr	r3, [r3, #68]
  34ec1a:	4798      	blx	r3
  34ec1c:	4284      	cmp	r4, r0
  34ec1e:	d100      	bne.n	34ec22 <_ZN7Vehicle6UpdateEi+0x346>
  34ec20:	e231      	b.n	34f086 <_ZN7Vehicle6UpdateEi+0x7aa>
  34ec22:	6822      	ldr	r2, [r4, #0]
  34ec24:	23ac      	movs	r3, #172
  34ec26:	005b      	lsls	r3, r3, #1
  34ec28:	58d3      	ldr	r3, [r2, r3]
  34ec2a:	1c20      	adds	r0, r4, #0
  34ec2c:	4798      	blx	r3
  34ec2e:	6821      	ldr	r1, [r4, #0]
  34ec30:	1c38      	adds	r0, r7, #0
  34ec32:	2586      	movs	r5, #134
  34ec34:	4688      	mov	r8, r1
  34ec36:	f730 e8ac 	blx	27ed90 <_stack+0x1fed90>
  34ec3a:	006d      	lsls	r5, r5, #1
  34ec3c:	4642      	mov	r2, r8
  34ec3e:	5953      	ldr	r3, [r2, r5]
  34ec40:	1c01      	adds	r1, r0, #0
  34ec42:	1c20      	adds	r0, r4, #0
  34ec44:	4798      	blx	r3
  34ec46:	6e63      	ldr	r3, [r4, #100]
  34ec48:	1c30      	adds	r0, r6, #0
  34ec4a:	66a3      	str	r3, [r4, #104]
  34ec4c:	f028 e8ee 	blx	376e2c <__aeabi_f2uiz>
  34ec50:	1c05      	adds	r5, r0, #0
  34ec52:	1c29      	adds	r1, r5, #0
  34ec54:	1c20      	adds	r0, r4, #0
  34ec56:	f7fe fa6d 	bl	34d134 <_ZN7Vehicle11_shiftGearsEj>
  34ec5a:	6822      	ldr	r2, [r4, #0]
  34ec5c:	23f8      	movs	r3, #248
  34ec5e:	1c20      	adds	r0, r4, #0
  34ec60:	58d3      	ldr	r3, [r2, r3]
  34ec62:	1c29      	adds	r1, r5, #0
  34ec64:	4798      	blx	r3
  34ec66:	1c20      	adds	r0, r4, #0
  34ec68:	4649      	mov	r1, r9
  34ec6a:	1c3a      	adds	r2, r7, #0
  34ec6c:	f7fd fc6c 	bl	34c548 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi>
  34ec70:	1c30      	adds	r0, r6, #0
  34ec72:	4951      	ldr	r1, [pc, #324]	(34edb8 <_ZN7Vehicle6UpdateEi+0x4dc>)
  34ec74:	f72f ede0 	blx	27e838 <_stack+0x1fe838>
  34ec78:	2800      	cmp	r0, #0
  34ec7a:	d000      	beq.n	34ec7e <_ZN7Vehicle6UpdateEi+0x3a2>
  34ec7c:	e11f      	b.n	34eebe <_ZN7Vehicle6UpdateEi+0x5e2>
  34ec7e:	23f2      	movs	r3, #242
  34ec80:	005b      	lsls	r3, r3, #1
  34ec82:	58e3      	ldr	r3, [r4, r3]
  34ec84:	2b00      	cmp	r3, #0
  34ec86:	d000      	beq.n	34ec8a <_ZN7Vehicle6UpdateEi+0x3ae>
  34ec88:	e113      	b.n	34eeb2 <_ZN7Vehicle6UpdateEi+0x5d6>
  34ec8a:	4d4c      	ldr	r5, [pc, #304]	(34edbc <_ZN7Vehicle6UpdateEi+0x4e0>)
  34ec8c:	5d63      	ldrb	r3, [r4, r5]
  34ec8e:	2b00      	cmp	r3, #0
  34ec90:	d100      	bne.n	34ec94 <_ZN7Vehicle6UpdateEi+0x3b8>
  34ec92:	e690      	b.n	34e9b6 <_ZN7Vehicle6UpdateEi+0xda>
  34ec94:	f733 fbb8 	bl	282408 <_ZN11Application11GetInstanceEv>
  34ec98:	4b3e      	ldr	r3, [pc, #248]	(34ed94 <_ZN7Vehicle6UpdateEi+0x4b8>)
  34ec9a:	58c3      	ldr	r3, [r0, r3]
  34ec9c:	6a18      	ldr	r0, [r3, #32]
  34ec9e:	6803      	ldr	r3, [r0, #0]
  34eca0:	691b      	ldr	r3, [r3, #16]
  34eca2:	4798      	blx	r3
  34eca4:	238a      	movs	r3, #138
  34eca6:	009b      	lsls	r3, r3, #2
  34eca8:	58e3      	ldr	r3, [r4, r3]
  34ecaa:	33f5      	adds	r3, #245
  34ecac:	33ff      	adds	r3, #255
  34ecae:	4298      	cmp	r0, r3
  34ecb0:	d800      	bhi.n	34ecb4 <_ZN7Vehicle6UpdateEi+0x3d8>
  34ecb2:	e680      	b.n	34e9b6 <_ZN7Vehicle6UpdateEi+0xda>
  34ecb4:	2300      	movs	r3, #0
  34ecb6:	5563      	strb	r3, [r4, r5]
  34ecb8:	e67d      	b.n	34e9b6 <_ZN7Vehicle6UpdateEi+0xda>
  34ecba:	23f9      	movs	r3, #249
  34ecbc:	009b      	lsls	r3, r3, #2
  34ecbe:	58e6      	ldr	r6, [r4, r3]
  34ecc0:	2100      	movs	r1, #0
  34ecc2:	1c30      	adds	r0, r6, #0
  34ecc4:	f72f edb8 	blx	27e838 <_stack+0x1fe838>
  34ecc8:	2800      	cmp	r0, #0
  34ecca:	d000      	beq.n	34ecce <_ZN7Vehicle6UpdateEi+0x3f2>
  34eccc:	e199      	b.n	34f002 <_ZN7Vehicle6UpdateEi+0x726>
  34ecce:	1c30      	adds	r0, r6, #0
  34ecd0:	2100      	movs	r1, #0
  34ecd2:	f72f ef86 	blx	27ebe0 <_stack+0x1febe0>
  34ecd6:	2800      	cmp	r0, #0
  34ecd8:	d100      	bne.n	34ecdc <_ZN7Vehicle6UpdateEi+0x400>
  34ecda:	e743      	b.n	34eb64 <_ZN7Vehicle6UpdateEi+0x288>
  34ecdc:	6821      	ldr	r1, [r4, #0]
  34ecde:	2388      	movs	r3, #136
  34ece0:	2080      	movs	r0, #128
  34ece2:	0600      	lsls	r0, r0, #24
  34ece4:	005b      	lsls	r3, r3, #1
  34ece6:	1832      	adds	r2, r6, r0
  34ece8:	58cb      	ldr	r3, [r1, r3]
  34ecea:	1c20      	adds	r0, r4, #0
  34ecec:	2100      	movs	r1, #0
  34ecee:	4798      	blx	r3
  34ecf0:	e738      	b.n	34eb64 <_ZN7Vehicle6UpdateEi+0x288>
  34ecf2:	6822      	ldr	r2, [r4, #0]
  34ecf4:	23ae      	movs	r3, #174
  34ecf6:	005b      	lsls	r3, r3, #1
  34ecf8:	26eb      	movs	r6, #235
  34ecfa:	58d3      	ldr	r3, [r2, r3]
  34ecfc:	1c20      	adds	r0, r4, #0
  34ecfe:	1c39      	adds	r1, r7, #0
  34ed00:	00b6      	lsls	r6, r6, #2
  34ed02:	4798      	blx	r3
  34ed04:	59a3      	ldr	r3, [r4, r6]
  34ed06:	3301      	adds	r3, #1
  34ed08:	d100      	bne.n	34ed0c <_ZN7Vehicle6UpdateEi+0x430>
  34ed0a:	e1b2      	b.n	34f072 <_ZN7Vehicle6UpdateEi+0x796>
  34ed0c:	23c0      	movs	r3, #192
  34ed0e:	005b      	lsls	r3, r3, #1
  34ed10:	58e3      	ldr	r3, [r4, r3]
  34ed12:	011a      	lsls	r2, r3, #4
  34ed14:	d500      	bpl.n	34ed18 <_ZN7Vehicle6UpdateEi+0x43c>
  34ed16:	e168      	b.n	34efea <_ZN7Vehicle6UpdateEi+0x70e>
  34ed18:	1c20      	adds	r0, r4, #0
  34ed1a:	f7fd faad 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34ed1e:	e69e      	b.n	34ea5e <_ZN7Vehicle6UpdateEi+0x182>
  34ed20:	23f3      	movs	r3, #243
  34ed22:	009b      	lsls	r3, r3, #2
  34ed24:	58c0      	ldr	r0, [r0, r3]
  34ed26:	1808      	adds	r0, r1, r0
  34ed28:	50e0      	str	r0, [r4, r3]
  34ed2a:	f730 e832 	blx	27ed90 <_stack+0x1fed90>
  34ed2e:	4924      	ldr	r1, [pc, #144]	(34edc0 <_ZN7Vehicle6UpdateEi+0x4e4>)
  34ed30:	f730 e9c0 	blx	27f0b4 <_stack+0x1ff0b4>
  34ed34:	4923      	ldr	r1, [pc, #140]	(34edc4 <_ZN7Vehicle6UpdateEi+0x4e8>)
  34ed36:	f730 ea2a 	blx	27f18c <_stack+0x1ff18c>
  34ed3a:	4923      	ldr	r1, [pc, #140]	(34edc8 <_ZN7Vehicle6UpdateEi+0x4ec>)
  34ed3c:	f730 e94e 	blx	27efdc <_stack+0x1fefdc>
  34ed40:	f72f ee28 	blx	27e994 <_stack+0x1fe994>
  34ed44:	2800      	cmp	r0, #0
  34ed46:	da41      	bge.n	34edcc <_ZN7Vehicle6UpdateEi+0x4f0>
  34ed48:	88a2      	ldrh	r2, [r4, #4]
  34ed4a:	2380      	movs	r3, #128
  34ed4c:	015b      	lsls	r3, r3, #5
  34ed4e:	4313      	orrs	r3, r2
  34ed50:	80a3      	strh	r3, [r4, #4]
  34ed52:	e630      	b.n	34e9b6 <_ZN7Vehicle6UpdateEi+0xda>
  34ed54:	6822      	ldr	r2, [r4, #0]
  34ed56:	23b8      	movs	r3, #184
  34ed58:	210a      	movs	r1, #10
  34ed5a:	58d3      	ldr	r3, [r2, r3]
  34ed5c:	1c20      	adds	r0, r4, #0
  34ed5e:	2202      	movs	r2, #2
  34ed60:	469c      	mov	ip, r3
  34ed62:	2300      	movs	r3, #0
  34ed64:	47e0      	blx	ip
  34ed66:	f733 fb4f 	bl	282408 <_ZN11Application11GetInstanceEv>
  34ed6a:	4641      	mov	r1, r8
  34ed6c:	5843      	ldr	r3, [r0, r1]
  34ed6e:	6a18      	ldr	r0, [r3, #32]
  34ed70:	6803      	ldr	r3, [r0, #0]
  34ed72:	691b      	ldr	r3, [r3, #16]
  34ed74:	4798      	blx	r3
  34ed76:	51a0      	str	r0, [r4, r6]
  34ed78:	e659      	b.n	34ea2e <_ZN7Vehicle6UpdateEi+0x152>
  34ed7a:	4b08      	ldr	r3, [pc, #32]	(34ed9c <_ZN7Vehicle6UpdateEi+0x4c0>)
  34ed7c:	2200      	movs	r2, #0
  34ed7e:	54e2      	strb	r2, [r4, r3]
  34ed80:	e66d      	b.n	34ea5e <_ZN7Vehicle6UpdateEi+0x182>
  34ed82:	6822      	ldr	r2, [r4, #0]
  34ed84:	23aa      	movs	r3, #170
  34ed86:	005b      	lsls	r3, r3, #1
  34ed88:	58d3      	ldr	r3, [r2, r3]
  34ed8a:	1c20      	adds	r0, r4, #0
  34ed8c:	1c39      	adds	r1, r7, #0
  34ed8e:	4798      	blx	r3
  34ed90:	e707      	b.n	34eba2 <_ZN7Vehicle6UpdateEi+0x2c6>
  34ed92:	46c0      	nop			(mov r8, r8)
  34ed94:	000179bc 	.word	0x000179bc
  34ed98:	00001388 	.word	0x00001388
  34ed9c:	00000386 	.word	0x00000386
  34eda0:	00000125 	.word	0x00000125
  34eda4:	000033a4 	.word	0x000033a4
  34eda8:	000001a9 	.word	0x000001a9
  34edac:	447a0000 	.word	0x447a0000
  34edb0:	45610000 	.word	0x45610000
  34edb4:	00002844 	.word	0x00002844
  34edb8:	41200000 	.word	0x41200000
  34edbc:	00000226 	.word	0x00000226
  34edc0:	453b8000 	.word	0x453b8000
  34edc4:	c37f0000 	.word	0xc37f0000
  34edc8:	437f0000 	.word	0x437f0000
  34edcc:	28fe      	cmp	r0, #254
  34edce:	dd00      	ble.n	34edd2 <_ZN7Vehicle6UpdateEi+0x4f6>
  34edd0:	e597      	b.n	34e902 <_ZN7Vehicle6UpdateEi+0x26>
  34edd2:	2800      	cmp	r0, #0
  34edd4:	d000      	beq.n	34edd8 <_ZN7Vehicle6UpdateEi+0x4fc>
  34edd6:	e594      	b.n	34e902 <_ZN7Vehicle6UpdateEi+0x26>
  34edd8:	e7b6      	b.n	34ed48 <_ZN7Vehicle6UpdateEi+0x46c>
  34edda:	26ac      	movs	r6, #172
  34eddc:	f736 f8de 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34ede0:	00b6      	lsls	r6, r6, #2
  34ede2:	2190      	movs	r1, #144
  34ede4:	2300      	movs	r3, #0
  34ede6:	59a2      	ldr	r2, [r4, r6]
  34ede8:	0049      	lsls	r1, r1, #1
  34edea:	f020 fc31 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34edee:	2301      	movs	r3, #1
  34edf0:	425b      	negs	r3, r3
  34edf2:	51a3      	str	r3, [r4, r6]
  34edf4:	2300      	movs	r3, #0
  34edf6:	5563      	strb	r3, [r4, r5]
  34edf8:	e5dd      	b.n	34e9b6 <_ZN7Vehicle6UpdateEi+0xda>
  34edfa:	2100      	movs	r1, #0
  34edfc:	1c20      	adds	r0, r4, #0
  34edfe:	f7f8 f8e7 	bl	346fd0 <_ZN7Vehicle10tagForKillEb>
  34ee02:	f7b9 ffc1 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  34ee06:	f7b7 ff6d 	bl	306ce4 <_ZN13ScriptManager12taggedKilledEv>
  34ee0a:	e5a2      	b.n	34e952 <_ZN7Vehicle6UpdateEi+0x76>
  34ee0c:	6822      	ldr	r2, [r4, #0]
  34ee0e:	2388      	movs	r3, #136
  34ee10:	005b      	lsls	r3, r3, #1
  34ee12:	58d3      	ldr	r3, [r2, r3]
  34ee14:	1c20      	adds	r0, r4, #0
  34ee16:	2101      	movs	r1, #1
  34ee18:	1c32      	adds	r2, r6, #0
  34ee1a:	4798      	blx	r3
  34ee1c:	e69d      	b.n	34eb5a <_ZN7Vehicle6UpdateEi+0x27e>
  34ee1e:	1c20      	adds	r0, r4, #0
  34ee20:	1c31      	adds	r1, r6, #0
  34ee22:	f7f6 ffcd 	bl	345dc0 <_ZN7Vehicle10accelerateEf>
  34ee26:	e687      	b.n	34eb38 <_ZN7Vehicle6UpdateEi+0x25c>
  34ee28:	6822      	ldr	r2, [r4, #0]
  34ee2a:	23a6      	movs	r3, #166
  34ee2c:	e7ab      	b.n	34ed86 <_ZN7Vehicle6UpdateEi+0x4aa>
  34ee2e:	6822      	ldr	r2, [r4, #0]
  34ee30:	238a      	movs	r3, #138
  34ee32:	005b      	lsls	r3, r3, #1
  34ee34:	58d3      	ldr	r3, [r2, r3]
  34ee36:	1c20      	adds	r0, r4, #0
  34ee38:	1c31      	adds	r1, r6, #0
  34ee3a:	4798      	blx	r3
  34ee3c:	e69c      	b.n	34eb78 <_ZN7Vehicle6UpdateEi+0x29c>
  34ee3e:	6e21      	ldr	r1, [r4, #96]
  34ee40:	239a      	movs	r3, #154
  34ee42:	005b      	lsls	r3, r3, #1
  34ee44:	9102      	str	r1, [sp, #8]
  34ee46:	58e1      	ldr	r1, [r4, r3]
  34ee48:	239c      	movs	r3, #156
  34ee4a:	005b      	lsls	r3, r3, #1
  34ee4c:	58e3      	ldr	r3, [r4, r3]
  34ee4e:	1c08      	adds	r0, r1, #0
  34ee50:	469a      	mov	sl, r3
  34ee52:	239e      	movs	r3, #158
  34ee54:	005b      	lsls	r3, r3, #1
  34ee56:	58e3      	ldr	r3, [r4, r3]
  34ee58:	469b      	mov	fp, r3
  34ee5a:	f730 e998 	blx	27f18c <_stack+0x1ff18c>
  34ee5e:	4651      	mov	r1, sl
  34ee60:	9003      	str	r0, [sp, #12]
  34ee62:	4650      	mov	r0, sl
  34ee64:	f730 e992 	blx	27f18c <_stack+0x1ff18c>
  34ee68:	1c01      	adds	r1, r0, #0
  34ee6a:	9803      	ldr	r0, [sp, #12]
  34ee6c:	f730 e8b6 	blx	27efdc <_stack+0x1fefdc>
  34ee70:	4659      	mov	r1, fp
  34ee72:	4682      	mov	sl, r0
  34ee74:	4658      	mov	r0, fp
  34ee76:	f730 e98a 	blx	27f18c <_stack+0x1ff18c>
  34ee7a:	1c01      	adds	r1, r0, #0
  34ee7c:	4650      	mov	r0, sl
  34ee7e:	f730 e8ae 	blx	27efdc <_stack+0x1fefdc>
  34ee82:	f72f ef2c 	blx	27ecdc <_stack+0x1fecdc>
  34ee86:	f72f ec54 	blx	27e730 <_stack+0x1fe730>
  34ee8a:	f72f ee8c 	blx	27eba4 <_stack+0x1feba4>
  34ee8e:	4990      	ldr	r1, [pc, #576]	(34f0d0 <_ZN7Vehicle6UpdateEi+0x7f4>)
  34ee90:	f730 e910 	blx	27f0b4 <_stack+0x1ff0b4>
  34ee94:	498f      	ldr	r1, [pc, #572]	(34f0d4 <_ZN7Vehicle6UpdateEi+0x7f8>)
  34ee96:	f730 e97a 	blx	27f18c <_stack+0x1ff18c>
  34ee9a:	1c01      	adds	r1, r0, #0
  34ee9c:	9802      	ldr	r0, [sp, #8]
  34ee9e:	f72f eea0 	blx	27ebe0 <_stack+0x1febe0>
  34eea2:	2800      	cmp	r0, #0
  34eea4:	d100      	bne.n	34eea8 <_ZN7Vehicle6UpdateEi+0x5cc>
  34eea6:	e60b      	b.n	34eac0 <_ZN7Vehicle6UpdateEi+0x1e4>
  34eea8:	59a2      	ldr	r2, [r4, r6]
  34eeaa:	4b8b      	ldr	r3, [pc, #556]	(34f0d8 <_ZN7Vehicle6UpdateEi+0x7fc>)
  34eeac:	4013      	ands	r3, r2
  34eeae:	51a3      	str	r3, [r4, r6]
  34eeb0:	e606      	b.n	34eac0 <_ZN7Vehicle6UpdateEi+0x1e4>
  34eeb2:	6822      	ldr	r2, [r4, #0]
  34eeb4:	23d0      	movs	r3, #208
  34eeb6:	1c20      	adds	r0, r4, #0
  34eeb8:	58d3      	ldr	r3, [r2, r3]
  34eeba:	4798      	blx	r3
  34eebc:	e6e5      	b.n	34ec8a <_ZN7Vehicle6UpdateEi+0x3ae>
  34eebe:	6822      	ldr	r2, [r4, #0]
  34eec0:	23be      	movs	r3, #190
  34eec2:	005b      	lsls	r3, r3, #1
  34eec4:	58d3      	ldr	r3, [r2, r3]
  34eec6:	1c20      	adds	r0, r4, #0
  34eec8:	2101      	movs	r1, #1
  34eeca:	4798      	blx	r3
  34eecc:	2800      	cmp	r0, #0
  34eece:	d004      	beq.n	34eeda <_ZN7Vehicle6UpdateEi+0x5fe>
  34eed0:	4b82      	ldr	r3, [pc, #520]	(34f0dc <_ZN7Vehicle6UpdateEi+0x800>)
  34eed2:	5ce3      	ldrb	r3, [r4, r3]
  34eed4:	2b00      	cmp	r3, #0
  34eed6:	d100      	bne.n	34eeda <_ZN7Vehicle6UpdateEi+0x5fe>
  34eed8:	e0b4      	b.n	34f044 <_ZN7Vehicle6UpdateEi+0x768>
  34eeda:	6822      	ldr	r2, [r4, #0]
  34eedc:	23be      	movs	r3, #190
  34eede:	005b      	lsls	r3, r3, #1
  34eee0:	58d3      	ldr	r3, [r2, r3]
  34eee2:	1c20      	adds	r0, r4, #0
  34eee4:	2100      	movs	r1, #0
  34eee6:	4798      	blx	r3
  34eee8:	2800      	cmp	r0, #0
  34eeea:	d100      	bne.n	34eeee <_ZN7Vehicle6UpdateEi+0x612>
  34eeec:	e6c7      	b.n	34ec7e <_ZN7Vehicle6UpdateEi+0x3a2>
  34eeee:	4b7c      	ldr	r3, [pc, #496]	(34f0e0 <_ZN7Vehicle6UpdateEi+0x804>)
  34eef0:	5ce3      	ldrb	r3, [r4, r3]
  34eef2:	2b00      	cmp	r3, #0
  34eef4:	d000      	beq.n	34eef8 <_ZN7Vehicle6UpdateEi+0x61c>
  34eef6:	e6c2      	b.n	34ec7e <_ZN7Vehicle6UpdateEi+0x3a2>
  34eef8:	1c20      	adds	r0, r4, #0
  34eefa:	2100      	movs	r1, #0
  34eefc:	f7f7 fa84 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  34ef00:	e6bd      	b.n	34ec7e <_ZN7Vehicle6UpdateEi+0x3a2>
  34ef02:	4978      	ldr	r1, [pc, #480]	(34f0e4 <_ZN7Vehicle6UpdateEi+0x808>)
  34ef04:	f730 e942 	blx	27f18c <_stack+0x1ff18c>
  34ef08:	4977      	ldr	r1, [pc, #476]	(34f0e8 <_ZN7Vehicle6UpdateEi+0x80c>)
  34ef0a:	f730 e8d4 	blx	27f0b4 <_stack+0x1ff0b4>
  34ef0e:	4680      	mov	r8, r0
  34ef10:	1c38      	adds	r0, r7, #0
  34ef12:	f72f ef3e 	blx	27ed90 <_stack+0x1fed90>
  34ef16:	6c21      	ldr	r1, [r4, #64]
  34ef18:	2280      	movs	r2, #128
  34ef1a:	0612      	lsls	r2, r2, #24
  34ef1c:	1889      	adds	r1, r1, r2
  34ef1e:	4682      	mov	sl, r0
  34ef20:	4640      	mov	r0, r8
  34ef22:	f730 e934 	blx	27f18c <_stack+0x1ff18c>
  34ef26:	1c01      	adds	r1, r0, #0
  34ef28:	4650      	mov	r0, sl
  34ef2a:	f730 e930 	blx	27f18c <_stack+0x1ff18c>
  34ef2e:	6c61      	ldr	r1, [r4, #68]
  34ef30:	2380      	movs	r3, #128
  34ef32:	061b      	lsls	r3, r3, #24
  34ef34:	18c9      	adds	r1, r1, r3
  34ef36:	4683      	mov	fp, r0
  34ef38:	4640      	mov	r0, r8
  34ef3a:	f730 e928 	blx	27f18c <_stack+0x1ff18c>
  34ef3e:	1c01      	adds	r1, r0, #0
  34ef40:	4650      	mov	r0, sl
  34ef42:	f730 e924 	blx	27f18c <_stack+0x1ff18c>
  34ef46:	6be1      	ldr	r1, [r4, #60]
  34ef48:	9002      	str	r0, [sp, #8]
  34ef4a:	2080      	movs	r0, #128
  34ef4c:	0600      	lsls	r0, r0, #24
  34ef4e:	1809      	adds	r1, r1, r0
  34ef50:	4640      	mov	r0, r8
  34ef52:	f730 e91c 	blx	27f18c <_stack+0x1ff18c>
  34ef56:	1c01      	adds	r1, r0, #0
  34ef58:	4650      	mov	r0, sl
  34ef5a:	f730 e918 	blx	27f18c <_stack+0x1ff18c>
  34ef5e:	1c01      	adds	r1, r0, #0
  34ef60:	6b20      	ldr	r0, [r4, #48]
  34ef62:	f730 e83c 	blx	27efdc <_stack+0x1fefdc>
  34ef66:	4659      	mov	r1, fp
  34ef68:	6320      	str	r0, [r4, #48]
  34ef6a:	6b60      	ldr	r0, [r4, #52]
  34ef6c:	f730 e836 	blx	27efdc <_stack+0x1fefdc>
  34ef70:	9902      	ldr	r1, [sp, #8]
  34ef72:	6360      	str	r0, [r4, #52]
  34ef74:	6ba0      	ldr	r0, [r4, #56]
  34ef76:	f730 e832 	blx	27efdc <_stack+0x1fefdc>
  34ef7a:	63a0      	str	r0, [r4, #56]
  34ef7c:	1c20      	adds	r0, r4, #0
  34ef7e:	3030      	adds	r0, #48
  34ef80:	f740 ff7a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  34ef84:	e639      	b.n	34ebfa <_ZN7Vehicle6UpdateEi+0x31e>
  34ef86:	f736 f809 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34ef8a:	4680      	mov	r8, r0
  34ef8c:	f730 e91c 	blx	27f1c8 <_stack+0x1ff1c8>
  34ef90:	4b56      	ldr	r3, [pc, #344]	(34f0ec <_ZN7Vehicle6UpdateEi+0x810>)
  34ef92:	2101      	movs	r1, #1
  34ef94:	ae11      	add	r6, sp, #68
  34ef96:	58ea      	ldr	r2, [r5, r3]
  34ef98:	0fc3      	lsrs	r3, r0, #31
  34ef9a:	18c0      	adds	r0, r0, r3
  34ef9c:	4008      	ands	r0, r1
  34ef9e:	1ac3      	subs	r3, r0, r3
  34efa0:	009b      	lsls	r3, r3, #2
  34efa2:	589b      	ldr	r3, [r3, r2]
  34efa4:	1c30      	adds	r0, r6, #0
  34efa6:	1c21      	adds	r1, r4, #0
  34efa8:	469a      	mov	sl, r3
  34efaa:	6823      	ldr	r3, [r4, #0]
  34efac:	6ddb      	ldr	r3, [r3, #92]
  34efae:	4798      	blx	r3
  34efb0:	2300      	movs	r3, #0
  34efb2:	4640      	mov	r0, r8
  34efb4:	4651      	mov	r1, sl
  34efb6:	1c32      	adds	r2, r6, #0
  34efb8:	9300      	str	r3, [sp, #0]
  34efba:	f01f fcb7 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  34efbe:	e561      	b.n	34ea84 <_ZN7Vehicle6UpdateEi+0x1a8>
  34efc0:	2280      	movs	r2, #128
  34efc2:	0612      	lsls	r2, r2, #24
  34efc4:	18b1      	adds	r1, r6, r2
  34efc6:	1c20      	adds	r0, r4, #0
  34efc8:	f7f6 ff06 	bl	345dd8 <_ZN7Vehicle5brakeEf>
  34efcc:	e5b4      	b.n	34eb38 <_ZN7Vehicle6UpdateEi+0x25c>
  34efce:	6822      	ldr	r2, [r4, #0]
  34efd0:	23a8      	movs	r3, #168
  34efd2:	e6d8      	b.n	34ed86 <_ZN7Vehicle6UpdateEi+0x4aa>
  34efd4:	6821      	ldr	r1, [r4, #0]
  34efd6:	2388      	movs	r3, #136
  34efd8:	2080      	movs	r0, #128
  34efda:	0600      	lsls	r0, r0, #24
  34efdc:	005b      	lsls	r3, r3, #1
  34efde:	1832      	adds	r2, r6, r0
  34efe0:	58cb      	ldr	r3, [r1, r3]
  34efe2:	1c20      	adds	r0, r4, #0
  34efe4:	2100      	movs	r1, #0
  34efe6:	4798      	blx	r3
  34efe8:	e5b7      	b.n	34eb5a <_ZN7Vehicle6UpdateEi+0x27e>
  34efea:	f735 ffd7 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34efee:	59a2      	ldr	r2, [r4, r6]
  34eff0:	2173      	movs	r1, #115
  34eff2:	f01f ff45 	bl	36ee80 <_ZN12SoundManager14isSoundPlayingEii>
  34eff6:	2800      	cmp	r0, #0
  34eff8:	d129      	bne.n	34f04e <_ZN7Vehicle6UpdateEi+0x772>
  34effa:	2301      	movs	r3, #1
  34effc:	425b      	negs	r3, r3
  34effe:	51a3      	str	r3, [r4, r6]
  34f000:	e52d      	b.n	34ea5e <_ZN7Vehicle6UpdateEi+0x182>
  34f002:	6822      	ldr	r2, [r4, #0]
  34f004:	2388      	movs	r3, #136
  34f006:	005b      	lsls	r3, r3, #1
  34f008:	58d3      	ldr	r3, [r2, r3]
  34f00a:	1c20      	adds	r0, r4, #0
  34f00c:	2101      	movs	r1, #1
  34f00e:	1c32      	adds	r2, r6, #0
  34f010:	4798      	blx	r3
  34f012:	e5a7      	b.n	34eb64 <_ZN7Vehicle6UpdateEi+0x288>
  34f014:	ab14      	add	r3, sp, #80
  34f016:	469a      	mov	sl, r3
  34f018:	6823      	ldr	r3, [r4, #0]
  34f01a:	4650      	mov	r0, sl
  34f01c:	1c21      	adds	r1, r4, #0
  34f01e:	6ddb      	ldr	r3, [r3, #92]
  34f020:	4798      	blx	r3
  34f022:	4651      	mov	r1, sl
  34f024:	6888      	ldr	r0, [r1, #8]
  34f026:	2100      	movs	r1, #0
  34f028:	f72f edda 	blx	27ebe0 <_stack+0x1febe0>
  34f02c:	2800      	cmp	r0, #0
  34f02e:	d100      	bne.n	34f032 <_ZN7Vehicle6UpdateEi+0x756>
  34f030:	e521      	b.n	34ea76 <_ZN7Vehicle6UpdateEi+0x19a>
  34f032:	2301      	movs	r3, #1
  34f034:	55a3      	strb	r3, [r4, r6]
  34f036:	e520      	b.n	34ea7a <_ZN7Vehicle6UpdateEi+0x19e>
  34f038:	22c0      	movs	r2, #192
  34f03a:	2160      	movs	r1, #96
  34f03c:	0052      	lsls	r2, r2, #1
  34f03e:	438b      	bics	r3, r1
  34f040:	50a3      	str	r3, [r4, r2]
  34f042:	e563      	b.n	34eb0c <_ZN7Vehicle6UpdateEi+0x230>
  34f044:	1c20      	adds	r0, r4, #0
  34f046:	2101      	movs	r1, #1
  34f048:	f7f7 f9de 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  34f04c:	e745      	b.n	34eeda <_ZN7Vehicle6UpdateEi+0x5fe>
  34f04e:	f735 ffa5 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34f052:	59a6      	ldr	r6, [r4, r6]
  34f054:	6823      	ldr	r3, [r4, #0]
  34f056:	4682      	mov	sl, r0
  34f058:	46b0      	mov	r8, r6
  34f05a:	ae17      	add	r6, sp, #92
  34f05c:	1c30      	adds	r0, r6, #0
  34f05e:	1c21      	adds	r1, r4, #0
  34f060:	6ddb      	ldr	r3, [r3, #92]
  34f062:	4798      	blx	r3
  34f064:	4650      	mov	r0, sl
  34f066:	2173      	movs	r1, #115
  34f068:	4642      	mov	r2, r8
  34f06a:	1c33      	adds	r3, r6, #0
  34f06c:	f01f fa5a 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  34f070:	e4f5      	b.n	34ea5e <_ZN7Vehicle6UpdateEi+0x182>
  34f072:	23c0      	movs	r3, #192
  34f074:	005b      	lsls	r3, r3, #1
  34f076:	58e3      	ldr	r3, [r4, r3]
  34f078:	0118      	lsls	r0, r3, #4
  34f07a:	d400      	bmi.n	34f07e <_ZN7Vehicle6UpdateEi+0x7a2>
  34f07c:	e4ef      	b.n	34ea5e <_ZN7Vehicle6UpdateEi+0x182>
  34f07e:	1c20      	adds	r0, r4, #0
  34f080:	f7fe fb68 	bl	34d754 <_ZN7Vehicle9playSirenEv>
  34f084:	e4eb      	b.n	34ea5e <_ZN7Vehicle6UpdateEi+0x182>
  34f086:	4b1a      	ldr	r3, [pc, #104]	(34f0f0 <_ZN7Vehicle6UpdateEi+0x814>)
  34f088:	1c30      	adds	r0, r6, #0
  34f08a:	58eb      	ldr	r3, [r5, r3]
  34f08c:	681d      	ldr	r5, [r3, #0]
  34f08e:	f72f ec82 	blx	27e994 <_stack+0x1fe994>
  34f092:	1c01      	adds	r1, r0, #0
  34f094:	1c28      	adds	r0, r5, #0
  34f096:	f77e f8f9 	bl	2cd28c <_ZN18AchievementManager18recordVehicleSpeedEi>
  34f09a:	e5c2      	b.n	34ec22 <_ZN7Vehicle6UpdateEi+0x346>
  34f09c:	1c20      	adds	r0, r4, #0
  34f09e:	f7f7 fa53 	bl	346548 <_ZNK7Vehicle20isCompletelyGroundedEv>
  34f0a2:	2800      	cmp	r0, #0
  34f0a4:	d100      	bne.n	34f0a8 <_ZN7Vehicle6UpdateEi+0x7cc>
  34f0a6:	e524      	b.n	34eaf2 <_ZN7Vehicle6UpdateEi+0x216>
  34f0a8:	26c0      	movs	r6, #192
  34f0aa:	0076      	lsls	r6, r6, #1
  34f0ac:	59a3      	ldr	r3, [r4, r6]
  34f0ae:	039a      	lsls	r2, r3, #14
  34f0b0:	d500      	bpl.n	34f0b4 <_ZN7Vehicle6UpdateEi+0x7d8>
  34f0b2:	e521      	b.n	34eaf8 <_ZN7Vehicle6UpdateEi+0x21c>
  34f0b4:	6822      	ldr	r2, [r4, #0]
  34f0b6:	23a4      	movs	r3, #164
  34f0b8:	1c20      	adds	r0, r4, #0
  34f0ba:	58d3      	ldr	r3, [r2, r3]
  34f0bc:	4798      	blx	r3
  34f0be:	59a3      	ldr	r3, [r4, r6]
  34f0c0:	2260      	movs	r2, #96
  34f0c2:	4640      	mov	r0, r8
  34f0c4:	4313      	orrs	r3, r2
  34f0c6:	22c2      	movs	r2, #194
  34f0c8:	0052      	lsls	r2, r2, #1
  34f0ca:	51a3      	str	r3, [r4, r6]
  34f0cc:	50a0      	str	r0, [r4, r2]
  34f0ce:	e513      	b.n	34eaf8 <_ZN7Vehicle6UpdateEi+0x21c>
  34f0d0:	447a0000 	.word	0x447a0000
  34f0d4:	45610000 	.word	0x45610000
  34f0d8:	fffdffff 	.word	0xfffdffff
  34f0dc:	000003f6 	.word	0x000003f6
  34f0e0:	000003f7 	.word	0x000003f7
  34f0e4:	42c80000 	.word	0x42c80000
  34f0e8:	43480000 	.word	0x43480000
  34f0ec:	00003018 	.word	0x00003018
  34f0f0:	00000950 	.word	0x00000950
