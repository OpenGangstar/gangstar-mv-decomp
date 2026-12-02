/* _ZN9GS3DStuff4loadEiRi
 * GS3DStuff::load(int, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69173
 * Address: 0x00297a45  Size: 0x1438
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69173
 * Status: analysis listing
 */

00297a44 <_ZN9GS3DStuff4loadEiRi>:
  297a44:	b5f0      	push	{r4, r5, r6, r7, lr}
  297a46:	465f      	mov	r7, fp
  297a48:	4656      	mov	r6, sl
  297a4a:	464d      	mov	r5, r9
  297a4c:	4644      	mov	r4, r8
  297a4e:	b4f0      	push	{r4, r5, r6, r7}
  297a50:	4cbc      	ldr	r4, [pc, #752]	(297d44 <_ZN9GS3DStuff4loadEiRi+0x300>)
  297a52:	1c07      	adds	r7, r0, #0
  297a54:	48bc      	ldr	r0, [pc, #752]	(297d48 <_ZN9GS3DStuff4loadEiRi+0x304>)
  297a56:	44a5      	add	sp, r4
  297a58:	4cbc      	ldr	r4, [pc, #752]	(297d4c <_ZN9GS3DStuff4loadEiRi+0x308>)
  297a5a:	1c0e      	adds	r6, r1, #0
  297a5c:	9006      	str	r0, [sp, #24]
  297a5e:	447c      	add	r4, pc
  297a60:	5823      	ldr	r3, [r4, r0]
  297a62:	681b      	ldr	r3, [r3, #0]
  297a64:	937f      	str	r3, [sp, #508]
  297a66:	f7ea fccf 	bl	282408 <_ZN11Application11GetInstanceEv>
  297a6a:	4bb9      	ldr	r3, [pc, #740]	(297d50 <_ZN9GS3DStuff4loadEiRi+0x30c>)
  297a6c:	4680      	mov	r8, r0
  297a6e:	58c5      	ldr	r5, [r0, r3]
  297a70:	6929      	ldr	r1, [r5, #16]
  297a72:	69ea      	ldr	r2, [r5, #28]
  297a74:	468a      	mov	sl, r1
  297a76:	4691      	mov	r9, r2
  297a78:	2f00      	cmp	r7, #0
  297a7a:	d02e      	beq.n	297ada <_ZN9GS3DStuff4loadEiRi+0x96>
  297a7c:	2f00      	cmp	r7, #0
  297a7e:	dd09      	ble.n	297a94 <_ZN9GS3DStuff4loadEiRi+0x50>
  297a80:	4bb4      	ldr	r3, [pc, #720]	(297d54 <_ZN9GS3DStuff4loadEiRi+0x310>)
  297a82:	1e7a      	subs	r2, r7, #1
  297a84:	0092      	lsls	r2, r2, #2
  297a86:	58e3      	ldr	r3, [r4, r3]
  297a88:	6830      	ldr	r0, [r6, #0]
  297a8a:	58d1      	ldr	r1, [r2, r3]
  297a8c:	1841      	adds	r1, r0, r1
  297a8e:	6031      	str	r1, [r6, #0]
  297a90:	2100      	movs	r1, #0
  297a92:	50d1      	str	r1, [r2, r3]
  297a94:	4bb0      	ldr	r3, [pc, #704]	(297d58 <_ZN9GS3DStuff4loadEiRi+0x314>)
  297a96:	2100      	movs	r1, #0
  297a98:	2610      	movs	r6, #16
  297a9a:	58e3      	ldr	r3, [r4, r3]
  297a9c:	681b      	ldr	r3, [r3, #0]
  297a9e:	1c18      	adds	r0, r3, #0
  297aa0:	469b      	mov	fp, r3
  297aa2:	f01d fe7d 	bl	2b57a0 <_ZN11CHudManager9showRetroEb>
  297aa6:	2f0f      	cmp	r7, #15
  297aa8:	d911      	bls.n	297ace <_ZN9GS3DStuff4loadEiRi+0x8a>
  297aaa:	1c30      	adds	r0, r6, #0
  297aac:	9e06      	ldr	r6, [sp, #24]
  297aae:	9a7f      	ldr	r2, [sp, #508]
  297ab0:	59a3      	ldr	r3, [r4, r6]
  297ab2:	681b      	ldr	r3, [r3, #0]
  297ab4:	429a      	cmp	r2, r3
  297ab6:	d001      	beq.n	297abc <_ZN9GS3DStuff4loadEiRi+0x78>
  297ab8:	f001 f9a8 	bl	298e0c <_ZN9GS3DStuff4loadEiRi+0x13c8>
  297abc:	2381      	movs	r3, #129
  297abe:	009b      	lsls	r3, r3, #2
  297ac0:	449d      	add	sp, r3
  297ac2:	bc3c      	pop	{r2, r3, r4, r5}
  297ac4:	4690      	mov	r8, r2
  297ac6:	4699      	mov	r9, r3
  297ac8:	46a2      	mov	sl, r4
  297aca:	46ab      	mov	fp, r5
  297acc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  297ace:	4ba3      	ldr	r3, [pc, #652]	(297d5c <_ZN9GS3DStuff4loadEiRi+0x318>)
  297ad0:	00bf      	lsls	r7, r7, #2
  297ad2:	18e3      	adds	r3, r4, r3
  297ad4:	59da      	ldr	r2, [r3, r7]
  297ad6:	18d3      	adds	r3, r2, r3
  297ad8:	469f      	mov	pc, r3
  297ada:	f7e9 fd0d 	bl	2814f8 <_Z13PrintMemStatsv>
  297ade:	4b9e      	ldr	r3, [pc, #632]	(297d58 <_ZN9GS3DStuff4loadEiRi+0x314>)
  297ae0:	2100      	movs	r1, #0
  297ae2:	58e3      	ldr	r3, [r4, r3]
  297ae4:	6818      	ldr	r0, [r3, #0]
  297ae6:	f01d fe5b 	bl	2b57a0 <_ZN11CHudManager9showRetroEb>
  297aea:	f01b ff1d 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  297aee:	f01b fc71 	bl	2b33d4 <_ZN16SceneNodeManager5setupEv>
  297af2:	2601      	movs	r6, #1
  297af4:	e7d9      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297af6:	f071 f947 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  297afa:	f06f f92d 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  297afe:	2800      	cmp	r0, #0
  297b00:	d101      	bne.n	297b06 <_ZN9GS3DStuff4loadEiRi+0xc2>
  297b02:	f000 fcf1 	bl	2984e8 <_ZN9GS3DStuff4loadEiRi+0xaa4>
  297b06:	4658      	mov	r0, fp
  297b08:	f01d fe9a 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  297b0c:	2101      	movs	r1, #1
  297b0e:	4640      	mov	r0, r8
  297b10:	f7eb fe16 	bl	283740 <_ZN11Application10SetDrawAllEb>
  297b14:	f7ea fc78 	bl	282408 <_ZN11Application11GetInstanceEv>
  297b18:	4b91      	ldr	r3, [pc, #580]	(297d60 <_ZN9GS3DStuff4loadEiRi+0x31c>)
  297b1a:	58c5      	ldr	r5, [r0, r3]
  297b1c:	1c28      	adds	r0, r5, #0
  297b1e:	f029 fac3 	bl	2c10a8 <_ZN15CControlManager4initEv>
  297b22:	1c28      	adds	r0, r5, #0
  297b24:	f029 fb04 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  297b28:	2800      	cmp	r0, #0
  297b2a:	d001      	beq.n	297b30 <_ZN9GS3DStuff4loadEiRi+0xec>
  297b2c:	f000 fe29 	bl	298782 <_ZN9GS3DStuff4loadEiRi+0xd3e>
  297b30:	f0be f9d4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  297b34:	f0bc ff0e 	bl	354954 <_ZNK11MenuManager11getPlaylistEv>
  297b38:	1c05      	adds	r5, r0, #0
  297b3a:	1c42      	adds	r2, r0, #1
  297b3c:	db08      	blt.n	297b50 <_ZN9GS3DStuff4loadEiRi+0x10c>
  297b3e:	f7ed fa2d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  297b42:	f0d6 fba9 	bl	36e298 <_ZN12SoundManager12useIPodRadioEv>
  297b46:	f7ed fa29 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  297b4a:	1c29      	adds	r1, r5, #0
  297b4c:	f0d6 fbc2 	bl	36e2d4 <_ZN12SoundManager11setPlaylistEi>
  297b50:	4b84      	ldr	r3, [pc, #528]	(297d64 <_ZN9GS3DStuff4loadEiRi+0x320>)
  297b52:	58e3      	ldr	r3, [r4, r3]
  297b54:	781b      	ldrb	r3, [r3, #0]
  297b56:	2b00      	cmp	r3, #0
  297b58:	d001      	beq.n	297b5e <_ZN9GS3DStuff4loadEiRi+0x11a>
  297b5a:	f000 fe00 	bl	29875e <_ZN9GS3DStuff4loadEiRi+0xd1a>
  297b5e:	4658      	mov	r0, fp
  297b60:	f01e fd9c 	bl	2b669c <_ZN11CHudManager6enableEv>
  297b64:	2610      	movs	r6, #16
  297b66:	e7a0      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297b68:	4f7f      	ldr	r7, [pc, #508]	(297d68 <_ZN9GS3DStuff4loadEiRi+0x324>)
  297b6a:	20c2      	movs	r0, #194
  297b6c:	4a7f      	ldr	r2, [pc, #508]	(297d6c <_ZN9GS3DStuff4loadEiRi+0x328>)
  297b6e:	19e7      	adds	r7, r4, r7
  297b70:	1c39      	adds	r1, r7, #0
  297b72:	2301      	movs	r3, #1
  297b74:	0080      	lsls	r0, r0, #2
  297b76:	f7e9 fcd3 	bl	281520 <_Z11CustomAllocjPKcii>
  297b7a:	1c06      	adds	r6, r0, #0
  297b7c:	f073 ff40 	bl	30ba00 <_ZN18BulletTraceManagerC1Ev>
  297b80:	4b7b      	ldr	r3, [pc, #492]	(297d70 <_ZN9GS3DStuff4loadEiRi+0x32c>)
  297b82:	4649      	mov	r1, r9
  297b84:	58e5      	ldr	r5, [r4, r3]
  297b86:	602e      	str	r6, [r5, #0]
  297b88:	6848      	ldr	r0, [r1, #4]
  297b8a:	1c31      	adds	r1, r6, #0
  297b8c:	260f      	movs	r6, #15
  297b8e:	6803      	ldr	r3, [r0, #0]
  297b90:	6ddb      	ldr	r3, [r3, #92]
  297b92:	4798      	blx	r3
  297b94:	682b      	ldr	r3, [r5, #0]
  297b96:	681a      	ldr	r2, [r3, #0]
  297b98:	3a0c      	subs	r2, #12
  297b9a:	6810      	ldr	r0, [r2, #0]
  297b9c:	1818      	adds	r0, r3, r0
  297b9e:	f7ea faa5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  297ba2:	20ba      	movs	r0, #186
  297ba4:	1c39      	adds	r1, r7, #0
  297ba6:	4a73      	ldr	r2, [pc, #460]	(297d74 <_ZN9GS3DStuff4loadEiRi+0x330>)
  297ba8:	2301      	movs	r3, #1
  297baa:	0040      	lsls	r0, r0, #1
  297bac:	f7e9 fcb8 	bl	281520 <_Z11CustomAllocjPKcii>
  297bb0:	1c05      	adds	r5, r0, #0
  297bb2:	f04b f8d9 	bl	2e2d68 <_ZN8TrailMgrC1Ev>
  297bb6:	4b70      	ldr	r3, [pc, #448]	(297d78 <_ZN9GS3DStuff4loadEiRi+0x334>)
  297bb8:	2104      	movs	r1, #4
  297bba:	223c      	movs	r2, #60
  297bbc:	58e3      	ldr	r3, [r4, r3]
  297bbe:	1c28      	adds	r0, r5, #0
  297bc0:	601d      	str	r5, [r3, #0]
  297bc2:	2396      	movs	r3, #150
  297bc4:	009b      	lsls	r3, r3, #2
  297bc6:	9300      	str	r3, [sp, #0]
  297bc8:	4b6c      	ldr	r3, [pc, #432]	(297d7c <_ZN9GS3DStuff4loadEiRi+0x338>)
  297bca:	9301      	str	r3, [sp, #4]
  297bcc:	4b6c      	ldr	r3, [pc, #432]	(297d80 <_ZN9GS3DStuff4loadEiRi+0x33c>)
  297bce:	9302      	str	r3, [sp, #8]
  297bd0:	2300      	movs	r3, #0
  297bd2:	f04b f881 	bl	2e2cd8 <_ZN8TrailMgr4InitEiiiiff>
  297bd6:	f7f0 fd21 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  297bda:	e766      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297bdc:	2001      	movs	r0, #1
  297bde:	f003 f8f3 	bl	29adc8 <_ZN9GSLoading13setGameLoadedEb>
  297be2:	f071 f8d1 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  297be6:	4b67      	ldr	r3, [pc, #412]	(297d84 <_ZN9GS3DStuff4loadEiRi+0x340>)
  297be8:	4d67      	ldr	r5, [pc, #412]	(297d88 <_ZN9GS3DStuff4loadEiRi+0x344>)
  297bea:	2200      	movs	r2, #0
  297bec:	58e3      	ldr	r3, [r4, r3]
  297bee:	1961      	adds	r1, r4, r5
  297bf0:	1c06      	adds	r6, r0, #0
  297bf2:	701a      	strb	r2, [r3, #0]
  297bf4:	2338      	movs	r3, #56
  297bf6:	5ccb      	ldrb	r3, [r1, r3]
  297bf8:	2b00      	cmp	r3, #0
  297bfa:	d101      	bne.n	297c00 <_ZN9GS3DStuff4loadEiRi+0x1bc>
  297bfc:	f000 fc79 	bl	2984f2 <_ZN9GS3DStuff4loadEiRi+0xaae>
  297c00:	4862      	ldr	r0, [pc, #392]	(297d8c <_ZN9GS3DStuff4loadEiRi+0x348>)
  297c02:	260e      	movs	r6, #14
  297c04:	1820      	adds	r0, r4, r0
  297c06:	f00a fa97 	bl	2a2138 <_ZN11LevelObject14loadHighlightsEPKc>
  297c0a:	4861      	ldr	r0, [pc, #388]	(297d90 <_ZN9GS3DStuff4loadEiRi+0x34c>)
  297c0c:	4961      	ldr	r1, [pc, #388]	(297d94 <_ZN9GS3DStuff4loadEiRi+0x350>)
  297c0e:	1820      	adds	r0, r4, r0
  297c10:	1861      	adds	r1, r4, r1
  297c12:	f078 fb39 	bl	310288 <_ZN9Character16loadBloodObjectsEPKcS1_>
  297c16:	4960      	ldr	r1, [pc, #384]	(297d98 <_ZN9GS3DStuff4loadEiRi+0x354>)
  297c18:	1861      	adds	r1, r4, r1
  297c1a:	1c08      	adds	r0, r1, #0
  297c1c:	f078 fb14 	bl	310248 <_ZN9Character16loadWaterObjectsEPKcS1_>
  297c20:	f0b9 f924 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  297c24:	f031 fa04 	bl	2c9030 <_ZN15BehaviorManager11getInstanceEv>
  297c28:	f031 fed2 	bl	2c99d0 <_ZN15BehaviorManager14resolveScriptsEv>
  297c2c:	e73d      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297c2e:	f071 f8ab 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  297c32:	485a      	ldr	r0, [pc, #360]	(297d9c <_ZN9GS3DStuff4loadEiRi+0x358>)
  297c34:	1820      	adds	r0, r4, r0
  297c36:	f070 f9b3 	bl	307fa0 <_ZN13ScriptManager10findObjectEPKc>
  297c3a:	1f05      	subs	r5, r0, #4
  297c3c:	1e43      	subs	r3, r0, #1
  297c3e:	4198      	sbcs	r0, r3
  297c40:	4240      	negs	r0, r0
  297c42:	4005      	ands	r5, r0
  297c44:	682b      	ldr	r3, [r5, #0]
  297c46:	1c28      	adds	r0, r5, #0
  297c48:	691b      	ldr	r3, [r3, #16]
  297c4a:	4798      	blx	r3
  297c4c:	686a      	ldr	r2, [r5, #4]
  297c4e:	23b6      	movs	r3, #182
  297c50:	005b      	lsls	r3, r3, #1
  297c52:	58d3      	ldr	r3, [r2, r3]
  297c54:	1d28      	adds	r0, r5, #4
  297c56:	4798      	blx	r3
  297c58:	4b51      	ldr	r3, [pc, #324]	(297da0 <_ZN9GS3DStuff4loadEiRi+0x35c>)
  297c5a:	58e3      	ldr	r3, [r4, r3]
  297c5c:	6819      	ldr	r1, [r3, #0]
  297c5e:	f030 fa85 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  297c62:	4b50      	ldr	r3, [pc, #320]	(297da4 <_ZN9GS3DStuff4loadEiRi+0x360>)
  297c64:	1c28      	adds	r0, r5, #0
  297c66:	58e6      	ldr	r6, [r4, r3]
  297c68:	4b4f      	ldr	r3, [pc, #316]	(297da8 <_ZN9GS3DStuff4loadEiRi+0x364>)
  297c6a:	6035      	str	r5, [r6, #0]
  297c6c:	58e3      	ldr	r3, [r4, r3]
  297c6e:	601d      	str	r5, [r3, #0]
  297c70:	4b4e      	ldr	r3, [pc, #312]	(297dac <_ZN9GS3DStuff4loadEiRi+0x368>)
  297c72:	682a      	ldr	r2, [r5, #0]
  297c74:	58e3      	ldr	r3, [r4, r3]
  297c76:	681f      	ldr	r7, [r3, #0]
  297c78:	2390      	movs	r3, #144
  297c7a:	58d3      	ldr	r3, [r2, r3]
  297c7c:	4798      	blx	r3
  297c7e:	2200      	movs	r2, #0
  297c80:	1c01      	adds	r1, r0, #0
  297c82:	1c38      	adds	r0, r7, #0
  297c84:	f02f fe3e 	bl	2c7904 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  297c88:	4b49      	ldr	r3, [pc, #292]	(297db0 <_ZN9GS3DStuff4loadEiRi+0x36c>)
  297c8a:	6832      	ldr	r2, [r6, #0]
  297c8c:	58e3      	ldr	r3, [r4, r3]
  297c8e:	1d11      	adds	r1, r2, #4
  297c90:	1e55      	subs	r5, r2, #1
  297c92:	41aa      	sbcs	r2, r5
  297c94:	6818      	ldr	r0, [r3, #0]
  297c96:	4252      	negs	r2, r2
  297c98:	4011      	ands	r1, r2
  297c9a:	6803      	ldr	r3, [r0, #0]
  297c9c:	689b      	ldr	r3, [r3, #8]
  297c9e:	4798      	blx	r3
  297ca0:	6832      	ldr	r2, [r6, #0]
  297ca2:	465e      	mov	r6, fp
  297ca4:	1d13      	adds	r3, r2, #4
  297ca6:	1e51      	subs	r1, r2, #1
  297ca8:	418a      	sbcs	r2, r1
  297caa:	4252      	negs	r2, r2
  297cac:	4013      	ands	r3, r2
  297cae:	229c      	movs	r2, #156
  297cb0:	58b2      	ldr	r2, [r6, r2]
  297cb2:	260c      	movs	r6, #12
  297cb4:	2a00      	cmp	r2, #0
  297cb6:	d100      	bne.n	297cba <_ZN9GS3DStuff4loadEiRi+0x276>
  297cb8:	e6f7      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297cba:	6653      	str	r3, [r2, #100]
  297cbc:	e6f5      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297cbe:	4b3d      	ldr	r3, [pc, #244]	(297db4 <_ZN9GS3DStuff4loadEiRi+0x370>)
  297cc0:	4a3d      	ldr	r2, [pc, #244]	(297db8 <_ZN9GS3DStuff4loadEiRi+0x374>)
  297cc2:	4648      	mov	r0, r9
  297cc4:	58e3      	ldr	r3, [r4, r3]
  297cc6:	18a2      	adds	r2, r4, r2
  297cc8:	260b      	movs	r6, #11
  297cca:	6819      	ldr	r1, [r3, #0]
  297ccc:	f7f9 ffe6 	bl	291c9c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc>
  297cd0:	4b3a      	ldr	r3, [pc, #232]	(297dbc <_ZN9GS3DStuff4loadEiRi+0x378>)
  297cd2:	4a3b      	ldr	r2, [pc, #236]	(297dc0 <_ZN9GS3DStuff4loadEiRi+0x37c>)
  297cd4:	58e3      	ldr	r3, [r4, r3]
  297cd6:	18a2      	adds	r2, r4, r2
  297cd8:	6018      	str	r0, [r3, #0]
  297cda:	4b3a      	ldr	r3, [pc, #232]	(297dc4 <_ZN9GS3DStuff4loadEiRi+0x380>)
  297cdc:	4648      	mov	r0, r9
  297cde:	58e3      	ldr	r3, [r4, r3]
  297ce0:	6819      	ldr	r1, [r3, #0]
  297ce2:	f7f9 ffdb 	bl	291c9c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc>
  297ce6:	4b38      	ldr	r3, [pc, #224]	(297dc8 <_ZN9GS3DStuff4loadEiRi+0x384>)
  297ce8:	58e3      	ldr	r3, [r4, r3]
  297cea:	6018      	str	r0, [r3, #0]
  297cec:	e6dd      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297cee:	4656      	mov	r6, sl
  297cf0:	6833      	ldr	r3, [r6, #0]
  297cf2:	2680      	movs	r6, #128
  297cf4:	4650      	mov	r0, sl
  297cf6:	599b      	ldr	r3, [r3, r6]
  297cf8:	2110      	movs	r1, #16
  297cfa:	2200      	movs	r2, #0
  297cfc:	4798      	blx	r3
  297cfe:	491a      	ldr	r1, [pc, #104]	(297d68 <_ZN9GS3DStuff4loadEiRi+0x324>)
  297d00:	2301      	movs	r3, #1
  297d02:	4a32      	ldr	r2, [pc, #200]	(297dcc <_ZN9GS3DStuff4loadEiRi+0x388>)
  297d04:	1861      	adds	r1, r4, r1
  297d06:	4832      	ldr	r0, [pc, #200]	(297dd0 <_ZN9GS3DStuff4loadEiRi+0x38c>)
  297d08:	f7e9 fc0a 	bl	281520 <_Z11CustomAllocjPKcii>
  297d0c:	4931      	ldr	r1, [pc, #196]	(297dd4 <_ZN9GS3DStuff4loadEiRi+0x390>)
  297d0e:	2200      	movs	r2, #0
  297d10:	1c05      	adds	r5, r0, #0
  297d12:	1861      	adds	r1, r4, r1
  297d14:	f046 ff7a 	bl	2dec0c <_ZN21CustomSkyBoxSceneNodeC1EPKci>
  297d18:	4b2f      	ldr	r3, [pc, #188]	(297dd8 <_ZN9GS3DStuff4loadEiRi+0x394>)
  297d1a:	4649      	mov	r1, r9
  297d1c:	58e3      	ldr	r3, [r4, r3]
  297d1e:	601d      	str	r5, [r3, #0]
  297d20:	6848      	ldr	r0, [r1, #4]
  297d22:	1c29      	adds	r1, r5, #0
  297d24:	6803      	ldr	r3, [r0, #0]
  297d26:	6ddb      	ldr	r3, [r3, #92]
  297d28:	4798      	blx	r3
  297d2a:	4652      	mov	r2, sl
  297d2c:	6813      	ldr	r3, [r2, #0]
  297d2e:	4650      	mov	r0, sl
  297d30:	2110      	movs	r1, #16
  297d32:	599b      	ldr	r3, [r3, r6]
  297d34:	2201      	movs	r2, #1
  297d36:	4798      	blx	r3
  297d38:	260a      	movs	r6, #10
  297d3a:	e6b6      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297d3c:	f097 f950 	bl	32efe0 <_ZN9SpawnZone11PostLoadAllEv>
  297d40:	2609      	movs	r6, #9
  297d42:	e6b2      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297d44:	fffffdfc 	.word	0xfffffdfc
  297d48:	00002ec8 	.word	0x00002ec8
  297d4c:	003dc126 	.word	0x003dc126
  297d50:	000179bc 	.word	0x000179bc
  297d54:	000035b4 	.word	0x000035b4
  297d58:	000034a4 	.word	0x000034a4
  297d5c:	fff44654 	.word	0xfff44654
  297d60:	000179e4 	.word	0x000179e4
  297d64:	00001cd4 	.word	0x00001cd4
  297d68:	fff44804 	.word	0xfff44804
  297d6c:	000007f2 	.word	0x000007f2
  297d70:	000027c4 	.word	0x000027c4
  297d74:	000007f5 	.word	0x000007f5
  297d78:	00002560 	.word	0x00002560
  297d7c:	41c80000 	.word	0x41c80000
  297d80:	3e19999a 	.word	0x3e19999a
  297d84:	000031dc 	.word	0x000031dc
  297d88:	0000d978 	.word	0x0000d978
  297d8c:	fff44b7c 	.word	0xfff44b7c
  297d90:	fff44b90 	.word	0xfff44b90
  297d94:	fff44ba4 	.word	0xfff44ba4
  297d98:	fff44bb8 	.word	0xfff44bb8
  297d9c:	fff44b60 	.word	0xfff44b60
  297da0:	000020c8 	.word	0x000020c8
  297da4:	00002844 	.word	0x00002844
  297da8:	000032cc 	.word	0x000032cc
  297dac:	00001224 	.word	0x00001224
  297db0:	000021ac 	.word	0x000021ac
  297db4:	00000be8 	.word	0x00000be8
  297db8:	fff44b3c 	.word	0xfff44b3c
  297dbc:	000020f4 	.word	0x000020f4
  297dc0:	fff44b4c 	.word	0xfff44b4c
  297dc4:	00000f4c 	.word	0x00000f4c
  297dc8:	00000f58 	.word	0x00000f58
  297dcc:	00000763 	.word	0x00000763
  297dd0:	00000594 	.word	0x00000594
  297dd4:	fff44b28 	.word	0xfff44b28
  297dd8:	000004d4 	.word	0x000004d4
  297ddc:	48e1      	ldr	r0, [pc, #900]	(298164 <_ZN9GS3DStuff4loadEiRi+0x720>)
  297dde:	1820      	adds	r0, r4, r0
  297de0:	f010 f8aa 	bl	2a7f38 <_ZN16PhysicAttributes10LoadArraysEPKc>
  297de4:	f00d fcb2 	bl	2a574c <_ZN16PhysicAttributes9InitWorldEv>
  297de8:	49df      	ldr	r1, [pc, #892]	(298168 <_ZN9GS3DStuff4loadEiRi+0x724>)
  297dea:	4ae0      	ldr	r2, [pc, #896]	(29816c <_ZN9GS3DStuff4loadEiRi+0x728>)
  297dec:	2301      	movs	r3, #1
  297dee:	1861      	adds	r1, r4, r1
  297df0:	202c      	movs	r0, #44
  297df2:	f7e9 fb95 	bl	281520 <_Z11CustomAllocjPKcii>
  297df6:	1c05      	adds	r5, r0, #0
  297df8:	f089 ff24 	bl	321c44 <_ZN10EnvZoneMgrC1Ev>
  297dfc:	4bdc      	ldr	r3, [pc, #880]	(298170 <_ZN9GS3DStuff4loadEiRi+0x72c>)
  297dfe:	58e3      	ldr	r3, [r4, r3]
  297e00:	601d      	str	r5, [r3, #0]
  297e02:	f088 ffc3 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  297e06:	f089 f93f 	bl	321088 <_ZN10EnvZoneMgr17StartAmbientSoundEv>
  297e0a:	4bda      	ldr	r3, [pc, #872]	(298174 <_ZN9GS3DStuff4loadEiRi+0x730>)
  297e0c:	58e3      	ldr	r3, [r4, r3]
  297e0e:	6818      	ldr	r0, [r3, #0]
  297e10:	f02f fd72 	bl	2c78f8 <_ZN13WeaponManager4initEv>
  297e14:	f031 fdba 	bl	2c998c <_ZN15BehaviorManager5setupEv>
  297e18:	f084 fe30 	bl	31ca7c <_ZN9Character18loadAnimationFilesEv>
  297e1c:	4ad6      	ldr	r2, [pc, #856]	(298178 <_ZN9GS3DStuff4loadEiRi+0x734>)
  297e1e:	4bd7      	ldr	r3, [pc, #860]	(29817c <_ZN9GS3DStuff4loadEiRi+0x738>)
  297e20:	48d7      	ldr	r0, [pc, #860]	(298180 <_ZN9GS3DStuff4loadEiRi+0x73c>)
  297e22:	58a2      	ldr	r2, [r4, r2]
  297e24:	58e3      	ldr	r3, [r4, r3]
  297e26:	4682      	mov	sl, r0
  297e28:	6812      	ldr	r2, [r2, #0]
  297e2a:	601a      	str	r2, [r3, #0]
  297e2c:	5823      	ldr	r3, [r4, r0]
  297e2e:	681b      	ldr	r3, [r3, #0]
  297e30:	2b00      	cmp	r3, #0
  297e32:	dc01      	bgt.n	297e38 <_ZN9GS3DStuff4loadEiRi+0x3f4>
  297e34:	f000 ffc1 	bl	298dba <_ZN9GS3DStuff4loadEiRi+0x1376>
  297e38:	4bd2      	ldr	r3, [pc, #840]	(298184 <_ZN9GS3DStuff4loadEiRi+0x740>)
  297e3a:	2200      	movs	r2, #0
  297e3c:	ad14      	add	r5, sp, #80
  297e3e:	58e6      	ldr	r6, [r4, r3]
  297e40:	4699      	mov	r9, r3
  297e42:	1c23      	adds	r3, r4, #0
  297e44:	1c2f      	adds	r7, r5, #0
  297e46:	1c14      	adds	r4, r2, #0
  297e48:	4698      	mov	r8, r3
  297e4a:	6833      	ldr	r3, [r6, #0]
  297e4c:	00a5      	lsls	r5, r4, #2
  297e4e:	1c38      	adds	r0, r7, #0
  297e50:	5959      	ldr	r1, [r3, r5]
  297e52:	f01c fbf3 	bl	2b463c <_ZN15WorldDescriptorC1EPKc>
  297e56:	1c38      	adds	r0, r7, #0
  297e58:	2100      	movs	r1, #0
  297e5a:	f7f8 f8f5 	bl	290048 <_ZN9GS3DStuff19loadCityGameObjectsERK15WorldDescriptorb>
  297e5e:	6833      	ldr	r3, [r6, #0]
  297e60:	195d      	adds	r5, r3, r5
  297e62:	6828      	ldr	r0, [r5, #0]
  297e64:	2800      	cmp	r0, #0
  297e66:	d001      	beq.n	297e6c <_ZN9GS3DStuff4loadEiRi+0x428>
  297e68:	f7e9 fad6 	bl	281418 <_ZdaPv>
  297e6c:	2300      	movs	r3, #0
  297e6e:	602b      	str	r3, [r5, #0]
  297e70:	1c38      	adds	r0, r7, #0
  297e72:	f01c fcd7 	bl	2b4824 <_ZN15WorldDescriptorD1Ev>
  297e76:	4640      	mov	r0, r8
  297e78:	4450      	add	r0, sl
  297e7a:	6803      	ldr	r3, [r0, #0]
  297e7c:	3401      	adds	r4, #1
  297e7e:	681b      	ldr	r3, [r3, #0]
  297e80:	42a3      	cmp	r3, r4
  297e82:	dce2      	bgt.n	297e4a <_ZN9GS3DStuff4loadEiRi+0x406>
  297e84:	4644      	mov	r4, r8
  297e86:	4649      	mov	r1, r9
  297e88:	5863      	ldr	r3, [r4, r1]
  297e8a:	6818      	ldr	r0, [r3, #0]
  297e8c:	2800      	cmp	r0, #0
  297e8e:	d001      	beq.n	297e94 <_ZN9GS3DStuff4loadEiRi+0x450>
  297e90:	f7e9 fac2 	bl	281418 <_ZdaPv>
  297e94:	464a      	mov	r2, r9
  297e96:	58a3      	ldr	r3, [r4, r2]
  297e98:	2200      	movs	r2, #0
  297e9a:	2608      	movs	r6, #8
  297e9c:	601a      	str	r2, [r3, #0]
  297e9e:	f095 fbd3 	bl	32d648 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv>
  297ea2:	f04c fc4b 	bl	2e473c <_ZN18SideMissionManager4initEv>
  297ea6:	e600      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297ea8:	f7ed f8c0 	bl	28502c <_ZN12CGameFactory11getInstanceEv>
  297eac:	49b6      	ldr	r1, [pc, #728]	(298188 <_ZN9GS3DStuff4loadEiRi+0x744>)
  297eae:	1c02      	adds	r2, r0, #0
  297eb0:	4650      	mov	r0, sl
  297eb2:	1861      	adds	r1, r4, r1
  297eb4:	f1dd fd86 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  297eb8:	4bb4      	ldr	r3, [pc, #720]	(29818c <_ZN9GS3DStuff4loadEiRi+0x748>)
  297eba:	1c01      	adds	r1, r0, #0
  297ebc:	2607      	movs	r6, #7
  297ebe:	58e3      	ldr	r3, [r4, r3]
  297ec0:	6018      	str	r0, [r3, #0]
  297ec2:	4648      	mov	r0, r9
  297ec4:	f03f fcda 	bl	2d787c <_ZN19CCustomSceneManager13setLowResCityEPN6glitch5scene10ISceneNodeE>
  297ec8:	4648      	mov	r0, r9
  297eca:	f03f fcad 	bl	2d7828 <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv>
  297ece:	1c05      	adds	r5, r0, #0
  297ed0:	f03e fe86 	bl	2d6be0 <_Z17GetLowResFarPlanev>
  297ed4:	1c01      	adds	r1, r0, #0
  297ed6:	1c28      	adds	r0, r5, #0
  297ed8:	f03e fee2 	bl	2d6ca0 <_ZN23CLowResCitySceneManager12setNearPlaneEf>
  297edc:	4bac      	ldr	r3, [pc, #688]	(298190 <_ZN9GS3DStuff4loadEiRi+0x74c>)
  297ede:	4648      	mov	r0, r9
  297ee0:	58e3      	ldr	r3, [r4, r3]
  297ee2:	6819      	ldr	r1, [r3, #0]
  297ee4:	f03f fe68 	bl	2d7bb8 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE>
  297ee8:	f7e9 fb06 	bl	2814f8 <_Z13PrintMemStatsv>
  297eec:	e5dd      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  297eee:	4ba9      	ldr	r3, [pc, #676]	(298194 <_ZN9GS3DStuff4loadEiRi+0x750>)
  297ef0:	58e3      	ldr	r3, [r4, r3]
  297ef2:	781b      	ldrb	r3, [r3, #0]
  297ef4:	2b00      	cmp	r3, #0
  297ef6:	d100      	bne.n	297efa <_ZN9GS3DStuff4loadEiRi+0x4b6>
  297ef8:	e2e4      	b.n	2984c4 <_ZN9GS3DStuff4loadEiRi+0xa80>
  297efa:	4f9b      	ldr	r7, [pc, #620]	(298168 <_ZN9GS3DStuff4loadEiRi+0x724>)
  297efc:	4aa6      	ldr	r2, [pc, #664]	(298198 <_ZN9GS3DStuff4loadEiRi+0x754>)
  297efe:	2301      	movs	r3, #1
  297f00:	19e1      	adds	r1, r4, r7
  297f02:	2088      	movs	r0, #136
  297f04:	f7e9 fb0c 	bl	281520 <_Z11CustomAllocjPKcii>
  297f08:	2130      	movs	r1, #48
  297f0a:	1c06      	adds	r6, r0, #0
  297f0c:	f156 ff7a 	bl	3eee04 <_ZN6glitch5scene10CBatchMeshC2Ej>
  297f10:	4ba2      	ldr	r3, [pc, #648]	(29819c <_ZN9GS3DStuff4loadEiRi+0x758>)
  297f12:	2280      	movs	r2, #128
  297f14:	49a2      	ldr	r1, [pc, #648]	(2981a0 <_ZN9GS3DStuff4loadEiRi+0x75c>)
  297f16:	58e3      	ldr	r3, [r4, r3]
  297f18:	a81f      	add	r0, sp, #124
  297f1a:	3308      	adds	r3, #8
  297f1c:	6033      	str	r3, [r6, #0]
  297f1e:	2300      	movs	r3, #0
  297f20:	50b3      	str	r3, [r6, r2]
  297f22:	2284      	movs	r2, #132
  297f24:	50b3      	str	r3, [r6, r2]
  297f26:	67f3      	str	r3, [r6, #124]
  297f28:	961f      	str	r6, [sp, #124]
  297f2a:	6873      	ldr	r3, [r6, #4]
  297f2c:	3301      	adds	r3, #1
  297f2e:	6073      	str	r3, [r6, #4]
  297f30:	5866      	ldr	r6, [r4, r1]
  297f32:	9b1f      	ldr	r3, [sp, #124]
  297f34:	9105      	str	r1, [sp, #20]
  297f36:	6832      	ldr	r2, [r6, #0]
  297f38:	6033      	str	r3, [r6, #0]
  297f3a:	921f      	str	r2, [sp, #124]
  297f3c:	f7f7 f9ea 	bl	28f314 <_ZN5boost13intrusive_ptrI19CCustomBatchMeshExtED1Ev>
  297f40:	6833      	ldr	r3, [r6, #0]
  297f42:	9329      	str	r3, [sp, #164]
  297f44:	2b00      	cmp	r3, #0
  297f46:	d002      	beq.n	297f4e <_ZN9GS3DStuff4loadEiRi+0x50a>
  297f48:	685a      	ldr	r2, [r3, #4]
  297f4a:	3201      	adds	r2, #1
  297f4c:	605a      	str	r2, [r3, #4]
  297f4e:	ae1d      	add	r6, sp, #116
  297f50:	2330      	movs	r3, #48
  297f52:	2086      	movs	r0, #134
  297f54:	22c3      	movs	r2, #195
  297f56:	6073      	str	r3, [r6, #4]
  297f58:	19e1      	adds	r1, r4, r7
  297f5a:	931d      	str	r3, [sp, #116]
  297f5c:	00d2      	lsls	r2, r2, #3
  297f5e:	2301      	movs	r3, #1
  297f60:	0080      	lsls	r0, r0, #2
  297f62:	f7e9 fadd 	bl	281520 <_Z11CustomAllocjPKcii>
  297f66:	ab29      	add	r3, sp, #164
  297f68:	9300      	str	r3, [sp, #0]
  297f6a:	2301      	movs	r3, #1
  297f6c:	1c31      	adds	r1, r6, #0
  297f6e:	2202      	movs	r2, #2
  297f70:	425b      	negs	r3, r3
  297f72:	1c07      	adds	r7, r0, #0
  297f74:	f03c ffa0 	bl	2d4eb8 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE>
  297f78:	4a8a      	ldr	r2, [pc, #552]	(2981a4 <_ZN9GS3DStuff4loadEiRi+0x760>)
  297f7a:	4e8b      	ldr	r6, [pc, #556]	(2981a8 <_ZN9GS3DStuff4loadEiRi+0x764>)
  297f7c:	1c39      	adds	r1, r7, #0
  297f7e:	58a3      	ldr	r3, [r4, r2]
  297f80:	920a      	str	r2, [sp, #40]
  297f82:	601f      	str	r7, [r3, #0]
  297f84:	464b      	mov	r3, r9
  297f86:	6858      	ldr	r0, [r3, #4]
  297f88:	6803      	ldr	r3, [r0, #0]
  297f8a:	6ddb      	ldr	r3, [r3, #92]
  297f8c:	4798      	blx	r3
  297f8e:	59a3      	ldr	r3, [r4, r6]
  297f90:	9608      	str	r6, [sp, #32]
  297f92:	781b      	ldrb	r3, [r3, #0]
  297f94:	2b00      	cmp	r3, #0
  297f96:	d001      	beq.n	297f9c <_ZN9GS3DStuff4loadEiRi+0x558>
  297f98:	f000 fbfb 	bl	298792 <_ZN9GS3DStuff4loadEiRi+0xd4e>
  297f9c:	9b0a      	ldr	r3, [sp, #40]
  297f9e:	ad14      	add	r5, sp, #80
  297fa0:	2600      	movs	r6, #0
  297fa2:	58e7      	ldr	r7, [r4, r3]
  297fa4:	46b0      	mov	r8, r6
  297fa6:	683b      	ldr	r3, [r7, #0]
  297fa8:	681a      	ldr	r2, [r3, #0]
  297faa:	3a0c      	subs	r2, #12
  297fac:	6810      	ldr	r0, [r2, #0]
  297fae:	1818      	adds	r0, r3, r0
  297fb0:	f7ea f89c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  297fb4:	4649      	mov	r1, r9
  297fb6:	1c28      	adds	r0, r5, #0
  297fb8:	f7f6 fdcc 	bl	28eb54 <_ZN27SCustomBatchCompileCallbackC1EPN6glitch5scene13CSceneManagerE>
  297fbc:	2394      	movs	r3, #148
  297fbe:	009b      	lsls	r3, r3, #2
  297fc0:	4648      	mov	r0, r9
  297fc2:	54c6      	strb	r6, [r0, r3]
  297fc4:	4a71      	ldr	r2, [pc, #452]	(29818c <_ZN9GS3DStuff4loadEiRi+0x748>)
  297fc6:	6840      	ldr	r0, [r0, #4]
  297fc8:	58a6      	ldr	r6, [r4, r2]
  297fca:	6803      	ldr	r3, [r0, #0]
  297fcc:	4693      	mov	fp, r2
  297fce:	6831      	ldr	r1, [r6, #0]
  297fd0:	6ddb      	ldr	r3, [r3, #92]
  297fd2:	4798      	blx	r3
  297fd4:	6833      	ldr	r3, [r6, #0]
  297fd6:	464e      	mov	r6, r9
  297fd8:	681a      	ldr	r2, [r3, #0]
  297fda:	3a0c      	subs	r2, #12
  297fdc:	6810      	ldr	r0, [r2, #0]
  297fde:	1818      	adds	r0, r3, r0
  297fe0:	f7ea f884 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  297fe4:	6833      	ldr	r3, [r6, #0]
  297fe6:	4648      	mov	r0, r9
  297fe8:	6841      	ldr	r1, [r0, #4]
  297fea:	6d9e      	ldr	r6, [r3, #88]
  297fec:	2000      	movs	r0, #0
  297fee:	ab1a      	add	r3, sp, #104
  297ff0:	6058      	str	r0, [r3, #4]
  297ff2:	6098      	str	r0, [r3, #8]
  297ff4:	901a      	str	r0, [sp, #104]
  297ff6:	4640      	mov	r0, r8
  297ff8:	683a      	ldr	r2, [r7, #0]
  297ffa:	9001      	str	r0, [sp, #4]
  297ffc:	9302      	str	r3, [sp, #8]
  297ffe:	9500      	str	r5, [sp, #0]
  298000:	2300      	movs	r3, #0
  298002:	4648      	mov	r0, r9
  298004:	47b0      	blx	r6
  298006:	9905      	ldr	r1, [sp, #20]
  298008:	5863      	ldr	r3, [r4, r1]
  29800a:	681b      	ldr	r3, [r3, #0]
  29800c:	9322      	str	r3, [sp, #136]
  29800e:	2b00      	cmp	r3, #0
  298010:	d002      	beq.n	298018 <_ZN9GS3DStuff4loadEiRi+0x5d4>
  298012:	685a      	ldr	r2, [r3, #4]
  298014:	3201      	adds	r2, #1
  298016:	605a      	str	r2, [r3, #4]
  298018:	a822      	add	r0, sp, #136
  29801a:	f7fe f891 	bl	296140 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE>
  29801e:	9822      	ldr	r0, [sp, #136]
  298020:	2800      	cmp	r0, #0
  298022:	d001      	beq.n	298028 <_ZN9GS3DStuff4loadEiRi+0x5e4>
  298024:	f7ea f862 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  298028:	9a05      	ldr	r2, [sp, #20]
  29802a:	2100      	movs	r1, #0
  29802c:	464e      	mov	r6, r9
  29802e:	58a3      	ldr	r3, [r4, r2]
  298030:	2200      	movs	r2, #0
  298032:	6818      	ldr	r0, [r3, #0]
  298034:	4653      	mov	r3, sl
  298036:	f158 fcbd 	bl	3f09b4 <_ZN6glitch5scene10CBatchMesh18quantizeComponentsEbbPNS_5video12IVideoDriverE>
  29803a:	2394      	movs	r3, #148
  29803c:	009b      	lsls	r3, r3, #2
  29803e:	2201      	movs	r2, #1
  298040:	4658      	mov	r0, fp
  298042:	54f2      	strb	r2, [r6, r3]
  298044:	5823      	ldr	r3, [r4, r0]
  298046:	6818      	ldr	r0, [r3, #0]
  298048:	6803      	ldr	r3, [r0, #0]
  29804a:	6e9b      	ldr	r3, [r3, #104]
  29804c:	4798      	blx	r3
  29804e:	4b57      	ldr	r3, [pc, #348]	(2981ac <_ZN9GS3DStuff4loadEiRi+0x768>)
  298050:	58e3      	ldr	r3, [r4, r3]
  298052:	3308      	adds	r3, #8
  298054:	9314      	str	r3, [sp, #80]
  298056:	990a      	ldr	r1, [sp, #40]
  298058:	5863      	ldr	r3, [r4, r1]
  29805a:	6818      	ldr	r0, [r3, #0]
  29805c:	f03c f9da 	bl	2d4414 <_ZN25CCustomBatchGridSceneNode17buildMaterialListEv>
  298060:	f049 fbbe 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  298064:	f049 f9e6 	bl	2e1434 <_ZN21CStreamTextureManager19getPoolableTexturesEv>
  298068:	6843      	ldr	r3, [r0, #4]
  29806a:	6802      	ldr	r2, [r0, #0]
  29806c:	1c07      	adds	r7, r0, #0
  29806e:	1a99      	subs	r1, r3, r2
  298070:	1089      	asrs	r1, r1, #2
  298072:	2900      	cmp	r1, #0
  298074:	d06d      	beq.n	298152 <_ZN9GS3DStuff4loadEiRi+0x70e>
  298076:	9e05      	ldr	r6, [sp, #20]
  298078:	494d      	ldr	r1, [pc, #308]	(2981b0 <_ZN9GS3DStuff4loadEiRi+0x76c>)
  29807a:	2000      	movs	r0, #0
  29807c:	59a6      	ldr	r6, [r4, r6]
  29807e:	4694      	mov	ip, r2
  298080:	9007      	str	r0, [sp, #28]
  298082:	9608      	str	r6, [sp, #32]
  298084:	468b      	mov	fp, r1
  298086:	ad14      	add	r5, sp, #80
  298088:	ae21      	add	r6, sp, #132
  29808a:	46a1      	mov	r9, r4
  29808c:	1c1a      	adds	r2, r3, #0
  29808e:	9b08      	ldr	r3, [sp, #32]
  298090:	6819      	ldr	r1, [r3, #0]
  298092:	6a0c      	ldr	r4, [r1, #32]
  298094:	6a4b      	ldr	r3, [r1, #36]
  298096:	1b1b      	subs	r3, r3, r4
  298098:	109b      	asrs	r3, r3, #2
  29809a:	1c1c      	adds	r4, r3, #0
  29809c:	465b      	mov	r3, fp
  29809e:	4363      	muls	r3, r4
  2980a0:	2b00      	cmp	r3, #0
  2980a2:	d04c      	beq.n	29813e <_ZN9GS3DStuff4loadEiRi+0x6fa>
  2980a4:	0080      	lsls	r0, r0, #2
  2980a6:	2200      	movs	r2, #0
  2980a8:	4682      	mov	sl, r0
  2980aa:	4690      	mov	r8, r2
  2980ac:	e015      	b.n	2980da <_ZN9GS3DStuff4loadEiRi+0x696>
  2980ae:	2b00      	cmp	r3, #0
  2980b0:	d002      	beq.n	2980b8 <_ZN9GS3DStuff4loadEiRi+0x674>
  2980b2:	1c18      	adds	r0, r3, #0
  2980b4:	f7ea f81a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2980b8:	9805      	ldr	r0, [sp, #20]
  2980ba:	464c      	mov	r4, r9
  2980bc:	2201      	movs	r2, #1
  2980be:	5823      	ldr	r3, [r4, r0]
  2980c0:	4490      	add	r8, r2
  2980c2:	4642      	mov	r2, r8
  2980c4:	6819      	ldr	r1, [r3, #0]
  2980c6:	6a48      	ldr	r0, [r1, #36]
  2980c8:	6a0b      	ldr	r3, [r1, #32]
  2980ca:	1ac3      	subs	r3, r0, r3
  2980cc:	109b      	asrs	r3, r3, #2
  2980ce:	1c1c      	adds	r4, r3, #0
  2980d0:	465b      	mov	r3, fp
  2980d2:	4363      	muls	r3, r4
  2980d4:	4543      	cmp	r3, r8
  2980d6:	d800      	bhi.n	2980da <_ZN9GS3DStuff4loadEiRi+0x696>
  2980d8:	e336      	b.n	298748 <_ZN9GS3DStuff4loadEiRi+0xd04>
  2980da:	680b      	ldr	r3, [r1, #0]
  2980dc:	1c30      	adds	r0, r6, #0
  2980de:	699b      	ldr	r3, [r3, #24]
  2980e0:	4798      	blx	r3
  2980e2:	6834      	ldr	r4, [r6, #0]
  2980e4:	1c30      	adds	r0, r6, #0
  2980e6:	f7eb fd6d 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2980ea:	2000      	movs	r0, #0
  2980ec:	6028      	str	r0, [r5, #0]
  2980ee:	2102      	movs	r1, #2
  2980f0:	2200      	movs	r2, #0
  2980f2:	6860      	ldr	r0, [r4, #4]
  2980f4:	f1a1 f910 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2980f8:	2200      	movs	r2, #0
  2980fa:	1c01      	adds	r1, r0, #0
  2980fc:	1c2b      	adds	r3, r5, #0
  2980fe:	1c20      	adds	r0, r4, #0
  298100:	f19f feee 	bl	437ee0 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  298104:	683b      	ldr	r3, [r7, #0]
  298106:	4651      	mov	r1, sl
  298108:	5858      	ldr	r0, [r3, r1]
  29810a:	f047 fc3f 	bl	2df98c <_ZN14CStreamTexture14getPoolTextureEv>
  29810e:	682b      	ldr	r3, [r5, #0]
  298110:	4298      	cmp	r0, r3
  298112:	d1cc      	bne.n	2980ae <_ZN9GS3DStuff4loadEiRi+0x66a>
  298114:	683b      	ldr	r3, [r7, #0]
  298116:	4652      	mov	r2, sl
  298118:	1c21      	adds	r1, r4, #0
  29811a:	5898      	ldr	r0, [r3, r2]
  29811c:	f048 f9e6 	bl	2e04ec <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE>
  298120:	683b      	ldr	r3, [r7, #0]
  298122:	4654      	mov	r4, sl
  298124:	4641      	mov	r1, r8
  298126:	5918      	ldr	r0, [r3, r4]
  298128:	f047 fc3e 	bl	2df9a8 <_ZN14CStreamTexture17setPoolMaterialIDEi>
  29812c:	6828      	ldr	r0, [r5, #0]
  29812e:	2800      	cmp	r0, #0
  298130:	d100      	bne.n	298134 <_ZN9GS3DStuff4loadEiRi+0x6f0>
  298132:	e309      	b.n	298748 <_ZN9GS3DStuff4loadEiRi+0xd04>
  298134:	f7e9 ffda 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  298138:	6839      	ldr	r1, [r7, #0]
  29813a:	687a      	ldr	r2, [r7, #4]
  29813c:	468c      	mov	ip, r1
  29813e:	9907      	ldr	r1, [sp, #28]
  298140:	4664      	mov	r4, ip
  298142:	1b13      	subs	r3, r2, r4
  298144:	3101      	adds	r1, #1
  298146:	109b      	asrs	r3, r3, #2
  298148:	9107      	str	r1, [sp, #28]
  29814a:	1c08      	adds	r0, r1, #0
  29814c:	428b      	cmp	r3, r1
  29814e:	d89e      	bhi.n	29808e <_ZN9GS3DStuff4loadEiRi+0x64a>
  298150:	464c      	mov	r4, r9
  298152:	9829      	ldr	r0, [sp, #164]
  298154:	2606      	movs	r6, #6
  298156:	2800      	cmp	r0, #0
  298158:	d100      	bne.n	29815c <_ZN9GS3DStuff4loadEiRi+0x718>
  29815a:	e4a6      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  29815c:	f7e9 ffc6 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  298160:	e4a3      	b.n	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  298162:	46c0      	nop			(mov r8, r8)
  298164:	fff44b10 	.word	0xfff44b10
  298168:	fff44804 	.word	0xfff44804
  29816c:	00000715 	.word	0x00000715
  298170:	00000b44 	.word	0x00000b44
  298174:	00001224 	.word	0x00001224
  298178:	000021ac 	.word	0x000021ac
  29817c:	00001b6c 	.word	0x00001b6c
  298180:	00002120 	.word	0x00002120
  298184:	00002f9c 	.word	0x00002f9c
  298188:	fff44afc 	.word	0xfff44afc
  29818c:	0000219c 	.word	0x0000219c
  298190:	00003414 	.word	0x00003414
  298194:	00000df4 	.word	0x00000df4
  298198:	00000616 	.word	0x00000616
  29819c:	00002abc 	.word	0x00002abc
  2981a0:	00000b24 	.word	0x00000b24
  2981a4:	000029ec 	.word	0x000029ec
  2981a8:	00002684 	.word	0x00002684
  2981ac:	0000150c 	.word	0x0000150c
  2981b0:	cccccccd 	.word	0xcccccccd
  2981b4:	f0b8 fe5a 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2981b8:	f0b8 fe58 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2981bc:	4bdd      	ldr	r3, [pc, #884]	(298534 <_ZN9GS3DStuff4loadEiRi+0xaf0>)
  2981be:	6805      	ldr	r5, [r0, #0]
  2981c0:	269a      	movs	r6, #154
  2981c2:	58e3      	ldr	r3, [r4, r3]
  2981c4:	682f      	ldr	r7, [r5, #0]
  2981c6:	0076      	lsls	r6, r6, #1
  2981c8:	68d8      	ldr	r0, [r3, #12]
  2981ca:	f7e6 ede2 	blx	27ed90 <_stack+0x1fed90>
  2981ce:	59bb      	ldr	r3, [r7, r6]
  2981d0:	1c01      	adds	r1, r0, #0
  2981d2:	1c28      	adds	r0, r5, #0
  2981d4:	4798      	blx	r3
  2981d6:	f049 fb03 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2981da:	f049 f923 	bl	2e1424 <_ZN21CStreamTextureManager4InitEv>
  2981de:	f7e9 f98b 	bl	2814f8 <_Z13PrintMemStatsv>
  2981e2:	f7ed fb1d 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2981e6:	49d4      	ldr	r1, [pc, #848]	(298538 <_ZN9GS3DStuff4loadEiRi+0xaf4>)
  2981e8:	1c02      	adds	r2, r0, #0
  2981ea:	4650      	mov	r0, sl
  2981ec:	1861      	adds	r1, r4, r1
  2981ee:	f1dd fbe9 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2981f2:	4bd2      	ldr	r3, [pc, #840]	(29853c <_ZN9GS3DStuff4loadEiRi+0xaf8>)
  2981f4:	1c01      	adds	r1, r0, #0
  2981f6:	58e3      	ldr	r3, [r4, r3]
  2981f8:	6018      	str	r0, [r3, #0]
  2981fa:	2800      	cmp	r0, #0
  2981fc:	d004      	beq.n	298208 <_ZN9GS3DStuff4loadEiRi+0x7c4>
  2981fe:	464a      	mov	r2, r9
  298200:	6850      	ldr	r0, [r2, #4]
  298202:	6803      	ldr	r3, [r0, #0]
  298204:	6ddb      	ldr	r3, [r3, #92]
  298206:	4798      	blx	r3
  298208:	f7ec ff10 	bl	28502c <_ZN12CGameFactory11getInstanceEv>
  29820c:	4bcc      	ldr	r3, [pc, #816]	(298540 <_ZN9GS3DStuff4loadEiRi+0xafc>)
  29820e:	1c02      	adds	r2, r0, #0
  298210:	4650      	mov	r0, sl
  298212:	18e1      	adds	r1, r4, r3
  298214:	9307      	str	r3, [sp, #28]
  298216:	f1dd fbd5 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  29821a:	4eca      	ldr	r6, [pc, #808]	(298544 <_ZN9GS3DStuff4loadEiRi+0xb00>)
  29821c:	ad14      	add	r5, sp, #80
  29821e:	1c2a      	adds	r2, r5, #0
  298220:	59a3      	ldr	r3, [r4, r6]
  298222:	49c9      	ldr	r1, [pc, #804]	(298548 <_ZN9GS3DStuff4loadEiRi+0xb04>)
  298224:	9605      	str	r6, [sp, #20]
  298226:	6018      	str	r0, [r3, #0]
  298228:	2300      	movs	r3, #0
  29822a:	606b      	str	r3, [r5, #4]
  29822c:	60ab      	str	r3, [r5, #8]
  29822e:	9314      	str	r3, [sp, #80]
  298230:	f152 fbae 	bl	3ea990 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIPS1_NS_4core10SAllocatorIS4_LNS_6memory13E_MEMORY_HINTE0EEEE>
  298234:	9b14      	ldr	r3, [sp, #80]
  298236:	686a      	ldr	r2, [r5, #4]
  298238:	1ad2      	subs	r2, r2, r3
  29823a:	1092      	asrs	r2, r2, #2
  29823c:	2a00      	cmp	r2, #0
  29823e:	d02e      	beq.n	29829e <_ZN9GS3DStuff4loadEiRi+0x85a>
  298240:	2180      	movs	r1, #128
  298242:	2084      	movs	r0, #132
  298244:	044a      	lsls	r2, r1, #17
  298246:	46a0      	mov	r8, r4
  298248:	2700      	movs	r7, #0
  29824a:	ae29      	add	r6, sp, #164
  29824c:	4683      	mov	fp, r0
  29824e:	1c14      	adds	r4, r2, #0
  298250:	00ba      	lsls	r2, r7, #2
  298252:	58d1      	ldr	r1, [r2, r3]
  298254:	4658      	mov	r0, fp
  298256:	2200      	movs	r2, #0
  298258:	680b      	ldr	r3, [r1, #0]
  29825a:	581b      	ldr	r3, [r3, r0]
  29825c:	1c30      	adds	r0, r6, #0
  29825e:	4798      	blx	r3
  298260:	6830      	ldr	r0, [r6, #0]
  298262:	f19b fa1d 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  298266:	6833      	ldr	r3, [r6, #0]
  298268:	0042      	lsls	r2, r0, #1
  29826a:	1812      	adds	r2, r2, r0
  29826c:	685b      	ldr	r3, [r3, #4]
  29826e:	0092      	lsls	r2, r2, #2
  298270:	49b6      	ldr	r1, [pc, #728]	(29854c <_ZN9GS3DStuff4loadEiRi+0xb08>)
  298272:	699b      	ldr	r3, [r3, #24]
  298274:	189b      	adds	r3, r3, r2
  298276:	689b      	ldr	r3, [r3, #8]
  298278:	685a      	ldr	r2, [r3, #4]
  29827a:	4011      	ands	r1, r2
  29827c:	6059      	str	r1, [r3, #4]
  29827e:	4222      	tst	r2, r4
  298280:	d002      	beq.n	298288 <_ZN9GS3DStuff4loadEiRi+0x844>
  298282:	2201      	movs	r2, #1
  298284:	2130      	movs	r1, #48
  298286:	545a      	strb	r2, [r3, r1]
  298288:	1c30      	adds	r0, r6, #0
  29828a:	f7eb fc9b 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  29828e:	682b      	ldr	r3, [r5, #0]
  298290:	686a      	ldr	r2, [r5, #4]
  298292:	3701      	adds	r7, #1
  298294:	1ad2      	subs	r2, r2, r3
  298296:	1092      	asrs	r2, r2, #2
  298298:	4297      	cmp	r7, r2
  29829a:	d3d9      	bcc.n	298250 <_ZN9GS3DStuff4loadEiRi+0x80c>
  29829c:	4644      	mov	r4, r8
  29829e:	9e05      	ldr	r6, [sp, #20]
  2982a0:	59a3      	ldr	r3, [r4, r6]
  2982a2:	6818      	ldr	r0, [r3, #0]
  2982a4:	4baa      	ldr	r3, [pc, #680]	(298550 <_ZN9GS3DStuff4loadEiRi+0xb0c>)
  2982a6:	191b      	adds	r3, r3, r4
  2982a8:	1c19      	adds	r1, r3, #0
  2982aa:	4698      	mov	r8, r3
  2982ac:	f152 fa22 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2982b0:	1e07      	subs	r7, r0, #0
  2982b2:	d04c      	beq.n	29834e <_ZN9GS3DStuff4loadEiRi+0x90a>
  2982b4:	683b      	ldr	r3, [r7, #0]
  2982b6:	2084      	movs	r0, #132
  2982b8:	ae29      	add	r6, sp, #164
  2982ba:	581b      	ldr	r3, [r3, r0]
  2982bc:	1c39      	adds	r1, r7, #0
  2982be:	4683      	mov	fp, r0
  2982c0:	2200      	movs	r2, #0
  2982c2:	1c30      	adds	r0, r6, #0
  2982c4:	4798      	blx	r3
  2982c6:	683a      	ldr	r2, [r7, #0]
  2982c8:	23d4      	movs	r3, #212
  2982ca:	1c38      	adds	r0, r7, #0
  2982cc:	58d3      	ldr	r3, [r2, r3]
  2982ce:	218c      	movs	r1, #140
  2982d0:	4798      	blx	r3
  2982d2:	f7ec feab 	bl	28502c <_ZN12CGameFactory11getInstanceEv>
  2982d6:	9b07      	ldr	r3, [sp, #28]
  2982d8:	1c02      	adds	r2, r0, #0
  2982da:	4650      	mov	r0, sl
  2982dc:	18e1      	adds	r1, r4, r3
  2982de:	f1dd fb71 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2982e2:	4b9c      	ldr	r3, [pc, #624]	(298554 <_ZN9GS3DStuff4loadEiRi+0xb10>)
  2982e4:	464a      	mov	r2, r9
  2982e6:	1c01      	adds	r1, r0, #0
  2982e8:	58e7      	ldr	r7, [r4, r3]
  2982ea:	6038      	str	r0, [r7, #0]
  2982ec:	6850      	ldr	r0, [r2, #4]
  2982ee:	6803      	ldr	r3, [r0, #0]
  2982f0:	6ddb      	ldr	r3, [r3, #92]
  2982f2:	4798      	blx	r3
  2982f4:	4b98      	ldr	r3, [pc, #608]	(298558 <_ZN9GS3DStuff4loadEiRi+0xb14>)
  2982f6:	2200      	movs	r2, #0
  2982f8:	4641      	mov	r1, r8
  2982fa:	58e3      	ldr	r3, [r4, r3]
  2982fc:	6838      	ldr	r0, [r7, #0]
  2982fe:	701a      	strb	r2, [r3, #0]
  298300:	f152 f9f8 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  298304:	ab2a      	add	r3, sp, #168
  298306:	4698      	mov	r8, r3
  298308:	6803      	ldr	r3, [r0, #0]
  29830a:	1c07      	adds	r7, r0, #0
  29830c:	4658      	mov	r0, fp
  29830e:	581b      	ldr	r3, [r3, r0]
  298310:	2200      	movs	r2, #0
  298312:	4640      	mov	r0, r8
  298314:	1c39      	adds	r1, r7, #0
  298316:	4798      	blx	r3
  298318:	9b2a      	ldr	r3, [sp, #168]
  29831a:	2200      	movs	r2, #0
  29831c:	9320      	str	r3, [sp, #128]
  29831e:	2b00      	cmp	r3, #0
  298320:	d003      	beq.n	29832a <_ZN9GS3DStuff4loadEiRi+0x8e6>
  298322:	681a      	ldr	r2, [r3, #0]
  298324:	3201      	adds	r2, #1
  298326:	601a      	str	r2, [r3, #0]
  298328:	9a20      	ldr	r2, [sp, #128]
  29832a:	9b29      	ldr	r3, [sp, #164]
  29832c:	a820      	add	r0, sp, #128
  29832e:	9229      	str	r2, [sp, #164]
  298330:	9320      	str	r3, [sp, #128]
  298332:	f7eb fc47 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  298336:	4640      	mov	r0, r8
  298338:	f7eb fc44 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  29833c:	683a      	ldr	r2, [r7, #0]
  29833e:	23d4      	movs	r3, #212
  298340:	1c38      	adds	r0, r7, #0
  298342:	58d3      	ldr	r3, [r2, r3]
  298344:	218c      	movs	r1, #140
  298346:	4798      	blx	r3
  298348:	1c30      	adds	r0, r6, #0
  29834a:	f7eb fc3b 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  29834e:	9814      	ldr	r0, [sp, #80]
  298350:	2800      	cmp	r0, #0
  298352:	d001      	beq.n	298358 <_ZN9GS3DStuff4loadEiRi+0x914>
  298354:	f7e9 f87e 	bl	281454 <_Z10GlitchFreePv>
  298358:	4980      	ldr	r1, [pc, #512]	(29855c <_ZN9GS3DStuff4loadEiRi+0xb18>)
  29835a:	5863      	ldr	r3, [r4, r1]
  29835c:	9108      	str	r1, [sp, #32]
  29835e:	781e      	ldrb	r6, [r3, #0]
  298360:	2e00      	cmp	r6, #0
  298362:	d100      	bne.n	298366 <_ZN9GS3DStuff4loadEiRi+0x922>
  298364:	e1b4      	b.n	2986d0 <_ZN9GS3DStuff4loadEiRi+0xc8c>
  298366:	4e7e      	ldr	r6, [pc, #504]	(298560 <_ZN9GS3DStuff4loadEiRi+0xb1c>)
  298368:	20c8      	movs	r0, #200
  29836a:	4a7e      	ldr	r2, [pc, #504]	(298564 <_ZN9GS3DStuff4loadEiRi+0xb20>)
  29836c:	19a6      	adds	r6, r4, r6
  29836e:	2301      	movs	r3, #1
  298370:	1c31      	adds	r1, r6, #0
  298372:	0040      	lsls	r0, r0, #1
  298374:	f7e9 f8d4 	bl	281520 <_Z11CustomAllocjPKcii>
  298378:	2100      	movs	r1, #0
  29837a:	1c05      	adds	r5, r0, #0
  29837c:	f14f fa86 	bl	3e788c <_ZN6glitch5scene29CDummyTransformationSceneNodeC1Ei>
  298380:	4a79      	ldr	r2, [pc, #484]	(298568 <_ZN9GS3DStuff4loadEiRi+0xb24>)
  298382:	20c8      	movs	r0, #200
  298384:	1c31      	adds	r1, r6, #0
  298386:	58a3      	ldr	r3, [r4, r2]
  298388:	4690      	mov	r8, r2
  29838a:	0040      	lsls	r0, r0, #1
  29838c:	601d      	str	r5, [r3, #0]
  29838e:	4a77      	ldr	r2, [pc, #476]	(29856c <_ZN9GS3DStuff4loadEiRi+0xb28>)
  298390:	2301      	movs	r3, #1
  298392:	f7e9 f8c5 	bl	281520 <_Z11CustomAllocjPKcii>
  298396:	4f76      	ldr	r7, [pc, #472]	(298570 <_ZN9GS3DStuff4loadEiRi+0xb2c>)
  298398:	2100      	movs	r1, #0
  29839a:	1c05      	adds	r5, r0, #0
  29839c:	f14f fa76 	bl	3e788c <_ZN6glitch5scene29CDummyTransformationSceneNodeC1Ei>
  2983a0:	59e3      	ldr	r3, [r4, r7]
  2983a2:	601d      	str	r5, [r3, #0]
  2983a4:	4b73      	ldr	r3, [pc, #460]	(298574 <_ZN9GS3DStuff4loadEiRi+0xb30>)
  2983a6:	58e3      	ldr	r3, [r4, r3]
  2983a8:	781b      	ldrb	r3, [r3, #0]
  2983aa:	2b00      	cmp	r3, #0
  2983ac:	d000      	beq.n	2983b0 <_ZN9GS3DStuff4loadEiRi+0x96c>
  2983ae:	e149      	b.n	298644 <_ZN9GS3DStuff4loadEiRi+0xc00>
  2983b0:	9e08      	ldr	r6, [sp, #32]
  2983b2:	59a3      	ldr	r3, [r4, r6]
  2983b4:	781b      	ldrb	r3, [r3, #0]
  2983b6:	2b00      	cmp	r3, #0
  2983b8:	d100      	bne.n	2983bc <_ZN9GS3DStuff4loadEiRi+0x978>
  2983ba:	e1e7      	b.n	29878c <_ZN9GS3DStuff4loadEiRi+0xd48>
  2983bc:	f087 fb4c 	bl	31fa58 <_ZN7DayTime4initEv>
  2983c0:	2605      	movs	r6, #5
  2983c2:	f7ff fb72 	bl	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  2983c6:	486c      	ldr	r0, [pc, #432]	(298578 <_ZN9GS3DStuff4loadEiRi+0xb34>)
  2983c8:	4b6c      	ldr	r3, [pc, #432]	(29857c <_ZN9GS3DStuff4loadEiRi+0xb38>)
  2983ca:	4f6d      	ldr	r7, [pc, #436]	(298580 <_ZN9GS3DStuff4loadEiRi+0xb3c>)
  2983cc:	5826      	ldr	r6, [r4, r0]
  2983ce:	58e3      	ldr	r3, [r4, r3]
  2983d0:	ad14      	add	r5, sp, #80
  2983d2:	6832      	ldr	r2, [r6, #0]
  2983d4:	681b      	ldr	r3, [r3, #0]
  2983d6:	4680      	mov	r8, r0
  2983d8:	0092      	lsls	r2, r2, #2
  2983da:	58d1      	ldr	r1, [r2, r3]
  2983dc:	1c28      	adds	r0, r5, #0
  2983de:	f01c f92d 	bl	2b463c <_ZN15WorldDescriptorC1EPKc>
  2983e2:	59e3      	ldr	r3, [r4, r7]
  2983e4:	681b      	ldr	r3, [r3, #0]
  2983e6:	2b00      	cmp	r3, #0
  2983e8:	d100      	bne.n	2983ec <_ZN9GS3DStuff4loadEiRi+0x9a8>
  2983ea:	e076      	b.n	2984da <_ZN9GS3DStuff4loadEiRi+0xa96>
  2983ec:	1c28      	adds	r0, r5, #0
  2983ee:	2101      	movs	r1, #1
  2983f0:	f7f7 fe2a 	bl	290048 <_ZN9GS3DStuff19loadCityGameObjectsERK15WorldDescriptorb>
  2983f4:	6833      	ldr	r3, [r6, #0]
  2983f6:	3301      	adds	r3, #1
  2983f8:	6033      	str	r3, [r6, #0]
  2983fa:	4a62      	ldr	r2, [pc, #392]	(298584 <_ZN9GS3DStuff4loadEiRi+0xb40>)
  2983fc:	58a2      	ldr	r2, [r4, r2]
  2983fe:	6812      	ldr	r2, [r2, #0]
  298400:	429a      	cmp	r2, r3
  298402:	dd00      	ble.n	298406 <_ZN9GS3DStuff4loadEiRi+0x9c2>
  298404:	e1a4      	b.n	298750 <_ZN9GS3DStuff4loadEiRi+0xd0c>
  298406:	4641      	mov	r1, r8
  298408:	5863      	ldr	r3, [r4, r1]
  29840a:	2100      	movs	r1, #0
  29840c:	6019      	str	r1, [r3, #0]
  29840e:	59e3      	ldr	r3, [r4, r7]
  298410:	6819      	ldr	r1, [r3, #0]
  298412:	3101      	adds	r1, #1
  298414:	6019      	str	r1, [r3, #0]
  298416:	2a00      	cmp	r2, #0
  298418:	dd00      	ble.n	29841c <_ZN9GS3DStuff4loadEiRi+0x9d8>
  29841a:	e199      	b.n	298750 <_ZN9GS3DStuff4loadEiRi+0xd0c>
  29841c:	2604      	movs	r6, #4
  29841e:	1c28      	adds	r0, r5, #0
  298420:	f01c fa00 	bl	2b4824 <_ZN15WorldDescriptorD1Ev>
  298424:	f7ff fb41 	bl	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  298428:	f006 f93e 	bl	29e6a8 <_ZN17GameObjectManager5SetupEv>
  29842c:	f007 f928 	bl	29f680 <_ZN11LevelObject5setupEv>
  298430:	4b52      	ldr	r3, [pc, #328]	(29857c <_ZN9GS3DStuff4loadEiRi+0xb38>)
  298432:	2603      	movs	r6, #3
  298434:	58e0      	ldr	r0, [r4, r3]
  298436:	f7f7 fd93 	bl	28ff60 <_ZN9GS3DStuff12loadCityDescERPPc>
  29843a:	4b52      	ldr	r3, [pc, #328]	(298584 <_ZN9GS3DStuff4loadEiRi+0xb40>)
  29843c:	58e3      	ldr	r3, [r4, r3]
  29843e:	6018      	str	r0, [r3, #0]
  298440:	4b4d      	ldr	r3, [pc, #308]	(298578 <_ZN9GS3DStuff4loadEiRi+0xb34>)
  298442:	58e2      	ldr	r2, [r4, r3]
  298444:	2300      	movs	r3, #0
  298446:	6013      	str	r3, [r2, #0]
  298448:	4a4d      	ldr	r2, [pc, #308]	(298580 <_ZN9GS3DStuff4loadEiRi+0xb3c>)
  29844a:	58a2      	ldr	r2, [r4, r2]
  29844c:	6013      	str	r3, [r2, #0]
  29844e:	4a4e      	ldr	r2, [pc, #312]	(298588 <_ZN9GS3DStuff4loadEiRi+0xb44>)
  298450:	58a2      	ldr	r2, [r4, r2]
  298452:	6013      	str	r3, [r2, #0]
  298454:	f7ff fb29 	bl	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  298458:	4656      	mov	r6, sl
  29845a:	6833      	ldr	r3, [r6, #0]
  29845c:	2180      	movs	r1, #128
  29845e:	2680      	movs	r6, #128
  298460:	599b      	ldr	r3, [r3, r6]
  298462:	4650      	mov	r0, sl
  298464:	0049      	lsls	r1, r1, #1
  298466:	2201      	movs	r2, #1
  298468:	4798      	blx	r3
  29846a:	4650      	mov	r0, sl
  29846c:	6803      	ldr	r3, [r0, #0]
  29846e:	2110      	movs	r1, #16
  298470:	2201      	movs	r2, #1
  298472:	599b      	ldr	r3, [r3, r6]
  298474:	4798      	blx	r3
  298476:	4651      	mov	r1, sl
  298478:	23e0      	movs	r3, #224
  29847a:	58cb      	ldr	r3, [r1, r3]
  29847c:	2101      	movs	r1, #1
  29847e:	2004      	movs	r0, #4
  298480:	6f5a      	ldr	r2, [r3, #116]
  298482:	4646      	mov	r6, r8
  298484:	438a      	bics	r2, r1
  298486:	4936      	ldr	r1, [pc, #216]	(298560 <_ZN9GS3DStuff4loadEiRi+0xb1c>)
  298488:	675a      	str	r2, [r3, #116]
  29848a:	4a40      	ldr	r2, [pc, #256]	(29858c <_ZN9GS3DStuff4loadEiRi+0xb48>)
  29848c:	1861      	adds	r1, r4, r1
  29848e:	2301      	movs	r3, #1
  298490:	f7e9 f846 	bl	281520 <_Z11CustomAllocjPKcii>
  298494:	4b3e      	ldr	r3, [pc, #248]	(298590 <_ZN9GS3DStuff4loadEiRi+0xb4c>)
  298496:	58e3      	ldr	r3, [r4, r3]
  298498:	3308      	adds	r3, #8
  29849a:	6003      	str	r3, [r0, #0]
  29849c:	4b3d      	ldr	r3, [pc, #244]	(298594 <_ZN9GS3DStuff4loadEiRi+0xb50>)
  29849e:	58e3      	ldr	r3, [r4, r3]
  2984a0:	6018      	str	r0, [r3, #0]
  2984a2:	4b3d      	ldr	r3, [pc, #244]	(298598 <_ZN9GS3DStuff4loadEiRi+0xb54>)
  2984a4:	58e3      	ldr	r3, [r4, r3]
  2984a6:	681b      	ldr	r3, [r3, #0]
  2984a8:	6258      	str	r0, [r3, #36]
  2984aa:	6a28      	ldr	r0, [r5, #32]
  2984ac:	6803      	ldr	r3, [r0, #0]
  2984ae:	68db      	ldr	r3, [r3, #12]
  2984b0:	4798      	blx	r3
  2984b2:	4b3a      	ldr	r3, [pc, #232]	(29859c <_ZN9GS3DStuff4loadEiRi+0xb58>)
  2984b4:	2264      	movs	r2, #100
  2984b6:	58e3      	ldr	r3, [r4, r3]
  2984b8:	6018      	str	r0, [r3, #0]
  2984ba:	4b39      	ldr	r3, [pc, #228]	(2985a0 <_ZN9GS3DStuff4loadEiRi+0xb5c>)
  2984bc:	50f2      	str	r2, [r6, r3]
  2984be:	2602      	movs	r6, #2
  2984c0:	f7ff faf3 	bl	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  2984c4:	464e      	mov	r6, r9
  2984c6:	6870      	ldr	r0, [r6, #4]
  2984c8:	4a2f      	ldr	r2, [pc, #188]	(298588 <_ZN9GS3DStuff4loadEiRi+0xb44>)
  2984ca:	2606      	movs	r6, #6
  2984cc:	6803      	ldr	r3, [r0, #0]
  2984ce:	58a2      	ldr	r2, [r4, r2]
  2984d0:	6ddb      	ldr	r3, [r3, #92]
  2984d2:	6811      	ldr	r1, [r2, #0]
  2984d4:	4798      	blx	r3
  2984d6:	f7ff fae8 	bl	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  2984da:	1c28      	adds	r0, r5, #0
  2984dc:	f7f7 f8fc 	bl	28f6d8 <_ZN9GS3DStuff14loadCityVisualERK15WorldDescriptor>
  2984e0:	6833      	ldr	r3, [r6, #0]
  2984e2:	3301      	adds	r3, #1
  2984e4:	6033      	str	r3, [r6, #0]
  2984e6:	e788      	b.n	2983fa <_ZN9GS3DStuff4loadEiRi+0x9b6>
  2984e8:	4658      	mov	r0, fp
  2984ea:	f01d f9a3 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  2984ee:	f7ff fb0d 	bl	297b0c <_ZN9GS3DStuff4loadEiRi+0xc8>
  2984f2:	313c      	adds	r1, #60
  2984f4:	482b      	ldr	r0, [pc, #172]	(2985a4 <_ZN9GS3DStuff4loadEiRi+0xb60>)
  2984f6:	f7e9 f91d 	bl	281734 <_Z10StartBlockjPc>
  2984fa:	1c07      	adds	r7, r0, #0
  2984fc:	f035 fc2c 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  298500:	4929      	ldr	r1, [pc, #164]	(2985a8 <_ZN9GS3DStuff4loadEiRi+0xb64>)
  298502:	6840      	ldr	r0, [r0, #4]
  298504:	1861      	adds	r1, r4, r1
  298506:	f04d f891 	bl	2e562c <_ZN7Mission4loadEPKc>
  29850a:	1c30      	adds	r0, r6, #0
  29850c:	f071 ffec 	bl	30a4e8 <_ZN13ScriptManager11loadScriptsEv>
  298510:	1c30      	adds	r0, r6, #0
  298512:	f06e fd3d 	bl	306f90 <_ZN13ScriptManager16loadDialogSoundsEv>
  298516:	2f00      	cmp	r7, #0
  298518:	d002      	beq.n	298520 <_ZN9GS3DStuff4loadEiRi+0xadc>
  29851a:	1c38      	adds	r0, r7, #0
  29851c:	f7e8 fd66 	bl	280fec <_Z8EndBlockP8MemBlock>
  298520:	1c30      	adds	r0, r6, #0
  298522:	f072 f98d 	bl	30a840 <_ZN13ScriptManager9loadPropsEv>
  298526:	1965      	adds	r5, r4, r5
  298528:	2201      	movs	r2, #1
  29852a:	2338      	movs	r3, #56
  29852c:	54ea      	strb	r2, [r5, r3]
  29852e:	f7ff fb67 	bl	297c00 <_ZN9GS3DStuff4loadEiRi+0x1bc>
  298532:	46c0      	nop			(mov r8, r8)
  298534:	00001354 	.word	0x00001354
  298538:	fff44a4c 	.word	0xfff44a4c
  29853c:	00000590 	.word	0x00000590
  298540:	fff44a60 	.word	0xfff44a60
  298544:	00003414 	.word	0x00003414
  298548:	6d656164 	.word	0x6d656164
  29854c:	feffffff 	.word	0xfeffffff
  298550:	fff44a70 	.word	0xfff44a70
  298554:	000012f4 	.word	0x000012f4
  298558:	0000179c 	.word	0x0000179c
  29855c:	00002684 	.word	0x00002684
  298560:	fff44804 	.word	0xfff44804
  298564:	000005e5 	.word	0x000005e5
  298568:	00000be8 	.word	0x00000be8
  29856c:	000005e6 	.word	0x000005e6
  298570:	00000f4c 	.word	0x00000f4c
  298574:	00000b2c 	.word	0x00000b2c
  298578:	0000257c 	.word	0x0000257c
  29857c:	00002f9c 	.word	0x00002f9c
  298580:	00002174 	.word	0x00002174
  298584:	00002120 	.word	0x00002120
  298588:	0000219c 	.word	0x0000219c
  29858c:	00000557 	.word	0x00000557
  298590:	00000824 	.word	0x00000824
  298594:	00002c80 	.word	0x00002c80
  298598:	000030f8 	.word	0x000030f8
  29859c:	00001c40 	.word	0x00001c40
  2985a0:	000179f0 	.word	0x000179f0
  2985a4:	000bb800 	.word	0x000bb800
  2985a8:	fff44b6c 	.word	0xfff44b6c
  2985ac:	4b9b      	ldr	r3, [pc, #620]	(29881c <_ZN9GS3DStuff4loadEiRi+0xdd8>)
  2985ae:	499c      	ldr	r1, [pc, #624]	(298820 <_ZN9GS3DStuff4loadEiRi+0xddc>)
  2985b0:	2000      	movs	r0, #0
  2985b2:	58e3      	ldr	r3, [r4, r3]
  2985b4:	22b0      	movs	r2, #176
  2985b6:	4680      	mov	r8, r0
  2985b8:	681b      	ldr	r3, [r3, #0]
  2985ba:	9108      	str	r1, [sp, #32]
  2985bc:	2724      	movs	r7, #36
  2985be:	9305      	str	r3, [sp, #20]
  2985c0:	4b98      	ldr	r3, [pc, #608]	(298824 <_ZN9GS3DStuff4loadEiRi+0xde0>)
  2985c2:	4691      	mov	r9, r2
  2985c4:	1c26      	adds	r6, r4, #0
  2985c6:	9307      	str	r3, [sp, #28]
  2985c8:	9c08      	ldr	r4, [sp, #32]
  2985ca:	4641      	mov	r1, r8
  2985cc:	5933      	ldr	r3, [r6, r4]
  2985ce:	6818      	ldr	r0, [r3, #0]
  2985d0:	f005 fa46 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  2985d4:	1e04      	subs	r4, r0, #0
  2985d6:	d02c      	beq.n	298632 <_ZN9GS3DStuff4loadEiRi+0xbee>
  2985d8:	4b93      	ldr	r3, [pc, #588]	(298828 <_ZN9GS3DStuff4loadEiRi+0xde4>)
  2985da:	2090      	movs	r0, #144
  2985dc:	4682      	mov	sl, r0
  2985de:	58f5      	ldr	r5, [r6, r3]
  2985e0:	e016      	b.n	298610 <_ZN9GS3DStuff4loadEiRi+0xbcc>
  2985e2:	2b18      	cmp	r3, #24
  2985e4:	d100      	bne.n	2985e8 <_ZN9GS3DStuff4loadEiRi+0xba4>
  2985e6:	e0a0      	b.n	29872a <_ZN9GS3DStuff4loadEiRi+0xce6>
  2985e8:	2b07      	cmp	r3, #7
  2985ea:	d10b      	bne.n	298604 <_ZN9GS3DStuff4loadEiRi+0xbc0>
  2985ec:	9907      	ldr	r1, [sp, #28]
  2985ee:	4652      	mov	r2, sl
  2985f0:	5873      	ldr	r3, [r6, r1]
  2985f2:	6818      	ldr	r0, [r3, #0]
  2985f4:	6803      	ldr	r3, [r0, #0]
  2985f6:	589b      	ldr	r3, [r3, r2]
  2985f8:	4798      	blx	r3
  2985fa:	1c21      	adds	r1, r4, #0
  2985fc:	1c02      	adds	r2, r0, #0
  2985fe:	9805      	ldr	r0, [sp, #20]
  298600:	f02f fc2a 	bl	2c7e58 <_ZN13WeaponManager9addWeaponEP6WeaponR11WeaponInfos>
  298604:	6920      	ldr	r0, [r4, #16]
  298606:	f7f7 fabd 	bl	28fb84 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>
  29860a:	68e4      	ldr	r4, [r4, #12]
  29860c:	2c00      	cmp	r4, #0
  29860e:	d010      	beq.n	298632 <_ZN9GS3DStuff4loadEiRi+0xbee>
  298610:	5de3      	ldrb	r3, [r4, r7]
  298612:	5ceb      	ldrb	r3, [r5, r3]
  298614:	061b      	lsls	r3, r3, #24
  298616:	161b      	asrs	r3, r3, #24
  298618:	2b08      	cmp	r3, #8
  29861a:	d1e2      	bne.n	2985e2 <_ZN9GS3DStuff4loadEiRi+0xb9e>
  29861c:	6823      	ldr	r3, [r4, #0]
  29861e:	4648      	mov	r0, r9
  298620:	581b      	ldr	r3, [r3, r0]
  298622:	1c20      	adds	r0, r4, #0
  298624:	4798      	blx	r3
  298626:	6920      	ldr	r0, [r4, #16]
  298628:	f7f7 faac 	bl	28fb84 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>
  29862c:	68e4      	ldr	r4, [r4, #12]
  29862e:	2c00      	cmp	r4, #0
  298630:	d1ee      	bne.n	298610 <_ZN9GS3DStuff4loadEiRi+0xbcc>
  298632:	2301      	movs	r3, #1
  298634:	4498      	add	r8, r3
  298636:	4644      	mov	r4, r8
  298638:	2c03      	cmp	r4, #3
  29863a:	d1c5      	bne.n	2985c8 <_ZN9GS3DStuff4loadEiRi+0xb84>
  29863c:	1c34      	adds	r4, r6, #0
  29863e:	260d      	movs	r6, #13
  298640:	f7ff fa33 	bl	297aaa <_ZN9GS3DStuff4loadEiRi+0x66>
  298644:	f7ed f8ec 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  298648:	4978      	ldr	r1, [pc, #480]	(29882c <_ZN9GS3DStuff4loadEiRi+0xde8>)
  29864a:	1c03      	adds	r3, r0, #0
  29864c:	2201      	movs	r2, #1
  29864e:	1861      	adds	r1, r4, r1
  298650:	4650      	mov	r0, sl
  298652:	f1dd f9fb 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  298656:	4b76      	ldr	r3, [pc, #472]	(298830 <_ZN9GS3DStuff4loadEiRi+0xdec>)
  298658:	4a76      	ldr	r2, [pc, #472]	(298834 <_ZN9GS3DStuff4loadEiRi+0xdf0>)
  29865a:	1c31      	adds	r1, r6, #0
  29865c:	58e5      	ldr	r5, [r4, r3]
  29865e:	2301      	movs	r3, #1
  298660:	6028      	str	r0, [r5, #0]
  298662:	20ac      	movs	r0, #172
  298664:	0040      	lsls	r0, r0, #1
  298666:	f7e8 ff5b 	bl	281520 <_Z11CustomAllocjPKcii>
  29866a:	2101      	movs	r1, #1
  29866c:	4682      	mov	sl, r0
  29866e:	f14f fd5f 	bl	3e8130 <_ZN6glitch5scene15CLightSceneNodeC1Eb>
  298672:	4b71      	ldr	r3, [pc, #452]	(298838 <_ZN9GS3DStuff4loadEiRi+0xdf4>)
  298674:	4649      	mov	r1, r9
  298676:	58e6      	ldr	r6, [r4, r3]
  298678:	4653      	mov	r3, sl
  29867a:	6033      	str	r3, [r6, #0]
  29867c:	6848      	ldr	r0, [r1, #4]
  29867e:	6829      	ldr	r1, [r5, #0]
  298680:	6803      	ldr	r3, [r0, #0]
  298682:	6ddb      	ldr	r3, [r3, #92]
  298684:	4798      	blx	r3
  298686:	464a      	mov	r2, r9
  298688:	6850      	ldr	r0, [r2, #4]
  29868a:	6831      	ldr	r1, [r6, #0]
  29868c:	6803      	ldr	r3, [r0, #0]
  29868e:	6ddb      	ldr	r3, [r3, #92]
  298690:	4798      	blx	r3
  298692:	496a      	ldr	r1, [pc, #424]	(29883c <_ZN9GS3DStuff4loadEiRi+0xdf8>)
  298694:	6828      	ldr	r0, [r5, #0]
  298696:	1861      	adds	r1, r4, r1
  298698:	f152 f82c 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  29869c:	4968      	ldr	r1, [pc, #416]	(298840 <_ZN9GS3DStuff4loadEiRi+0xdfc>)
  29869e:	1c06      	adds	r6, r0, #0
  2986a0:	6828      	ldr	r0, [r5, #0]
  2986a2:	1861      	adds	r1, r4, r1
  2986a4:	f152 f826 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2986a8:	1c05      	adds	r5, r0, #0
  2986aa:	2e00      	cmp	r6, #0
  2986ac:	d006      	beq.n	2986bc <_ZN9GS3DStuff4loadEiRi+0xc78>
  2986ae:	4640      	mov	r0, r8
  2986b0:	5822      	ldr	r2, [r4, r0]
  2986b2:	6833      	ldr	r3, [r6, #0]
  2986b4:	1c30      	adds	r0, r6, #0
  2986b6:	6811      	ldr	r1, [r2, #0]
  2986b8:	6ddb      	ldr	r3, [r3, #92]
  2986ba:	4798      	blx	r3
  2986bc:	2d00      	cmp	r5, #0
  2986be:	d100      	bne.n	2986c2 <_ZN9GS3DStuff4loadEiRi+0xc7e>
  2986c0:	e67c      	b.n	2983bc <_ZN9GS3DStuff4loadEiRi+0x978>
  2986c2:	682b      	ldr	r3, [r5, #0]
  2986c4:	59e2      	ldr	r2, [r4, r7]
  2986c6:	1c28      	adds	r0, r5, #0
  2986c8:	6ddb      	ldr	r3, [r3, #92]
  2986ca:	6811      	ldr	r1, [r2, #0]
  2986cc:	4798      	blx	r3
  2986ce:	e675      	b.n	2983bc <_ZN9GS3DStuff4loadEiRi+0x978>
  2986d0:	f7ec fcac 	bl	28502c <_ZN12CGameFactory11getInstanceEv>
  2986d4:	495b      	ldr	r1, [pc, #364]	(298844 <_ZN9GS3DStuff4loadEiRi+0xe00>)
  2986d6:	1c02      	adds	r2, r0, #0
  2986d8:	4650      	mov	r0, sl
  2986da:	1861      	adds	r1, r4, r1
  2986dc:	f1dd f972 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2986e0:	4b59      	ldr	r3, [pc, #356]	(298848 <_ZN9GS3DStuff4loadEiRi+0xe04>)
  2986e2:	606e      	str	r6, [r5, #4]
  2986e4:	60ae      	str	r6, [r5, #8]
  2986e6:	58e3      	ldr	r3, [r4, r3]
  2986e8:	4958      	ldr	r1, [pc, #352]	(29884c <_ZN9GS3DStuff4loadEiRi+0xe08>)
  2986ea:	1c2a      	adds	r2, r5, #0
  2986ec:	6018      	str	r0, [r3, #0]
  2986ee:	9614      	str	r6, [sp, #80]
  2986f0:	f152 f94e 	bl	3ea990 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIPS1_NS_4core10SAllocatorIS4_LNS_6memory13E_MEMORY_HINTE0EEEE>
  2986f4:	9814      	ldr	r0, [sp, #80]
  2986f6:	686b      	ldr	r3, [r5, #4]
  2986f8:	1a1b      	subs	r3, r3, r0
  2986fa:	109b      	asrs	r3, r3, #2
  2986fc:	2b00      	cmp	r3, #0
  2986fe:	d00e      	beq.n	29871e <_ZN9GS3DStuff4loadEiRi+0xcda>
  298700:	2300      	movs	r3, #0
  298702:	009b      	lsls	r3, r3, #2
  298704:	5818      	ldr	r0, [r3, r0]
  298706:	2100      	movs	r1, #0
  298708:	3601      	adds	r6, #1
  29870a:	6803      	ldr	r3, [r0, #0]
  29870c:	6c9b      	ldr	r3, [r3, #72]
  29870e:	4798      	blx	r3
  298710:	6828      	ldr	r0, [r5, #0]
  298712:	686a      	ldr	r2, [r5, #4]
  298714:	1c33      	adds	r3, r6, #0
  298716:	1a12      	subs	r2, r2, r0
  298718:	1092      	asrs	r2, r2, #2
  29871a:	42b2      	cmp	r2, r6
  29871c:	d8f1      	bhi.n	298702 <_ZN9GS3DStuff4loadEiRi+0xcbe>
  29871e:	2800      	cmp	r0, #0
  298720:	d100      	bne.n	298724 <_ZN9GS3DStuff4loadEiRi+0xce0>
  298722:	e620      	b.n	298366 <_ZN9GS3DStuff4loadEiRi+0x922>
  298724:	f7e8 fe96 	bl	281454 <_Z10GlitchFreePv>
  298728:	e61d      	b.n	298366 <_ZN9GS3DStuff4loadEiRi+0x922>
  29872a:	6d23      	ldr	r3, [r4, #80]
  29872c:	2b05      	cmp	r3, #5
  29872e:	d000      	beq.n	298732 <_ZN9GS3DStuff4loadEiRi+0xcee>
  298730:	e768      	b.n	298604 <_ZN9GS3DStuff4loadEiRi+0xbc0>
  298732:	4659      	mov	r1, fp
  298734:	229c      	movs	r2, #156
  298736:	5888      	ldr	r0, [r1, r2]
  298738:	2800      	cmp	r0, #0
  29873a:	d100      	bne.n	29873e <_ZN9GS3DStuff4loadEiRi+0xcfa>
  29873c:	e762      	b.n	298604 <_ZN9GS3DStuff4loadEiRi+0xbc0>
  29873e:	1c21      	adds	r1, r4, #0
  298740:	2200      	movs	r2, #0
  298742:	f023 fabf 	bl	2bbcc4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  298746:	e75d      	b.n	298604 <_ZN9GS3DStuff4loadEiRi+0xbc0>
  298748:	6838      	ldr	r0, [r7, #0]
  29874a:	687a      	ldr	r2, [r7, #4]
  29874c:	4684      	mov	ip, r0
  29874e:	e4f6      	b.n	29813e <_ZN9GS3DStuff4loadEiRi+0x6fa>
  298750:	59e3      	ldr	r3, [r4, r7]
  298752:	2603      	movs	r6, #3
  298754:	681b      	ldr	r3, [r3, #0]
  298756:	2b01      	cmp	r3, #1
  298758:	dd00      	ble.n	29875c <_ZN9GS3DStuff4loadEiRi+0xd18>
  29875a:	e65f      	b.n	29841c <_ZN9GS3DStuff4loadEiRi+0x9d8>
  29875c:	e65f      	b.n	29841e <_ZN9GS3DStuff4loadEiRi+0x9da>
  29875e:	493c      	ldr	r1, [pc, #240]	(298850 <_ZN9GS3DStuff4loadEiRi+0xe0c>)
  298760:	4a3c      	ldr	r2, [pc, #240]	(298854 <_ZN9GS3DStuff4loadEiRi+0xe10>)
  298762:	2301      	movs	r3, #1
  298764:	1861      	adds	r1, r4, r1
  298766:	2010      	movs	r0, #16
  298768:	f7e8 feda 	bl	281520 <_Z11CustomAllocjPKcii>
  29876c:	1c05      	adds	r5, r0, #0
  29876e:	f08a ff95 	bl	32369c <_ZN12MetroManagerC1Ev>
  298772:	4b39      	ldr	r3, [pc, #228]	(298858 <_ZN9GS3DStuff4loadEiRi+0xe14>)
  298774:	1c28      	adds	r0, r5, #0
  298776:	58e3      	ldr	r3, [r4, r3]
  298778:	601d      	str	r5, [r3, #0]
  29877a:	f08c fc45 	bl	325008 <_ZN12MetroManager4initEv>
  29877e:	f7ff f9ee 	bl	297b5e <_ZN9GS3DStuff4loadEiRi+0x11a>
  298782:	1c28      	adds	r0, r5, #0
  298784:	f028 fcd0 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  298788:	f7ff f9d2 	bl	297b30 <_ZN9GS3DStuff4loadEiRi+0xec>
  29878c:	4b2e      	ldr	r3, [pc, #184]	(298848 <_ZN9GS3DStuff4loadEiRi+0xe04>)
  29878e:	58e5      	ldr	r5, [r4, r3]
  298790:	e77f      	b.n	298692 <_ZN9GS3DStuff4loadEiRi+0xc4e>
  298792:	6b68      	ldr	r0, [r5, #52]
  298794:	4a31      	ldr	r2, [pc, #196]	(29885c <_ZN9GS3DStuff4loadEiRi+0xe18>)
  298796:	6803      	ldr	r3, [r0, #0]
  298798:	58a2      	ldr	r2, [r4, r2]
  29879a:	68db      	ldr	r3, [r3, #12]
  29879c:	6811      	ldr	r1, [r2, #0]
  29879e:	4798      	blx	r3
  2987a0:	9905      	ldr	r1, [sp, #20]
  2987a2:	4b2f      	ldr	r3, [pc, #188]	(298860 <_ZN9GS3DStuff4loadEiRi+0xe1c>)
  2987a4:	900e      	str	r0, [sp, #56]
  2987a6:	5867      	ldr	r7, [r4, r1]
  2987a8:	58e3      	ldr	r3, [r4, r3]
  2987aa:	683e      	ldr	r6, [r7, #0]
  2987ac:	4698      	mov	r8, r3
  2987ae:	4640      	mov	r0, r8
  2987b0:	2301      	movs	r3, #1
  2987b2:	7003      	strb	r3, [r0, #0]
  2987b4:	6833      	ldr	r3, [r6, #0]
  2987b6:	6b1b      	ldr	r3, [r3, #48]
  2987b8:	9307      	str	r3, [sp, #28]
  2987ba:	6b6d      	ldr	r5, [r5, #52]
  2987bc:	f7ec fc36 	bl	28502c <_ZN12CGameFactory11getInstanceEv>
  2987c0:	46ab      	mov	fp, r5
  2987c2:	2500      	movs	r5, #0
  2987c4:	9001      	str	r0, [sp, #4]
  2987c6:	990e      	ldr	r1, [sp, #56]
  2987c8:	1c30      	adds	r0, r6, #0
  2987ca:	4652      	mov	r2, sl
  2987cc:	465b      	mov	r3, fp
  2987ce:	9500      	str	r5, [sp, #0]
  2987d0:	9e07      	ldr	r6, [sp, #28]
  2987d2:	47b0      	blx	r6
  2987d4:	6839      	ldr	r1, [r7, #0]
  2987d6:	4640      	mov	r0, r8
  2987d8:	7005      	strb	r5, [r0, #0]
  2987da:	6a4a      	ldr	r2, [r1, #36]
  2987dc:	6a0b      	ldr	r3, [r1, #32]
  2987de:	1ad3      	subs	r3, r2, r3
  2987e0:	4a20      	ldr	r2, [pc, #128]	(298864 <_ZN9GS3DStuff4loadEiRi+0xe20>)
  2987e2:	109b      	asrs	r3, r3, #2
  2987e4:	4353      	muls	r3, r2
  2987e6:	2b00      	cmp	r3, #0
  2987e8:	d100      	bne.n	2987ec <_ZN9GS3DStuff4loadEiRi+0xda8>
  2987ea:	e22a      	b.n	298c42 <_ZN9GS3DStuff4loadEiRi+0x11fe>
  2987ec:	4b1e      	ldr	r3, [pc, #120]	(298868 <_ZN9GS3DStuff4loadEiRi+0xe24>)
  2987ee:	46a8      	mov	r8, r5
  2987f0:	464a      	mov	r2, r9
  2987f2:	18e3      	adds	r3, r4, r3
  2987f4:	930c      	str	r3, [sp, #48]
  2987f6:	4b1d      	ldr	r3, [pc, #116]	(29886c <_ZN9GS3DStuff4loadEiRi+0xe28>)
  2987f8:	ae28      	add	r6, sp, #160
  2987fa:	4650      	mov	r0, sl
  2987fc:	18e3      	adds	r3, r4, r3
  2987fe:	930d      	str	r3, [sp, #52]
  298800:	4b1b      	ldr	r3, [pc, #108]	(298870 <_ZN9GS3DStuff4loadEiRi+0xe2c>)
  298802:	9509      	str	r5, [sp, #36]
  298804:	46c1      	mov	r9, r8
  298806:	18e3      	adds	r3, r4, r3
  298808:	9312      	str	r3, [sp, #72]
  29880a:	4b1a      	ldr	r3, [pc, #104]	(298874 <_ZN9GS3DStuff4loadEiRi+0xe30>)
  29880c:	ad14      	add	r5, sp, #80
  29880e:	9210      	str	r2, [sp, #64]
  298810:	18e3      	adds	r3, r4, r3
  298812:	9313      	str	r3, [sp, #76]
  298814:	9011      	str	r0, [sp, #68]
  298816:	46a0      	mov	r8, r4
  298818:	46b3      	mov	fp, r6
  29881a:	e198      	b.n	298b4e <_ZN9GS3DStuff4loadEiRi+0x110a>
  29881c:	00001224 	.word	0x00001224
  298820:	00001b6c 	.word	0x00001b6c
  298824:	00002844 	.word	0x00002844
  298828:	000005a4 	.word	0x000005a4
  29882c:	fff43cc0 	.word	0xfff43cc0
  298830:	00000bfc 	.word	0x00000bfc
  298834:	000005ec 	.word	0x000005ec
  298838:	0000068c 	.word	0x0000068c
  29883c:	fff43ccc 	.word	0xfff43ccc
  298840:	fff44a90 	.word	0xfff44a90
  298844:	fff44a80 	.word	0xfff44a80
  298848:	0000219c 	.word	0x0000219c
  29884c:	7468676c 	.word	0x7468676c
  298850:	fff44804 	.word	0xfff44804
  298854:	0000083b 	.word	0x0000083b
  298858:	00000518 	.word	0x00000518
  29885c:	00000c8c 	.word	0x00000c8c
  298860:	00000bcc 	.word	0x00000bcc
  298864:	cccccccd 	.word	0xcccccccd
  298868:	fff44aa0 	.word	0xfff44aa0
  29886c:	fff44ac0 	.word	0xfff44ac0
  298870:	fff44acc 	.word	0xfff44acc
  298874:	fff44ad8 	.word	0xfff44ad8
  298878:	49e2      	ldr	r1, [pc, #904]	(298c04 <_ZN9GS3DStuff4loadEiRi+0x11c0>)
  29887a:	4644      	mov	r4, r8
  29887c:	5861      	ldr	r1, [r4, r1]
  29887e:	6809      	ldr	r1, [r1, #0]
  298880:	2900      	cmp	r1, #0
  298882:	d100      	bne.n	298886 <_ZN9GS3DStuff4loadEiRi+0xe42>
  298884:	e190      	b.n	298ba8 <_ZN9GS3DStuff4loadEiRi+0x1164>
  298886:	00d2      	lsls	r2, r2, #3
  298888:	189a      	adds	r2, r3, r2
  29888a:	6853      	ldr	r3, [r2, #4]
  29888c:	6ad8      	ldr	r0, [r3, #44]
  29888e:	1c19      	adds	r1, r3, #0
  298890:	1c1a      	adds	r2, r3, #0
  298892:	3118      	adds	r1, #24
  298894:	3228      	adds	r2, #40
  298896:	1c0c      	adds	r4, r1, #0
  298898:	4290      	cmp	r0, r2
  29889a:	d000      	beq.n	29889e <_ZN9GS3DStuff4loadEiRi+0xe5a>
  29889c:	699c      	ldr	r4, [r3, #24]
  29889e:	6a9e      	ldr	r6, [r3, #40]
  2988a0:	42a6      	cmp	r6, r4
  2988a2:	d100      	bne.n	2988a6 <_ZN9GS3DStuff4loadEiRi+0xe62>
  2988a4:	e180      	b.n	298ba8 <_ZN9GS3DStuff4loadEiRi+0x1164>
  2988a6:	4290      	cmp	r0, r2
  2988a8:	d000      	beq.n	2988ac <_ZN9GS3DStuff4loadEiRi+0xe68>
  2988aa:	6999      	ldr	r1, [r3, #24]
  2988ac:	466e      	mov	r6, sp
  2988ae:	36e5      	adds	r6, #229
  2988b0:	36ff      	adds	r6, #255
  2988b2:	aa2b      	add	r2, sp, #172
  2988b4:	9607      	str	r6, [sp, #28]
  2988b6:	1c30      	adds	r0, r6, #0
  2988b8:	ae40      	add	r6, sp, #256
  2988ba:	f7f1 fc01 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  2988be:	1c30      	adds	r0, r6, #0
  2988c0:	f30e fbc8 	bl	5a7054 <_ZNSt8ios_baseC2Ev>
  2988c4:	4bd0      	ldr	r3, [pc, #832]	(298c08 <_ZN9GS3DStuff4loadEiRi+0x11c4>)
  2988c6:	4640      	mov	r0, r8
  2988c8:	49d0      	ldr	r1, [pc, #832]	(298c0c <_ZN9GS3DStuff4loadEiRi+0x11c8>)
  2988ca:	58c3      	ldr	r3, [r0, r3]
  2988cc:	ac2c      	add	r4, sp, #176
  2988ce:	2700      	movs	r7, #0
  2988d0:	3308      	adds	r3, #8
  2988d2:	5841      	ldr	r1, [r0, r1]
  2988d4:	6523      	str	r3, [r4, #80]
  2988d6:	23b0      	movs	r3, #176
  2988d8:	54e7      	strb	r7, [r4, r3]
  2988da:	23b4      	movs	r3, #180
  2988dc:	50e7      	str	r7, [r4, r3]
  2988de:	23b8      	movs	r3, #184
  2988e0:	3104      	adds	r1, #4
  2988e2:	50e7      	str	r7, [r4, r3]
  2988e4:	1c20      	adds	r0, r4, #0
  2988e6:	f7fe fe41 	bl	29756c <_ZNSdC2EPSt15basic_streambufIcSt11char_traitsIcEE.clone.10>
  2988ea:	4bc9      	ldr	r3, [pc, #804]	(298c10 <_ZN9GS3DStuff4loadEiRi+0x11cc>)
  2988ec:	4642      	mov	r2, r8
  2988ee:	4640      	mov	r0, r8
  2988f0:	58d3      	ldr	r3, [r2, r3]
  2988f2:	6127      	str	r7, [r4, #16]
  2988f4:	6167      	str	r7, [r4, #20]
  2988f6:	1c1a      	adds	r2, r3, #0
  2988f8:	3320      	adds	r3, #32
  2988fa:	60a3      	str	r3, [r4, #8]
  2988fc:	4bc5      	ldr	r3, [pc, #788]	(298c14 <_ZN9GS3DStuff4loadEiRi+0x11d0>)
  2988fe:	320c      	adds	r2, #12
  298900:	922c      	str	r2, [sp, #176]
  298902:	58c3      	ldr	r3, [r0, r3]
  298904:	3228      	adds	r2, #40
  298906:	6522      	str	r2, [r4, #80]
  298908:	3308      	adds	r3, #8
  29890a:	60e3      	str	r3, [r4, #12]
  29890c:	61a7      	str	r7, [r4, #24]
  29890e:	61e7      	str	r7, [r4, #28]
  298910:	6227      	str	r7, [r4, #32]
  298912:	6267      	str	r7, [r4, #36]
  298914:	a836      	add	r0, sp, #216
  298916:	f310 fda5 	bl	5a9464 <_ZNSt6localeC1Ev>
  29891a:	4bbf      	ldr	r3, [pc, #764]	(298c18 <_ZN9GS3DStuff4loadEiRi+0x11d4>)
  29891c:	4641      	mov	r1, r8
  29891e:	a838      	add	r0, sp, #224
  298920:	58cb      	ldr	r3, [r1, r3]
  298922:	6420      	str	r0, [r4, #64]
  298924:	2110      	movs	r1, #16
  298926:	3308      	adds	r3, #8
  298928:	60e3      	str	r3, [r4, #12]
  29892a:	2318      	movs	r3, #24
  29892c:	62e3      	str	r3, [r4, #44]
  29892e:	ab3c      	add	r3, sp, #240
  298930:	6463      	str	r3, [r4, #68]
  298932:	f7f1 f901 	bl	289b38 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj>
  298936:	6c23      	ldr	r3, [r4, #64]
  298938:	1c30      	adds	r0, r6, #0
  29893a:	a92f      	add	r1, sp, #188
  29893c:	701f      	strb	r7, [r3, #0]
  29893e:	f7f2 fa2b 	bl	28ad98 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E>
  298942:	a82e      	add	r0, sp, #184
  298944:	9907      	ldr	r1, [sp, #28]
  298946:	f7fb ff4f 	bl	2947e8 <_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E>
  29894a:	1c06      	adds	r6, r0, #0
  29894c:	f7eb ff46 	bl	2847dc <_ZN9stlp_priv12__init_bostrIcSt11char_traitsIcEEEbRSt13basic_ostreamIT_T0_E>
  298950:	2800      	cmp	r0, #0
  298952:	d02e      	beq.n	2989b2 <_ZN9GS3DStuff4loadEiRi+0xf6e>
  298954:	6833      	ldr	r3, [r6, #0]
  298956:	3b0c      	subs	r3, #12
  298958:	681b      	ldr	r3, [r3, #0]
  29895a:	18f3      	adds	r3, r6, r3
  29895c:	69da      	ldr	r2, [r3, #28]
  29895e:	2a01      	cmp	r2, #1
  298960:	dc00      	bgt.n	298964 <_ZN9GS3DStuff4loadEiRi+0xf20>
  298962:	e123      	b.n	298bac <_ZN9GS3DStuff4loadEiRi+0x1168>
  298964:	6859      	ldr	r1, [r3, #4]
  298966:	1e57      	subs	r7, r2, #1
  298968:	2207      	movs	r2, #7
  29896a:	400a      	ands	r2, r1
  29896c:	2a01      	cmp	r2, #1
  29896e:	d100      	bne.n	298972 <_ZN9GS3DStuff4loadEiRi+0xf2e>
  298970:	e202      	b.n	298d78 <_ZN9GS3DStuff4loadEiRi+0x1334>
  298972:	6e58      	ldr	r0, [r3, #100]
  298974:	2160      	movs	r1, #96
  298976:	5659      	ldrsb	r1, [r3, r1]
  298978:	6802      	ldr	r2, [r0, #0]
  29897a:	6b13      	ldr	r3, [r2, #48]
  29897c:	1c3a      	adds	r2, r7, #0
  29897e:	4798      	blx	r3
  298980:	4287      	cmp	r7, r0
  298982:	d100      	bne.n	298986 <_ZN9GS3DStuff4loadEiRi+0xf42>
  298984:	e230      	b.n	298de8 <_ZN9GS3DStuff4loadEiRi+0x13a4>
  298986:	6833      	ldr	r3, [r6, #0]
  298988:	2200      	movs	r2, #0
  29898a:	3b0c      	subs	r3, #12
  29898c:	681b      	ldr	r3, [r3, #0]
  29898e:	18f3      	adds	r3, r6, r3
  298990:	61da      	str	r2, [r3, #28]
  298992:	6833      	ldr	r3, [r6, #0]
  298994:	2204      	movs	r2, #4
  298996:	3b0c      	subs	r3, #12
  298998:	6818      	ldr	r0, [r3, #0]
  29899a:	1830      	adds	r0, r6, r0
  29899c:	6883      	ldr	r3, [r0, #8]
  29899e:	4313      	orrs	r3, r2
  2989a0:	6e42      	ldr	r2, [r0, #100]
  2989a2:	2a00      	cmp	r2, #0
  2989a4:	d100      	bne.n	2989a8 <_ZN9GS3DStuff4loadEiRi+0xf64>
  2989a6:	e22e      	b.n	298e06 <_ZN9GS3DStuff4loadEiRi+0x13c2>
  2989a8:	6942      	ldr	r2, [r0, #20]
  2989aa:	6083      	str	r3, [r0, #8]
  2989ac:	4213      	tst	r3, r2
  2989ae:	d000      	beq.n	2989b2 <_ZN9GS3DStuff4loadEiRi+0xf6e>
  2989b0:	e242      	b.n	298e38 <_ZN9GS3DStuff4loadEiRi+0x13f4>
  2989b2:	6833      	ldr	r3, [r6, #0]
  2989b4:	3b0c      	subs	r3, #12
  2989b6:	681b      	ldr	r3, [r3, #0]
  2989b8:	18f3      	adds	r3, r6, r3
  2989ba:	685b      	ldr	r3, [r3, #4]
  2989bc:	0498      	lsls	r0, r3, #18
  2989be:	d502      	bpl.n	2989c6 <_ZN9GS3DStuff4loadEiRi+0xf82>
  2989c0:	1c30      	adds	r0, r6, #0
  2989c2:	f7eb feed 	bl	2847a0 <_ZNSo5flushEv>
  2989c6:	1c30      	adds	r0, r6, #0
  2989c8:	4649      	mov	r1, r9
  2989ca:	f7fb ffd3 	bl	294974 <_ZN9stlp_priv9__put_numIcSt11char_traitsIcElEERSt13basic_ostreamIT_T0_ES7_T1_>
  2989ce:	2118      	movs	r1, #24
  2989d0:	980c      	ldr	r0, [sp, #48]
  2989d2:	f7fe fe8b 	bl	2976ec <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>
  2989d6:	1c06      	adds	r6, r0, #0
  2989d8:	f7e9 fd16 	bl	282408 <_ZN11Application11GetInstanceEv>
  2989dc:	4b8f      	ldr	r3, [pc, #572]	(298c1c <_ZN9GS3DStuff4loadEiRi+0x11d8>)
  2989de:	0436      	lsls	r6, r6, #16
  2989e0:	0c36      	lsrs	r6, r6, #16
  2989e2:	58c3      	ldr	r3, [r0, r3]
  2989e4:	691a      	ldr	r2, [r3, #16]
  2989e6:	23dc      	movs	r3, #220
  2989e8:	58d3      	ldr	r3, [r2, r3]
  2989ea:	699a      	ldr	r2, [r3, #24]
  2989ec:	69db      	ldr	r3, [r3, #28]
  2989ee:	1a9b      	subs	r3, r3, r2
  2989f0:	10db      	asrs	r3, r3, #3
  2989f2:	429e      	cmp	r6, r3
  2989f4:	d200      	bcs.n	2989f8 <_ZN9GS3DStuff4loadEiRi+0xfb4>
  2989f6:	e0d4      	b.n	298ba2 <_ZN9GS3DStuff4loadEiRi+0x115e>
  2989f8:	4b89      	ldr	r3, [pc, #548]	(298c20 <_ZN9GS3DStuff4loadEiRi+0x11dc>)
  2989fa:	4641      	mov	r1, r8
  2989fc:	58ce      	ldr	r6, [r1, r3]
  2989fe:	6833      	ldr	r3, [r6, #0]
  298a00:	ae27      	add	r6, sp, #156
  298a02:	9327      	str	r3, [sp, #156]
  298a04:	2b00      	cmp	r3, #0
  298a06:	d002      	beq.n	298a0e <_ZN9GS3DStuff4loadEiRi+0xfca>
  298a08:	681a      	ldr	r2, [r3, #0]
  298a0a:	3201      	adds	r2, #1
  298a0c:	601a      	str	r2, [r3, #0]
  298a0e:	aa23      	add	r2, sp, #140
  298a10:	1c31      	adds	r1, r6, #0
  298a12:	2300      	movs	r3, #0
  298a14:	1c10      	adds	r0, r2, #0
  298a16:	4692      	mov	sl, r2
  298a18:	2200      	movs	r2, #0
  298a1a:	f19e fc71 	bl	437300 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  298a1e:	1c30      	adds	r0, r6, #0
  298a20:	f7eb f84e 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  298a24:	9f23      	ldr	r7, [sp, #140]
  298a26:	2106      	movs	r1, #6
  298a28:	2200      	movs	r2, #0
  298a2a:	6878      	ldr	r0, [r7, #4]
  298a2c:	f1a0 fc74 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  298a30:	2601      	movs	r6, #1
  298a32:	4276      	negs	r6, r6
  298a34:	ab26      	add	r3, sp, #152
  298a36:	701e      	strb	r6, [r3, #0]
  298a38:	705e      	strb	r6, [r3, #1]
  298a3a:	709e      	strb	r6, [r3, #2]
  298a3c:	70de      	strb	r6, [r3, #3]
  298a3e:	1c01      	adds	r1, r0, #0
  298a40:	2200      	movs	r2, #0
  298a42:	1c38      	adds	r0, r7, #0
  298a44:	f19b f982 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  298a48:	9f23      	ldr	r7, [sp, #140]
  298a4a:	2105      	movs	r1, #5
  298a4c:	2200      	movs	r2, #0
  298a4e:	6878      	ldr	r0, [r7, #4]
  298a50:	f1a0 fc62 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  298a54:	ab25      	add	r3, sp, #148
  298a56:	701e      	strb	r6, [r3, #0]
  298a58:	705e      	strb	r6, [r3, #1]
  298a5a:	709e      	strb	r6, [r3, #2]
  298a5c:	70de      	strb	r6, [r3, #3]
  298a5e:	1c01      	adds	r1, r0, #0
  298a60:	2200      	movs	r2, #0
  298a62:	1c38      	adds	r0, r7, #0
  298a64:	f19b f972 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  298a68:	9e23      	ldr	r6, [sp, #140]
  298a6a:	2102      	movs	r1, #2
  298a6c:	2200      	movs	r2, #0
  298a6e:	6870      	ldr	r0, [r6, #4]
  298a70:	f1a0 fc52 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  298a74:	2200      	movs	r2, #0
  298a76:	1c01      	adds	r1, r0, #0
  298a78:	1c2b      	adds	r3, r5, #0
  298a7a:	1c30      	adds	r0, r6, #0
  298a7c:	ae73      	add	r6, sp, #460
  298a7e:	f19f f9ed 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  298a82:	1c30      	adds	r0, r6, #0
  298a84:	1c21      	adds	r1, r4, #0
  298a86:	f7fd ff6b 	bl	296960 <_ZNKSt18basic_stringstreamIcSt11char_traitsIcESaIcEE3strEv>
  298a8a:	6972      	ldr	r2, [r6, #20]
  298a8c:	ab77      	add	r3, sp, #476
  298a8e:	1c30      	adds	r0, r6, #0
  298a90:	429a      	cmp	r2, r3
  298a92:	d000      	beq.n	298a96 <_ZN9GS3DStuff4loadEiRi+0x1052>
  298a94:	9873      	ldr	r0, [sp, #460]
  298a96:	990d      	ldr	r1, [sp, #52]
  298a98:	f7e6 eab8 	blx	27f00c <_stack+0x1ff00c>
  298a9c:	2800      	cmp	r0, #0
  298a9e:	d100      	bne.n	298aa2 <_ZN9GS3DStuff4loadEiRi+0x105e>
  298aa0:	e18f      	b.n	298dc2 <_ZN9GS3DStuff4loadEiRi+0x137e>
  298aa2:	2300      	movs	r3, #0
  298aa4:	2700      	movs	r7, #0
  298aa6:	2000      	movs	r0, #0
  298aa8:	900b      	str	r0, [sp, #44]
  298aaa:	2b00      	cmp	r3, #0
  298aac:	d000      	beq.n	298ab0 <_ZN9GS3DStuff4loadEiRi+0x106c>
  298aae:	e0a5      	b.n	298bfc <_ZN9GS3DStuff4loadEiRi+0x11b8>
  298ab0:	2f00      	cmp	r7, #0
  298ab2:	d000      	beq.n	298ab6 <_ZN9GS3DStuff4loadEiRi+0x1072>
  298ab4:	e0bc      	b.n	298c30 <_ZN9GS3DStuff4loadEiRi+0x11ec>
  298ab6:	1c30      	adds	r0, r6, #0
  298ab8:	f7eb f896 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  298abc:	9b0b      	ldr	r3, [sp, #44]
  298abe:	2b00      	cmp	r3, #0
  298ac0:	d027      	beq.n	298b12 <_ZN9GS3DStuff4loadEiRi+0x10ce>
  298ac2:	9805      	ldr	r0, [sp, #20]
  298ac4:	4646      	mov	r6, r8
  298ac6:	4652      	mov	r2, sl
  298ac8:	5833      	ldr	r3, [r6, r0]
  298aca:	ae24      	add	r6, sp, #144
  298acc:	9909      	ldr	r1, [sp, #36]
  298ace:	6818      	ldr	r0, [r3, #0]
  298ad0:	6803      	ldr	r3, [r0, #0]
  298ad2:	6a1f      	ldr	r7, [r3, #32]
  298ad4:	2300      	movs	r3, #0
  298ad6:	9324      	str	r3, [sp, #144]
  298ad8:	1c33      	adds	r3, r6, #0
  298ada:	47b8      	blx	r7
  298adc:	1c30      	adds	r0, r6, #0
  298ade:	f7f7 ff99 	bl	290a14 <_ZN5boost13intrusive_ptrIN6glitch5video27CMaterialVertexAttributeMapEED1Ev>
  298ae2:	4651      	mov	r1, sl
  298ae4:	6808      	ldr	r0, [r1, #0]
  298ae6:	f19a fddb 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  298aea:	4652      	mov	r2, sl
  298aec:	6813      	ldr	r3, [r2, #0]
  298aee:	0042      	lsls	r2, r0, #1
  298af0:	1812      	adds	r2, r2, r0
  298af2:	685b      	ldr	r3, [r3, #4]
  298af4:	0092      	lsls	r2, r2, #2
  298af6:	699b      	ldr	r3, [r3, #24]
  298af8:	189b      	adds	r3, r3, r2
  298afa:	689a      	ldr	r2, [r3, #8]
  298afc:	2380      	movs	r3, #128
  298afe:	039b      	lsls	r3, r3, #14
  298b00:	6851      	ldr	r1, [r2, #4]
  298b02:	1c08      	adds	r0, r1, #0
  298b04:	4318      	orrs	r0, r3
  298b06:	6050      	str	r0, [r2, #4]
  298b08:	4219      	tst	r1, r3
  298b0a:	d102      	bne.n	298b12 <_ZN9GS3DStuff4loadEiRi+0x10ce>
  298b0c:	2101      	movs	r1, #1
  298b0e:	2330      	movs	r3, #48
  298b10:	54d1      	strb	r1, [r2, r3]
  298b12:	4650      	mov	r0, sl
  298b14:	f7eb f856 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  298b18:	1c20      	adds	r0, r4, #0
  298b1a:	f7f7 ff1f 	bl	29095c <_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev>
  298b1e:	9807      	ldr	r0, [sp, #28]
  298b20:	f7eb f862 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  298b24:	6828      	ldr	r0, [r5, #0]
  298b26:	2800      	cmp	r0, #0
  298b28:	d001      	beq.n	298b2e <_ZN9GS3DStuff4loadEiRi+0x10ea>
  298b2a:	f7e9 fadf 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  298b2e:	9905      	ldr	r1, [sp, #20]
  298b30:	2301      	movs	r3, #1
  298b32:	4640      	mov	r0, r8
  298b34:	4499      	add	r9, r3
  298b36:	5843      	ldr	r3, [r0, r1]
  298b38:	464c      	mov	r4, r9
  298b3a:	9409      	str	r4, [sp, #36]
  298b3c:	6819      	ldr	r1, [r3, #0]
  298b3e:	6a4a      	ldr	r2, [r1, #36]
  298b40:	6a0b      	ldr	r3, [r1, #32]
  298b42:	1ad3      	subs	r3, r2, r3
  298b44:	4a37      	ldr	r2, [pc, #220]	(298c24 <_ZN9GS3DStuff4loadEiRi+0x11e0>)
  298b46:	109b      	asrs	r3, r3, #2
  298b48:	4353      	muls	r3, r2
  298b4a:	454b      	cmp	r3, r9
  298b4c:	d974      	bls.n	298c38 <_ZN9GS3DStuff4loadEiRi+0x11f4>
  298b4e:	680b      	ldr	r3, [r1, #0]
  298b50:	9a09      	ldr	r2, [sp, #36]
  298b52:	4658      	mov	r0, fp
  298b54:	699b      	ldr	r3, [r3, #24]
  298b56:	4798      	blx	r3
  298b58:	4658      	mov	r0, fp
  298b5a:	6804      	ldr	r4, [r0, #0]
  298b5c:	f7eb f832 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  298b60:	2300      	movs	r3, #0
  298b62:	602b      	str	r3, [r5, #0]
  298b64:	2102      	movs	r1, #2
  298b66:	2200      	movs	r2, #0
  298b68:	6860      	ldr	r0, [r4, #4]
  298b6a:	f1a0 fbd5 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  298b6e:	1c2b      	adds	r3, r5, #0
  298b70:	1c01      	adds	r1, r0, #0
  298b72:	2200      	movs	r2, #0
  298b74:	1c20      	adds	r0, r4, #0
  298b76:	f19f f9b3 	bl	437ee0 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  298b7a:	682b      	ldr	r3, [r5, #0]
  298b7c:	2b00      	cmp	r3, #0
  298b7e:	d0d6      	beq.n	298b2e <_ZN9GS3DStuff4loadEiRi+0x10ea>
  298b80:	f7e9 fc4c 	bl	28241c <_Z14GetVideoDriverv>
  298b84:	23e0      	movs	r3, #224
  298b86:	58c1      	ldr	r1, [r0, r3]
  298b88:	682a      	ldr	r2, [r5, #0]
  298b8a:	2340      	movs	r3, #64
  298b8c:	5ad2      	ldrh	r2, [r2, r3]
  298b8e:	698b      	ldr	r3, [r1, #24]
  298b90:	69c9      	ldr	r1, [r1, #28]
  298b92:	1ac9      	subs	r1, r1, r3
  298b94:	10c9      	asrs	r1, r1, #3
  298b96:	428a      	cmp	r2, r1
  298b98:	d300      	bcc.n	298b9c <_ZN9GS3DStuff4loadEiRi+0x1158>
  298b9a:	e66d      	b.n	298878 <_ZN9GS3DStuff4loadEiRi+0xe34>
  298b9c:	00d1      	lsls	r1, r2, #3
  298b9e:	1859      	adds	r1, r3, r1
  298ba0:	e66d      	b.n	29887e <_ZN9GS3DStuff4loadEiRi+0xe3a>
  298ba2:	00f6      	lsls	r6, r6, #3
  298ba4:	1996      	adds	r6, r2, r6
  298ba6:	e72a      	b.n	2989fe <_ZN9GS3DStuff4loadEiRi+0xfba>
  298ba8:	2100      	movs	r1, #0
  298baa:	e67f      	b.n	2988ac <_ZN9GS3DStuff4loadEiRi+0xe68>
  298bac:	6e58      	ldr	r0, [r3, #100]
  298bae:	491e      	ldr	r1, [pc, #120]	(298c28 <_ZN9GS3DStuff4loadEiRi+0x11e4>)
  298bb0:	2201      	movs	r2, #1
  298bb2:	6803      	ldr	r3, [r0, #0]
  298bb4:	4441      	add	r1, r8
  298bb6:	6adb      	ldr	r3, [r3, #44]
  298bb8:	4798      	blx	r3
  298bba:	6833      	ldr	r3, [r6, #0]
  298bbc:	3b0c      	subs	r3, #12
  298bbe:	681b      	ldr	r3, [r3, #0]
  298bc0:	18f3      	adds	r3, r6, r3
  298bc2:	61df      	str	r7, [r3, #28]
  298bc4:	2801      	cmp	r0, #1
  298bc6:	d100      	bne.n	298bca <_ZN9GS3DStuff4loadEiRi+0x1186>
  298bc8:	e6f3      	b.n	2989b2 <_ZN9GS3DStuff4loadEiRi+0xf6e>
  298bca:	e6e2      	b.n	298992 <_ZN9GS3DStuff4loadEiRi+0xf4e>
  298bcc:	af61      	add	r7, sp, #388
  298bce:	1c38      	adds	r0, r7, #0
  298bd0:	1c21      	adds	r1, r4, #0
  298bd2:	f7fd fec5 	bl	296960 <_ZNKSt18basic_stringstreamIcSt11char_traitsIcESaIcEE3strEv>
  298bd6:	697a      	ldr	r2, [r7, #20]
  298bd8:	ab65      	add	r3, sp, #404
  298bda:	1c38      	adds	r0, r7, #0
  298bdc:	429a      	cmp	r2, r3
  298bde:	d000      	beq.n	298be2 <_ZN9GS3DStuff4loadEiRi+0x119e>
  298be0:	9861      	ldr	r0, [sp, #388]
  298be2:	4912      	ldr	r1, [pc, #72]	(298c2c <_ZN9GS3DStuff4loadEiRi+0x11e8>)
  298be4:	4441      	add	r1, r8
  298be6:	f7e6 ea12 	blx	27f00c <_stack+0x1ff00c>
  298bea:	2300      	movs	r3, #0
  298bec:	930b      	str	r3, [sp, #44]
  298bee:	2800      	cmp	r0, #0
  298bf0:	d100      	bne.n	298bf4 <_ZN9GS3DStuff4loadEiRi+0x11b0>
  298bf2:	e123      	b.n	298e3c <_ZN9GS3DStuff4loadEiRi+0x13f8>
  298bf4:	1c38      	adds	r0, r7, #0
  298bf6:	f7ea fff7 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  298bfa:	2701      	movs	r7, #1
  298bfc:	a867      	add	r0, sp, #412
  298bfe:	f7ea fff3 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  298c02:	e755      	b.n	298ab0 <_ZN9GS3DStuff4loadEiRi+0x106c>
  298c04:	00000ce8 	.word	0x00000ce8
  298c08:	00002818 	.word	0x00002818
  298c0c:	00002940 	.word	0x00002940
  298c10:	00000b00 	.word	0x00000b00
  298c14:	00000628 	.word	0x00000628
  298c18:	00003558 	.word	0x00003558
  298c1c:	000179bc 	.word	0x000179bc
  298c20:	00002380 	.word	0x00002380
  298c24:	cccccccd 	.word	0xcccccccd
  298c28:	fff458b4 	.word	0xfff458b4
  298c2c:	fff44ae4 	.word	0xfff44ae4
  298c30:	a86d      	add	r0, sp, #436
  298c32:	f7ea ffd9 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  298c36:	e73e      	b.n	298ab6 <_ZN9GS3DStuff4loadEiRi+0x1072>
  298c38:	9a10      	ldr	r2, [sp, #64]
  298c3a:	9b11      	ldr	r3, [sp, #68]
  298c3c:	4644      	mov	r4, r8
  298c3e:	4691      	mov	r9, r2
  298c40:	469a      	mov	sl, r3
  298c42:	6f08      	ldr	r0, [r1, #112]
  298c44:	688e      	ldr	r6, [r1, #8]
  298c46:	1c0b      	adds	r3, r1, #0
  298c48:	9007      	str	r0, [sp, #28]
  298c4a:	68ca      	ldr	r2, [r1, #12]
  298c4c:	4296      	cmp	r6, r2
  298c4e:	d078      	beq.n	298d42 <_ZN9GS3DStuff4loadEiRi+0x12fe>
  298c50:	9a05      	ldr	r2, [sp, #20]
  298c52:	4648      	mov	r0, r9
  298c54:	900b      	str	r0, [sp, #44]
  298c56:	58a2      	ldr	r2, [r4, r2]
  298c58:	4650      	mov	r0, sl
  298c5a:	900c      	str	r0, [sp, #48]
  298c5c:	9805      	ldr	r0, [sp, #20]
  298c5e:	ad14      	add	r5, sp, #80
  298c60:	a923      	add	r1, sp, #140
  298c62:	4693      	mov	fp, r2
  298c64:	46a8      	mov	r8, r5
  298c66:	46a2      	mov	sl, r4
  298c68:	4681      	mov	r9, r0
  298c6a:	465f      	mov	r7, fp
  298c6c:	1c0d      	adds	r5, r1, #0
  298c6e:	6832      	ldr	r2, [r6, #0]
  298c70:	6871      	ldr	r1, [r6, #4]
  298c72:	6a1b      	ldr	r3, [r3, #32]
  298c74:	6812      	ldr	r2, [r2, #0]
  298c76:	00c9      	lsls	r1, r1, #3
  298c78:	588a      	ldr	r2, [r1, r2]
  298c7a:	0091      	lsls	r1, r2, #2
  298c7c:	1889      	adds	r1, r1, r2
  298c7e:	0089      	lsls	r1, r1, #2
  298c80:	58cc      	ldr	r4, [r1, r3]
  298c82:	2c00      	cmp	r4, #0
  298c84:	d007      	beq.n	298c96 <_ZN9GS3DStuff4loadEiRi+0x1252>
  298c86:	6863      	ldr	r3, [r4, #4]
  298c88:	3301      	adds	r3, #1
  298c8a:	6063      	str	r3, [r4, #4]
  298c8c:	6833      	ldr	r3, [r6, #0]
  298c8e:	6872      	ldr	r2, [r6, #4]
  298c90:	681b      	ldr	r3, [r3, #0]
  298c92:	00d2      	lsls	r2, r2, #3
  298c94:	58d2      	ldr	r2, [r2, r3]
  298c96:	6839      	ldr	r1, [r7, #0]
  298c98:	1c28      	adds	r0, r5, #0
  298c9a:	680b      	ldr	r3, [r1, #0]
  298c9c:	699b      	ldr	r3, [r3, #24]
  298c9e:	4798      	blx	r3
  298ca0:	682b      	ldr	r3, [r5, #0]
  298ca2:	4641      	mov	r1, r8
  298ca4:	685b      	ldr	r3, [r3, #4]
  298ca6:	600b      	str	r3, [r1, #0]
  298ca8:	2b00      	cmp	r3, #0
  298caa:	d002      	beq.n	298cb2 <_ZN9GS3DStuff4loadEiRi+0x126e>
  298cac:	681a      	ldr	r2, [r3, #0]
  298cae:	3201      	adds	r2, #1
  298cb0:	601a      	str	r2, [r3, #0]
  298cb2:	4652      	mov	r2, sl
  298cb4:	444a      	add	r2, r9
  298cb6:	6813      	ldr	r3, [r2, #0]
  298cb8:	681b      	ldr	r3, [r3, #0]
  298cba:	6f19      	ldr	r1, [r3, #112]
  298cbc:	469b      	mov	fp, r3
  298cbe:	689b      	ldr	r3, [r3, #8]
  298cc0:	930d      	str	r3, [sp, #52]
  298cc2:	6873      	ldr	r3, [r6, #4]
  298cc4:	980d      	ldr	r0, [sp, #52]
  298cc6:	434b      	muls	r3, r1
  298cc8:	18c3      	adds	r3, r0, r3
  298cca:	6adb      	ldr	r3, [r3, #44]
  298ccc:	2b00      	cmp	r3, #0
  298cce:	d01f      	beq.n	298d10 <_ZN9GS3DStuff4loadEiRi+0x12cc>
  298cd0:	6958      	ldr	r0, [r3, #20]
  298cd2:	2800      	cmp	r0, #0
  298cd4:	d01c      	beq.n	298d10 <_ZN9GS3DStuff4loadEiRi+0x12cc>
  298cd6:	00c0      	lsls	r0, r0, #3
  298cd8:	9009      	str	r0, [sp, #36]
  298cda:	465a      	mov	r2, fp
  298cdc:	6952      	ldr	r2, [r2, #20]
  298cde:	4694      	mov	ip, r2
  298ce0:	4460      	add	r0, ip
  298ce2:	6802      	ldr	r2, [r0, #0]
  298ce4:	4694      	mov	ip, r2
  298ce6:	465a      	mov	r2, fp
  298ce8:	6a12      	ldr	r2, [r2, #32]
  298cea:	9209      	str	r2, [sp, #36]
  298cec:	4662      	mov	r2, ip
  298cee:	0092      	lsls	r2, r2, #2
  298cf0:	4693      	mov	fp, r2
  298cf2:	44dc      	add	ip, fp
  298cf4:	4662      	mov	r2, ip
  298cf6:	0092      	lsls	r2, r2, #2
  298cf8:	4694      	mov	ip, r2
  298cfa:	9a09      	ldr	r2, [sp, #36]
  298cfc:	6840      	ldr	r0, [r0, #4]
  298cfe:	4494      	add	ip, r2
  298d00:	4662      	mov	r2, ip
  298d02:	8992      	ldrh	r2, [r2, #12]
  298d04:	4694      	mov	ip, r2
  298d06:	4460      	add	r0, ip
  298d08:	4348      	muls	r0, r1
  298d0a:	990d      	ldr	r1, [sp, #52]
  298d0c:	1808      	adds	r0, r1, r0
  298d0e:	6158      	str	r0, [r3, #20]
  298d10:	4640      	mov	r0, r8
  298d12:	f7ea fed5 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  298d16:	1c28      	adds	r0, r5, #0
  298d18:	f7ea ff54 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  298d1c:	2c00      	cmp	r4, #0
  298d1e:	d002      	beq.n	298d26 <_ZN9GS3DStuff4loadEiRi+0x12e2>
  298d20:	1c20      	adds	r0, r4, #0
  298d22:	f7e9 f9e3 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  298d26:	4654      	mov	r4, sl
  298d28:	444c      	add	r4, r9
  298d2a:	6823      	ldr	r3, [r4, #0]
  298d2c:	9a07      	ldr	r2, [sp, #28]
  298d2e:	681b      	ldr	r3, [r3, #0]
  298d30:	18b6      	adds	r6, r6, r2
  298d32:	68da      	ldr	r2, [r3, #12]
  298d34:	4296      	cmp	r6, r2
  298d36:	d19a      	bne.n	298c6e <_ZN9GS3DStuff4loadEiRi+0x122a>
  298d38:	9e0b      	ldr	r6, [sp, #44]
  298d3a:	980c      	ldr	r0, [sp, #48]
  298d3c:	4654      	mov	r4, sl
  298d3e:	46b1      	mov	r9, r6
  298d40:	4682      	mov	sl, r0
  298d42:	980e      	ldr	r0, [sp, #56]
  298d44:	f7e9 f9d2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  298d48:	9908      	ldr	r1, [sp, #32]
  298d4a:	5863      	ldr	r3, [r4, r1]
  298d4c:	781b      	ldrb	r3, [r3, #0]
  298d4e:	2b00      	cmp	r3, #0
  298d50:	d101      	bne.n	298d56 <_ZN9GS3DStuff4loadEiRi+0x1312>
  298d52:	f7ff f923 	bl	297f9c <_ZN9GS3DStuff4loadEiRi+0x558>
  298d56:	9a0a      	ldr	r2, [sp, #40]
  298d58:	2380      	movs	r3, #128
  298d5a:	005b      	lsls	r3, r3, #1
  298d5c:	58a5      	ldr	r5, [r4, r2]
  298d5e:	6828      	ldr	r0, [r5, #0]
  298d60:	6802      	ldr	r2, [r0, #0]
  298d62:	58d3      	ldr	r3, [r2, r3]
  298d64:	4798      	blx	r3
  298d66:	682b      	ldr	r3, [r5, #0]
  298d68:	681a      	ldr	r2, [r3, #0]
  298d6a:	3a0c      	subs	r2, #12
  298d6c:	6810      	ldr	r0, [r2, #0]
  298d6e:	1818      	adds	r0, r3, r0
  298d70:	f7e9 f9bc 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  298d74:	f7ff f96f 	bl	298056 <_ZN9GS3DStuff4loadEiRi+0x612>
  298d78:	6e58      	ldr	r0, [r3, #100]
  298d7a:	493d      	ldr	r1, [pc, #244]	(298e70 <_ZN9GS3DStuff4loadEiRi+0x142c>)
  298d7c:	2201      	movs	r2, #1
  298d7e:	6803      	ldr	r3, [r0, #0]
  298d80:	4441      	add	r1, r8
  298d82:	6adb      	ldr	r3, [r3, #44]
  298d84:	4798      	blx	r3
  298d86:	2801      	cmp	r0, #1
  298d88:	d000      	beq.n	298d8c <_ZN9GS3DStuff4loadEiRi+0x1348>
  298d8a:	e5fc      	b.n	298986 <_ZN9GS3DStuff4loadEiRi+0xf42>
  298d8c:	6833      	ldr	r3, [r6, #0]
  298d8e:	2260      	movs	r2, #96
  298d90:	3b0c      	subs	r3, #12
  298d92:	681b      	ldr	r3, [r3, #0]
  298d94:	18f3      	adds	r3, r6, r3
  298d96:	6e58      	ldr	r0, [r3, #100]
  298d98:	6801      	ldr	r1, [r0, #0]
  298d9a:	468c      	mov	ip, r1
  298d9c:	5699      	ldrsb	r1, [r3, r2]
  298d9e:	4662      	mov	r2, ip
  298da0:	6b13      	ldr	r3, [r2, #48]
  298da2:	1c3a      	adds	r2, r7, #0
  298da4:	4798      	blx	r3
  298da6:	4287      	cmp	r7, r0
  298da8:	d000      	beq.n	298dac <_ZN9GS3DStuff4loadEiRi+0x1368>
  298daa:	e5ec      	b.n	298986 <_ZN9GS3DStuff4loadEiRi+0xf42>
  298dac:	6833      	ldr	r3, [r6, #0]
  298dae:	2200      	movs	r2, #0
  298db0:	3b0c      	subs	r3, #12
  298db2:	681b      	ldr	r3, [r3, #0]
  298db4:	18f3      	adds	r3, r6, r3
  298db6:	61da      	str	r2, [r3, #28]
  298db8:	e5fb      	b.n	2989b2 <_ZN9GS3DStuff4loadEiRi+0xf6e>
  298dba:	492e      	ldr	r1, [pc, #184]	(298e74 <_ZN9GS3DStuff4loadEiRi+0x1430>)
  298dbc:	4689      	mov	r9, r1
  298dbe:	f7ff f862 	bl	297e86 <_ZN9GS3DStuff4loadEiRi+0x442>
  298dc2:	af6d      	add	r7, sp, #436
  298dc4:	1c38      	adds	r0, r7, #0
  298dc6:	1c21      	adds	r1, r4, #0
  298dc8:	f7fd fdca 	bl	296960 <_ZNKSt18basic_stringstreamIcSt11char_traitsIcESaIcEE3strEv>
  298dcc:	697a      	ldr	r2, [r7, #20]
  298dce:	ab71      	add	r3, sp, #452
  298dd0:	1c38      	adds	r0, r7, #0
  298dd2:	429a      	cmp	r2, r3
  298dd4:	d000      	beq.n	298dd8 <_ZN9GS3DStuff4loadEiRi+0x1394>
  298dd6:	986d      	ldr	r0, [sp, #436]
  298dd8:	9912      	ldr	r1, [sp, #72]
  298dda:	f7e6 e918 	blx	27f00c <_stack+0x1ff00c>
  298dde:	2800      	cmp	r0, #0
  298de0:	d016      	beq.n	298e10 <_ZN9GS3DStuff4loadEiRi+0x13cc>
  298de2:	2300      	movs	r3, #0
  298de4:	2701      	movs	r7, #1
  298de6:	e65e      	b.n	298aa6 <_ZN9GS3DStuff4loadEiRi+0x1062>
  298de8:	6833      	ldr	r3, [r6, #0]
  298dea:	4921      	ldr	r1, [pc, #132]	(298e70 <_ZN9GS3DStuff4loadEiRi+0x142c>)
  298dec:	2201      	movs	r2, #1
  298dee:	3b0c      	subs	r3, #12
  298df0:	681b      	ldr	r3, [r3, #0]
  298df2:	4441      	add	r1, r8
  298df4:	18f3      	adds	r3, r6, r3
  298df6:	6e58      	ldr	r0, [r3, #100]
  298df8:	6803      	ldr	r3, [r0, #0]
  298dfa:	6adb      	ldr	r3, [r3, #44]
  298dfc:	4798      	blx	r3
  298dfe:	2801      	cmp	r0, #1
  298e00:	d000      	beq.n	298e04 <_ZN9GS3DStuff4loadEiRi+0x13c0>
  298e02:	e5c0      	b.n	298986 <_ZN9GS3DStuff4loadEiRi+0xf42>
  298e04:	e7d2      	b.n	298dac <_ZN9GS3DStuff4loadEiRi+0x1368>
  298e06:	2201      	movs	r2, #1
  298e08:	4313      	orrs	r3, r2
  298e0a:	e5cd      	b.n	2989a8 <_ZN9GS3DStuff4loadEiRi+0xf64>
  298e0c:	f7e5 ed20 	blx	27e850 <_stack+0x1fe850>
  298e10:	af67      	add	r7, sp, #412
  298e12:	1c38      	adds	r0, r7, #0
  298e14:	1c21      	adds	r1, r4, #0
  298e16:	f7fd fda3 	bl	296960 <_ZNKSt18basic_stringstreamIcSt11char_traitsIcESaIcEE3strEv>
  298e1a:	697a      	ldr	r2, [r7, #20]
  298e1c:	ab6b      	add	r3, sp, #428
  298e1e:	1c38      	adds	r0, r7, #0
  298e20:	429a      	cmp	r2, r3
  298e22:	d000      	beq.n	298e26 <_ZN9GS3DStuff4loadEiRi+0x13e2>
  298e24:	9867      	ldr	r0, [sp, #412]
  298e26:	9913      	ldr	r1, [sp, #76]
  298e28:	f7e6 e8f0 	blx	27f00c <_stack+0x1ff00c>
  298e2c:	2800      	cmp	r0, #0
  298e2e:	d100      	bne.n	298e32 <_ZN9GS3DStuff4loadEiRi+0x13ee>
  298e30:	e6cc      	b.n	298bcc <_ZN9GS3DStuff4loadEiRi+0x1188>
  298e32:	2301      	movs	r3, #1
  298e34:	2701      	movs	r7, #1
  298e36:	e636      	b.n	298aa6 <_ZN9GS3DStuff4loadEiRi+0x1062>
  298e38:	f30e f8f6 	bl	5a7028 <_ZNSt8ios_base16_M_throw_failureEv>
  298e3c:	4668      	mov	r0, sp
  298e3e:	306d      	adds	r0, #109
  298e40:	30ff      	adds	r0, #255
  298e42:	1c21      	adds	r1, r4, #0
  298e44:	900f      	str	r0, [sp, #60]
  298e46:	f7fd fd8b 	bl	296960 <_ZNKSt18basic_stringstreamIcSt11char_traitsIcESaIcEE3strEv>
  298e4a:	990f      	ldr	r1, [sp, #60]
  298e4c:	ab5f      	add	r3, sp, #380
  298e4e:	694a      	ldr	r2, [r1, #20]
  298e50:	1c08      	adds	r0, r1, #0
  298e52:	429a      	cmp	r2, r3
  298e54:	d000      	beq.n	298e58 <_ZN9GS3DStuff4loadEiRi+0x1414>
  298e56:	985b      	ldr	r0, [sp, #364]
  298e58:	4907      	ldr	r1, [pc, #28]	(298e78 <_ZN9GS3DStuff4loadEiRi+0x1434>)
  298e5a:	4441      	add	r1, r8
  298e5c:	f7e6 e8d6 	blx	27f00c <_stack+0x1ff00c>
  298e60:	4242      	negs	r2, r0
  298e62:	4142      	adcs	r2, r0
  298e64:	980f      	ldr	r0, [sp, #60]
  298e66:	920b      	str	r2, [sp, #44]
  298e68:	f7ea febe 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  298e6c:	e6c2      	b.n	298bf4 <_ZN9GS3DStuff4loadEiRi+0x11b0>
  298e6e:	46c0      	nop			(mov r8, r8)
  298e70:	fff458b4 	.word	0xfff458b4
  298e74:	00002f9c 	.word	0x00002f9c
  298e78:	fff44aec 	.word	0xfff44aec
