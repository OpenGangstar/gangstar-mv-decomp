/* _ZN13ScriptManager8setStateENS_5StateE
 * ScriptManager::setState(ScriptManager::State)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60636
 * Address: 0x00307c61  Size: 0x2a4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60636
 * Status: analysis listing
 */

00307c60 <_ZN13ScriptManager8setStateENS_5StateE>:
  307c60:	b5f0      	push	{r4, r5, r6, r7, lr}
  307c62:	4657      	mov	r7, sl
  307c64:	464e      	mov	r6, r9
  307c66:	4645      	mov	r5, r8
  307c68:	b4e0      	push	{r5, r6, r7}
  307c6a:	4d99      	ldr	r5, [pc, #612]	(307ed0 <_ZN13ScriptManager8setStateENS_5StateE+0x270>)
  307c6c:	68c3      	ldr	r3, [r0, #12]
  307c6e:	1c0f      	adds	r7, r1, #0
  307c70:	447d      	add	r5, pc
  307c72:	b082      	sub	sp, #8
  307c74:	1c06      	adds	r6, r0, #0
  307c76:	42bb      	cmp	r3, r7
  307c78:	d005      	beq.n	307c86 <_ZN13ScriptManager8setStateENS_5StateE+0x26>
  307c7a:	f77a fbc5 	bl	282408 <_ZN11Application11GetInstanceEv>
  307c7e:	4680      	mov	r8, r0
  307c80:	2f06      	cmp	r7, #6
  307c82:	d906      	bls.n	307c92 <_ZN13ScriptManager8setStateENS_5StateE+0x32>
  307c84:	60f7      	str	r7, [r6, #12]
  307c86:	b002      	add	sp, #8
  307c88:	bc1c      	pop	{r2, r3, r4}
  307c8a:	4690      	mov	r8, r2
  307c8c:	4699      	mov	r9, r3
  307c8e:	46a2      	mov	sl, r4
  307c90:	bdf0      	pop	{r4, r5, r6, r7, pc}
  307c92:	4b90      	ldr	r3, [pc, #576]	(307ed4 <_ZN13ScriptManager8setStateENS_5StateE+0x274>)
  307c94:	00ba      	lsls	r2, r7, #2
  307c96:	18eb      	adds	r3, r5, r3
  307c98:	589a      	ldr	r2, [r3, r2]
  307c9a:	18d3      	adds	r3, r2, r3
  307c9c:	469f      	mov	pc, r3
  307c9e:	6a72      	ldr	r2, [r6, #36]
  307ca0:	2301      	movs	r3, #1
  307ca2:	425b      	negs	r3, r3
  307ca4:	6113      	str	r3, [r2, #16]
  307ca6:	4b8c      	ldr	r3, [pc, #560]	(307ed8 <_ZN13ScriptManager8setStateENS_5StateE+0x278>)
  307ca8:	2201      	movs	r2, #1
  307caa:	58eb      	ldr	r3, [r5, r3]
  307cac:	701a      	strb	r2, [r3, #0]
  307cae:	2300      	movs	r3, #0
  307cb0:	7633      	strb	r3, [r6, #24]
  307cb2:	4b8a      	ldr	r3, [pc, #552]	(307edc <_ZN13ScriptManager8setStateENS_5StateE+0x27c>)
  307cb4:	58eb      	ldr	r3, [r5, r3]
  307cb6:	681b      	ldr	r3, [r3, #0]
  307cb8:	1c18      	adds	r0, r3, #0
  307cba:	4699      	mov	r9, r3
  307cbc:	f7ad fd1a 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  307cc0:	1c30      	adds	r0, r6, #0
  307cc2:	f7ff fc37 	bl	307534 <_ZN13ScriptManager14showSkipButtonEv>
  307cc6:	4886      	ldr	r0, [pc, #536]	(307ee0 <_ZN13ScriptManager8setStateENS_5StateE+0x280>)
  307cc8:	2100      	movs	r1, #0
  307cca:	2200      	movs	r2, #0
  307ccc:	582c      	ldr	r4, [r5, r0]
  307cce:	4682      	mov	sl, r0
  307cd0:	6820      	ldr	r0, [r4, #0]
  307cd2:	f021 fead 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  307cd6:	6820      	ldr	r0, [r4, #0]
  307cd8:	3004      	adds	r0, #4
  307cda:	f00e fca9 	bl	316630 <_ZN9Character8goToIdleEv>
  307cde:	6820      	ldr	r0, [r4, #0]
  307ce0:	2200      	movs	r2, #0
  307ce2:	2144      	movs	r1, #68
  307ce4:	6803      	ldr	r3, [r0, #0]
  307ce6:	6b1b      	ldr	r3, [r3, #48]
  307ce8:	4798      	blx	r3
  307cea:	6820      	ldr	r0, [r4, #0]
  307cec:	6803      	ldr	r3, [r0, #0]
  307cee:	699b      	ldr	r3, [r3, #24]
  307cf0:	4798      	blx	r3
  307cf2:	4648      	mov	r0, r9
  307cf4:	f7ad fda4 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  307cf8:	f049 f8b8 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  307cfc:	2100      	movs	r1, #0
  307cfe:	f048 ff59 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  307d02:	4b78      	ldr	r3, [pc, #480]	(307ee4 <_ZN13ScriptManager8setStateENS_5StateE+0x284>)
  307d04:	4641      	mov	r1, r8
  307d06:	58c8      	ldr	r0, [r1, r3]
  307d08:	f7b9 fa0a 	bl	2c1120 <_ZN15CControlManager4lockEv>
  307d0c:	f780 fc86 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  307d10:	f7c2 f8c0 	bl	2c9e94 <_ZN18WantedLevelManager16storeWantedLevelEv>
  307d14:	f780 fc82 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  307d18:	f7c2 f8c6 	bl	2c9ea8 <_ZN18WantedLevelManager16resetWantedLevelEv>
  307d1c:	f780 fc7e 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  307d20:	2100      	movs	r1, #0
  307d22:	f7c2 f8f3 	bl	2c9f0c <_ZN18WantedLevelManager4lockEi>
  307d26:	2003      	movs	r0, #3
  307d28:	f788 f9c8 	bl	2900bc <_ZN9GS3DStuff12forceDespawnEi>
  307d2c:	2004      	movs	r0, #4
  307d2e:	f788 f9c5 	bl	2900bc <_ZN9GS3DStuff12forceDespawnEi>
  307d32:	2005      	movs	r0, #5
  307d34:	f788 f9c2 	bl	2900bc <_ZN9GS3DStuff12forceDespawnEi>
  307d38:	2006      	movs	r0, #6
  307d3a:	f788 f9bf 	bl	2900bc <_ZN9GS3DStuff12forceDespawnEi>
  307d3e:	2008      	movs	r0, #8
  307d40:	f788 f9bc 	bl	2900bc <_ZN9GS3DStuff12forceDespawnEi>
  307d44:	200b      	movs	r0, #11
  307d46:	f788 f9b9 	bl	2900bc <_ZN9GS3DStuff12forceDespawnEi>
  307d4a:	4b67      	ldr	r3, [pc, #412]	(307ee8 <_ZN13ScriptManager8setStateENS_5StateE+0x288>)
  307d4c:	2100      	movs	r1, #0
  307d4e:	58eb      	ldr	r3, [r5, r3]
  307d50:	6818      	ldr	r0, [r3, #0]
  307d52:	f795 fe85 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  307d56:	1e04      	subs	r4, r0, #0
  307d58:	d00e      	beq.n	307d78 <_ZN13ScriptManager8setStateENS_5StateE+0x118>
  307d5a:	e002      	b.n	307d62 <_ZN13ScriptManager8setStateENS_5StateE+0x102>
  307d5c:	68e4      	ldr	r4, [r4, #12]
  307d5e:	2c00      	cmp	r4, #0
  307d60:	d00a      	beq.n	307d78 <_ZN13ScriptManager8setStateENS_5StateE+0x118>
  307d62:	1c20      	adds	r0, r4, #0
  307d64:	f795 fd6c 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  307d68:	2800      	cmp	r0, #0
  307d6a:	d0f7      	beq.n	307d5c <_ZN13ScriptManager8setStateENS_5StateE+0xfc>
  307d6c:	1c20      	adds	r0, r4, #0
  307d6e:	f008 f93d 	bl	30ffec <_ZN9Character8stopFireEv>
  307d72:	68e4      	ldr	r4, [r4, #12]
  307d74:	2c00      	cmp	r4, #0
  307d76:	d1f4      	bne.n	307d62 <_ZN13ScriptManager8setStateENS_5StateE+0x102>
  307d78:	4652      	mov	r2, sl
  307d7a:	58ac      	ldr	r4, [r5, r2]
  307d7c:	6820      	ldr	r0, [r4, #0]
  307d7e:	3004      	adds	r0, #4
  307d80:	f008 f934 	bl	30ffec <_ZN9Character8stopFireEv>
  307d84:	2100      	movs	r1, #0
  307d86:	1c30      	adds	r0, r6, #0
  307d88:	f7ff f8e4 	bl	306f54 <_ZNK13ScriptManager21enableCinematicCombatEb>
  307d8c:	f04e f8a6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307d90:	f04d fb58 	bl	355444 <_ZN11MenuManager18forceCloseTutorialEv>
  307d94:	6822      	ldr	r2, [r4, #0]
  307d96:	23e1      	movs	r3, #225
  307d98:	00db      	lsls	r3, r3, #3
  307d9a:	58d3      	ldr	r3, [r2, r3]
  307d9c:	2b00      	cmp	r3, #0
  307d9e:	d100      	bne.n	307da2 <_ZN13ScriptManager8setStateENS_5StateE+0x142>
  307da0:	e770      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307da2:	6919      	ldr	r1, [r3, #16]
  307da4:	2900      	cmp	r1, #0
  307da6:	d100      	bne.n	307daa <_ZN13ScriptManager8setStateENS_5StateE+0x14a>
  307da8:	e76c      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307daa:	228e      	movs	r2, #142
  307dac:	0052      	lsls	r2, r2, #1
  307dae:	588a      	ldr	r2, [r1, r2]
  307db0:	07d0      	lsls	r0, r2, #31
  307db2:	d400      	bmi.n	307db6 <_ZN13ScriptManager8setStateENS_5StateE+0x156>
  307db4:	e766      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307db6:	22a0      	movs	r2, #160
  307db8:	0092      	lsls	r2, r2, #2
  307dba:	589b      	ldr	r3, [r3, r2]
  307dbc:	2b00      	cmp	r3, #0
  307dbe:	d100      	bne.n	307dc2 <_ZN13ScriptManager8setStateENS_5StateE+0x162>
  307dc0:	e760      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307dc2:	f7c5 ffc9 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  307dc6:	6840      	ldr	r0, [r0, #4]
  307dc8:	f7dc ffc2 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  307dcc:	e75a      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307dce:	4b42      	ldr	r3, [pc, #264]	(307ed8 <_ZN13ScriptManager8setStateENS_5StateE+0x278>)
  307dd0:	2200      	movs	r2, #0
  307dd2:	58eb      	ldr	r3, [r5, r3]
  307dd4:	701a      	strb	r2, [r3, #0]
  307dd6:	4b41      	ldr	r3, [pc, #260]	(307edc <_ZN13ScriptManager8setStateENS_5StateE+0x27c>)
  307dd8:	58eb      	ldr	r3, [r5, r3]
  307dda:	681c      	ldr	r4, [r3, #0]
  307ddc:	1c20      	adds	r0, r4, #0
  307dde:	f7ad fc75 	bl	2b56cc <_ZN11CHudManager4showEv>
  307de2:	1c20      	adds	r0, r4, #0
  307de4:	f7ad fd26 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  307de8:	4b3d      	ldr	r3, [pc, #244]	(307ee0 <_ZN13ScriptManager8setStateENS_5StateE+0x280>)
  307dea:	2106      	movs	r1, #6
  307dec:	58eb      	ldr	r3, [r5, r3]
  307dee:	469a      	mov	sl, r3
  307df0:	681b      	ldr	r3, [r3, #0]
  307df2:	685a      	ldr	r2, [r3, #4]
  307df4:	1d18      	adds	r0, r3, #4
  307df6:	23c0      	movs	r3, #192
  307df8:	9100      	str	r1, [sp, #0]
  307dfa:	005b      	lsls	r3, r3, #1
  307dfc:	2101      	movs	r1, #1
  307dfe:	58d4      	ldr	r4, [r2, r3]
  307e00:	4249      	negs	r1, r1
  307e02:	2201      	movs	r2, #1
  307e04:	2300      	movs	r3, #0
  307e06:	47a0      	blx	r4
  307e08:	4b36      	ldr	r3, [pc, #216]	(307ee4 <_ZN13ScriptManager8setStateENS_5StateE+0x284>)
  307e0a:	4641      	mov	r1, r8
  307e0c:	2401      	movs	r4, #1
  307e0e:	58c8      	ldr	r0, [r1, r3]
  307e10:	f7b9 f98a 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  307e14:	f7c5 ffa0 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  307e18:	6803      	ldr	r3, [r0, #0]
  307e1a:	4223      	tst	r3, r4
  307e1c:	d100      	bne.n	307e20 <_ZN13ScriptManager8setStateENS_5StateE+0x1c0>
  307e1e:	e731      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307e20:	f7c5 ff9a 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  307e24:	6840      	ldr	r0, [r0, #4]
  307e26:	f7dc ff97 	bl	2e4d58 <_ZNK7Mission12failureCountEv>
  307e2a:	2800      	cmp	r0, #0
  307e2c:	dc00      	bgt.n	307e30 <_ZN13ScriptManager8setStateENS_5StateE+0x1d0>
  307e2e:	e729      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307e30:	4b2e      	ldr	r3, [pc, #184]	(307eec <_ZN13ScriptManager8setStateENS_5StateE+0x28c>)
  307e32:	58eb      	ldr	r3, [r5, r3]
  307e34:	781a      	ldrb	r2, [r3, #0]
  307e36:	2a00      	cmp	r2, #0
  307e38:	d000      	beq.n	307e3c <_ZN13ScriptManager8setStateENS_5StateE+0x1dc>
  307e3a:	e723      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307e3c:	4a2c      	ldr	r2, [pc, #176]	(307ef0 <_ZN13ScriptManager8setStateENS_5StateE+0x290>)
  307e3e:	4650      	mov	r0, sl
  307e40:	6801      	ldr	r1, [r0, #0]
  307e42:	58aa      	ldr	r2, [r5, r2]
  307e44:	6812      	ldr	r2, [r2, #0]
  307e46:	4291      	cmp	r1, r2
  307e48:	d000      	beq.n	307e4c <_ZN13ScriptManager8setStateENS_5StateE+0x1ec>
  307e4a:	e71b      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307e4c:	701c      	strb	r4, [r3, #0]
  307e4e:	f04e f845 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307e52:	4928      	ldr	r1, [pc, #160]	(307ef4 <_ZN13ScriptManager8setStateENS_5StateE+0x294>)
  307e54:	4a28      	ldr	r2, [pc, #160]	(307ef8 <_ZN13ScriptManager8setStateENS_5StateE+0x298>)
  307e56:	f04c fd3f 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  307e5a:	f04e f83f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307e5e:	f04c fd8b 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  307e62:	2800      	cmp	r0, #0
  307e64:	dd04      	ble.n	307e70 <_ZN13ScriptManager8setStateENS_5StateE+0x210>
  307e66:	f04e f839 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307e6a:	2100      	movs	r1, #0
  307e6c:	f04d fb48 	bl	355500 <_ZN11MenuManager6popAllEb>
  307e70:	f04e f834 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307e74:	f04d fb32 	bl	3554dc <_ZN11MenuManager12showTutorialEv>
  307e78:	e704      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307e7a:	4b17      	ldr	r3, [pc, #92]	(307ed8 <_ZN13ScriptManager8setStateENS_5StateE+0x278>)
  307e7c:	2400      	movs	r4, #0
  307e7e:	1c30      	adds	r0, r6, #0
  307e80:	58eb      	ldr	r3, [r5, r3]
  307e82:	701c      	strb	r4, [r3, #0]
  307e84:	4b1d      	ldr	r3, [pc, #116]	(307efc <_ZN13ScriptManager8setStateENS_5StateE+0x29c>)
  307e86:	58eb      	ldr	r3, [r5, r3]
  307e88:	701c      	strb	r4, [r3, #0]
  307e8a:	f7ff fb43 	bl	307514 <_ZN13ScriptManager14hideSkipButtonEv>
  307e8e:	2131      	movs	r1, #49
  307e90:	5c73      	ldrb	r3, [r6, r1]
  307e92:	4688      	mov	r8, r1
  307e94:	2b00      	cmp	r3, #0
  307e96:	d115      	bne.n	307ec4 <_ZN13ScriptManager8setStateENS_5StateE+0x264>
  307e98:	f780 fbc0 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  307e9c:	f7c2 f83e 	bl	2c9f1c <_ZN18WantedLevelManager6unlockEv>
  307ea0:	f780 fbbc 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  307ea4:	f7c2 f81a 	bl	2c9edc <_ZN18WantedLevelManager18restoreWantedLevelEv>
  307ea8:	4b0d      	ldr	r3, [pc, #52]	(307ee0 <_ZN13ScriptManager8setStateENS_5StateE+0x280>)
  307eaa:	2100      	movs	r1, #0
  307eac:	58eb      	ldr	r3, [r5, r3]
  307eae:	681a      	ldr	r2, [r3, #0]
  307eb0:	4b13      	ldr	r3, [pc, #76]	(307f00 <_ZN13ScriptManager8setStateENS_5StateE+0x2a0>)
  307eb2:	54d1      	strb	r1, [r2, r3]
  307eb4:	f04e f812 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  307eb8:	f04c fdf8 	bl	354aac <_ZNK11MenuManager17hasTutorialActiveEv>
  307ebc:	2800      	cmp	r0, #0
  307ebe:	d100      	bne.n	307ec2 <_ZN13ScriptManager8setStateENS_5StateE+0x262>
  307ec0:	e6e0      	b.n	307c84 <_ZN13ScriptManager8setStateENS_5StateE+0x24>
  307ec2:	e7d5      	b.n	307e70 <_ZN13ScriptManager8setStateENS_5StateE+0x210>
  307ec4:	1c30      	adds	r0, r6, #0
  307ec6:	f7ff feb9 	bl	307c3c <_ZN13ScriptManager22resumeBlockingCommandsEv>
  307eca:	4642      	mov	r2, r8
  307ecc:	54b4      	strb	r4, [r6, r2]
  307ece:	e7e3      	b.n	307e98 <_ZN13ScriptManager8setStateENS_5StateE+0x238>
  307ed0:	0036bf14 	.word	0x0036bf14
  307ed4:	fff48cc4 	.word	0xfff48cc4
  307ed8:	000010f8 	.word	0x000010f8
  307edc:	000034a4 	.word	0x000034a4
  307ee0:	00002844 	.word	0x00002844
  307ee4:	000179e4 	.word	0x000179e4
  307ee8:	000021ac 	.word	0x000021ac
  307eec:	00002d08 	.word	0x00002d08
  307ef0:	000032cc 	.word	0x000032cc
  307ef4:	00003095 	.word	0x00003095
  307ef8:	00003096 	.word	0x00003096
  307efc:	00001f50 	.word	0x00001f50
  307f00:	00000715 	.word	0x00000715
