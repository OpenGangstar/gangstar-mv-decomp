/* _ZN11Application12PostPostInitEPN6glitch7IDeviceE
 * Application::PostPostInit(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64312
 * Address: 0x00287b95  Size: 0x3b8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64312
 * Status: analysis listing
 */

00287b94 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE>:
  287b94:	b5f0      	push	{r4, r5, r6, r7, lr}
  287b96:	465f      	mov	r7, fp
  287b98:	4656      	mov	r6, sl
  287b9a:	464d      	mov	r5, r9
  287b9c:	4644      	mov	r4, r8
  287b9e:	b4f0      	push	{r4, r5, r6, r7}
  287ba0:	4cd2      	ldr	r4, [pc, #840]	(287eec <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x358>)
  287ba2:	49d3      	ldr	r1, [pc, #844]	(287ef0 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x35c>)
  287ba4:	b09d      	sub	sp, #116
  287ba6:	447c      	add	r4, pc
  287ba8:	5863      	ldr	r3, [r4, r1]
  287baa:	1c05      	adds	r5, r0, #0
  287bac:	9103      	str	r1, [sp, #12]
  287bae:	681b      	ldr	r3, [r3, #0]
  287bb0:	931b      	str	r3, [sp, #108]
  287bb2:	f0ec fc4d 	bl	374450 <nativeDetectPhoneLang>
  287bb6:	1c06      	adds	r6, r0, #0
  287bb8:	2064      	movs	r0, #100
  287bba:	f7f9 fd85 	bl	2816c8 <_Znaj>
  287bbe:	49cd      	ldr	r1, [pc, #820]	(287ef4 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x360>)
  287bc0:	1c32      	adds	r2, r6, #0
  287bc2:	1c07      	adds	r7, r0, #0
  287bc4:	1861      	adds	r1, r4, r1
  287bc6:	f7f7 e98c 	blx	27eee0 <_stack+0x1feee0>
  287bca:	48cb      	ldr	r0, [pc, #812]	(287ef8 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x364>)
  287bcc:	1c39      	adds	r1, r7, #0
  287bce:	1820      	adds	r0, r4, r0
  287bd0:	f0eb fe26 	bl	373820 <appDebugLog>
  287bd4:	1c38      	adds	r0, r7, #0
  287bd6:	4fc9      	ldr	r7, [pc, #804]	(287efc <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x368>)
  287bd8:	f7f9 fc24 	bl	281424 <_ZdlPv>
  287bdc:	59e8      	ldr	r0, [r5, r7]
  287bde:	1c31      	adds	r1, r6, #0
  287be0:	f0de fef0 	bl	3669c4 <_ZN13StringManager8loadPackEj>
  287be4:	1c31      	adds	r1, r6, #0
  287be6:	59e8      	ldr	r0, [r5, r7]
  287be8:	f0de f944 	bl	365e74 <_ZN13StringManager10switchPackEj>
  287bec:	4bc4      	ldr	r3, [pc, #784]	(287f00 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x36c>)
  287bee:	58e3      	ldr	r3, [r4, r3]
  287bf0:	681f      	ldr	r7, [r3, #0]
  287bf2:	1c38      	adds	r0, r7, #0
  287bf4:	f02f f9d4 	bl	2b6fa0 <_ZN11CHudManager4loadEv>
  287bf8:	f081 f8c6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  287bfc:	f082 fd86 	bl	30a70c <_ZN13ScriptManager5setupEv>
  287c00:	4bc0      	ldr	r3, [pc, #768]	(287f04 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x370>)
  287c02:	1c28      	adds	r0, r5, #0
  287c04:	58e3      	ldr	r3, [r4, r3]
  287c06:	6819      	ldr	r1, [r3, #0]
  287c08:	f7fd fcda 	bl	2855c0 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  287c0c:	1c39      	adds	r1, r7, #0
  287c0e:	1c28      	adds	r0, r5, #0
  287c10:	f7fd fcd6 	bl	2855c0 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  287c14:	4bbc      	ldr	r3, [pc, #752]	(287f08 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x374>)
  287c16:	1c28      	adds	r0, r5, #0
  287c18:	58eb      	ldr	r3, [r5, r3]
  287c1a:	1d19      	adds	r1, r3, #4
  287c1c:	1e5a      	subs	r2, r3, #1
  287c1e:	4193      	sbcs	r3, r2
  287c20:	425b      	negs	r3, r3
  287c22:	4019      	ands	r1, r3
  287c24:	f7fe f898 	bl	285d58 <_ZN11Application25RegisterForDrawingInSceneEP9IDrawable>
  287c28:	4bb8      	ldr	r3, [pc, #736]	(287f0c <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x378>)
  287c2a:	58eb      	ldr	r3, [r5, r3]
  287c2c:	6a18      	ldr	r0, [r3, #32]
  287c2e:	6803      	ldr	r3, [r0, #0]
  287c30:	68db      	ldr	r3, [r3, #12]
  287c32:	4798      	blx	r3
  287c34:	4bb6      	ldr	r3, [pc, #728]	(287f10 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x37c>)
  287c36:	50e8      	str	r0, [r5, r3]
  287c38:	f7f7 e898 	blx	27ed6c <_stack+0x1fed6c>
  287c3c:	4bb5      	ldr	r3, [pc, #724]	(287f14 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x380>)
  287c3e:	223c      	movs	r2, #60
  287c40:	49b5      	ldr	r1, [pc, #724]	(287f18 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x384>)
  287c42:	50ea      	str	r2, [r5, r3]
  287c44:	4bb5      	ldr	r3, [pc, #724]	(287f1c <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x388>)
  287c46:	1861      	adds	r1, r4, r1
  287c48:	58e3      	ldr	r3, [r4, r3]
  287c4a:	681f      	ldr	r7, [r3, #0]
  287c4c:	1c38      	adds	r0, r7, #0
  287c4e:	f045 fda3 	bl	2cd798 <_ZN18AchievementManager4loadEPKc>
  287c52:	1c38      	adds	r0, r7, #0
  287c54:	f045 ffda 	bl	2cdc0c <_ZN18AchievementManager4initEv>
  287c58:	f7fa f8ec 	bl	281e34 <_ZN11FileManager4InitEv>
  287c5c:	f081 f894 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  287c60:	f07f fa7c 	bl	30715c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv>
  287c64:	f046 fb1a 	bl	2ce29c <_ZN12StoryManager5setupEv>
  287c68:	f0ce f938 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  287c6c:	f0cf f8b0 	bl	356dd0 <_ZN11MenuManager5setupEv>
  287c70:	f7fa fbca 	bl	282408 <_ZN11Application11GetInstanceEv>
  287c74:	f7fd fcc0 	bl	2855f8 <_ZN11Application16startSoundThreadEv>
  287c78:	f7fa fbc6 	bl	282408 <_ZN11Application11GetInstanceEv>
  287c7c:	f7fd fb52 	bl	285324 <_ZN11Application15stopSoundThreadEv>
  287c80:	aa10      	add	r2, sp, #64
  287c82:	1c10      	adds	r0, r2, #0
  287c84:	4692      	mov	sl, r2
  287c86:	f043 fa73 	bl	2cb170 <_ZN11PreferencesC1Ev>
  287c8a:	f042 feef 	bl	2caa6c <_ZN11Preferences18GetDefaultFilenameEv>
  287c8e:	1c01      	adds	r1, r0, #0
  287c90:	4650      	mov	r0, sl
  287c92:	f042 ff9d 	bl	2cabd0 <_ZN11Preferences12LoadAndApplyEPKc>
  287c96:	2800      	cmp	r0, #0
  287c98:	d118      	bne.n	287ccc <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x138>
  287c9a:	4ba1      	ldr	r3, [pc, #644]	(287f20 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x38c>)
  287c9c:	58e3      	ldr	r3, [r4, r3]
  287c9e:	681a      	ldr	r2, [r3, #0]
  287ca0:	2a08      	cmp	r2, #8
  287ca2:	d100      	bne.n	287ca6 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x112>
  287ca4:	e11d      	b.n	287ee2 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x34e>
  287ca6:	f0ce f919 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  287caa:	1c07      	adds	r7, r0, #0
  287cac:	1c30      	adds	r0, r6, #0
  287cae:	f0de f8b1 	bl	365e14 <_ZN13StringManager7isAsianEi>
  287cb2:	1c01      	adds	r1, r0, #0
  287cb4:	1c38      	adds	r0, r7, #0
  287cb6:	f0cc fe87 	bl	3549c8 <_ZN11MenuManager15enableAsianFontEb>
  287cba:	f0ce f90f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  287cbe:	2101      	movs	r1, #1
  287cc0:	f0ce fa4c 	bl	35615c <_ZN11MenuManager13preloadGlyphsEb>
  287cc4:	f7fd f96a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  287cc8:	f0e7 f8ac 	bl	36ee24 <_ZN12SoundManager17setDefaultVolumesEv>
  287ccc:	4995      	ldr	r1, [pc, #596]	(287f24 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x390>)
  287cce:	ae17      	add	r6, sp, #92
  287cd0:	2306      	movs	r3, #6
  287cd2:	1861      	adds	r1, r4, r1
  287cd4:	313c      	adds	r1, #60
  287cd6:	2203      	movs	r2, #3
  287cd8:	9300      	str	r3, [sp, #0]
  287cda:	1c30      	adds	r0, r6, #0
  287cdc:	2301      	movs	r3, #1
  287cde:	f7f7 e900 	blx	27eee0 <_stack+0x1feee0>
  287ce2:	f7fa fb91 	bl	282408 <_ZN11Application11GetInstanceEv>
  287ce6:	4b85      	ldr	r3, [pc, #532]	(287efc <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x368>)
  287ce8:	2200      	movs	r2, #0
  287cea:	58c3      	ldr	r3, [r0, r3]
  287cec:	1c28      	adds	r0, r5, #0
  287cee:	6859      	ldr	r1, [r3, #4]
  287cf0:	f7fb fc7e 	bl	2835f0 <_ZN11Application23IGPGLLIVELanguageSwitchEib>
  287cf4:	1c31      	adds	r1, r6, #0
  287cf6:	f7fa fb85 	bl	282404 <_Z11sendInfoIGPiPc>
  287cfa:	f7fa fb8f 	bl	28241c <_Z14GetVideoDriverv>
  287cfe:	4b8a      	ldr	r3, [pc, #552]	(287f28 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x394>)
  287d00:	1c05      	adds	r5, r0, #0
  287d02:	58e3      	ldr	r3, [r4, r3]
  287d04:	781b      	ldrb	r3, [r3, #0]
  287d06:	2b00      	cmp	r3, #0
  287d08:	d100      	bne.n	287d0c <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x178>
  287d0a:	e0da      	b.n	287ec2 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x32e>
  287d0c:	239c      	movs	r3, #156
  287d0e:	58c3      	ldr	r3, [r0, r3]
  287d10:	2601      	movs	r6, #1
  287d12:	4233      	tst	r3, r6
  287d14:	d100      	bne.n	287d18 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x184>
  287d16:	e0d4      	b.n	287ec2 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x32e>
  287d18:	23cc      	movs	r3, #204
  287d1a:	58c3      	ldr	r3, [r0, r3]
  287d1c:	af0e      	add	r7, sp, #56
  287d1e:	3b04      	subs	r3, #4
  287d20:	681b      	ldr	r3, [r3, #0]
  287d22:	6919      	ldr	r1, [r3, #16]
  287d24:	9104      	str	r1, [sp, #16]
  287d26:	68db      	ldr	r3, [r3, #12]
  287d28:	2110      	movs	r1, #16
  287d2a:	9305      	str	r3, [sp, #20]
  287d2c:	2380      	movs	r3, #128
  287d2e:	00db      	lsls	r3, r3, #3
  287d30:	930e      	str	r3, [sp, #56]
  287d32:	607b      	str	r3, [r7, #4]
  287d34:	2388      	movs	r3, #136
  287d36:	58c3      	ldr	r3, [r0, r3]
  287d38:	6802      	ldr	r2, [r0, #0]
  287d3a:	091b      	lsrs	r3, r3, #4
  287d3c:	4033      	ands	r3, r6
  287d3e:	4698      	mov	r8, r3
  287d40:	2380      	movs	r3, #128
  287d42:	58d3      	ldr	r3, [r2, r3]
  287d44:	2200      	movs	r2, #0
  287d46:	4798      	blx	r3
  287d48:	ab06      	add	r3, sp, #24
  287d4a:	2200      	movs	r2, #0
  287d4c:	609a      	str	r2, [r3, #8]
  287d4e:	60da      	str	r2, [r3, #12]
  287d50:	771a      	strb	r2, [r3, #28]
  287d52:	9206      	str	r2, [sp, #24]
  287d54:	2205      	movs	r2, #5
  287d56:	605a      	str	r2, [r3, #4]
  287d58:	9a0e      	ldr	r2, [sp, #56]
  287d5a:	619e      	str	r6, [r3, #24]
  287d5c:	775e      	strb	r6, [r3, #29]
  287d5e:	611a      	str	r2, [r3, #16]
  287d60:	687a      	ldr	r2, [r7, #4]
  287d62:	779e      	strb	r6, [r3, #30]
  287d64:	a816      	add	r0, sp, #88
  287d66:	615a      	str	r2, [r3, #20]
  287d68:	22e0      	movs	r2, #224
  287d6a:	58a9      	ldr	r1, [r5, r2]
  287d6c:	4a6f      	ldr	r2, [pc, #444]	(287f2c <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x398>)
  287d6e:	9600      	str	r6, [sp, #0]
  287d70:	18a2      	adds	r2, r4, r2
  287d72:	f1bf f903 	bl	446f7c <_ZN6glitch5video15CTextureManager10addTextureEPKcRKNS0_12STextureDescEb>
  287d76:	9b16      	ldr	r3, [sp, #88]
  287d78:	2b00      	cmp	r3, #0
  287d7a:	d002      	beq.n	287d82 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x1ee>
  287d7c:	685a      	ldr	r2, [r3, #4]
  287d7e:	3201      	adds	r2, #1
  287d80:	605a      	str	r2, [r3, #4]
  287d82:	4a6b      	ldr	r2, [pc, #428]	(287f30 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x39c>)
  287d84:	4691      	mov	r9, r2
  287d86:	58a2      	ldr	r2, [r4, r2]
  287d88:	6810      	ldr	r0, [r2, #0]
  287d8a:	6013      	str	r3, [r2, #0]
  287d8c:	2800      	cmp	r0, #0
  287d8e:	d001      	beq.n	287d94 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x200>
  287d90:	f7fa f9ac 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287d94:	9816      	ldr	r0, [sp, #88]
  287d96:	2800      	cmp	r0, #0
  287d98:	d001      	beq.n	287d9e <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x20a>
  287d9a:	f7fa f9a7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287d9e:	682b      	ldr	r3, [r5, #0]
  287da0:	a815      	add	r0, sp, #84
  287da2:	1c29      	adds	r1, r5, #0
  287da4:	6e1e      	ldr	r6, [r3, #96]
  287da6:	1c3a      	adds	r2, r7, #0
  287da8:	2320      	movs	r3, #32
  287daa:	47b0      	blx	r6
  287dac:	9b15      	ldr	r3, [sp, #84]
  287dae:	2b00      	cmp	r3, #0
  287db0:	d002      	beq.n	287db8 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x224>
  287db2:	685a      	ldr	r2, [r3, #4]
  287db4:	3201      	adds	r2, #1
  287db6:	605a      	str	r2, [r3, #4]
  287db8:	495e      	ldr	r1, [pc, #376]	(287f34 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x3a0>)
  287dba:	5862      	ldr	r2, [r4, r1]
  287dbc:	468b      	mov	fp, r1
  287dbe:	6810      	ldr	r0, [r2, #0]
  287dc0:	6013      	str	r3, [r2, #0]
  287dc2:	2800      	cmp	r0, #0
  287dc4:	d001      	beq.n	287dca <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x236>
  287dc6:	f7fa f991 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287dca:	9815      	ldr	r0, [sp, #84]
  287dcc:	2800      	cmp	r0, #0
  287dce:	d001      	beq.n	287dd4 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x240>
  287dd0:	f7fa f98c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287dd4:	682a      	ldr	r2, [r5, #0]
  287dd6:	2380      	movs	r3, #128
  287dd8:	1c28      	adds	r0, r5, #0
  287dda:	58d3      	ldr	r3, [r2, r3]
  287ddc:	2110      	movs	r1, #16
  287dde:	4642      	mov	r2, r8
  287de0:	4798      	blx	r3
  287de2:	682b      	ldr	r3, [r5, #0]
  287de4:	a814      	add	r0, sp, #80
  287de6:	1c29      	adds	r1, r5, #0
  287de8:	6e9b      	ldr	r3, [r3, #104]
  287dea:	4798      	blx	r3
  287dec:	9b14      	ldr	r3, [sp, #80]
  287dee:	2b00      	cmp	r3, #0
  287df0:	d002      	beq.n	287df8 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x264>
  287df2:	685a      	ldr	r2, [r3, #4]
  287df4:	3201      	adds	r2, #1
  287df6:	605a      	str	r2, [r3, #4]
  287df8:	4e4f      	ldr	r6, [pc, #316]	(287f38 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x3a4>)
  287dfa:	59a2      	ldr	r2, [r4, r6]
  287dfc:	6810      	ldr	r0, [r2, #0]
  287dfe:	6013      	str	r3, [r2, #0]
  287e00:	2800      	cmp	r0, #0
  287e02:	d001      	beq.n	287e08 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x274>
  287e04:	f7fa f972 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287e08:	9814      	ldr	r0, [sp, #80]
  287e0a:	2800      	cmp	r0, #0
  287e0c:	d001      	beq.n	287e12 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x27e>
  287e0e:	f7fa f96d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  287e12:	59a3      	ldr	r3, [r4, r6]
  287e14:	4649      	mov	r1, r9
  287e16:	5862      	ldr	r2, [r4, r1]
  287e18:	681e      	ldr	r6, [r3, #0]
  287e1a:	2100      	movs	r1, #0
  287e1c:	4688      	mov	r8, r1
  287e1e:	6833      	ldr	r3, [r6, #0]
  287e20:	9100      	str	r1, [sp, #0]
  287e22:	1c30      	adds	r0, r6, #0
  287e24:	6a1b      	ldr	r3, [r3, #32]
  287e26:	469c      	mov	ip, r3
  287e28:	2300      	movs	r3, #0
  287e2a:	47e0      	blx	ip
  287e2c:	6833      	ldr	r3, [r6, #0]
  287e2e:	4659      	mov	r1, fp
  287e30:	5862      	ldr	r2, [r4, r1]
  287e32:	69db      	ldr	r3, [r3, #28]
  287e34:	1c30      	adds	r0, r6, #0
  287e36:	2101      	movs	r1, #1
  287e38:	4798      	blx	r3
  287e3a:	4b40      	ldr	r3, [pc, #256]	(287f3c <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x3a8>)
  287e3c:	4642      	mov	r2, r8
  287e3e:	9905      	ldr	r1, [sp, #20]
  287e40:	58e3      	ldr	r3, [r4, r3]
  287e42:	ae13      	add	r6, sp, #76
  287e44:	1c30      	adds	r0, r6, #0
  287e46:	601a      	str	r2, [r3, #0]
  287e48:	605a      	str	r2, [r3, #4]
  287e4a:	9a04      	ldr	r2, [sp, #16]
  287e4c:	6099      	str	r1, [r3, #8]
  287e4e:	4641      	mov	r1, r8
  287e50:	60da      	str	r2, [r3, #12]
  287e52:	4b3b      	ldr	r3, [pc, #236]	(287f40 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x3ac>)
  287e54:	3a01      	subs	r2, #1
  287e56:	58e3      	ldr	r3, [r4, r3]
  287e58:	6019      	str	r1, [r3, #0]
  287e5a:	605a      	str	r2, [r3, #4]
  287e5c:	9904      	ldr	r1, [sp, #16]
  287e5e:	9a05      	ldr	r2, [sp, #20]
  287e60:	60d9      	str	r1, [r3, #12]
  287e62:	609a      	str	r2, [r3, #8]
  287e64:	4b37      	ldr	r3, [pc, #220]	(287f44 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x3b0>)
  287e66:	4642      	mov	r2, r8
  287e68:	58e3      	ldr	r3, [r4, r3]
  287e6a:	601a      	str	r2, [r3, #0]
  287e6c:	605a      	str	r2, [r3, #4]
  287e6e:	9a0e      	ldr	r2, [sp, #56]
  287e70:	609a      	str	r2, [r3, #8]
  287e72:	687a      	ldr	r2, [r7, #4]
  287e74:	60da      	str	r2, [r3, #12]
  287e76:	23dc      	movs	r3, #220
  287e78:	58e9      	ldr	r1, [r5, r3]
  287e7a:	2206      	movs	r2, #6
  287e7c:	f1b8 f9a4 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  287e80:	9b13      	ldr	r3, [sp, #76]
  287e82:	2200      	movs	r2, #0
  287e84:	9312      	str	r3, [sp, #72]
  287e86:	2b00      	cmp	r3, #0
  287e88:	d003      	beq.n	287e92 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x2fe>
  287e8a:	681a      	ldr	r2, [r3, #0]
  287e8c:	3201      	adds	r2, #1
  287e8e:	601a      	str	r2, [r3, #0]
  287e90:	9a12      	ldr	r2, [sp, #72]
  287e92:	4b2d      	ldr	r3, [pc, #180]	(287f48 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x3b4>)
  287e94:	a812      	add	r0, sp, #72
  287e96:	58e5      	ldr	r5, [r4, r3]
  287e98:	682b      	ldr	r3, [r5, #0]
  287e9a:	602a      	str	r2, [r5, #0]
  287e9c:	9312      	str	r3, [sp, #72]
  287e9e:	f7fb fe91 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  287ea2:	1c30      	adds	r0, r6, #0
  287ea4:	f7fb fe8e 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  287ea8:	682d      	ldr	r5, [r5, #0]
  287eaa:	2102      	movs	r1, #2
  287eac:	2200      	movs	r2, #0
  287eae:	6868      	ldr	r0, [r5, #4]
  287eb0:	f1b1 fa32 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  287eb4:	464a      	mov	r2, r9
  287eb6:	1c01      	adds	r1, r0, #0
  287eb8:	58a3      	ldr	r3, [r4, r2]
  287eba:	1c28      	adds	r0, r5, #0
  287ebc:	2200      	movs	r2, #0
  287ebe:	f1af ffcd 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  287ec2:	4650      	mov	r0, sl
  287ec4:	f043 f92a 	bl	2cb11c <_ZN11PreferencesD1Ev>
  287ec8:	9903      	ldr	r1, [sp, #12]
  287eca:	9a1b      	ldr	r2, [sp, #108]
  287ecc:	5863      	ldr	r3, [r4, r1]
  287ece:	681b      	ldr	r3, [r3, #0]
  287ed0:	429a      	cmp	r2, r3
  287ed2:	d108      	bne.n	287ee6 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x352>
  287ed4:	b01d      	add	sp, #116
  287ed6:	bc3c      	pop	{r2, r3, r4, r5}
  287ed8:	4690      	mov	r8, r2
  287eda:	4699      	mov	r9, r3
  287edc:	46a2      	mov	sl, r4
  287ede:	46ab      	mov	fp, r5
  287ee0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  287ee2:	601e      	str	r6, [r3, #0]
  287ee4:	e6df      	b.n	287ca6 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE+0x112>
  287ee6:	f7f6 ecb4 	blx	27e850 <_stack+0x1fe850>
  287eea:	46c0      	nop			(mov r8, r8)
  287eec:	003ebfde 	.word	0x003ebfde
  287ef0:	00002ec8 	.word	0x00002ec8
  287ef4:	fff43ce0 	.word	0xfff43ce0
  287ef8:	fff43a64 	.word	0xfff43a64
  287efc:	000179e0 	.word	0x000179e0
  287f00:	000034a4 	.word	0x000034a4
  287f04:	00000504 	.word	0x00000504
  287f08:	000179dc 	.word	0x000179dc
  287f0c:	000179bc 	.word	0x000179bc
  287f10:	000179f4 	.word	0x000179f4
  287f14:	000179f0 	.word	0x000179f0
  287f18:	fff43cfc 	.word	0xfff43cfc
  287f1c:	00000950 	.word	0x00000950
  287f20:	000021dc 	.word	0x000021dc
  287f24:	fff4397c 	.word	0xfff4397c
  287f28:	000017e0 	.word	0x000017e0
  287f2c:	fff43d10 	.word	0xfff43d10
  287f30:	000006c8 	.word	0x000006c8
  287f34:	00000890 	.word	0x00000890
  287f38:	00001da0 	.word	0x00001da0
  287f3c:	00002b08 	.word	0x00002b08
  287f40:	00002b90 	.word	0x00002b90
  287f44:	00003138 	.word	0x00003138
  287f48:	00001fe8 	.word	0x00001fe8
