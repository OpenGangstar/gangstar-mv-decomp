/* _ZN4Boat17_updateWaterSoundEv
 * Boat::_updateWaterSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56746
 * Address: 0x003369c5  Size: 0x1d0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56746
 * Status: analysis listing
 */

003369c4 <_ZN4Boat17_updateWaterSoundEv>:
  3369c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3369c6:	465f      	mov	r7, fp
  3369c8:	4656      	mov	r6, sl
  3369ca:	464d      	mov	r5, r9
  3369cc:	4644      	mov	r4, r8
  3369ce:	b4f0      	push	{r4, r5, r6, r7}
  3369d0:	b08d      	sub	sp, #52
  3369d2:	1c04      	adds	r4, r0, #0
  3369d4:	f74e fae2 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3369d8:	69a3      	ldr	r3, [r4, #24]
  3369da:	4d66      	ldr	r5, [pc, #408]	(336b74 <_ZN4Boat17_updateWaterSoundEv+0x1b0>)
  3369dc:	ae09      	add	r6, sp, #36
  3369de:	6b1b      	ldr	r3, [r3, #48]
  3369e0:	447d      	add	r5, pc
  3369e2:	1c21      	adds	r1, r4, #0
  3369e4:	881b      	ldrh	r3, [r3, #0]
  3369e6:	1c07      	adds	r7, r0, #0
  3369e8:	1c30      	adds	r0, r6, #0
  3369ea:	469a      	mov	sl, r3
  3369ec:	4b62      	ldr	r3, [pc, #392]	(336b78 <_ZN4Boat17_updateWaterSoundEv+0x1b4>)
  3369ee:	58eb      	ldr	r3, [r5, r3]
  3369f0:	681b      	ldr	r3, [r3, #0]
  3369f2:	4699      	mov	r9, r3
  3369f4:	6823      	ldr	r3, [r4, #0]
  3369f6:	6ddb      	ldr	r3, [r3, #92]
  3369f8:	4798      	blx	r3
  3369fa:	68b6      	ldr	r6, [r6, #8]
  3369fc:	23f5      	movs	r3, #245
  3369fe:	009b      	lsls	r3, r3, #2
  336a00:	46b0      	mov	r8, r6
  336a02:	58e6      	ldr	r6, [r4, r3]
  336a04:	2180      	movs	r1, #128
  336a06:	05c9      	lsls	r1, r1, #23
  336a08:	1c30      	adds	r0, r6, #0
  336a0a:	f747 ef16 	blx	27e838 <_stack+0x1fe838>
  336a0e:	2800      	cmp	r0, #0
  336a10:	d00c      	beq.n	336a2c <_ZN4Boat17_updateWaterSoundEv+0x68>
  336a12:	23a0      	movs	r3, #160
  336a14:	009b      	lsls	r3, r3, #2
  336a16:	58e1      	ldr	r1, [r4, r3]
  336a18:	4b58      	ldr	r3, [pc, #352]	(336b7c <_ZN4Boat17_updateWaterSoundEv+0x1b8>)
  336a1a:	58eb      	ldr	r3, [r5, r3]
  336a1c:	681a      	ldr	r2, [r3, #0]
  336a1e:	1d13      	adds	r3, r2, #4
  336a20:	1e50      	subs	r0, r2, #1
  336a22:	4182      	sbcs	r2, r0
  336a24:	4252      	negs	r2, r2
  336a26:	4013      	ands	r3, r2
  336a28:	4299      	cmp	r1, r3
  336a2a:	d013      	beq.n	336a54 <_ZN4Boat17_updateWaterSoundEv+0x90>
  336a2c:	258a      	movs	r5, #138
  336a2e:	00ed      	lsls	r5, r5, #3
  336a30:	5962      	ldr	r2, [r4, r5]
  336a32:	1c53      	adds	r3, r2, #1
  336a34:	d007      	beq.n	336a46 <_ZN4Boat17_updateWaterSoundEv+0x82>
  336a36:	2300      	movs	r3, #0
  336a38:	1c38      	adds	r0, r7, #0
  336a3a:	4951      	ldr	r1, [pc, #324]	(336b80 <_ZN4Boat17_updateWaterSoundEv+0x1bc>)
  336a3c:	f038 fe08 	bl	36f650 <_ZN12SoundManager4stopEiif>
  336a40:	2301      	movs	r3, #1
  336a42:	425b      	negs	r3, r3
  336a44:	5163      	str	r3, [r4, r5]
  336a46:	b00d      	add	sp, #52
  336a48:	bc3c      	pop	{r2, r3, r4, r5}
  336a4a:	4690      	mov	r8, r2
  336a4c:	4699      	mov	r9, r3
  336a4e:	46a2      	mov	sl, r4
  336a50:	46ab      	mov	fp, r5
  336a52:	bdf0      	pop	{r4, r5, r6, r7, pc}
  336a54:	45ca      	cmp	sl, r9
  336a56:	d1e9      	bne.n	336a2c <_ZN4Boat17_updateWaterSoundEv+0x68>
  336a58:	4640      	mov	r0, r8
  336a5a:	2100      	movs	r1, #0
  336a5c:	f748 e8c0 	blx	27ebe0 <_stack+0x1febe0>
  336a60:	2800      	cmp	r0, #0
  336a62:	d0e3      	beq.n	336a2c <_ZN4Boat17_updateWaterSoundEv+0x68>
  336a64:	2180      	movs	r1, #128
  336a66:	05c9      	lsls	r1, r1, #23
  336a68:	1c30      	adds	r0, r6, #0
  336a6a:	f747 ef1c 	blx	27e8a4 <_stack+0x1fe8a4>
  336a6e:	21f6      	movs	r1, #246
  336a70:	0589      	lsls	r1, r1, #22
  336a72:	1c05      	adds	r5, r0, #0
  336a74:	f748 eb8a 	blx	27f18c <_stack+0x1ff18c>
  336a78:	2100      	movs	r1, #0
  336a7a:	4680      	mov	r8, r0
  336a7c:	f748 e8b0 	blx	27ebe0 <_stack+0x1febe0>
  336a80:	2800      	cmp	r0, #0
  336a82:	d02f      	beq.n	336ae4 <_ZN4Boat17_updateWaterSoundEv+0x120>
  336a84:	2100      	movs	r1, #0
  336a86:	4688      	mov	r8, r1
  336a88:	21fc      	movs	r1, #252
  336a8a:	4640      	mov	r0, r8
  336a8c:	0589      	lsls	r1, r1, #22
  336a8e:	f748 e8a8 	blx	27ebe0 <_stack+0x1febe0>
  336a92:	2800      	cmp	r0, #0
  336a94:	d03d      	beq.n	336b12 <_ZN4Boat17_updateWaterSoundEv+0x14e>
  336a96:	493b      	ldr	r1, [pc, #236]	(336b84 <_ZN4Boat17_updateWaterSoundEv+0x1c0>)
  336a98:	1c28      	adds	r0, r5, #0
  336a9a:	f748 eb78 	blx	27f18c <_stack+0x1ff18c>
  336a9e:	21f8      	movs	r1, #248
  336aa0:	0589      	lsls	r1, r1, #22
  336aa2:	f748 eb74 	blx	27f18c <_stack+0x1ff18c>
  336aa6:	4938      	ldr	r1, [pc, #224]	(336b88 <_ZN4Boat17_updateWaterSoundEv+0x1c4>)
  336aa8:	f748 ea98 	blx	27efdc <_stack+0x1fefdc>
  336aac:	4682      	mov	sl, r0
  336aae:	258a      	movs	r5, #138
  336ab0:	00ed      	lsls	r5, r5, #3
  336ab2:	5966      	ldr	r6, [r4, r5]
  336ab4:	1c72      	adds	r2, r6, #1
  336ab6:	d03e      	beq.n	336b36 <_ZN4Boat17_updateWaterSoundEv+0x172>
  336ab8:	1c38      	adds	r0, r7, #0
  336aba:	f037 fceb 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  336abe:	1c01      	adds	r1, r0, #0
  336ac0:	4640      	mov	r0, r8
  336ac2:	f748 eb64 	blx	27f18c <_stack+0x1ff18c>
  336ac6:	1c32      	adds	r2, r6, #0
  336ac8:	1c03      	adds	r3, r0, #0
  336aca:	492d      	ldr	r1, [pc, #180]	(336b80 <_ZN4Boat17_updateWaterSoundEv+0x1bc>)
  336acc:	1c38      	adds	r0, r7, #0
  336ace:	f037 fcab 	bl	36e428 <_ZN12SoundManager9setVolumeEiif>
  336ad2:	238a      	movs	r3, #138
  336ad4:	00db      	lsls	r3, r3, #3
  336ad6:	58e2      	ldr	r2, [r4, r3]
  336ad8:	1c38      	adds	r0, r7, #0
  336ada:	4929      	ldr	r1, [pc, #164]	(336b80 <_ZN4Boat17_updateWaterSoundEv+0x1bc>)
  336adc:	4653      	mov	r3, sl
  336ade:	f037 ffc9 	bl	36ea74 <_ZN12SoundManager8setPitchEiif>
  336ae2:	e7b0      	b.n	336a46 <_ZN4Boat17_updateWaterSoundEv+0x82>
  336ae4:	21fe      	movs	r1, #254
  336ae6:	4640      	mov	r0, r8
  336ae8:	0589      	lsls	r1, r1, #22
  336aea:	f748 e87a 	blx	27ebe0 <_stack+0x1febe0>
  336aee:	2800      	cmp	r0, #0
  336af0:	d105      	bne.n	336afe <_ZN4Boat17_updateWaterSoundEv+0x13a>
  336af2:	4b26      	ldr	r3, [pc, #152]	(336b8c <_ZN4Boat17_updateWaterSoundEv+0x1c8>)
  336af4:	22fe      	movs	r2, #254
  336af6:	0592      	lsls	r2, r2, #22
  336af8:	4690      	mov	r8, r2
  336afa:	469a      	mov	sl, r3
  336afc:	e7d7      	b.n	336aae <_ZN4Boat17_updateWaterSoundEv+0xea>
  336afe:	21fe      	movs	r1, #254
  336b00:	4640      	mov	r0, r8
  336b02:	0589      	lsls	r1, r1, #22
  336b04:	f747 ed3c 	blx	27e580 <_stack+0x1fe580>
  336b08:	2800      	cmp	r0, #0
  336b0a:	d0bd      	beq.n	336a88 <_ZN4Boat17_updateWaterSoundEv+0xc4>
  336b0c:	491f      	ldr	r1, [pc, #124]	(336b8c <_ZN4Boat17_updateWaterSoundEv+0x1c8>)
  336b0e:	468a      	mov	sl, r1
  336b10:	e7cd      	b.n	336aae <_ZN4Boat17_updateWaterSoundEv+0xea>
  336b12:	2182      	movs	r1, #130
  336b14:	05c9      	lsls	r1, r1, #23
  336b16:	1c28      	adds	r0, r5, #0
  336b18:	f747 eec4 	blx	27e8a4 <_stack+0x1fe8a4>
  336b1c:	491c      	ldr	r1, [pc, #112]	(336b90 <_ZN4Boat17_updateWaterSoundEv+0x1cc>)
  336b1e:	f748 eb36 	blx	27f18c <_stack+0x1ff18c>
  336b22:	21f8      	movs	r1, #248
  336b24:	0589      	lsls	r1, r1, #22
  336b26:	f748 eb32 	blx	27f18c <_stack+0x1ff18c>
  336b2a:	21fe      	movs	r1, #254
  336b2c:	0589      	lsls	r1, r1, #22
  336b2e:	f748 ea56 	blx	27efdc <_stack+0x1fefdc>
  336b32:	4682      	mov	sl, r0
  336b34:	e7bb      	b.n	336aae <_ZN4Boat17_updateWaterSoundEv+0xea>
  336b36:	f74e fa31 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  336b3a:	239f      	movs	r3, #159
  336b3c:	0099      	lsls	r1, r3, #2
  336b3e:	2201      	movs	r2, #1
  336b40:	23fe      	movs	r3, #254
  336b42:	9007      	str	r0, [sp, #28]
  336b44:	059b      	lsls	r3, r3, #22
  336b46:	5442      	strb	r2, [r0, r1]
  336b48:	4689      	mov	r9, r1
  336b4a:	2100      	movs	r1, #0
  336b4c:	9300      	str	r3, [sp, #0]
  336b4e:	468b      	mov	fp, r1
  336b50:	9101      	str	r1, [sp, #4]
  336b52:	9202      	str	r2, [sp, #8]
  336b54:	9303      	str	r3, [sp, #12]
  336b56:	9104      	str	r1, [sp, #16]
  336b58:	2200      	movs	r2, #0
  336b5a:	4909      	ldr	r1, [pc, #36]	(336b80 <_ZN4Boat17_updateWaterSoundEv+0x1bc>)
  336b5c:	2301      	movs	r3, #1
  336b5e:	9807      	ldr	r0, [sp, #28]
  336b60:	f039 fcfa 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  336b64:	9a07      	ldr	r2, [sp, #28]
  336b66:	4659      	mov	r1, fp
  336b68:	464b      	mov	r3, r9
  336b6a:	54d1      	strb	r1, [r2, r3]
  336b6c:	1c06      	adds	r6, r0, #0
  336b6e:	5160      	str	r0, [r4, r5]
  336b70:	e7a2      	b.n	336ab8 <_ZN4Boat17_updateWaterSoundEv+0xf4>
  336b72:	46c0      	nop			(mov r8, r8)
  336b74:	0033d1a4 	.word	0x0033d1a4
  336b78:	000033a4 	.word	0x000033a4
  336b7c:	00002844 	.word	0x00002844
  336b80:	00000667 	.word	0x00000667
  336b84:	3e99999a 	.word	0x3e99999a
  336b88:	3f333333 	.word	0x3f333333
  336b8c:	3f8ccccd 	.word	0x3f8ccccd
  336b90:	3dccccd0 	.word	0x3dccccd0
