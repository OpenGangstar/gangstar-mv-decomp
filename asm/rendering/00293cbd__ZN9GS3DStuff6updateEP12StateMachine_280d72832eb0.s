/* _ZN9GS3DStuff6updateEP12StateMachine
 * GS3DStuff::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52456
 * Address: 0x00293cbd  Size: 0xb2c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52456
 * Status: analysis listing
 */

00293cbc <_ZN9GS3DStuff6updateEP12StateMachine>:
  293cbc:	b5f0      	push	{r4, r5, r6, r7, lr}
  293cbe:	465f      	mov	r7, fp
  293cc0:	4656      	mov	r6, sl
  293cc2:	464d      	mov	r5, r9
  293cc4:	4644      	mov	r4, r8
  293cc6:	b4f0      	push	{r4, r5, r6, r7}
  293cc8:	b093      	sub	sp, #76
  293cca:	1c0f      	adds	r7, r1, #0
  293ccc:	9004      	str	r0, [sp, #16]
  293cce:	f7ee fb9b 	bl	282408 <_ZN11Application11GetInstanceEv>
  293cd2:	4d4e      	ldr	r5, [pc, #312]	(293e0c <_ZN9GS3DStuff6updateEP12StateMachine+0x150>)
  293cd4:	4b4e      	ldr	r3, [pc, #312]	(293e10 <_ZN9GS3DStuff6updateEP12StateMachine+0x154>)
  293cd6:	9007      	str	r0, [sp, #28]
  293cd8:	447d      	add	r5, pc
  293cda:	58eb      	ldr	r3, [r5, r3]
  293cdc:	681b      	ldr	r3, [r3, #0]
  293cde:	9302      	str	r3, [sp, #8]
  293ce0:	4b4c      	ldr	r3, [pc, #304]	(293e14 <_ZN9GS3DStuff6updateEP12StateMachine+0x158>)
  293ce2:	58c3      	ldr	r3, [r0, r3]
  293ce4:	6a18      	ldr	r0, [r3, #32]
  293ce6:	6803      	ldr	r3, [r0, #0]
  293ce8:	68db      	ldr	r3, [r3, #12]
  293cea:	4798      	blx	r3
  293cec:	494a      	ldr	r1, [pc, #296]	(293e18 <_ZN9GS3DStuff6updateEP12StateMachine+0x15c>)
  293cee:	9008      	str	r0, [sp, #32]
  293cf0:	9a08      	ldr	r2, [sp, #32]
  293cf2:	586b      	ldr	r3, [r5, r1]
  293cf4:	9109      	str	r1, [sp, #36]
  293cf6:	6818      	ldr	r0, [r3, #0]
  293cf8:	4b48      	ldr	r3, [pc, #288]	(293e1c <_ZN9GS3DStuff6updateEP12StateMachine+0x160>)
  293cfa:	1a10      	subs	r0, r2, r0
  293cfc:	58ec      	ldr	r4, [r5, r3]
  293cfe:	9303      	str	r3, [sp, #12]
  293d00:	4b47      	ldr	r3, [pc, #284]	(293e20 <_ZN9GS3DStuff6updateEP12StateMachine+0x164>)
  293d02:	6020      	str	r0, [r4, #0]
  293d04:	58eb      	ldr	r3, [r5, r3]
  293d06:	681b      	ldr	r3, [r3, #0]
  293d08:	2b00      	cmp	r3, #0
  293d0a:	d000      	beq.n	293d0e <_ZN9GS3DStuff6updateEP12StateMachine+0x52>
  293d0c:	e390      	b.n	294430 <_ZN9GS3DStuff6updateEP12StateMachine+0x774>
  293d0e:	4b45      	ldr	r3, [pc, #276]	(293e24 <_ZN9GS3DStuff6updateEP12StateMachine+0x168>)
  293d10:	58ec      	ldr	r4, [r5, r3]
  293d12:	f7ea ebee 	blx	27e4f0 <_stack+0x1fe4f0>
  293d16:	1c02      	adds	r2, r0, #0
  293d18:	1c0b      	adds	r3, r1, #0
  293d1a:	1c20      	adds	r0, r4, #0
  293d1c:	f08c ff8c 	bl	320c38 <_ZN7DayTime6updateEd>
  293d20:	4b41      	ldr	r3, [pc, #260]	(293e28 <_ZN9GS3DStuff6updateEP12StateMachine+0x16c>)
  293d22:	58eb      	ldr	r3, [r5, r3]
  293d24:	681e      	ldr	r6, [r3, #0]
  293d26:	2390      	movs	r3, #144
  293d28:	58f0      	ldr	r0, [r6, r3]
  293d2a:	f029 fc2d 	bl	2bd588 <_ZN9HudScreen16setupScreenZonesEv>
  293d2e:	2101      	movs	r1, #1
  293d30:	1c30      	adds	r0, r6, #0
  293d32:	f021 fd35 	bl	2b57a0 <_ZN11CHudManager9showRetroEb>
  293d36:	f075 f827 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  293d3a:	f073 f80d 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  293d3e:	2800      	cmp	r0, #0
  293d40:	d100      	bne.n	293d44 <_ZN9GS3DStuff6updateEP12StateMachine+0x88>
  293d42:	e35c      	b.n	2943fe <_ZN9GS3DStuff6updateEP12StateMachine+0x742>
  293d44:	f075 f820 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  293d48:	f073 f806 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  293d4c:	2800      	cmp	r0, #0
  293d4e:	d100      	bne.n	293d52 <_ZN9GS3DStuff6updateEP12StateMachine+0x96>
  293d50:	e34a      	b.n	2943e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x72c>
  293d52:	4936      	ldr	r1, [pc, #216]	(293e2c <_ZN9GS3DStuff6updateEP12StateMachine+0x170>)
  293d54:	9106      	str	r1, [sp, #24]
  293d56:	f01f fde7 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  293d5a:	1c04      	adds	r4, r0, #0
  293d5c:	1c38      	adds	r0, r7, #0
  293d5e:	f7fa f999 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  293d62:	f7eb e870 	blx	27ee44 <_stack+0x1fee44>
  293d66:	1c01      	adds	r1, r0, #0
  293d68:	1c20      	adds	r0, r4, #0
  293d6a:	f01f fc9f 	bl	2b36ac <_ZN16SceneNodeManager6updateEi>
  293d6e:	f0bd f87d 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  293d72:	f08d f80b 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  293d76:	9a03      	ldr	r2, [sp, #12]
  293d78:	1c04      	adds	r4, r0, #0
  293d7a:	58ae      	ldr	r6, [r5, r2]
  293d7c:	6837      	ldr	r7, [r6, #0]
  293d7e:	f0bd f875 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  293d82:	f0bc fd43 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  293d86:	1c39      	adds	r1, r7, #0
  293d88:	1c02      	adds	r2, r0, #0
  293d8a:	1c20      	adds	r0, r4, #0
  293d8c:	f08d f9c0 	bl	321110 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE>
  293d90:	4b27      	ldr	r3, [pc, #156]	(293e30 <_ZN9GS3DStuff6updateEP12StateMachine+0x174>)
  293d92:	2101      	movs	r1, #1
  293d94:	4698      	mov	r8, r3
  293d96:	58eb      	ldr	r3, [r5, r3]
  293d98:	6818      	ldr	r0, [r3, #0]
  293d9a:	f009 fe61 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  293d9e:	1e04      	subs	r4, r0, #0
  293da0:	d008      	beq.n	293db4 <_ZN9GS3DStuff6updateEP12StateMachine+0xf8>
  293da2:	27a0      	movs	r7, #160
  293da4:	6823      	ldr	r3, [r4, #0]
  293da6:	1c20      	adds	r0, r4, #0
  293da8:	6831      	ldr	r1, [r6, #0]
  293daa:	59db      	ldr	r3, [r3, r7]
  293dac:	4798      	blx	r3
  293dae:	68e4      	ldr	r4, [r4, #12]
  293db0:	2c00      	cmp	r4, #0
  293db2:	d1f7      	bne.n	293da4 <_ZN9GS3DStuff6updateEP12StateMachine+0xe8>
  293db4:	4e1f      	ldr	r6, [pc, #124]	(293e34 <_ZN9GS3DStuff6updateEP12StateMachine+0x178>)
  293db6:	59ab      	ldr	r3, [r5, r6]
  293db8:	681a      	ldr	r2, [r3, #0]
  293dba:	6859      	ldr	r1, [r3, #4]
  293dbc:	428a      	cmp	r2, r1
  293dbe:	d000      	beq.n	293dc2 <_ZN9GS3DStuff6updateEP12StateMachine+0x106>
  293dc0:	605a      	str	r2, [r3, #4]
  293dc2:	491d      	ldr	r1, [pc, #116]	(293e38 <_ZN9GS3DStuff6updateEP12StateMachine+0x17c>)
  293dc4:	586b      	ldr	r3, [r5, r1]
  293dc6:	4689      	mov	r9, r1
  293dc8:	681a      	ldr	r2, [r3, #0]
  293dca:	6859      	ldr	r1, [r3, #4]
  293dcc:	428a      	cmp	r2, r1
  293dce:	d000      	beq.n	293dd2 <_ZN9GS3DStuff6updateEP12StateMachine+0x116>
  293dd0:	605a      	str	r2, [r3, #4]
  293dd2:	4a1a      	ldr	r2, [pc, #104]	(293e3c <_ZN9GS3DStuff6updateEP12StateMachine+0x180>)
  293dd4:	58ab      	ldr	r3, [r5, r2]
  293dd6:	4693      	mov	fp, r2
  293dd8:	6859      	ldr	r1, [r3, #4]
  293dda:	681a      	ldr	r2, [r3, #0]
  293ddc:	428a      	cmp	r2, r1
  293dde:	d000      	beq.n	293de2 <_ZN9GS3DStuff6updateEP12StateMachine+0x126>
  293de0:	605a      	str	r2, [r3, #4]
  293de2:	4641      	mov	r1, r8
  293de4:	586b      	ldr	r3, [r5, r1]
  293de6:	2100      	movs	r1, #0
  293de8:	278e      	movs	r7, #142
  293dea:	6818      	ldr	r0, [r3, #0]
  293dec:	f009 fe38 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  293df0:	9b04      	ldr	r3, [sp, #16]
  293df2:	2201      	movs	r2, #1
  293df4:	1c04      	adds	r4, r0, #0
  293df6:	4692      	mov	sl, r2
  293df8:	007f      	lsls	r7, r7, #1
  293dfa:	4698      	mov	r8, r3
  293dfc:	2c00      	cmp	r4, #0
  293dfe:	d04e      	beq.n	293e9e <_ZN9GS3DStuff6updateEP12StateMachine+0x1e2>
  293e00:	1c3b      	adds	r3, r7, #0
  293e02:	1c2f      	adds	r7, r5, #0
  293e04:	4645      	mov	r5, r8
  293e06:	4698      	mov	r8, r3
  293e08:	e01b      	b.n	293e42 <_ZN9GS3DStuff6updateEP12StateMachine+0x186>
  293e0a:	46c0      	nop			(mov r8, r8)
  293e0c:	003dfeac 	.word	0x003dfeac
  293e10:	000012ac 	.word	0x000012ac
  293e14:	000179bc 	.word	0x000179bc
  293e18:	00001c40 	.word	0x00001c40
  293e1c:	000031f8 	.word	0x000031f8
  293e20:	00000aa4 	.word	0x00000aa4
  293e24:	000005c4 	.word	0x000005c4
  293e28:	000034a4 	.word	0x000034a4
  293e2c:	00002844 	.word	0x00002844
  293e30:	00001b6c 	.word	0x00001b6c
  293e34:	0000254c 	.word	0x0000254c
  293e38:	00000e10 	.word	0x00000e10
  293e3c:	00002a58 	.word	0x00002a58
  293e40:	1c04      	adds	r4, r0, #0
  293e42:	1c28      	adds	r0, r5, #0
  293e44:	1c21      	adds	r1, r4, #0
  293e46:	f7fd ffd1 	bl	291dec <_ZN9GS3DStuff15checkForDespawnEP11LevelObject>
  293e4a:	2800      	cmp	r0, #0
  293e4c:	d100      	bne.n	293e50 <_ZN9GS3DStuff6updateEP12StateMachine+0x194>
  293e4e:	e2bf      	b.n	2943d0 <_ZN9GS3DStuff6updateEP12StateMachine+0x714>
  293e50:	4284      	cmp	r4, r0
  293e52:	d1f5      	bne.n	293e40 <_ZN9GS3DStuff6updateEP12StateMachine+0x184>
  293e54:	68e2      	ldr	r2, [r4, #12]
  293e56:	4643      	mov	r3, r8
  293e58:	46a8      	mov	r8, r5
  293e5a:	9200      	str	r2, [sp, #0]
  293e5c:	1c3d      	adds	r5, r7, #0
  293e5e:	1c1f      	adds	r7, r3, #0
  293e60:	6923      	ldr	r3, [r4, #16]
  293e62:	2b00      	cmp	r3, #0
  293e64:	d100      	bne.n	293e68 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ac>
  293e66:	e2a5      	b.n	2943b4 <_ZN9GS3DStuff6updateEP12StateMachine+0x6f8>
  293e68:	59db      	ldr	r3, [r3, r7]
  293e6a:	4651      	mov	r1, sl
  293e6c:	420b      	tst	r3, r1
  293e6e:	d100      	bne.n	293e72 <_ZN9GS3DStuff6updateEP12StateMachine+0x1b6>
  293e70:	e2a0      	b.n	2943b4 <_ZN9GS3DStuff6updateEP12StateMachine+0x6f8>
  293e72:	1c20      	adds	r0, r4, #0
  293e74:	f009 fc7e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  293e78:	2800      	cmp	r0, #0
  293e7a:	d100      	bne.n	293e7e <_ZN9GS3DStuff6updateEP12StateMachine+0x1c2>
  293e7c:	e348      	b.n	294510 <_ZN9GS3DStuff6updateEP12StateMachine+0x854>
  293e7e:	59ab      	ldr	r3, [r5, r6]
  293e80:	685a      	ldr	r2, [r3, #4]
  293e82:	9201      	str	r2, [sp, #4]
  293e84:	9901      	ldr	r1, [sp, #4]
  293e86:	689a      	ldr	r2, [r3, #8]
  293e88:	4291      	cmp	r1, r2
  293e8a:	d101      	bne.n	293e90 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d4>
  293e8c:	f000 fc23 	bl	2946d6 <_ZN9GS3DStuff6updateEP12StateMachine+0xa1a>
  293e90:	600c      	str	r4, [r1, #0]
  293e92:	685a      	ldr	r2, [r3, #4]
  293e94:	3204      	adds	r2, #4
  293e96:	605a      	str	r2, [r3, #4]
  293e98:	9c00      	ldr	r4, [sp, #0]
  293e9a:	2c00      	cmp	r4, #0
  293e9c:	d1b0      	bne.n	293e00 <_ZN9GS3DStuff6updateEP12StateMachine+0x144>
  293e9e:	4649      	mov	r1, r9
  293ea0:	586a      	ldr	r2, [r5, r1]
  293ea2:	6813      	ldr	r3, [r2, #0]
  293ea4:	6852      	ldr	r2, [r2, #4]
  293ea6:	1ad2      	subs	r2, r2, r3
  293ea8:	1092      	asrs	r2, r2, #2
  293eaa:	2a00      	cmp	r2, #0
  293eac:	d019      	beq.n	293ee2 <_ZN9GS3DStuff6updateEP12StateMachine+0x226>
  293eae:	22a0      	movs	r2, #160
  293eb0:	4690      	mov	r8, r2
  293eb2:	9a03      	ldr	r2, [sp, #12]
  293eb4:	46b2      	mov	sl, r6
  293eb6:	2100      	movs	r1, #0
  293eb8:	58af      	ldr	r7, [r5, r2]
  293eba:	2400      	movs	r4, #0
  293ebc:	464e      	mov	r6, r9
  293ebe:	0089      	lsls	r1, r1, #2
  293ec0:	58c8      	ldr	r0, [r1, r3]
  293ec2:	4642      	mov	r2, r8
  293ec4:	6839      	ldr	r1, [r7, #0]
  293ec6:	6803      	ldr	r3, [r0, #0]
  293ec8:	3401      	adds	r4, #1
  293eca:	589b      	ldr	r3, [r3, r2]
  293ecc:	4798      	blx	r3
  293ece:	59aa      	ldr	r2, [r5, r6]
  293ed0:	1c21      	adds	r1, r4, #0
  293ed2:	6813      	ldr	r3, [r2, #0]
  293ed4:	6852      	ldr	r2, [r2, #4]
  293ed6:	1ad2      	subs	r2, r2, r3
  293ed8:	1092      	asrs	r2, r2, #2
  293eda:	42a2      	cmp	r2, r4
  293edc:	d8ef      	bhi.n	293ebe <_ZN9GS3DStuff6updateEP12StateMachine+0x202>
  293ede:	46b1      	mov	r9, r6
  293ee0:	4656      	mov	r6, sl
  293ee2:	465b      	mov	r3, fp
  293ee4:	58ea      	ldr	r2, [r5, r3]
  293ee6:	6813      	ldr	r3, [r2, #0]
  293ee8:	6852      	ldr	r2, [r2, #4]
  293eea:	1ad2      	subs	r2, r2, r3
  293eec:	1092      	asrs	r2, r2, #2
  293eee:	2a00      	cmp	r2, #0
  293ef0:	d016      	beq.n	293f20 <_ZN9GS3DStuff6updateEP12StateMachine+0x264>
  293ef2:	9a03      	ldr	r2, [sp, #12]
  293ef4:	46b0      	mov	r8, r6
  293ef6:	2100      	movs	r1, #0
  293ef8:	58af      	ldr	r7, [r5, r2]
  293efa:	2400      	movs	r4, #0
  293efc:	465e      	mov	r6, fp
  293efe:	0089      	lsls	r1, r1, #2
  293f00:	58c8      	ldr	r0, [r1, r3]
  293f02:	6839      	ldr	r1, [r7, #0]
  293f04:	3401      	adds	r4, #1
  293f06:	6803      	ldr	r3, [r0, #0]
  293f08:	69db      	ldr	r3, [r3, #28]
  293f0a:	4798      	blx	r3
  293f0c:	59aa      	ldr	r2, [r5, r6]
  293f0e:	1c21      	adds	r1, r4, #0
  293f10:	6813      	ldr	r3, [r2, #0]
  293f12:	6852      	ldr	r2, [r2, #4]
  293f14:	1ad2      	subs	r2, r2, r3
  293f16:	1092      	asrs	r2, r2, #2
  293f18:	42a2      	cmp	r2, r4
  293f1a:	d8f0      	bhi.n	293efe <_ZN9GS3DStuff6updateEP12StateMachine+0x242>
  293f1c:	46b3      	mov	fp, r6
  293f1e:	4646      	mov	r6, r8
  293f20:	4b86      	ldr	r3, [pc, #536]	(29413c <_ZN9GS3DStuff6updateEP12StateMachine+0x480>)
  293f22:	58eb      	ldr	r3, [r5, r3]
  293f24:	781b      	ldrb	r3, [r3, #0]
  293f26:	2b00      	cmp	r3, #0
  293f28:	d100      	bne.n	293f2c <_ZN9GS3DStuff6updateEP12StateMachine+0x270>
  293f2a:	e2c1      	b.n	2944b0 <_ZN9GS3DStuff6updateEP12StateMachine+0x7f4>
  293f2c:	9a06      	ldr	r2, [sp, #24]
  293f2e:	58ac      	ldr	r4, [r5, r2]
  293f30:	22b1      	movs	r2, #177
  293f32:	00d2      	lsls	r2, r2, #3
  293f34:	6823      	ldr	r3, [r4, #0]
  293f36:	589a      	ldr	r2, [r3, r2]
  293f38:	0551      	lsls	r1, r2, #21
  293f3a:	d500      	bpl.n	293f3e <_ZN9GS3DStuff6updateEP12StateMachine+0x282>
  293f3c:	e2ca      	b.n	2944d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x818>
  293f3e:	59aa      	ldr	r2, [r5, r6]
  293f40:	6813      	ldr	r3, [r2, #0]
  293f42:	6852      	ldr	r2, [r2, #4]
  293f44:	1ad2      	subs	r2, r2, r3
  293f46:	1092      	asrs	r2, r2, #2
  293f48:	2a00      	cmp	r2, #0
  293f4a:	d015      	beq.n	293f78 <_ZN9GS3DStuff6updateEP12StateMachine+0x2bc>
  293f4c:	22a0      	movs	r2, #160
  293f4e:	4690      	mov	r8, r2
  293f50:	9a03      	ldr	r2, [sp, #12]
  293f52:	2100      	movs	r1, #0
  293f54:	2400      	movs	r4, #0
  293f56:	58af      	ldr	r7, [r5, r2]
  293f58:	0089      	lsls	r1, r1, #2
  293f5a:	58c8      	ldr	r0, [r1, r3]
  293f5c:	4642      	mov	r2, r8
  293f5e:	6839      	ldr	r1, [r7, #0]
  293f60:	6803      	ldr	r3, [r0, #0]
  293f62:	3401      	adds	r4, #1
  293f64:	589b      	ldr	r3, [r3, r2]
  293f66:	4798      	blx	r3
  293f68:	59aa      	ldr	r2, [r5, r6]
  293f6a:	1c21      	adds	r1, r4, #0
  293f6c:	6813      	ldr	r3, [r2, #0]
  293f6e:	6852      	ldr	r2, [r2, #4]
  293f70:	1ad2      	subs	r2, r2, r3
  293f72:	1092      	asrs	r2, r2, #2
  293f74:	42a2      	cmp	r2, r4
  293f76:	d8ef      	bhi.n	293f58 <_ZN9GS3DStuff6updateEP12StateMachine+0x29c>
  293f78:	4b71      	ldr	r3, [pc, #452]	(294140 <_ZN9GS3DStuff6updateEP12StateMachine+0x484>)
  293f7a:	9305      	str	r3, [sp, #20]
  293f7c:	58eb      	ldr	r3, [r5, r3]
  293f7e:	781b      	ldrb	r3, [r3, #0]
  293f80:	2b00      	cmp	r3, #0
  293f82:	d000      	beq.n	293f86 <_ZN9GS3DStuff6updateEP12StateMachine+0x2ca>
  293f84:	e258      	b.n	294438 <_ZN9GS3DStuff6updateEP12StateMachine+0x77c>
  293f86:	496f      	ldr	r1, [pc, #444]	(294144 <_ZN9GS3DStuff6updateEP12StateMachine+0x488>)
  293f88:	2200      	movs	r2, #0
  293f8a:	586b      	ldr	r3, [r5, r1]
  293f8c:	9101      	str	r1, [sp, #4]
  293f8e:	601a      	str	r2, [r3, #0]
  293f90:	9a03      	ldr	r2, [sp, #12]
  293f92:	58ab      	ldr	r3, [r5, r2]
  293f94:	4a6c      	ldr	r2, [pc, #432]	(294148 <_ZN9GS3DStuff6updateEP12StateMachine+0x48c>)
  293f96:	681b      	ldr	r3, [r3, #0]
  293f98:	58aa      	ldr	r2, [r5, r2]
  293f9a:	6990      	ldr	r0, [r2, #24]
  293f9c:	4298      	cmp	r0, r3
  293f9e:	d900      	bls.n	293fa2 <_ZN9GS3DStuff6updateEP12StateMachine+0x2e6>
  293fa0:	1c18      	adds	r0, r3, #0
  293fa2:	f7ea ec3e 	blx	27e820 <_stack+0x1fe820>
  293fa6:	4969      	ldr	r1, [pc, #420]	(29414c <_ZN9GS3DStuff6updateEP12StateMachine+0x490>)
  293fa8:	f7eb e884 	blx	27f0b4 <_stack+0x1ff0b4>
  293fac:	4b68      	ldr	r3, [pc, #416]	(294150 <_ZN9GS3DStuff6updateEP12StateMachine+0x494>)
  293fae:	58ec      	ldr	r4, [r5, r3]
  293fb0:	9300      	str	r3, [sp, #0]
  293fb2:	6821      	ldr	r1, [r4, #0]
  293fb4:	f7eb e812 	blx	27efdc <_stack+0x1fefdc>
  293fb8:	4b66      	ldr	r3, [pc, #408]	(294154 <_ZN9GS3DStuff6updateEP12StateMachine+0x498>)
  293fba:	6020      	str	r0, [r4, #0]
  293fbc:	1c07      	adds	r7, r0, #0
  293fbe:	58ec      	ldr	r4, [r5, r3]
  293fc0:	4965      	ldr	r1, [pc, #404]	(294158 <_ZN9GS3DStuff6updateEP12StateMachine+0x49c>)
  293fc2:	6820      	ldr	r0, [r4, #0]
  293fc4:	f7eb e80a 	blx	27efdc <_stack+0x1fefdc>
  293fc8:	4963      	ldr	r1, [pc, #396]	(294158 <_ZN9GS3DStuff6updateEP12StateMachine+0x49c>)
  293fca:	6020      	str	r0, [r4, #0]
  293fcc:	1c38      	adds	r0, r7, #0
  293fce:	f7ea ecd6 	blx	27e97c <_stack+0x1fe97c>
  293fd2:	2800      	cmp	r0, #0
  293fd4:	d051      	beq.n	29407a <_ZN9GS3DStuff6updateEP12StateMachine+0x3be>
  293fd6:	59ab      	ldr	r3, [r5, r6]
  293fd8:	218e      	movs	r1, #142
  293fda:	27b4      	movs	r7, #180
  293fdc:	004a      	lsls	r2, r1, #1
  293fde:	469a      	mov	sl, r3
  293fe0:	007f      	lsls	r7, r7, #1
  293fe2:	4690      	mov	r8, r2
  293fe4:	4651      	mov	r1, sl
  293fe6:	680b      	ldr	r3, [r1, #0]
  293fe8:	684a      	ldr	r2, [r1, #4]
  293fea:	1ad2      	subs	r2, r2, r3
  293fec:	1092      	asrs	r2, r2, #2
  293fee:	2a00      	cmp	r2, #0
  293ff0:	d010      	beq.n	294014 <_ZN9GS3DStuff6updateEP12StateMachine+0x358>
  293ff2:	2100      	movs	r1, #0
  293ff4:	2400      	movs	r4, #0
  293ff6:	0089      	lsls	r1, r1, #2
  293ff8:	58c8      	ldr	r0, [r1, r3]
  293ffa:	4957      	ldr	r1, [pc, #348]	(294158 <_ZN9GS3DStuff6updateEP12StateMachine+0x49c>)
  293ffc:	3401      	adds	r4, #1
  293ffe:	6803      	ldr	r3, [r0, #0]
  294000:	59db      	ldr	r3, [r3, r7]
  294002:	4798      	blx	r3
  294004:	59aa      	ldr	r2, [r5, r6]
  294006:	1c21      	adds	r1, r4, #0
  294008:	6813      	ldr	r3, [r2, #0]
  29400a:	6852      	ldr	r2, [r2, #4]
  29400c:	1ad2      	subs	r2, r2, r3
  29400e:	1092      	asrs	r2, r2, #2
  294010:	42a2      	cmp	r2, r4
  294012:	d8f0      	bhi.n	293ff6 <_ZN9GS3DStuff6updateEP12StateMachine+0x33a>
  294014:	220a      	movs	r2, #10
  294016:	9802      	ldr	r0, [sp, #8]
  294018:	494f      	ldr	r1, [pc, #316]	(294158 <_ZN9GS3DStuff6updateEP12StateMachine+0x49c>)
  29401a:	f2d9 fa1b 	bl	56d454 <_ZN7b2World4StepEfi>
  29401e:	59aa      	ldr	r2, [r5, r6]
  294020:	6813      	ldr	r3, [r2, #0]
  294022:	6852      	ldr	r2, [r2, #4]
  294024:	1ad2      	subs	r2, r2, r3
  294026:	1092      	asrs	r2, r2, #2
  294028:	2a00      	cmp	r2, #0
  29402a:	d015      	beq.n	294058 <_ZN9GS3DStuff6updateEP12StateMachine+0x39c>
  29402c:	4642      	mov	r2, r8
  29402e:	2100      	movs	r1, #0
  294030:	46b8      	mov	r8, r7
  294032:	2400      	movs	r4, #0
  294034:	1c17      	adds	r7, r2, #0
  294036:	0089      	lsls	r1, r1, #2
  294038:	58c8      	ldr	r0, [r1, r3]
  29403a:	3401      	adds	r4, #1
  29403c:	6803      	ldr	r3, [r0, #0]
  29403e:	59db      	ldr	r3, [r3, r7]
  294040:	4798      	blx	r3
  294042:	59aa      	ldr	r2, [r5, r6]
  294044:	1c21      	adds	r1, r4, #0
  294046:	6813      	ldr	r3, [r2, #0]
  294048:	6852      	ldr	r2, [r2, #4]
  29404a:	1ad2      	subs	r2, r2, r3
  29404c:	1092      	asrs	r2, r2, #2
  29404e:	42a2      	cmp	r2, r4
  294050:	d8f1      	bhi.n	294036 <_ZN9GS3DStuff6updateEP12StateMachine+0x37a>
  294052:	1c3b      	adds	r3, r7, #0
  294054:	4647      	mov	r7, r8
  294056:	4698      	mov	r8, r3
  294058:	9900      	ldr	r1, [sp, #0]
  29405a:	586c      	ldr	r4, [r5, r1]
  29405c:	493e      	ldr	r1, [pc, #248]	(294158 <_ZN9GS3DStuff6updateEP12StateMachine+0x49c>)
  29405e:	6820      	ldr	r0, [r4, #0]
  294060:	f7ea ec20 	blx	27e8a4 <_stack+0x1fe8a4>
  294064:	9a01      	ldr	r2, [sp, #4]
  294066:	6020      	str	r0, [r4, #0]
  294068:	493b      	ldr	r1, [pc, #236]	(294158 <_ZN9GS3DStuff6updateEP12StateMachine+0x49c>)
  29406a:	58ab      	ldr	r3, [r5, r2]
  29406c:	681a      	ldr	r2, [r3, #0]
  29406e:	3201      	adds	r2, #1
  294070:	601a      	str	r2, [r3, #0]
  294072:	f7ea ec84 	blx	27e97c <_stack+0x1fe97c>
  294076:	2800      	cmp	r0, #0
  294078:	d1b4      	bne.n	293fe4 <_ZN9GS3DStuff6updateEP12StateMachine+0x328>
  29407a:	464b      	mov	r3, r9
  29407c:	58ea      	ldr	r2, [r5, r3]
  29407e:	6813      	ldr	r3, [r2, #0]
  294080:	6852      	ldr	r2, [r2, #4]
  294082:	1ad2      	subs	r2, r2, r3
  294084:	1092      	asrs	r2, r2, #2
  294086:	2a00      	cmp	r2, #0
  294088:	d041      	beq.n	29410e <_ZN9GS3DStuff6updateEP12StateMachine+0x452>
  29408a:	2180      	movs	r1, #128
  29408c:	2700      	movs	r7, #0
  29408e:	024a      	lsls	r2, r1, #9
  294090:	46b2      	mov	sl, r6
  294092:	2400      	movs	r4, #0
  294094:	1c3e      	adds	r6, r7, #0
  294096:	464f      	mov	r7, r9
  294098:	4691      	mov	r9, r2
  29409a:	e009      	b.n	2940b0 <_ZN9GS3DStuff6updateEP12StateMachine+0x3f4>
  29409c:	59eb      	ldr	r3, [r5, r7]
  29409e:	681b      	ldr	r3, [r3, #0]
  2940a0:	59ea      	ldr	r2, [r5, r7]
  2940a2:	3401      	adds	r4, #1
  2940a4:	1c26      	adds	r6, r4, #0
  2940a6:	6852      	ldr	r2, [r2, #4]
  2940a8:	1ad2      	subs	r2, r2, r3
  2940aa:	1092      	asrs	r2, r2, #2
  2940ac:	4294      	cmp	r4, r2
  2940ae:	d22d      	bcs.n	29410c <_ZN9GS3DStuff6updateEP12StateMachine+0x450>
  2940b0:	00b6      	lsls	r6, r6, #2
  2940b2:	5998      	ldr	r0, [r3, r6]
  2940b4:	2800      	cmp	r0, #0
  2940b6:	d0f1      	beq.n	29409c <_ZN9GS3DStuff6updateEP12StateMachine+0x3e0>
  2940b8:	f00b fb32 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2940bc:	2800      	cmp	r0, #0
  2940be:	d0ed      	beq.n	29409c <_ZN9GS3DStuff6updateEP12StateMachine+0x3e0>
  2940c0:	59eb      	ldr	r3, [r5, r7]
  2940c2:	4698      	mov	r8, r3
  2940c4:	681b      	ldr	r3, [r3, #0]
  2940c6:	5998      	ldr	r0, [r3, r6]
  2940c8:	f7fa fb42 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2940cc:	2800      	cmp	r0, #0
  2940ce:	d113      	bne.n	2940f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x43c>
  2940d0:	4642      	mov	r2, r8
  2940d2:	6813      	ldr	r3, [r2, #0]
  2940d4:	4921      	ldr	r1, [pc, #132]	(29415c <_ZN9GS3DStuff6updateEP12StateMachine+0x4a0>)
  2940d6:	5998      	ldr	r0, [r3, r6]
  2940d8:	5842      	ldr	r2, [r0, r1]
  2940da:	4649      	mov	r1, r9
  2940dc:	400a      	ands	r2, r1
  2940de:	454a      	cmp	r2, r9
  2940e0:	d0de      	beq.n	2940a0 <_ZN9GS3DStuff6updateEP12StateMachine+0x3e4>
  2940e2:	6902      	ldr	r2, [r0, #16]
  2940e4:	2a00      	cmp	r2, #0
  2940e6:	d0db      	beq.n	2940a0 <_ZN9GS3DStuff6updateEP12StateMachine+0x3e4>
  2940e8:	f085 f844 	bl	319174 <_ZN9Character15updateSceneNodeEv>
  2940ec:	4642      	mov	r2, r8
  2940ee:	6813      	ldr	r3, [r2, #0]
  2940f0:	599b      	ldr	r3, [r3, r6]
  2940f2:	6998      	ldr	r0, [r3, #24]
  2940f4:	f00f fa6e 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  2940f8:	59ea      	ldr	r2, [r5, r7]
  2940fa:	4641      	mov	r1, r8
  2940fc:	680b      	ldr	r3, [r1, #0]
  2940fe:	6852      	ldr	r2, [r2, #4]
  294100:	3401      	adds	r4, #1
  294102:	1c26      	adds	r6, r4, #0
  294104:	1ad2      	subs	r2, r2, r3
  294106:	1092      	asrs	r2, r2, #2
  294108:	4294      	cmp	r4, r2
  29410a:	d3d1      	bcc.n	2940b0 <_ZN9GS3DStuff6updateEP12StateMachine+0x3f4>
  29410c:	4656      	mov	r6, sl
  29410e:	465b      	mov	r3, fp
  294110:	58ea      	ldr	r2, [r5, r3]
  294112:	6813      	ldr	r3, [r2, #0]
  294114:	6852      	ldr	r2, [r2, #4]
  294116:	1ad2      	subs	r2, r2, r3
  294118:	1092      	asrs	r2, r2, #2
  29411a:	2a00      	cmp	r2, #0
  29411c:	d05c      	beq.n	2941d8 <_ZN9GS3DStuff6updateEP12StateMachine+0x51c>
  29411e:	21b1      	movs	r1, #177
  294120:	00ca      	lsls	r2, r1, #3
  294122:	2180      	movs	r1, #128
  294124:	4692      	mov	sl, r2
  294126:	024a      	lsls	r2, r1, #9
  294128:	2700      	movs	r7, #0
  29412a:	4691      	mov	r9, r2
  29412c:	4652      	mov	r2, sl
  29412e:	2400      	movs	r4, #0
  294130:	46b2      	mov	sl, r6
  294132:	1c3e      	adds	r6, r7, #0
  294134:	465f      	mov	r7, fp
  294136:	4693      	mov	fp, r2
  294138:	e01c      	b.n	294174 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b8>
  29413a:	46c0      	nop			(mov r8, r8)
  29413c:	00003344 	.word	0x00003344
  294140:	00001cd4 	.word	0x00001cd4
  294144:	00000794 	.word	0x00000794
  294148:	00001354 	.word	0x00001354
  29414c:	447a0000 	.word	0x447a0000
  294150:	00001130 	.word	0x00001130
  294154:	000008b0 	.word	0x000008b0
  294158:	3c888889 	.word	0x3c888889
  29415c:	00000584 	.word	0x00000584
  294160:	59eb      	ldr	r3, [r5, r7]
  294162:	681b      	ldr	r3, [r3, #0]
  294164:	59ea      	ldr	r2, [r5, r7]
  294166:	3401      	adds	r4, #1
  294168:	1c26      	adds	r6, r4, #0
  29416a:	6852      	ldr	r2, [r2, #4]
  29416c:	1ad2      	subs	r2, r2, r3
  29416e:	1092      	asrs	r2, r2, #2
  294170:	42a2      	cmp	r2, r4
  294172:	d930      	bls.n	2941d6 <_ZN9GS3DStuff6updateEP12StateMachine+0x51a>
  294174:	00b6      	lsls	r6, r6, #2
  294176:	5998      	ldr	r0, [r3, r6]
  294178:	2800      	cmp	r0, #0
  29417a:	d0f1      	beq.n	294160 <_ZN9GS3DStuff6updateEP12StateMachine+0x4a4>
  29417c:	3004      	adds	r0, #4
  29417e:	f00b facf 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  294182:	2800      	cmp	r0, #0
  294184:	d0ec      	beq.n	294160 <_ZN9GS3DStuff6updateEP12StateMachine+0x4a4>
  294186:	59eb      	ldr	r3, [r5, r7]
  294188:	4698      	mov	r8, r3
  29418a:	681b      	ldr	r3, [r3, #0]
  29418c:	5998      	ldr	r0, [r3, r6]
  29418e:	3004      	adds	r0, #4
  294190:	f7fa fade 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  294194:	2800      	cmp	r0, #0
  294196:	d114      	bne.n	2941c2 <_ZN9GS3DStuff6updateEP12StateMachine+0x506>
  294198:	4642      	mov	r2, r8
  29419a:	6813      	ldr	r3, [r2, #0]
  29419c:	4659      	mov	r1, fp
  29419e:	5998      	ldr	r0, [r3, r6]
  2941a0:	5842      	ldr	r2, [r0, r1]
  2941a2:	4649      	mov	r1, r9
  2941a4:	400a      	ands	r2, r1
  2941a6:	454a      	cmp	r2, r9
  2941a8:	d0dc      	beq.n	294164 <_ZN9GS3DStuff6updateEP12StateMachine+0x4a8>
  2941aa:	6942      	ldr	r2, [r0, #20]
  2941ac:	2a00      	cmp	r2, #0
  2941ae:	d0d9      	beq.n	294164 <_ZN9GS3DStuff6updateEP12StateMachine+0x4a8>
  2941b0:	3004      	adds	r0, #4
  2941b2:	f084 ffdf 	bl	319174 <_ZN9Character15updateSceneNodeEv>
  2941b6:	4642      	mov	r2, r8
  2941b8:	6813      	ldr	r3, [r2, #0]
  2941ba:	599b      	ldr	r3, [r3, r6]
  2941bc:	69d8      	ldr	r0, [r3, #28]
  2941be:	f00f fa09 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  2941c2:	59ea      	ldr	r2, [r5, r7]
  2941c4:	4641      	mov	r1, r8
  2941c6:	680b      	ldr	r3, [r1, #0]
  2941c8:	6852      	ldr	r2, [r2, #4]
  2941ca:	3401      	adds	r4, #1
  2941cc:	1c26      	adds	r6, r4, #0
  2941ce:	1ad2      	subs	r2, r2, r3
  2941d0:	1092      	asrs	r2, r2, #2
  2941d2:	42a2      	cmp	r2, r4
  2941d4:	d8ce      	bhi.n	294174 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b8>
  2941d6:	4656      	mov	r6, sl
  2941d8:	9a06      	ldr	r2, [sp, #24]
  2941da:	58ac      	ldr	r4, [r5, r2]
  2941dc:	6820      	ldr	r0, [r4, #0]
  2941de:	3004      	adds	r0, #4
  2941e0:	f7fa fab6 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2941e4:	2800      	cmp	r0, #0
  2941e6:	d10c      	bne.n	294202 <_ZN9GS3DStuff6updateEP12StateMachine+0x546>
  2941e8:	6820      	ldr	r0, [r4, #0]
  2941ea:	23b1      	movs	r3, #177
  2941ec:	00db      	lsls	r3, r3, #3
  2941ee:	58c3      	ldr	r3, [r0, r3]
  2941f0:	03d9      	lsls	r1, r3, #15
  2941f2:	d406      	bmi.n	294202 <_ZN9GS3DStuff6updateEP12StateMachine+0x546>
  2941f4:	3004      	adds	r0, #4
  2941f6:	f084 ffbd 	bl	319174 <_ZN9Character15updateSceneNodeEv>
  2941fa:	6823      	ldr	r3, [r4, #0]
  2941fc:	69d8      	ldr	r0, [r3, #28]
  2941fe:	f00f f9e9 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  294202:	59aa      	ldr	r2, [r5, r6]
  294204:	6813      	ldr	r3, [r2, #0]
  294206:	6852      	ldr	r2, [r2, #4]
  294208:	1ad2      	subs	r2, r2, r3
  29420a:	1092      	asrs	r2, r2, #2
  29420c:	2a00      	cmp	r2, #0
  29420e:	d01c      	beq.n	29424a <_ZN9GS3DStuff6updateEP12StateMachine+0x58e>
  294210:	218c      	movs	r1, #140
  294212:	2200      	movs	r2, #0
  294214:	0049      	lsls	r1, r1, #1
  294216:	46a8      	mov	r8, r5
  294218:	2700      	movs	r7, #0
  29421a:	468a      	mov	sl, r1
  29421c:	1c15      	adds	r5, r2, #0
  29421e:	00ad      	lsls	r5, r5, #2
  294220:	5958      	ldr	r0, [r3, r5]
  294222:	4652      	mov	r2, sl
  294224:	3701      	adds	r7, #1
  294226:	6803      	ldr	r3, [r0, #0]
  294228:	589b      	ldr	r3, [r3, r2]
  29422a:	4798      	blx	r3
  29422c:	4643      	mov	r3, r8
  29422e:	599c      	ldr	r4, [r3, r6]
  294230:	6823      	ldr	r3, [r4, #0]
  294232:	595b      	ldr	r3, [r3, r5]
  294234:	1c3d      	adds	r5, r7, #0
  294236:	6998      	ldr	r0, [r3, #24]
  294238:	f00f f9cc 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  29423c:	6823      	ldr	r3, [r4, #0]
  29423e:	6862      	ldr	r2, [r4, #4]
  294240:	1ad2      	subs	r2, r2, r3
  294242:	1092      	asrs	r2, r2, #2
  294244:	42ba      	cmp	r2, r7
  294246:	d8ea      	bhi.n	29421e <_ZN9GS3DStuff6updateEP12StateMachine+0x562>
  294248:	4645      	mov	r5, r8
  29424a:	9905      	ldr	r1, [sp, #20]
  29424c:	586b      	ldr	r3, [r5, r1]
  29424e:	781b      	ldrb	r3, [r3, #0]
  294250:	2b00      	cmp	r3, #0
  294252:	d000      	beq.n	294256 <_ZN9GS3DStuff6updateEP12StateMachine+0x59a>
  294254:	e122      	b.n	29449c <_ZN9GS3DStuff6updateEP12StateMachine+0x7e0>
  294256:	9a06      	ldr	r2, [sp, #24]
  294258:	58ab      	ldr	r3, [r5, r2]
  29425a:	6818      	ldr	r0, [r3, #0]
  29425c:	3004      	adds	r0, #4
  29425e:	f7fa fa77 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  294262:	2800      	cmp	r0, #0
  294264:	d100      	bne.n	294268 <_ZN9GS3DStuff6updateEP12StateMachine+0x5ac>
  294266:	e114      	b.n	294492 <_ZN9GS3DStuff6updateEP12StateMachine+0x7d6>
  294268:	9804      	ldr	r0, [sp, #16]
  29426a:	f7fb ffc7 	bl	2901fc <_ZN9GS3DStuff22checkPickableProximityEv>
  29426e:	f074 fd8b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  294272:	9b03      	ldr	r3, [sp, #12]
  294274:	46a8      	mov	r8, r5
  294276:	58ee      	ldr	r6, [r5, r3]
  294278:	6831      	ldr	r1, [r6, #0]
  29427a:	f074 fe39 	bl	308ef0 <_ZN13ScriptManager6updateEi>
  29427e:	f0bc fdf5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  294282:	6831      	ldr	r1, [r6, #0]
  294284:	f0bd f82e 	bl	3512e4 <_ZN13CameraManager6updateEi>
  294288:	f7f4 f9c8 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  29428c:	6807      	ldr	r7, [r0, #0]
  29428e:	1c04      	adds	r4, r0, #0
  294290:	6830      	ldr	r0, [r6, #0]
  294292:	f7ea e92e 	blx	27e4f0 <_stack+0x1fe4f0>
  294296:	1c02      	adds	r2, r0, #0
  294298:	1c0b      	adds	r3, r1, #0
  29429a:	1c20      	adds	r0, r4, #0
  29429c:	68b9      	ldr	r1, [r7, #8]
  29429e:	4788      	blx	r1
  2942a0:	4bcd      	ldr	r3, [pc, #820]	(2945d8 <_ZN9GS3DStuff6updateEP12StateMachine+0x91c>)
  2942a2:	2799      	movs	r7, #153
  2942a4:	2400      	movs	r4, #0
  2942a6:	58eb      	ldr	r3, [r5, r3]
  2942a8:	013f      	lsls	r7, r7, #4
  2942aa:	6818      	ldr	r0, [r3, #0]
  2942ac:	f04e fce4 	bl	2e2c78 <_ZN8TrailMgr6UpdateEv>
  2942b0:	6830      	ldr	r0, [r6, #0]
  2942b2:	f098 fedf 	bl	32d074 <_ZN10SpawnPoint18UpdateSpawnCentersEj>
  2942b6:	6831      	ldr	r1, [r6, #0]
  2942b8:	9804      	ldr	r0, [sp, #16]
  2942ba:	f7ff fcd3 	bl	293c64 <_ZN9GS3DStuff16updateVisibilityEj>
  2942be:	f08f f9a1 	bl	323604 <_ZN4Lock11getInstanceEv>
  2942c2:	f08e ffb7 	bl	323234 <_ZN4Lock6updateEv>
  2942c6:	4bc5      	ldr	r3, [pc, #788]	(2945dc <_ZN9GS3DStuff6updateEP12StateMachine+0x920>)
  2942c8:	58eb      	ldr	r3, [r5, r3]
  2942ca:	1c1d      	adds	r5, r3, #0
  2942cc:	1c38      	adds	r0, r7, #0
  2942ce:	4360      	muls	r0, r4
  2942d0:	6831      	ldr	r1, [r6, #0]
  2942d2:	1828      	adds	r0, r5, r0
  2942d4:	3401      	adds	r4, #1
  2942d6:	f018 f939 	bl	2ac54c <_ZN16DestructibleInfo6updateEj>
  2942da:	2c05      	cmp	r4, #5
  2942dc:	d1f6      	bne.n	2942cc <_ZN9GS3DStuff6updateEP12StateMachine+0x610>
  2942de:	9904      	ldr	r1, [sp, #16]
  2942e0:	4645      	mov	r5, r8
  2942e2:	7c4b      	ldrb	r3, [r1, #17]
  2942e4:	2b00      	cmp	r3, #0
  2942e6:	d111      	bne.n	29430c <_ZN9GS3DStuff6updateEP12StateMachine+0x650>
  2942e8:	694b      	ldr	r3, [r1, #20]
  2942ea:	2b00      	cmp	r3, #0
  2942ec:	dd0b      	ble.n	294306 <_ZN9GS3DStuff6updateEP12StateMachine+0x64a>
  2942ee:	2301      	movs	r3, #1
  2942f0:	744b      	strb	r3, [r1, #17]
  2942f2:	4bbb      	ldr	r3, [pc, #748]	(2945e0 <_ZN9GS3DStuff6updateEP12StateMachine+0x924>)
  2942f4:	1c0a      	adds	r2, r1, #0
  2942f6:	3204      	adds	r2, #4
  2942f8:	58eb      	ldr	r3, [r5, r3]
  2942fa:	2104      	movs	r1, #4
  2942fc:	6818      	ldr	r0, [r3, #0]
  2942fe:	f0dc fb37 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  294302:	9a04      	ldr	r2, [sp, #16]
  294304:	6953      	ldr	r3, [r2, #20]
  294306:	9904      	ldr	r1, [sp, #16]
  294308:	3301      	adds	r3, #1
  29430a:	614b      	str	r3, [r1, #20]
  29430c:	4eb5      	ldr	r6, [pc, #724]	(2945e4 <_ZN9GS3DStuff6updateEP12StateMachine+0x928>)
  29430e:	5dab      	ldrb	r3, [r5, r6]
  294310:	2b00      	cmp	r3, #0
  294312:	d100      	bne.n	294316 <_ZN9GS3DStuff6updateEP12StateMachine+0x65a>
  294314:	e095      	b.n	294442 <_ZN9GS3DStuff6updateEP12StateMachine+0x786>
  294316:	4bb4      	ldr	r3, [pc, #720]	(2945e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x92c>)
  294318:	af0f      	add	r7, sp, #60
  29431a:	930f      	str	r3, [sp, #60]
  29431c:	4bb3      	ldr	r3, [pc, #716]	(2945ec <_ZN9GS3DStuff6updateEP12StateMachine+0x930>)
  29431e:	607b      	str	r3, [r7, #4]
  294320:	2300      	movs	r3, #0
  294322:	60bb      	str	r3, [r7, #8]
  294324:	5dab      	ldrb	r3, [r5, r6]
  294326:	2b00      	cmp	r3, #0
  294328:	d100      	bne.n	29432c <_ZN9GS3DStuff6updateEP12StateMachine+0x670>
  29432a:	e09f      	b.n	29446c <_ZN9GS3DStuff6updateEP12StateMachine+0x7b0>
  29432c:	4bae      	ldr	r3, [pc, #696]	(2945e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x92c>)
  29432e:	ac0c      	add	r4, sp, #48
  294330:	930c      	str	r3, [sp, #48]
  294332:	4bae      	ldr	r3, [pc, #696]	(2945ec <_ZN9GS3DStuff6updateEP12StateMachine+0x930>)
  294334:	6063      	str	r3, [r4, #4]
  294336:	2300      	movs	r3, #0
  294338:	60a3      	str	r3, [r4, #8]
  29433a:	9a07      	ldr	r2, [sp, #28]
  29433c:	4bac      	ldr	r3, [pc, #688]	(2945f0 <_ZN9GS3DStuff6updateEP12StateMachine+0x934>)
  29433e:	58d3      	ldr	r3, [r2, r3]
  294340:	69da      	ldr	r2, [r3, #28]
  294342:	23e4      	movs	r3, #228
  294344:	58d0      	ldr	r0, [r2, r3]
  294346:	23a2      	movs	r3, #162
  294348:	005b      	lsls	r3, r3, #1
  29434a:	6802      	ldr	r2, [r0, #0]
  29434c:	58d3      	ldr	r3, [r2, r3]
  29434e:	4798      	blx	r3
  294350:	4680      	mov	r8, r0
  294352:	1c20      	adds	r0, r4, #0
  294354:	f7fb fd90 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  294358:	980c      	ldr	r0, [sp, #48]
  29435a:	49a6      	ldr	r1, [pc, #664]	(2945f4 <_ZN9GS3DStuff6updateEP12StateMachine+0x938>)
  29435c:	f7ea ef16 	blx	27f18c <_stack+0x1ff18c>
  294360:	49a4      	ldr	r1, [pc, #656]	(2945f4 <_ZN9GS3DStuff6updateEP12StateMachine+0x938>)
  294362:	900c      	str	r0, [sp, #48]
  294364:	6860      	ldr	r0, [r4, #4]
  294366:	f7ea ef12 	blx	27f18c <_stack+0x1ff18c>
  29436a:	49a2      	ldr	r1, [pc, #648]	(2945f4 <_ZN9GS3DStuff6updateEP12StateMachine+0x938>)
  29436c:	6060      	str	r0, [r4, #4]
  29436e:	68a0      	ldr	r0, [r4, #8]
  294370:	f7ea ef0c 	blx	27f18c <_stack+0x1ff18c>
  294374:	4ba0      	ldr	r3, [pc, #640]	(2945f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x93c>)
  294376:	60a0      	str	r0, [r4, #8]
  294378:	58eb      	ldr	r3, [r5, r3]
  29437a:	781b      	ldrb	r3, [r3, #0]
  29437c:	2b00      	cmp	r3, #0
  29437e:	d000      	beq.n	294382 <_ZN9GS3DStuff6updateEP12StateMachine+0x6c6>
  294380:	e091      	b.n	2944a6 <_ZN9GS3DStuff6updateEP12StateMachine+0x7ea>
  294382:	f04d fa2d 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  294386:	f04d f843 	bl	2e1410 <_ZNK21CStreamTextureManager8isActiveEv>
  29438a:	2800      	cmp	r0, #0
  29438c:	d122      	bne.n	2943d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x718>
  29438e:	f015 fe51 	bl	2aa034 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv>
  294392:	9909      	ldr	r1, [sp, #36]
  294394:	19ae      	adds	r6, r5, r6
  294396:	2300      	movs	r3, #0
  294398:	586a      	ldr	r2, [r5, r1]
  29439a:	9908      	ldr	r1, [sp, #32]
  29439c:	b013      	add	sp, #76
  29439e:	7033      	strb	r3, [r6, #0]
  2943a0:	6011      	str	r1, [r2, #0]
  2943a2:	4a96      	ldr	r2, [pc, #600]	(2945fc <_ZN9GS3DStuff6updateEP12StateMachine+0x940>)
  2943a4:	58aa      	ldr	r2, [r5, r2]
  2943a6:	7013      	strb	r3, [r2, #0]
  2943a8:	bc3c      	pop	{r2, r3, r4, r5}
  2943aa:	4690      	mov	r8, r2
  2943ac:	4699      	mov	r9, r3
  2943ae:	46a2      	mov	sl, r4
  2943b0:	46ab      	mov	fp, r5
  2943b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2943b4:	1c20      	adds	r0, r4, #0
  2943b6:	f009 fa43 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2943ba:	2800      	cmp	r0, #0
  2943bc:	d100      	bne.n	2943c0 <_ZN9GS3DStuff6updateEP12StateMachine+0x704>
  2943be:	e56b      	b.n	293e98 <_ZN9GS3DStuff6updateEP12StateMachine+0x1dc>
  2943c0:	1c20      	adds	r0, r4, #0
  2943c2:	f7fa f9c5 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2943c6:	2800      	cmp	r0, #0
  2943c8:	d000      	beq.n	2943cc <_ZN9GS3DStuff6updateEP12StateMachine+0x710>
  2943ca:	e552      	b.n	293e72 <_ZN9GS3DStuff6updateEP12StateMachine+0x1b6>
  2943cc:	9c00      	ldr	r4, [sp, #0]
  2943ce:	e564      	b.n	293e9a <_ZN9GS3DStuff6updateEP12StateMachine+0x1de>
  2943d0:	1c3d      	adds	r5, r7, #0
  2943d2:	e564      	b.n	293e9e <_ZN9GS3DStuff6updateEP12StateMachine+0x1e2>
  2943d4:	f04d fa04 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2943d8:	5dab      	ldrb	r3, [r5, r6]
  2943da:	2b00      	cmp	r3, #0
  2943dc:	d000      	beq.n	2943e0 <_ZN9GS3DStuff6updateEP12StateMachine+0x724>
  2943de:	e095      	b.n	29450c <_ZN9GS3DStuff6updateEP12StateMachine+0x850>
  2943e0:	4987      	ldr	r1, [pc, #540]	(294600 <_ZN9GS3DStuff6updateEP12StateMachine+0x944>)
  2943e2:	f04d fac5 	bl	2e1970 <_ZN21CStreamTextureManager6UpdateEi>
  2943e6:	e7d2      	b.n	29438e <_ZN9GS3DStuff6updateEP12StateMachine+0x6d2>
  2943e8:	f039 fcb6 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2943ec:	6842      	ldr	r2, [r0, #4]
  2943ee:	2320      	movs	r3, #32
  2943f0:	5cd3      	ldrb	r3, [r2, r3]
  2943f2:	2b00      	cmp	r3, #0
  2943f4:	d100      	bne.n	2943f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x73c>
  2943f6:	e0a1      	b.n	29453c <_ZN9GS3DStuff6updateEP12StateMachine+0x880>
  2943f8:	4a82      	ldr	r2, [pc, #520]	(294604 <_ZN9GS3DStuff6updateEP12StateMachine+0x948>)
  2943fa:	9206      	str	r2, [sp, #24]
  2943fc:	e4ab      	b.n	293d56 <_ZN9GS3DStuff6updateEP12StateMachine+0x9a>
  2943fe:	f039 fcab 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  294402:	4b81      	ldr	r3, [pc, #516]	(294608 <_ZN9GS3DStuff6updateEP12StateMachine+0x94c>)
  294404:	4981      	ldr	r1, [pc, #516]	(29460c <_ZN9GS3DStuff6updateEP12StateMachine+0x950>)
  294406:	58ec      	ldr	r4, [r5, r3]
  294408:	4688      	mov	r8, r1
  29440a:	6823      	ldr	r3, [r4, #0]
  29440c:	4543      	cmp	r3, r8
  29440e:	d100      	bne.n	294412 <_ZN9GS3DStuff6updateEP12StateMachine+0x756>
  294410:	e498      	b.n	293d44 <_ZN9GS3DStuff6updateEP12StateMachine+0x88>
  294412:	f039 fca1 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  294416:	6823      	ldr	r3, [r4, #0]
  294418:	2b00      	cmp	r3, #0
  29441a:	dc00      	bgt.n	29441e <_ZN9GS3DStuff6updateEP12StateMachine+0x762>
  29441c:	e096      	b.n	29454c <_ZN9GS3DStuff6updateEP12StateMachine+0x890>
  29441e:	f039 fc9b 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  294422:	9a03      	ldr	r2, [sp, #12]
  294424:	58ab      	ldr	r3, [r5, r2]
  294426:	6822      	ldr	r2, [r4, #0]
  294428:	681b      	ldr	r3, [r3, #0]
  29442a:	1ad3      	subs	r3, r2, r3
  29442c:	6023      	str	r3, [r4, #0]
  29442e:	e489      	b.n	293d44 <_ZN9GS3DStuff6updateEP12StateMachine+0x88>
  294430:	f7fc fd04 	bl	290e3c <_ZN9GS3DStuff15streamingUpdateEi>
  294434:	6820      	ldr	r0, [r4, #0]
  294436:	e46a      	b.n	293d0e <_ZN9GS3DStuff6updateEP12StateMachine+0x52>
  294438:	f08f f916 	bl	323668 <_ZN12MetroManager11getInstanceEv>
  29443c:	f08f fd0e 	bl	323e5c <_ZN12MetroManager16updatePrePhysicsEv>
  294440:	e5a1      	b.n	293f86 <_ZN9GS3DStuff6updateEP12StateMachine+0x2ca>
  294442:	9a07      	ldr	r2, [sp, #28]
  294444:	4b6a      	ldr	r3, [pc, #424]	(2945f0 <_ZN9GS3DStuff6updateEP12StateMachine+0x934>)
  294446:	af0f      	add	r7, sp, #60
  294448:	58d3      	ldr	r3, [r2, r3]
  29444a:	69da      	ldr	r2, [r3, #28]
  29444c:	23e4      	movs	r3, #228
  29444e:	58d0      	ldr	r0, [r2, r3]
  294450:	23a0      	movs	r3, #160
  294452:	6802      	ldr	r2, [r0, #0]
  294454:	58d3      	ldr	r3, [r2, r3]
  294456:	4798      	blx	r3
  294458:	6803      	ldr	r3, [r0, #0]
  29445a:	930f      	str	r3, [sp, #60]
  29445c:	6843      	ldr	r3, [r0, #4]
  29445e:	607b      	str	r3, [r7, #4]
  294460:	6883      	ldr	r3, [r0, #8]
  294462:	60bb      	str	r3, [r7, #8]
  294464:	5dab      	ldrb	r3, [r5, r6]
  294466:	2b00      	cmp	r3, #0
  294468:	d000      	beq.n	29446c <_ZN9GS3DStuff6updateEP12StateMachine+0x7b0>
  29446a:	e75f      	b.n	29432c <_ZN9GS3DStuff6updateEP12StateMachine+0x670>
  29446c:	9907      	ldr	r1, [sp, #28]
  29446e:	4b60      	ldr	r3, [pc, #384]	(2945f0 <_ZN9GS3DStuff6updateEP12StateMachine+0x934>)
  294470:	ac0c      	add	r4, sp, #48
  294472:	58cb      	ldr	r3, [r1, r3]
  294474:	69da      	ldr	r2, [r3, #28]
  294476:	23e4      	movs	r3, #228
  294478:	58d0      	ldr	r0, [r2, r3]
  29447a:	2384      	movs	r3, #132
  29447c:	005b      	lsls	r3, r3, #1
  29447e:	6802      	ldr	r2, [r0, #0]
  294480:	58d3      	ldr	r3, [r2, r3]
  294482:	4798      	blx	r3
  294484:	6803      	ldr	r3, [r0, #0]
  294486:	930c      	str	r3, [sp, #48]
  294488:	6843      	ldr	r3, [r0, #4]
  29448a:	6063      	str	r3, [r4, #4]
  29448c:	6883      	ldr	r3, [r0, #8]
  29448e:	60a3      	str	r3, [r4, #8]
  294490:	e753      	b.n	29433a <_ZN9GS3DStuff6updateEP12StateMachine+0x67e>
  294492:	59a9      	ldr	r1, [r5, r6]
  294494:	9804      	ldr	r0, [sp, #16]
  294496:	f7fb ff51 	bl	29033c <_ZN9GS3DStuff21checkVehicleProximityERSt6vectorIP7Vehicle13GameAllocatorIS2_EE>
  29449a:	e6e5      	b.n	294268 <_ZN9GS3DStuff6updateEP12StateMachine+0x5ac>
  29449c:	f08f f8e4 	bl	323668 <_ZN12MetroManager11getInstanceEv>
  2944a0:	f08f fbce 	bl	323c40 <_ZN12MetroManager17updatePostPhysicsEv>
  2944a4:	e6d7      	b.n	294256 <_ZN9GS3DStuff6updateEP12StateMachine+0x59a>
  2944a6:	4640      	mov	r0, r8
  2944a8:	1c39      	adds	r1, r7, #0
  2944aa:	f7fb f983 	bl	28f7b4 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE>
  2944ae:	e768      	b.n	294382 <_ZN9GS3DStuff6updateEP12StateMachine+0x6c6>
  2944b0:	9906      	ldr	r1, [sp, #24]
  2944b2:	586b      	ldr	r3, [r5, r1]
  2944b4:	9903      	ldr	r1, [sp, #12]
  2944b6:	6818      	ldr	r0, [r3, #0]
  2944b8:	586a      	ldr	r2, [r5, r1]
  2944ba:	6803      	ldr	r3, [r0, #0]
  2944bc:	6811      	ldr	r1, [r2, #0]
  2944be:	69db      	ldr	r3, [r3, #28]
  2944c0:	4798      	blx	r3
  2944c2:	9a06      	ldr	r2, [sp, #24]
  2944c4:	58ac      	ldr	r4, [r5, r2]
  2944c6:	22b1      	movs	r2, #177
  2944c8:	00d2      	lsls	r2, r2, #3
  2944ca:	6823      	ldr	r3, [r4, #0]
  2944cc:	589a      	ldr	r2, [r3, r2]
  2944ce:	0551      	lsls	r1, r2, #21
  2944d0:	d400      	bmi.n	2944d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x818>
  2944d2:	e534      	b.n	293f3e <_ZN9GS3DStuff6updateEP12StateMachine+0x282>
  2944d4:	685a      	ldr	r2, [r3, #4]
  2944d6:	1d18      	adds	r0, r3, #4
  2944d8:	2386      	movs	r3, #134
  2944da:	005b      	lsls	r3, r3, #1
  2944dc:	58d3      	ldr	r3, [r2, r3]
  2944de:	4798      	blx	r3
  2944e0:	2800      	cmp	r0, #0
  2944e2:	d100      	bne.n	2944e6 <_ZN9GS3DStuff6updateEP12StateMachine+0x82a>
  2944e4:	e52b      	b.n	293f3e <_ZN9GS3DStuff6updateEP12StateMachine+0x282>
  2944e6:	6820      	ldr	r0, [r4, #0]
  2944e8:	6803      	ldr	r3, [r0, #0]
  2944ea:	6c5b      	ldr	r3, [r3, #68]
  2944ec:	4798      	blx	r3
  2944ee:	f00d fbd7 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2944f2:	284a      	cmp	r0, #74
  2944f4:	d004      	beq.n	294500 <_ZN9GS3DStuff6updateEP12StateMachine+0x844>
  2944f6:	2805      	cmp	r0, #5
  2944f8:	d002      	beq.n	294500 <_ZN9GS3DStuff6updateEP12StateMachine+0x844>
  2944fa:	28f2      	cmp	r0, #242
  2944fc:	d000      	beq.n	294500 <_ZN9GS3DStuff6updateEP12StateMachine+0x844>
  2944fe:	e51e      	b.n	293f3e <_ZN9GS3DStuff6updateEP12StateMachine+0x282>
  294500:	9a03      	ldr	r2, [sp, #12]
  294502:	58ab      	ldr	r3, [r5, r2]
  294504:	6818      	ldr	r0, [r3, #0]
  294506:	f04f ffd7 	bl	2e44b8 <_ZN18SideMissionManager6updateEj>
  29450a:	e518      	b.n	293f3e <_ZN9GS3DStuff6updateEP12StateMachine+0x282>
  29450c:	4940      	ldr	r1, [pc, #256]	(294610 <_ZN9GS3DStuff6updateEP12StateMachine+0x954>)
  29450e:	e768      	b.n	2943e2 <_ZN9GS3DStuff6updateEP12StateMachine+0x726>
  294510:	1c20      	adds	r0, r4, #0
  294512:	f009 f995 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  294516:	2800      	cmp	r0, #0
  294518:	d000      	beq.n	29451c <_ZN9GS3DStuff6updateEP12StateMachine+0x860>
  29451a:	e0a3      	b.n	294664 <_ZN9GS3DStuff6updateEP12StateMachine+0x9a8>
  29451c:	1c20      	adds	r0, r4, #0
  29451e:	f009 f98f 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  294522:	2800      	cmp	r0, #0
  294524:	d000      	beq.n	294528 <_ZN9GS3DStuff6updateEP12StateMachine+0x86c>
  294526:	e110      	b.n	29474a <_ZN9GS3DStuff6updateEP12StateMachine+0xa8e>
  294528:	9903      	ldr	r1, [sp, #12]
  29452a:	6823      	ldr	r3, [r4, #0]
  29452c:	1c20      	adds	r0, r4, #0
  29452e:	586a      	ldr	r2, [r5, r1]
  294530:	6811      	ldr	r1, [r2, #0]
  294532:	22a0      	movs	r2, #160
  294534:	589b      	ldr	r3, [r3, r2]
  294536:	4798      	blx	r3
  294538:	9c00      	ldr	r4, [sp, #0]
  29453a:	e4ae      	b.n	293e9a <_ZN9GS3DStuff6updateEP12StateMachine+0x1de>
  29453c:	f7fc fc38 	bl	290db0 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  294540:	2800      	cmp	r0, #0
  294542:	d10d      	bne.n	294560 <_ZN9GS3DStuff6updateEP12StateMachine+0x8a4>
  294544:	4b2f      	ldr	r3, [pc, #188]	(294604 <_ZN9GS3DStuff6updateEP12StateMachine+0x948>)
  294546:	9306      	str	r3, [sp, #24]
  294548:	f7ff fc05 	bl	293d56 <_ZN9GS3DStuff6updateEP12StateMachine+0x9a>
  29454c:	f7f0 fd44 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  294550:	f7fd fb5c 	bl	291c0c <_ZN12StateMachine9pushStateI12GSBustedMenuEEPT_v>
  294554:	f039 fc00 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  294558:	4643      	mov	r3, r8
  29455a:	6023      	str	r3, [r4, #0]
  29455c:	f7ff fbf2 	bl	293d44 <_ZN9GS3DStuff6updateEP12StateMachine+0x88>
  294560:	4928      	ldr	r1, [pc, #160]	(294604 <_ZN9GS3DStuff6updateEP12StateMachine+0x948>)
  294562:	586c      	ldr	r4, [r5, r1]
  294564:	9106      	str	r1, [sp, #24]
  294566:	6820      	ldr	r0, [r4, #0]
  294568:	f093 f886 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  29456c:	2800      	cmp	r0, #0
  29456e:	d12a      	bne.n	2945c6 <_ZN9GS3DStuff6updateEP12StateMachine+0x90a>
  294570:	4a28      	ldr	r2, [pc, #160]	(294614 <_ZN9GS3DStuff6updateEP12StateMachine+0x958>)
  294572:	58ab      	ldr	r3, [r5, r2]
  294574:	4692      	mov	sl, r2
  294576:	4a25      	ldr	r2, [pc, #148]	(29460c <_ZN9GS3DStuff6updateEP12StateMachine+0x950>)
  294578:	681b      	ldr	r3, [r3, #0]
  29457a:	4293      	cmp	r3, r2
  29457c:	d052      	beq.n	294624 <_ZN9GS3DStuff6updateEP12StateMachine+0x968>
  29457e:	4a26      	ldr	r2, [pc, #152]	(294618 <_ZN9GS3DStuff6updateEP12StateMachine+0x95c>)
  294580:	4293      	cmp	r3, r2
  294582:	dc0c      	bgt.n	29459e <_ZN9GS3DStuff6updateEP12StateMachine+0x8e2>
  294584:	4b25      	ldr	r3, [pc, #148]	(29461c <_ZN9GS3DStuff6updateEP12StateMachine+0x960>)
  294586:	58eb      	ldr	r3, [r5, r3]
  294588:	4698      	mov	r8, r3
  29458a:	781b      	ldrb	r3, [r3, #0]
  29458c:	2b00      	cmp	r3, #0
  29458e:	d100      	bne.n	294592 <_ZN9GS3DStuff6updateEP12StateMachine+0x8d6>
  294590:	e0d1      	b.n	294736 <_ZN9GS3DStuff6updateEP12StateMachine+0xa7a>
  294592:	1c30      	adds	r0, r6, #0
  294594:	f7fc f8cc 	bl	290730 <_ZN11CHudManager21isAnyMessageDisplayedEv>
  294598:	2800      	cmp	r0, #0
  29459a:	d100      	bne.n	29459e <_ZN9GS3DStuff6updateEP12StateMachine+0x8e2>
  29459c:	e0c2      	b.n	294724 <_ZN9GS3DStuff6updateEP12StateMachine+0xa68>
  29459e:	9903      	ldr	r1, [sp, #12]
  2945a0:	4652      	mov	r2, sl
  2945a2:	58ab      	ldr	r3, [r5, r2]
  2945a4:	586a      	ldr	r2, [r5, r1]
  2945a6:	6819      	ldr	r1, [r3, #0]
  2945a8:	6812      	ldr	r2, [r2, #0]
  2945aa:	1a8a      	subs	r2, r1, r2
  2945ac:	601a      	str	r2, [r3, #0]
  2945ae:	2a00      	cmp	r2, #0
  2945b0:	db01      	blt.n	2945b6 <_ZN9GS3DStuff6updateEP12StateMachine+0x8fa>
  2945b2:	f7ff fbd0 	bl	293d56 <_ZN9GS3DStuff6updateEP12StateMachine+0x9a>
  2945b6:	4a15      	ldr	r2, [pc, #84]	(29460c <_ZN9GS3DStuff6updateEP12StateMachine+0x950>)
  2945b8:	601a      	str	r2, [r3, #0]
  2945ba:	4b18      	ldr	r3, [pc, #96]	(29461c <_ZN9GS3DStuff6updateEP12StateMachine+0x960>)
  2945bc:	2200      	movs	r2, #0
  2945be:	58eb      	ldr	r3, [r5, r3]
  2945c0:	701a      	strb	r2, [r3, #0]
  2945c2:	f7ff fbc8 	bl	293d56 <_ZN9GS3DStuff6updateEP12StateMachine+0x9a>
  2945c6:	4b13      	ldr	r3, [pc, #76]	(294614 <_ZN9GS3DStuff6updateEP12StateMachine+0x958>)
  2945c8:	58ea      	ldr	r2, [r5, r3]
  2945ca:	4b10      	ldr	r3, [pc, #64]	(29460c <_ZN9GS3DStuff6updateEP12StateMachine+0x950>)
  2945cc:	6013      	str	r3, [r2, #0]
  2945ce:	4a14      	ldr	r2, [pc, #80]	(294620 <_ZN9GS3DStuff6updateEP12StateMachine+0x964>)
  2945d0:	58aa      	ldr	r2, [r5, r2]
  2945d2:	6013      	str	r3, [r2, #0]
  2945d4:	f7ff fbbf 	bl	293d56 <_ZN9GS3DStuff6updateEP12StateMachine+0x9a>
  2945d8:	00002560 	.word	0x00002560
  2945dc:	00000800 	.word	0x00000800
  2945e0:	00000504 	.word	0x00000504
  2945e4:	000036fc 	.word	0x000036fc
  2945e8:	4777a800 	.word	0x4777a800
  2945ec:	4696c800 	.word	0x4696c800
  2945f0:	000179bc 	.word	0x000179bc
  2945f4:	459c4000 	.word	0x459c4000
  2945f8:	00000df4 	.word	0x00000df4
  2945fc:	00003278 	.word	0x00003278
  294600:	00001388 	.word	0x00001388
  294604:	00002844 	.word	0x00002844
  294608:	00001d40 	.word	0x00001d40
  29460c:	ffffd8f1 	.word	0xffffd8f1
  294610:	004c4b40 	.word	0x004c4b40
  294614:	000008e0 	.word	0x000008e0
  294618:	000006a3 	.word	0x000006a3
  29461c:	000023e4 	.word	0x000023e4
  294620:	000015a0 	.word	0x000015a0
  294624:	4a6a      	ldr	r2, [pc, #424]	(2947d0 <_ZN9GS3DStuff6updateEP12StateMachine+0xb14>)
  294626:	4692      	mov	sl, r2
  294628:	58aa      	ldr	r2, [r5, r2]
  29462a:	6812      	ldr	r2, [r2, #0]
  29462c:	429a      	cmp	r2, r3
  29462e:	d101      	bne.n	294634 <_ZN9GS3DStuff6updateEP12StateMachine+0x978>
  294630:	f7ff fb91 	bl	293d56 <_ZN9GS3DStuff6updateEP12StateMachine+0x9a>
  294634:	4b67      	ldr	r3, [pc, #412]	(2947d4 <_ZN9GS3DStuff6updateEP12StateMachine+0xb18>)
  294636:	429a      	cmp	r2, r3
  294638:	dcb1      	bgt.n	29459e <_ZN9GS3DStuff6updateEP12StateMachine+0x8e2>
  29463a:	4b67      	ldr	r3, [pc, #412]	(2947d8 <_ZN9GS3DStuff6updateEP12StateMachine+0xb1c>)
  29463c:	58eb      	ldr	r3, [r5, r3]
  29463e:	4698      	mov	r8, r3
  294640:	781b      	ldrb	r3, [r3, #0]
  294642:	2b00      	cmp	r3, #0
  294644:	d100      	bne.n	294648 <_ZN9GS3DStuff6updateEP12StateMachine+0x98c>
  294646:	e096      	b.n	294776 <_ZN9GS3DStuff6updateEP12StateMachine+0xaba>
  294648:	1c30      	adds	r0, r6, #0
  29464a:	f7fc f871 	bl	290730 <_ZN11CHudManager21isAnyMessageDisplayedEv>
  29464e:	2800      	cmp	r0, #0
  294650:	d1a5      	bne.n	29459e <_ZN9GS3DStuff6updateEP12StateMachine+0x8e2>
  294652:	23c4      	movs	r3, #196
  294654:	22fa      	movs	r2, #250
  294656:	58f0      	ldr	r0, [r6, r3]
  294658:	4960      	ldr	r1, [pc, #384]	(2947dc <_ZN9GS3DStuff6updateEP12StateMachine+0xb20>)
  29465a:	0112      	lsls	r2, r2, #4
  29465c:	2309      	movs	r3, #9
  29465e:	f026 fee9 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  294662:	e79c      	b.n	29459e <_ZN9GS3DStuff6updateEP12StateMachine+0x8e2>
  294664:	1c20      	adds	r0, r4, #0
  294666:	f077 fef3 	bl	30c450 <_ZNK9Character8isPlayerEv>
  29466a:	2800      	cmp	r0, #0
  29466c:	d000      	beq.n	294670 <_ZN9GS3DStuff6updateEP12StateMachine+0x9b4>
  29466e:	e755      	b.n	29451c <_ZN9GS3DStuff6updateEP12StateMachine+0x860>
  294670:	464a      	mov	r2, r9
  294672:	58ab      	ldr	r3, [r5, r2]
  294674:	6859      	ldr	r1, [r3, #4]
  294676:	689a      	ldr	r2, [r3, #8]
  294678:	9105      	str	r1, [sp, #20]
  29467a:	4291      	cmp	r1, r2
  29467c:	d001      	beq.n	294682 <_ZN9GS3DStuff6updateEP12StateMachine+0x9c6>
  29467e:	f7ff fc07 	bl	293e90 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d4>
  294682:	9a05      	ldr	r2, [sp, #20]
  294684:	681b      	ldr	r3, [r3, #0]
  294686:	1ad3      	subs	r3, r2, r3
  294688:	109b      	asrs	r3, r3, #2
  29468a:	2201      	movs	r2, #1
  29468c:	2b00      	cmp	r3, #0
  29468e:	d000      	beq.n	294692 <_ZN9GS3DStuff6updateEP12StateMachine+0x9d6>
  294690:	1c1a      	adds	r2, r3, #0
  294692:	18d3      	adds	r3, r2, r3
  294694:	009b      	lsls	r3, r3, #2
  294696:	1c18      	adds	r0, r3, #0
  294698:	930a      	str	r3, [sp, #40]
  29469a:	f7ed f805 	bl	2816a8 <_Z11CustomAllocj>
  29469e:	4649      	mov	r1, r9
  2946a0:	586b      	ldr	r3, [r5, r1]
  2946a2:	9a05      	ldr	r2, [sp, #20]
  2946a4:	9001      	str	r0, [sp, #4]
  2946a6:	6819      	ldr	r1, [r3, #0]
  2946a8:	1a52      	subs	r2, r2, r1
  2946aa:	9205      	str	r2, [sp, #20]
  2946ac:	2a00      	cmp	r2, #0
  2946ae:	d16c      	bne.n	29478a <_ZN9GS3DStuff6updateEP12StateMachine+0xace>
  2946b0:	1c01      	adds	r1, r0, #0
  2946b2:	c110      	stmia	r1!, {r4}
  2946b4:	9105      	str	r1, [sp, #20]
  2946b6:	464a      	mov	r2, r9
  2946b8:	58ac      	ldr	r4, [r5, r2]
  2946ba:	2100      	movs	r1, #0
  2946bc:	6820      	ldr	r0, [r4, #0]
  2946be:	f7ec fe7b 	bl	2813b8 <_Z10CustomFreePvi>
  2946c2:	9b01      	ldr	r3, [sp, #4]
  2946c4:	6023      	str	r3, [r4, #0]
  2946c6:	9905      	ldr	r1, [sp, #20]
  2946c8:	6061      	str	r1, [r4, #4]
  2946ca:	990a      	ldr	r1, [sp, #40]
  2946cc:	185b      	adds	r3, r3, r1
  2946ce:	60a3      	str	r3, [r4, #8]
  2946d0:	9c00      	ldr	r4, [sp, #0]
  2946d2:	f7ff fbe2 	bl	293e9a <_ZN9GS3DStuff6updateEP12StateMachine+0x1de>
  2946d6:	9a01      	ldr	r2, [sp, #4]
  2946d8:	681b      	ldr	r3, [r3, #0]
  2946da:	1ad3      	subs	r3, r2, r3
  2946dc:	109b      	asrs	r3, r3, #2
  2946de:	2201      	movs	r2, #1
  2946e0:	2b00      	cmp	r3, #0
  2946e2:	d000      	beq.n	2946e6 <_ZN9GS3DStuff6updateEP12StateMachine+0xa2a>
  2946e4:	1c1a      	adds	r2, r3, #0
  2946e6:	18d3      	adds	r3, r2, r3
  2946e8:	009b      	lsls	r3, r3, #2
  2946ea:	1c18      	adds	r0, r3, #0
  2946ec:	930a      	str	r3, [sp, #40]
  2946ee:	f7ec ffdb 	bl	2816a8 <_Z11CustomAllocj>
  2946f2:	59ab      	ldr	r3, [r5, r6]
  2946f4:	9005      	str	r0, [sp, #20]
  2946f6:	6819      	ldr	r1, [r3, #0]
  2946f8:	9b01      	ldr	r3, [sp, #4]
  2946fa:	1a5b      	subs	r3, r3, r1
  2946fc:	9301      	str	r3, [sp, #4]
  2946fe:	2b00      	cmp	r3, #0
  294700:	d004      	beq.n	29470c <_ZN9GS3DStuff6updateEP12StateMachine+0xa50>
  294702:	1c1a      	adds	r2, r3, #0
  294704:	f7e9 ef18 	blx	27e538 <_stack+0x1fe538>
  294708:	9901      	ldr	r1, [sp, #4]
  29470a:	1840      	adds	r0, r0, r1
  29470c:	1c02      	adds	r2, r0, #0
  29470e:	c210      	stmia	r2!, {r4}
  294710:	59ac      	ldr	r4, [r5, r6]
  294712:	2100      	movs	r1, #0
  294714:	9201      	str	r2, [sp, #4]
  294716:	6820      	ldr	r0, [r4, #0]
  294718:	f7ec fe4e 	bl	2813b8 <_Z10CustomFreePvi>
  29471c:	9b05      	ldr	r3, [sp, #20]
  29471e:	9901      	ldr	r1, [sp, #4]
  294720:	6023      	str	r3, [r4, #0]
  294722:	e7d1      	b.n	2946c8 <_ZN9GS3DStuff6updateEP12StateMachine+0xa0c>
  294724:	23c4      	movs	r3, #196
  294726:	22fa      	movs	r2, #250
  294728:	58f0      	ldr	r0, [r6, r3]
  29472a:	492d      	ldr	r1, [pc, #180]	(2947e0 <_ZN9GS3DStuff6updateEP12StateMachine+0xb24>)
  29472c:	0112      	lsls	r2, r2, #4
  29472e:	2309      	movs	r3, #9
  294730:	f026 fe80 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  294734:	e733      	b.n	29459e <_ZN9GS3DStuff6updateEP12StateMachine+0x8e2>
  294736:	4b2b      	ldr	r3, [pc, #172]	(2947e4 <_ZN9GS3DStuff6updateEP12StateMachine+0xb28>)
  294738:	6820      	ldr	r0, [r4, #0]
  29473a:	58eb      	ldr	r3, [r5, r3]
  29473c:	6819      	ldr	r1, [r3, #0]
  29473e:	f093 fdf9 	bl	328334 <_ZN6Player7subCashEi>
  294742:	2301      	movs	r3, #1
  294744:	4641      	mov	r1, r8
  294746:	700b      	strb	r3, [r1, #0]
  294748:	e723      	b.n	294592 <_ZN9GS3DStuff6updateEP12StateMachine+0x8d6>
  29474a:	1c20      	adds	r0, r4, #0
  29474c:	f077 fe80 	bl	30c450 <_ZNK9Character8isPlayerEv>
  294750:	2800      	cmp	r0, #0
  294752:	d100      	bne.n	294756 <_ZN9GS3DStuff6updateEP12StateMachine+0xa9a>
  294754:	e6e8      	b.n	294528 <_ZN9GS3DStuff6updateEP12StateMachine+0x86c>
  294756:	465a      	mov	r2, fp
  294758:	58ab      	ldr	r3, [r5, r2]
  29475a:	3c04      	subs	r4, #4
  29475c:	940b      	str	r4, [sp, #44]
  29475e:	689a      	ldr	r2, [r3, #8]
  294760:	685c      	ldr	r4, [r3, #4]
  294762:	4294      	cmp	r4, r2
  294764:	d016      	beq.n	294794 <_ZN9GS3DStuff6updateEP12StateMachine+0xad8>
  294766:	990b      	ldr	r1, [sp, #44]
  294768:	6021      	str	r1, [r4, #0]
  29476a:	685a      	ldr	r2, [r3, #4]
  29476c:	3204      	adds	r2, #4
  29476e:	605a      	str	r2, [r3, #4]
  294770:	9c00      	ldr	r4, [sp, #0]
  294772:	f7ff fb92 	bl	293e9a <_ZN9GS3DStuff6updateEP12StateMachine+0x1de>
  294776:	4b1b      	ldr	r3, [pc, #108]	(2947e4 <_ZN9GS3DStuff6updateEP12StateMachine+0xb28>)
  294778:	6820      	ldr	r0, [r4, #0]
  29477a:	58eb      	ldr	r3, [r5, r3]
  29477c:	6819      	ldr	r1, [r3, #0]
  29477e:	f093 fdd9 	bl	328334 <_ZN6Player7subCashEi>
  294782:	2301      	movs	r3, #1
  294784:	4641      	mov	r1, r8
  294786:	700b      	strb	r3, [r1, #0]
  294788:	e75e      	b.n	294648 <_ZN9GS3DStuff6updateEP12StateMachine+0x98c>
  29478a:	f7e9 eed6 	blx	27e538 <_stack+0x1fe538>
  29478e:	9b05      	ldr	r3, [sp, #20]
  294790:	18c0      	adds	r0, r0, r3
  294792:	e78d      	b.n	2946b0 <_ZN9GS3DStuff6updateEP12StateMachine+0x9f4>
  294794:	681b      	ldr	r3, [r3, #0]
  294796:	2201      	movs	r2, #1
  294798:	1ae3      	subs	r3, r4, r3
  29479a:	109b      	asrs	r3, r3, #2
  29479c:	2b00      	cmp	r3, #0
  29479e:	d000      	beq.n	2947a2 <_ZN9GS3DStuff6updateEP12StateMachine+0xae6>
  2947a0:	1c1a      	adds	r2, r3, #0
  2947a2:	18d3      	adds	r3, r2, r3
  2947a4:	009b      	lsls	r3, r3, #2
  2947a6:	1c18      	adds	r0, r3, #0
  2947a8:	930a      	str	r3, [sp, #40]
  2947aa:	f7ec ff7d 	bl	2816a8 <_Z11CustomAllocj>
  2947ae:	465a      	mov	r2, fp
  2947b0:	58ab      	ldr	r3, [r5, r2]
  2947b2:	9001      	str	r0, [sp, #4]
  2947b4:	6819      	ldr	r1, [r3, #0]
  2947b6:	1a64      	subs	r4, r4, r1
  2947b8:	2c00      	cmp	r4, #0
  2947ba:	d003      	beq.n	2947c4 <_ZN9GS3DStuff6updateEP12StateMachine+0xb08>
  2947bc:	1c22      	adds	r2, r4, #0
  2947be:	f7e9 eebc 	blx	27e538 <_stack+0x1fe538>
  2947c2:	1900      	adds	r0, r0, r4
  2947c4:	9b0b      	ldr	r3, [sp, #44]
  2947c6:	1c01      	adds	r1, r0, #0
  2947c8:	465a      	mov	r2, fp
  2947ca:	c108      	stmia	r1!, {r3}
  2947cc:	9105      	str	r1, [sp, #20]
  2947ce:	e773      	b.n	2946b8 <_ZN9GS3DStuff6updateEP12StateMachine+0x9fc>
  2947d0:	000015a0 	.word	0x000015a0
  2947d4:	000006a3 	.word	0x000006a3
  2947d8:	000023e4 	.word	0x000023e4
  2947dc:	0000306c 	.word	0x0000306c
  2947e0:	0000306f 	.word	0x0000306f
  2947e4:	000033dc 	.word	0x000033dc
