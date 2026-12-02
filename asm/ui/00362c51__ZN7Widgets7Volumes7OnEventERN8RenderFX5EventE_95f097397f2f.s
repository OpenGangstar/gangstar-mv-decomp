/* _ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE
 * Widgets::Volumes::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57848
 * Address: 0x00362c51  Size: 0x348
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57848
 * Status: analysis listing
 */

00362c50 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE>:
  362c50:	b5f0      	push	{r4, r5, r6, r7, lr}
  362c52:	4657      	mov	r7, sl
  362c54:	464e      	mov	r6, r9
  362c56:	4645      	mov	r5, r8
  362c58:	b4e0      	push	{r5, r6, r7}
  362c5a:	b08a      	sub	sp, #40
  362c5c:	1c06      	adds	r6, r0, #0
  362c5e:	1c08      	adds	r0, r1, #0
  362c60:	1c0d      	adds	r5, r1, #0
  362c62:	f7f9 f9ad 	bl	35bfc0 <_ZN8RenderFX5Event16GetCharacterPathEv>
  362c66:	4cc3      	ldr	r4, [pc, #780]	(362f74 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x324>)
  362c68:	68ab      	ldr	r3, [r5, #8]
  362c6a:	4680      	mov	r8, r0
  362c6c:	447c      	add	r4, pc
  362c6e:	2b04      	cmp	r3, #4
  362c70:	d04d      	beq.n	362d0e <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0xbe>
  362c72:	2b04      	cmp	r3, #4
  362c74:	dc0c      	bgt.n	362c90 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x40>
  362c76:	2b01      	cmp	r3, #1
  362c78:	d00f      	beq.n	362c9a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x4a>
  362c7a:	2324      	movs	r3, #36
  362c7c:	5ceb      	ldrb	r3, [r5, r3]
  362c7e:	2b00      	cmp	r3, #0
  362c80:	d000      	beq.n	362c84 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x34>
  362c82:	e0d4      	b.n	362e2e <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1de>
  362c84:	b00a      	add	sp, #40
  362c86:	bc1c      	pop	{r2, r3, r4}
  362c88:	4690      	mov	r8, r2
  362c8a:	4699      	mov	r9, r3
  362c8c:	46a2      	mov	sl, r4
  362c8e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  362c90:	2b05      	cmp	r3, #5
  362c92:	d100      	bne.n	362c96 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x46>
  362c94:	e0cd      	b.n	362e32 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1e2>
  362c96:	2b06      	cmp	r3, #6
  362c98:	d1ef      	bne.n	362c7a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2a>
  362c9a:	f7f3 f91f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  362c9e:	f7f1 fe63 	bl	354968 <_ZNK11MenuManager15isClearingFocusEv>
  362ca2:	2800      	cmp	r0, #0
  362ca4:	d1e9      	bne.n	362c7a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2a>
  362ca6:	686f      	ldr	r7, [r5, #4]
  362ca8:	49b3      	ldr	r1, [pc, #716]	(362f78 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x328>)
  362caa:	1c38      	adds	r0, r7, #0
  362cac:	1861      	adds	r1, r4, r1
  362cae:	f71b edd6 	blx	27e85c <_stack+0x1fe85c>
  362cb2:	2800      	cmp	r0, #0
  362cb4:	d000      	beq.n	362cb8 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x68>
  362cb6:	e0c8      	b.n	362e4a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1fa>
  362cb8:	49b0      	ldr	r1, [pc, #704]	(362f7c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x32c>)
  362cba:	4640      	mov	r0, r8
  362cbc:	1861      	adds	r1, r4, r1
  362cbe:	f71c e9a6 	blx	27f00c <_stack+0x1ff00c>
  362cc2:	2800      	cmp	r0, #0
  362cc4:	d004      	beq.n	362cd0 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x80>
  362cc6:	f722 f969 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362cca:	215f      	movs	r1, #95
  362ccc:	f7ff ffaa 	bl	362c24 <_ZN12SoundManager4playEibib.clone.0>
  362cd0:	49ab      	ldr	r1, [pc, #684]	(362f80 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x330>)
  362cd2:	4640      	mov	r0, r8
  362cd4:	1861      	adds	r1, r4, r1
  362cd6:	f71c e99a 	blx	27f00c <_stack+0x1ff00c>
  362cda:	2800      	cmp	r0, #0
  362cdc:	d00e      	beq.n	362cfc <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0xac>
  362cde:	f722 f95d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362ce2:	219a      	movs	r1, #154
  362ce4:	2201      	movs	r2, #1
  362ce6:	0049      	lsls	r1, r1, #1
  362ce8:	4252      	negs	r2, r2
  362cea:	2300      	movs	r3, #0
  362cec:	f00c fcb0 	bl	36f650 <_ZN12SoundManager4stopEiif>
  362cf0:	f722 f954 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362cf4:	219a      	movs	r1, #154
  362cf6:	0049      	lsls	r1, r1, #1
  362cf8:	f7ff ff94 	bl	362c24 <_ZN12SoundManager4playEibib.clone.0>
  362cfc:	f7f3 f8ee 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  362d00:	f7f3 fa20 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  362d04:	2201      	movs	r2, #1
  362d06:	2324      	movs	r3, #36
  362d08:	54ea      	strb	r2, [r5, r3]
  362d0a:	af03      	add	r7, sp, #12
  362d0c:	e07e      	b.n	362e0c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1bc>
  362d0e:	4b9a      	ldr	r3, [pc, #616]	(362f78 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x328>)
  362d10:	6868      	ldr	r0, [r5, #4]
  362d12:	18e1      	adds	r1, r4, r3
  362d14:	469a      	mov	sl, r3
  362d16:	f71b eda2 	blx	27e85c <_stack+0x1fe85c>
  362d1a:	2800      	cmp	r0, #0
  362d1c:	d1ad      	bne.n	362c7a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2a>
  362d1e:	6828      	ldr	r0, [r5, #0]
  362d20:	2396      	movs	r3, #150
  362d22:	af03      	add	r7, sp, #12
  362d24:	6802      	ldr	r2, [r0, #0]
  362d26:	005b      	lsls	r3, r3, #1
  362d28:	1c39      	adds	r1, r7, #0
  362d2a:	58d3      	ldr	r3, [r2, r3]
  362d2c:	4798      	blx	r3
  362d2e:	6878      	ldr	r0, [r7, #4]
  362d30:	9903      	ldr	r1, [sp, #12]
  362d32:	f71b edb8 	blx	27e8a4 <_stack+0x1fe8a4>
  362d36:	1c01      	adds	r1, r0, #0
  362d38:	68e8      	ldr	r0, [r5, #12]
  362d3a:	f71c e9bc 	blx	27f0b4 <_stack+0x1ff0b4>
  362d3e:	4991      	ldr	r1, [pc, #580]	(362f84 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x334>)
  362d40:	f71c e94c 	blx	27efdc <_stack+0x1fefdc>
  362d44:	21fe      	movs	r1, #254
  362d46:	0589      	lsls	r1, r1, #22
  362d48:	9009      	str	r0, [sp, #36]
  362d4a:	9108      	str	r1, [sp, #32]
  362d4c:	f71b ed74 	blx	27e838 <_stack+0x1fe838>
  362d50:	ab08      	add	r3, sp, #32
  362d52:	2800      	cmp	r0, #0
  362d54:	d100      	bne.n	362d58 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x108>
  362d56:	e094      	b.n	362e82 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x232>
  362d58:	2700      	movs	r7, #0
  362d5a:	9707      	str	r7, [sp, #28]
  362d5c:	681b      	ldr	r3, [r3, #0]
  362d5e:	1c39      	adds	r1, r7, #0
  362d60:	1c18      	adds	r0, r3, #0
  362d62:	4699      	mov	r9, r3
  362d64:	f71b ef3c 	blx	27ebe0 <_stack+0x1febe0>
  362d68:	2800      	cmp	r0, #0
  362d6a:	d000      	beq.n	362d6e <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x11e>
  362d6c:	e08b      	b.n	362e86 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x236>
  362d6e:	4983      	ldr	r1, [pc, #524]	(362f7c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x32c>)
  362d70:	464b      	mov	r3, r9
  362d72:	4640      	mov	r0, r8
  362d74:	1861      	adds	r1, r4, r1
  362d76:	9309      	str	r3, [sp, #36]
  362d78:	f71c e948 	blx	27f00c <_stack+0x1ff00c>
  362d7c:	2800      	cmp	r0, #0
  362d7e:	d004      	beq.n	362d8a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x13a>
  362d80:	f722 f90c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362d84:	215f      	movs	r1, #95
  362d86:	f7ff ff4d 	bl	362c24 <_ZN12SoundManager4playEibib.clone.0>
  362d8a:	497d      	ldr	r1, [pc, #500]	(362f80 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x330>)
  362d8c:	4640      	mov	r0, r8
  362d8e:	1861      	adds	r1, r4, r1
  362d90:	f71c e93c 	blx	27f00c <_stack+0x1ff00c>
  362d94:	2800      	cmp	r0, #0
  362d96:	d005      	beq.n	362da4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x154>
  362d98:	f722 f900 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362d9c:	219a      	movs	r1, #154
  362d9e:	0049      	lsls	r1, r1, #1
  362da0:	f7ff ff40 	bl	362c24 <_ZN12SoundManager4playEibib.clone.0>
  362da4:	4653      	mov	r3, sl
  362da6:	6868      	ldr	r0, [r5, #4]
  362da8:	18e1      	adds	r1, r4, r3
  362daa:	f71b ed58 	blx	27e85c <_stack+0x1fe85c>
  362dae:	2800      	cmp	r0, #0
  362db0:	d000      	beq.n	362db4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x164>
  362db2:	e762      	b.n	362c7a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2a>
  362db4:	6828      	ldr	r0, [r5, #0]
  362db6:	2396      	movs	r3, #150
  362db8:	af03      	add	r7, sp, #12
  362dba:	6802      	ldr	r2, [r0, #0]
  362dbc:	005b      	lsls	r3, r3, #1
  362dbe:	1c39      	adds	r1, r7, #0
  362dc0:	58d3      	ldr	r3, [r2, r3]
  362dc2:	4798      	blx	r3
  362dc4:	9903      	ldr	r1, [sp, #12]
  362dc6:	6878      	ldr	r0, [r7, #4]
  362dc8:	f71b ed6c 	blx	27e8a4 <_stack+0x1fe8a4>
  362dcc:	1c01      	adds	r1, r0, #0
  362dce:	68e8      	ldr	r0, [r5, #12]
  362dd0:	f71c e970 	blx	27f0b4 <_stack+0x1ff0b4>
  362dd4:	496b      	ldr	r1, [pc, #428]	(362f84 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x334>)
  362dd6:	f71c e902 	blx	27efdc <_stack+0x1fefdc>
  362dda:	21fe      	movs	r1, #254
  362ddc:	0589      	lsls	r1, r1, #22
  362dde:	4682      	mov	sl, r0
  362de0:	f71b ed2a 	blx	27e838 <_stack+0x1fe838>
  362de4:	2800      	cmp	r0, #0
  362de6:	d027      	beq.n	362e38 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1e8>
  362de8:	23fe      	movs	r3, #254
  362dea:	059b      	lsls	r3, r3, #22
  362dec:	469a      	mov	sl, r3
  362dee:	4963      	ldr	r1, [pc, #396]	(362f7c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x32c>)
  362df0:	4640      	mov	r0, r8
  362df2:	1861      	adds	r1, r4, r1
  362df4:	f71c e90a 	blx	27f00c <_stack+0x1ff00c>
  362df8:	2800      	cmp	r0, #0
  362dfa:	d046      	beq.n	362e8a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x23a>
  362dfc:	f722 f8ce 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362e00:	4651      	mov	r1, sl
  362e02:	f00b ff25 	bl	36ec50 <_ZN12SoundManager12setSfxVolumeEf>
  362e06:	2201      	movs	r2, #1
  362e08:	2324      	movs	r3, #36
  362e0a:	54ea      	strb	r2, [r5, r3]
  362e0c:	1c38      	adds	r0, r7, #0
  362e0e:	f768 f9af 	bl	2cb170 <_ZN11PreferencesC1Ev>
  362e12:	f767 fe2b 	bl	2caa6c <_ZN11Preferences18GetDefaultFilenameEv>
  362e16:	1c01      	adds	r1, r0, #0
  362e18:	1c38      	adds	r0, r7, #0
  362e1a:	f768 f86d 	bl	2caef8 <_ZN11Preferences13SampleAndSaveEPKc>
  362e1e:	6833      	ldr	r3, [r6, #0]
  362e20:	1c30      	adds	r0, r6, #0
  362e22:	699b      	ldr	r3, [r3, #24]
  362e24:	4798      	blx	r3
  362e26:	1c38      	adds	r0, r7, #0
  362e28:	f768 f978 	bl	2cb11c <_ZN11PreferencesD1Ev>
  362e2c:	e72a      	b.n	362c84 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x34>
  362e2e:	af03      	add	r7, sp, #12
  362e30:	e7ec      	b.n	362e0c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1bc>
  362e32:	4b51      	ldr	r3, [pc, #324]	(362f78 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x328>)
  362e34:	469a      	mov	sl, r3
  362e36:	e7b5      	b.n	362da4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x154>
  362e38:	4650      	mov	r0, sl
  362e3a:	2100      	movs	r1, #0
  362e3c:	f71b eed0 	blx	27ebe0 <_stack+0x1febe0>
  362e40:	2800      	cmp	r0, #0
  362e42:	d0d4      	beq.n	362dee <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x19e>
  362e44:	2300      	movs	r3, #0
  362e46:	469a      	mov	sl, r3
  362e48:	e7d1      	b.n	362dee <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x19e>
  362e4a:	68ab      	ldr	r3, [r5, #8]
  362e4c:	2b01      	cmp	r3, #1
  362e4e:	d100      	bne.n	362e52 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x202>
  362e50:	e713      	b.n	362c7a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2a>
  362e52:	494d      	ldr	r1, [pc, #308]	(362f88 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x338>)
  362e54:	1c38      	adds	r0, r7, #0
  362e56:	1861      	adds	r1, r4, r1
  362e58:	f71b ed00 	blx	27e85c <_stack+0x1fe85c>
  362e5c:	2800      	cmp	r0, #0
  362e5e:	d121      	bne.n	362ea4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x254>
  362e60:	4946      	ldr	r1, [pc, #280]	(362f7c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x32c>)
  362e62:	4640      	mov	r0, r8
  362e64:	1861      	adds	r1, r4, r1
  362e66:	f71c e8d2 	blx	27f00c <_stack+0x1ff00c>
  362e6a:	2800      	cmp	r0, #0
  362e6c:	d04d      	beq.n	362f0a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2ba>
  362e6e:	f722 f895 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362e72:	2100      	movs	r1, #0
  362e74:	f00b feec 	bl	36ec50 <_ZN12SoundManager12setSfxVolumeEf>
  362e78:	2201      	movs	r2, #1
  362e7a:	2324      	movs	r3, #36
  362e7c:	54ea      	strb	r2, [r5, r3]
  362e7e:	af03      	add	r7, sp, #12
  362e80:	e7c4      	b.n	362e0c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1bc>
  362e82:	ab09      	add	r3, sp, #36
  362e84:	e768      	b.n	362d58 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x108>
  362e86:	46b9      	mov	r9, r7
  362e88:	e771      	b.n	362d6e <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x11e>
  362e8a:	493d      	ldr	r1, [pc, #244]	(362f80 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x330>)
  362e8c:	4640      	mov	r0, r8
  362e8e:	1861      	adds	r1, r4, r1
  362e90:	f71c e8bc 	blx	27f00c <_stack+0x1ff00c>
  362e94:	2800      	cmp	r0, #0
  362e96:	d02a      	beq.n	362eee <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x29e>
  362e98:	f722 f880 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362e9c:	4651      	mov	r1, sl
  362e9e:	f00b fe87 	bl	36ebb0 <_ZN12SoundManager12setVfxVolumeEf>
  362ea2:	e7b0      	b.n	362e06 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1b6>
  362ea4:	4939      	ldr	r1, [pc, #228]	(362f8c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x33c>)
  362ea6:	1c38      	adds	r0, r7, #0
  362ea8:	1861      	adds	r1, r4, r1
  362eaa:	f71b ecd8 	blx	27e85c <_stack+0x1fe85c>
  362eae:	4680      	mov	r8, r0
  362eb0:	2800      	cmp	r0, #0
  362eb2:	d03b      	beq.n	362f2c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2dc>
  362eb4:	4936      	ldr	r1, [pc, #216]	(362f90 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x340>)
  362eb6:	1c38      	adds	r0, r7, #0
  362eb8:	1861      	adds	r1, r4, r1
  362eba:	f71b ecd0 	blx	27e85c <_stack+0x1fe85c>
  362ebe:	1e04      	subs	r4, r0, #0
  362ec0:	d000      	beq.n	362ec4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x274>
  362ec2:	e6da      	b.n	362c7a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2a>
  362ec4:	f722 f86a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362ec8:	215f      	movs	r1, #95
  362eca:	2200      	movs	r2, #0
  362ecc:	2300      	movs	r3, #0
  362ece:	9400      	str	r4, [sp, #0]
  362ed0:	f00b fd2c 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  362ed4:	68f0      	ldr	r0, [r6, #12]
  362ed6:	2800      	cmp	r0, #0
  362ed8:	d004      	beq.n	362ee4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x294>
  362eda:	6803      	ldr	r3, [r0, #0]
  362edc:	1c31      	adds	r1, r6, #0
  362ede:	2202      	movs	r2, #2
  362ee0:	6bdb      	ldr	r3, [r3, #60]
  362ee2:	4798      	blx	r3
  362ee4:	2201      	movs	r2, #1
  362ee6:	2324      	movs	r3, #36
  362ee8:	54ea      	strb	r2, [r5, r3]
  362eea:	af03      	add	r7, sp, #12
  362eec:	e78e      	b.n	362e0c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1bc>
  362eee:	4929      	ldr	r1, [pc, #164]	(362f94 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x344>)
  362ef0:	4640      	mov	r0, r8
  362ef2:	1861      	adds	r1, r4, r1
  362ef4:	f71c e88a 	blx	27f00c <_stack+0x1ff00c>
  362ef8:	2800      	cmp	r0, #0
  362efa:	d100      	bne.n	362efe <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2ae>
  362efc:	e783      	b.n	362e06 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1b6>
  362efe:	f722 f84d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362f02:	4651      	mov	r1, sl
  362f04:	f00b fefa 	bl	36ecfc <_ZN12SoundManager14setMusicVolumeEf>
  362f08:	e77d      	b.n	362e06 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1b6>
  362f0a:	491d      	ldr	r1, [pc, #116]	(362f80 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x330>)
  362f0c:	4640      	mov	r0, r8
  362f0e:	1861      	adds	r1, r4, r1
  362f10:	f71c e87c 	blx	27f00c <_stack+0x1ff00c>
  362f14:	2800      	cmp	r0, #0
  362f16:	d01b      	beq.n	362f50 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x300>
  362f18:	f722 f840 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362f1c:	2100      	movs	r1, #0
  362f1e:	f00b fe47 	bl	36ebb0 <_ZN12SoundManager12setVfxVolumeEf>
  362f22:	2201      	movs	r2, #1
  362f24:	2324      	movs	r3, #36
  362f26:	54ea      	strb	r2, [r5, r3]
  362f28:	af03      	add	r7, sp, #12
  362f2a:	e76f      	b.n	362e0c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1bc>
  362f2c:	f722 f836 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362f30:	4643      	mov	r3, r8
  362f32:	9300      	str	r3, [sp, #0]
  362f34:	215f      	movs	r1, #95
  362f36:	2200      	movs	r2, #0
  362f38:	2300      	movs	r3, #0
  362f3a:	f00b fcf7 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  362f3e:	68f0      	ldr	r0, [r6, #12]
  362f40:	2800      	cmp	r0, #0
  362f42:	d0cf      	beq.n	362ee4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x294>
  362f44:	6803      	ldr	r3, [r0, #0]
  362f46:	1c31      	adds	r1, r6, #0
  362f48:	2201      	movs	r2, #1
  362f4a:	6bdb      	ldr	r3, [r3, #60]
  362f4c:	4798      	blx	r3
  362f4e:	e7c9      	b.n	362ee4 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x294>
  362f50:	4910      	ldr	r1, [pc, #64]	(362f94 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x344>)
  362f52:	4640      	mov	r0, r8
  362f54:	1861      	adds	r1, r4, r1
  362f56:	f71c e85a 	blx	27f00c <_stack+0x1ff00c>
  362f5a:	2800      	cmp	r0, #0
  362f5c:	d100      	bne.n	362f60 <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x310>
  362f5e:	e68c      	b.n	362c7a <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x2a>
  362f60:	f722 f81c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362f64:	2100      	movs	r1, #0
  362f66:	f00b fec9 	bl	36ecfc <_ZN12SoundManager14setMusicVolumeEf>
  362f6a:	2201      	movs	r2, #1
  362f6c:	2324      	movs	r3, #36
  362f6e:	54ea      	strb	r2, [r5, r3]
  362f70:	af03      	add	r7, sp, #12
  362f72:	e74b      	b.n	362e0c <_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE+0x1bc>
  362f74:	00310f18 	.word	0x00310f18
  362f78:	fff51098 	.word	0xfff51098
  362f7c:	fff510a4 	.word	0xfff510a4
  362f80:	fff510ac 	.word	0xfff510ac
  362f84:	3d579436 	.word	0x3d579436
  362f88:	fff510c0 	.word	0xfff510c0
  362f8c:	fff50800 	.word	0xfff50800
  362f90:	fff50808 	.word	0xfff50808
  362f94:	fff510b4 	.word	0xfff510b4
