/* _ZN13ScriptManager6updateEi
 * ScriptManager::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51969
 * Address: 0x00308ef1  Size: 0x85c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51969
 * Status: analysis listing
 */

00308ef0 <_ZN13ScriptManager6updateEi>:
  308ef0:	b5f0      	push	{r4, r5, r6, r7, lr}
  308ef2:	465f      	mov	r7, fp
  308ef4:	4656      	mov	r6, sl
  308ef6:	464d      	mov	r5, r9
  308ef8:	4644      	mov	r4, r8
  308efa:	b4f0      	push	{r4, r5, r6, r7}
  308efc:	2330      	movs	r3, #48
  308efe:	4dd2      	ldr	r5, [pc, #840]	(309248 <_ZN13ScriptManager6updateEi+0x358>)
  308f00:	5cc3      	ldrb	r3, [r0, r3]
  308f02:	b08b      	sub	sp, #44
  308f04:	447d      	add	r5, pc
  308f06:	1c04      	adds	r4, r0, #0
  308f08:	4689      	mov	r9, r1
  308f0a:	2b00      	cmp	r3, #0
  308f0c:	d000      	beq.n	308f10 <_ZN13ScriptManager6updateEi+0x20>
  308f0e:	e103      	b.n	309118 <_ZN13ScriptManager6updateEi+0x228>
  308f10:	26ee      	movs	r6, #238
  308f12:	00b6      	lsls	r6, r6, #2
  308f14:	5d83      	ldrb	r3, [r0, r6]
  308f16:	2b00      	cmp	r3, #0
  308f18:	d000      	beq.n	308f1c <_ZN13ScriptManager6updateEi+0x2c>
  308f1a:	e104      	b.n	309126 <_ZN13ScriptManager6updateEi+0x236>
  308f1c:	26ca      	movs	r6, #202
  308f1e:	00b6      	lsls	r6, r6, #2
  308f20:	5981      	ldr	r1, [r0, r6]
  308f22:	4688      	mov	r8, r1
  308f24:	2900      	cmp	r1, #0
  308f26:	d100      	bne.n	308f2a <_ZN13ScriptManager6updateEi+0x3a>
  308f28:	e14a      	b.n	3091c0 <_ZN13ScriptManager6updateEi+0x2d0>
  308f2a:	4bc8      	ldr	r3, [pc, #800]	(30924c <_ZN13ScriptManager6updateEi+0x35c>)
  308f2c:	58ef      	ldr	r7, [r5, r3]
  308f2e:	9302      	str	r3, [sp, #8]
  308f30:	6838      	ldr	r0, [r7, #0]
  308f32:	6803      	ldr	r3, [r0, #0]
  308f34:	6c5b      	ldr	r3, [r3, #68]
  308f36:	4798      	blx	r3
  308f38:	4580      	cmp	r8, r0
  308f3a:	d100      	bne.n	308f3e <_ZN13ScriptManager6updateEi+0x4e>
  308f3c:	e37c      	b.n	309638 <_ZN13ScriptManager6updateEi+0x748>
  308f3e:	23cb      	movs	r3, #203
  308f40:	009b      	lsls	r3, r3, #2
  308f42:	5ce2      	ldrb	r2, [r4, r3]
  308f44:	2a00      	cmp	r2, #0
  308f46:	d100      	bne.n	308f4a <_ZN13ScriptManager6updateEi+0x5a>
  308f48:	e334      	b.n	3095b4 <_ZN13ScriptManager6updateEi+0x6c4>
  308f4a:	f04c ffc7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  308f4e:	6aa3      	ldr	r3, [r4, #40]
  308f50:	4683      	mov	fp, r0
  308f52:	691b      	ldr	r3, [r3, #16]
  308f54:	3301      	adds	r3, #1
  308f56:	d01e      	beq.n	308f96 <_ZN13ScriptManager6updateEi+0xa6>
  308f58:	6b63      	ldr	r3, [r4, #52]
  308f5a:	464a      	mov	r2, r9
  308f5c:	1a9b      	subs	r3, r3, r2
  308f5e:	6363      	str	r3, [r4, #52]
  308f60:	2b00      	cmp	r3, #0
  308f62:	dd0a      	ble.n	308f7a <_ZN13ScriptManager6updateEi+0x8a>
  308f64:	1c20      	adds	r0, r4, #0
  308f66:	f7fd fef7 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  308f6a:	2800      	cmp	r0, #0
  308f6c:	d105      	bne.n	308f7a <_ZN13ScriptManager6updateEi+0x8a>
  308f6e:	4bb8      	ldr	r3, [pc, #736]	(309250 <_ZN13ScriptManager6updateEi+0x360>)
  308f70:	58eb      	ldr	r3, [r5, r3]
  308f72:	681b      	ldr	r3, [r3, #0]
  308f74:	2b00      	cmp	r3, #0
  308f76:	dc00      	bgt.n	308f7a <_ZN13ScriptManager6updateEi+0x8a>
  308f78:	e2df      	b.n	30953a <_ZN13ScriptManager6updateEi+0x64a>
  308f7a:	2201      	movs	r2, #1
  308f7c:	2100      	movs	r1, #0
  308f7e:	2300      	movs	r3, #0
  308f80:	4658      	mov	r0, fp
  308f82:	4252      	negs	r2, r2
  308f84:	f04c f976 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  308f88:	2300      	movs	r3, #0
  308f8a:	2101      	movs	r1, #1
  308f8c:	6363      	str	r3, [r4, #52]
  308f8e:	6aa0      	ldr	r0, [r4, #40]
  308f90:	4249      	negs	r1, r1
  308f92:	f05a f8ab 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  308f96:	f779 fa37 	bl	282408 <_ZN11Application11GetInstanceEv>
  308f9a:	2300      	movs	r3, #0
  308f9c:	a909      	add	r1, sp, #36
  308f9e:	aa08      	add	r2, sp, #32
  308fa0:	9309      	str	r3, [sp, #36]
  308fa2:	9308      	str	r3, [sp, #32]
  308fa4:	f77a fba0 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  308fa8:	1c20      	adds	r0, r4, #0
  308faa:	f7fd fed5 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  308fae:	2800      	cmp	r0, #0
  308fb0:	d005      	beq.n	308fbe <_ZN13ScriptManager6updateEi+0xce>
  308fb2:	4ba8      	ldr	r3, [pc, #672]	(309254 <_ZN13ScriptManager6updateEi+0x364>)
  308fb4:	58eb      	ldr	r3, [r5, r3]
  308fb6:	781b      	ldrb	r3, [r3, #0]
  308fb8:	2b00      	cmp	r3, #0
  308fba:	d100      	bne.n	308fbe <_ZN13ScriptManager6updateEi+0xce>
  308fbc:	e0c0      	b.n	309140 <_ZN13ScriptManager6updateEi+0x250>
  308fbe:	68e3      	ldr	r3, [r4, #12]
  308fc0:	2b01      	cmp	r3, #1
  308fc2:	d100      	bne.n	308fc6 <_ZN13ScriptManager6updateEi+0xd6>
  308fc4:	e240      	b.n	309448 <_ZN13ScriptManager6updateEi+0x558>
  308fc6:	2b03      	cmp	r3, #3
  308fc8:	d100      	bne.n	308fcc <_ZN13ScriptManager6updateEi+0xdc>
  308fca:	e26e      	b.n	3094aa <_ZN13ScriptManager6updateEi+0x5ba>
  308fcc:	2b04      	cmp	r3, #4
  308fce:	d100      	bne.n	308fd2 <_ZN13ScriptManager6updateEi+0xe2>
  308fd0:	e35b      	b.n	30968a <_ZN13ScriptManager6updateEi+0x79a>
  308fd2:	2b06      	cmp	r3, #6
  308fd4:	d100      	bne.n	308fd8 <_ZN13ScriptManager6updateEi+0xe8>
  308fd6:	e35e      	b.n	309696 <_ZN13ScriptManager6updateEi+0x7a6>
  308fd8:	2b02      	cmp	r3, #2
  308fda:	d100      	bne.n	308fde <_ZN13ScriptManager6updateEi+0xee>
  308fdc:	e0e2      	b.n	3091a4 <_ZN13ScriptManager6updateEi+0x2b4>
  308fde:	6a66      	ldr	r6, [r4, #36]
  308fe0:	4648      	mov	r0, r9
  308fe2:	f775 eed6 	blx	27ed90 <_stack+0x1fed90>
  308fe6:	1c01      	adds	r1, r0, #0
  308fe8:	1c30      	adds	r0, r6, #0
  308fea:	f05a f8a9 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  308fee:	2800      	cmp	r0, #0
  308ff0:	d100      	bne.n	308ff4 <_ZN13ScriptManager6updateEi+0x104>
  308ff2:	e13d      	b.n	309270 <_ZN13ScriptManager6updateEi+0x380>
  308ff4:	f7c4 feb0 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  308ff8:	4f97      	ldr	r7, [pc, #604]	(309258 <_ZN13ScriptManager6updateEi+0x368>)
  308ffa:	6840      	ldr	r0, [r0, #4]
  308ffc:	59ee      	ldr	r6, [r5, r7]
  308ffe:	9003      	str	r0, [sp, #12]
  309000:	6833      	ldr	r3, [r6, #0]
  309002:	2b00      	cmp	r3, #0
  309004:	d000      	beq.n	309008 <_ZN13ScriptManager6updateEi+0x118>
  309006:	e139      	b.n	30927c <_ZN13ScriptManager6updateEi+0x38c>
  309008:	9a02      	ldr	r2, [sp, #8]
  30900a:	58ab      	ldr	r3, [r5, r2]
  30900c:	681a      	ldr	r2, [r3, #0]
  30900e:	23b1      	movs	r3, #177
  309010:	00db      	lsls	r3, r3, #3
  309012:	58d3      	ldr	r3, [r2, r3]
  309014:	0459      	lsls	r1, r3, #17
  309016:	d500      	bpl.n	30901a <_ZN13ScriptManager6updateEi+0x12a>
  309018:	e1fa      	b.n	309410 <_ZN13ScriptManager6updateEi+0x520>
  30901a:	9803      	ldr	r0, [sp, #12]
  30901c:	f7db fe98 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  309020:	2806      	cmp	r0, #6
  309022:	d100      	bne.n	309026 <_ZN13ScriptManager6updateEi+0x136>
  309024:	e35b      	b.n	3096de <_ZN13ScriptManager6updateEi+0x7ee>
  309026:	9a02      	ldr	r2, [sp, #8]
  309028:	58ab      	ldr	r3, [r5, r2]
  30902a:	681a      	ldr	r2, [r3, #0]
  30902c:	23ea      	movs	r3, #234
  30902e:	00db      	lsls	r3, r3, #3
  309030:	5cd3      	ldrb	r3, [r2, r3]
  309032:	2b00      	cmp	r3, #0
  309034:	d100      	bne.n	309038 <_ZN13ScriptManager6updateEi+0x148>
  309036:	e290      	b.n	30955a <_ZN13ScriptManager6updateEi+0x66a>
  309038:	59eb      	ldr	r3, [r5, r7]
  30903a:	2202      	movs	r2, #2
  30903c:	6819      	ldr	r1, [r3, #0]
  30903e:	430a      	orrs	r2, r1
  309040:	601a      	str	r2, [r3, #0]
  309042:	f7c4 fe89 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  309046:	f7c5 fa3b 	bl	2ce4c0 <_ZN12StoryManager16clearProtectListEv>
  30904a:	f7ff fe9d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  30904e:	2100      	movs	r1, #0
  309050:	f7fe fe06 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  309054:	2000      	movs	r0, #0
  309056:	f7db fac9 	bl	2e45ec <_ZN18SideMissionManager4stopEb>
  30905a:	4658      	mov	r0, fp
  30905c:	2100      	movs	r1, #0
  30905e:	f04c fa4f 	bl	355500 <_ZN11MenuManager6popAllEb>
  309062:	4b7e      	ldr	r3, [pc, #504]	(30925c <_ZN13ScriptManager6updateEi+0x36c>)
  309064:	2200      	movs	r2, #0
  309066:	2102      	movs	r1, #2
  309068:	58eb      	ldr	r3, [r5, r3]
  30906a:	4658      	mov	r0, fp
  30906c:	601a      	str	r2, [r3, #0]
  30906e:	2201      	movs	r2, #1
  309070:	2300      	movs	r3, #0
  309072:	4252      	negs	r2, r2
  309074:	f04c f8fe 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  309078:	4658      	mov	r0, fp
  30907a:	f04b fea5 	bl	354dc8 <_ZN11MenuManager15hideDialogArrowEv>
  30907e:	1c20      	adds	r0, r4, #0
  309080:	f7fe f9fc 	bl	30747c <_ZN13ScriptManager11hideCarNameEv>
  309084:	9902      	ldr	r1, [sp, #8]
  309086:	586b      	ldr	r3, [r5, r1]
  309088:	6818      	ldr	r0, [r3, #0]
  30908a:	6803      	ldr	r3, [r0, #0]
  30908c:	695b      	ldr	r3, [r3, #20]
  30908e:	4798      	blx	r3
  309090:	2800      	cmp	r0, #0
  309092:	d000      	beq.n	309096 <_ZN13ScriptManager6updateEi+0x1a6>
  309094:	e31a      	b.n	3096cc <_ZN13ScriptManager6updateEi+0x7dc>
  309096:	f77b ff9f 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  30909a:	f7fe ffcd 	bl	308038 <_ZN12StateMachine9pushStateI9GSFailureEEPT_v>
  30909e:	59eb      	ldr	r3, [r5, r7]
  3090a0:	681b      	ldr	r3, [r3, #0]
  3090a2:	2b00      	cmp	r3, #0
  3090a4:	d100      	bne.n	3090a8 <_ZN13ScriptManager6updateEi+0x1b8>
  3090a6:	e100      	b.n	3092aa <_ZN13ScriptManager6updateEi+0x3ba>
  3090a8:	4e6d      	ldr	r6, [pc, #436]	(309260 <_ZN13ScriptManager6updateEi+0x370>)
  3090aa:	59ab      	ldr	r3, [r5, r6]
  3090ac:	681f      	ldr	r7, [r3, #0]
  3090ae:	1c38      	adds	r0, r7, #0
  3090b0:	f7c3 fe5e 	bl	2ccd70 <_ZN18AchievementManager27hasNewCompletedAchievementsEv>
  3090b4:	2800      	cmp	r0, #0
  3090b6:	d000      	beq.n	3090ba <_ZN13ScriptManager6updateEi+0x1ca>
  3090b8:	e16c      	b.n	309394 <_ZN13ScriptManager6updateEi+0x4a4>
  3090ba:	6c63      	ldr	r3, [r4, #68]
  3090bc:	2b00      	cmp	r3, #0
  3090be:	dd21      	ble.n	309104 <_ZN13ScriptManager6updateEi+0x214>
  3090c0:	4649      	mov	r1, r9
  3090c2:	1a5b      	subs	r3, r3, r1
  3090c4:	6463      	str	r3, [r4, #68]
  3090c6:	2b00      	cmp	r3, #0
  3090c8:	dd04      	ble.n	3090d4 <_ZN13ScriptManager6updateEi+0x1e4>
  3090ca:	1c20      	adds	r0, r4, #0
  3090cc:	f7fd fe44 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3090d0:	2800      	cmp	r0, #0
  3090d2:	d017      	beq.n	309104 <_ZN13ScriptManager6updateEi+0x214>
  3090d4:	2300      	movs	r3, #0
  3090d6:	6463      	str	r3, [r4, #68]
  3090d8:	23f6      	movs	r3, #246
  3090da:	005b      	lsls	r3, r3, #1
  3090dc:	465a      	mov	r2, fp
  3090de:	58d3      	ldr	r3, [r2, r3]
  3090e0:	2000      	movs	r0, #0
  3090e2:	2b0a      	cmp	r3, #10
  3090e4:	dd00      	ble.n	3090e8 <_ZN13ScriptManager6updateEi+0x1f8>
  3090e6:	e107      	b.n	3092f8 <_ZN13ScriptManager6updateEi+0x408>
  3090e8:	6803      	ldr	r3, [r0, #0]
  3090ea:	2101      	movs	r1, #1
  3090ec:	689b      	ldr	r3, [r3, #8]
  3090ee:	4798      	blx	r3
  3090f0:	1c20      	adds	r0, r4, #0
  3090f2:	f7fd fe31 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3090f6:	2800      	cmp	r0, #0
  3090f8:	d000      	beq.n	3090fc <_ZN13ScriptManager6updateEi+0x20c>
  3090fa:	e19a      	b.n	309432 <_ZN13ScriptManager6updateEi+0x542>
  3090fc:	4f59      	ldr	r7, [pc, #356]	(309264 <_ZN13ScriptManager6updateEi+0x374>)
  3090fe:	19ef      	adds	r7, r5, r7
  309100:	2300      	movs	r3, #0
  309102:	62fb      	str	r3, [r7, #44]
  309104:	f7c4 fe28 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  309108:	6803      	ldr	r3, [r0, #0]
  30910a:	07da      	lsls	r2, r3, #31
  30910c:	d500      	bpl.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  30910e:	e0f9      	b.n	309304 <_ZN13ScriptManager6updateEi+0x414>
  309110:	1c20      	adds	r0, r4, #0
  309112:	2101      	movs	r1, #1
  309114:	f7fd fe58 	bl	306dc8 <_ZN13ScriptManager16setCanSkipDialogEb>
  309118:	b00b      	add	sp, #44
  30911a:	bc3c      	pop	{r2, r3, r4, r5}
  30911c:	4690      	mov	r8, r2
  30911e:	4699      	mov	r9, r3
  309120:	46a2      	mov	sl, r4
  309122:	46ab      	mov	fp, r5
  309124:	bdf0      	pop	{r4, r5, r6, r7, pc}
  309126:	f787 fe43 	bl	290db0 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  30912a:	2301      	movs	r3, #1
  30912c:	4058      	eors	r0, r3
  30912e:	0600      	lsls	r0, r0, #24
  309130:	0e00      	lsrs	r0, r0, #24
  309132:	55a0      	strb	r0, [r4, r6]
  309134:	2800      	cmp	r0, #0
  309136:	d1ef      	bne.n	309118 <_ZN13ScriptManager6updateEi+0x228>
  309138:	1c20      	adds	r0, r4, #0
  30913a:	f7fe f9cb 	bl	3074d4 <_ZN13ScriptManager11hideLoadingEv>
  30913e:	e7eb      	b.n	309118 <_ZN13ScriptManager6updateEi+0x228>
  309140:	1c20      	adds	r0, r4, #0
  309142:	f7fe f93f 	bl	3073c4 <_ZN13ScriptManager22updateRandomAnimationsEv>
  309146:	6ae0      	ldr	r0, [r4, #44]
  309148:	ae04      	add	r6, sp, #16
  30914a:	6803      	ldr	r3, [r0, #0]
  30914c:	6899      	ldr	r1, [r3, #8]
  30914e:	4b3d      	ldr	r3, [pc, #244]	(309244 <_ZN13ScriptManager6updateEi+0x354>)
  309150:	4a3b      	ldr	r2, [pc, #236]	(309240 <_ZN13ScriptManager6updateEi+0x350>)
  309152:	4788      	blx	r1
  309154:	4b44      	ldr	r3, [pc, #272]	(309268 <_ZN13ScriptManager6updateEi+0x378>)
  309156:	6ae1      	ldr	r1, [r4, #44]
  309158:	1c30      	adds	r0, r6, #0
  30915a:	58eb      	ldr	r3, [r5, r3]
  30915c:	681f      	ldr	r7, [r3, #0]
  30915e:	680b      	ldr	r3, [r1, #0]
  309160:	69db      	ldr	r3, [r3, #28]
  309162:	4798      	blx	r3
  309164:	9804      	ldr	r0, [sp, #16]
  309166:	9909      	ldr	r1, [sp, #36]
  309168:	f776 e810 	blx	27f18c <_stack+0x1ff18c>
  30916c:	9908      	ldr	r1, [sp, #32]
  30916e:	9004      	str	r0, [sp, #16]
  309170:	6870      	ldr	r0, [r6, #4]
  309172:	f776 e80c 	blx	27f18c <_stack+0x1ff18c>
  309176:	9909      	ldr	r1, [sp, #36]
  309178:	6070      	str	r0, [r6, #4]
  30917a:	68b0      	ldr	r0, [r6, #8]
  30917c:	f776 e806 	blx	27f18c <_stack+0x1ff18c>
  309180:	9908      	ldr	r1, [sp, #32]
  309182:	60b0      	str	r0, [r6, #8]
  309184:	68f0      	ldr	r0, [r6, #12]
  309186:	f776 e802 	blx	27f18c <_stack+0x1ff18c>
  30918a:	60f0      	str	r0, [r6, #12]
  30918c:	683b      	ldr	r3, [r7, #0]
  30918e:	1c38      	adds	r0, r7, #0
  309190:	1c31      	adds	r1, r6, #0
  309192:	6b9b      	ldr	r3, [r3, #56]
  309194:	4798      	blx	r3
  309196:	3001      	adds	r0, #1
  309198:	d000      	beq.n	30919c <_ZN13ScriptManager6updateEi+0x2ac>
  30919a:	e710      	b.n	308fbe <_ZN13ScriptManager6updateEi+0xce>
  30919c:	1c20      	adds	r0, r4, #0
  30919e:	f7fe fcf3 	bl	307b88 <_ZN13ScriptManager16checkScreenPressEv>
  3091a2:	e70c      	b.n	308fbe <_ZN13ScriptManager6updateEi+0xce>
  3091a4:	6a66      	ldr	r6, [r4, #36]
  3091a6:	6933      	ldr	r3, [r6, #16]
  3091a8:	1c59      	adds	r1, r3, #1
  3091aa:	d100      	bne.n	3091ae <_ZN13ScriptManager6updateEi+0x2be>
  3091ac:	e718      	b.n	308fe0 <_ZN13ScriptManager6updateEi+0xf0>
  3091ae:	6be1      	ldr	r1, [r4, #60]
  3091b0:	428b      	cmp	r3, r1
  3091b2:	d100      	bne.n	3091b6 <_ZN13ScriptManager6updateEi+0x2c6>
  3091b4:	e714      	b.n	308fe0 <_ZN13ScriptManager6updateEi+0xf0>
  3091b6:	1c30      	adds	r0, r6, #0
  3091b8:	2200      	movs	r2, #0
  3091ba:	f059 ffab 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  3091be:	e70e      	b.n	308fde <_ZN13ScriptManager6updateEi+0xee>
  3091c0:	4a22      	ldr	r2, [pc, #136]	(30924c <_ZN13ScriptManager6updateEi+0x35c>)
  3091c2:	9202      	str	r2, [sp, #8]
  3091c4:	23cb      	movs	r3, #203
  3091c6:	009b      	lsls	r3, r3, #2
  3091c8:	5ce3      	ldrb	r3, [r4, r3]
  3091ca:	2b00      	cmp	r3, #0
  3091cc:	d000      	beq.n	3091d0 <_ZN13ScriptManager6updateEi+0x2e0>
  3091ce:	e6bc      	b.n	308f4a <_ZN13ScriptManager6updateEi+0x5a>
  3091d0:	4e26      	ldr	r6, [pc, #152]	(30926c <_ZN13ScriptManager6updateEi+0x37c>)
  3091d2:	59af      	ldr	r7, [r5, r6]
  3091d4:	7c7b      	ldrb	r3, [r7, #17]
  3091d6:	2b00      	cmp	r3, #0
  3091d8:	d100      	bne.n	3091dc <_ZN13ScriptManager6updateEi+0x2ec>
  3091da:	e6b6      	b.n	308f4a <_ZN13ScriptManager6updateEi+0x5a>
  3091dc:	f77f fa1e 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3091e0:	683b      	ldr	r3, [r7, #0]
  3091e2:	6842      	ldr	r2, [r0, #4]
  3091e4:	4293      	cmp	r3, r2
  3091e6:	dd00      	ble.n	3091ea <_ZN13ScriptManager6updateEi+0x2fa>
  3091e8:	e190      	b.n	30950c <_ZN13ScriptManager6updateEi+0x61c>
  3091ea:	59aa      	ldr	r2, [r5, r6]
  3091ec:	6851      	ldr	r1, [r2, #4]
  3091ee:	428b      	cmp	r3, r1
  3091f0:	dc03      	bgt.n	3091fa <_ZN13ScriptManager6updateEi+0x30a>
  3091f2:	7c93      	ldrb	r3, [r2, #18]
  3091f4:	2b00      	cmp	r3, #0
  3091f6:	d100      	bne.n	3091fa <_ZN13ScriptManager6updateEi+0x30a>
  3091f8:	e253      	b.n	3096a2 <_ZN13ScriptManager6updateEi+0x7b2>
  3091fa:	f77f fa0f 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3091fe:	59ab      	ldr	r3, [r5, r6]
  309200:	6842      	ldr	r2, [r0, #4]
  309202:	6819      	ldr	r1, [r3, #0]
  309204:	4291      	cmp	r1, r2
  309206:	dd00      	ble.n	30920a <_ZN13ScriptManager6updateEi+0x31a>
  309208:	e24b      	b.n	3096a2 <_ZN13ScriptManager6updateEi+0x7b2>
  30920a:	7c9b      	ldrb	r3, [r3, #18]
  30920c:	2b00      	cmp	r3, #0
  30920e:	d005      	beq.n	30921c <_ZN13ScriptManager6updateEi+0x32c>
  309210:	f7c4 fda2 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  309214:	6840      	ldr	r0, [r0, #4]
  309216:	f7db fd45 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  30921a:	6060      	str	r0, [r4, #4]
  30921c:	f77f f9fe 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  309220:	2101      	movs	r1, #1
  309222:	f7c0 fe7f 	bl	2c9f24 <_ZN18WantedLevelManager17setWantedLevelMinEi>
  309226:	59ab      	ldr	r3, [r5, r6]
  309228:	68da      	ldr	r2, [r3, #12]
  30922a:	609a      	str	r2, [r3, #8]
  30922c:	59ae      	ldr	r6, [r5, r6]
  30922e:	2300      	movs	r3, #0
  309230:	74b3      	strb	r3, [r6, #18]
  309232:	f77f f9f3 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  309236:	6843      	ldr	r3, [r0, #4]
  309238:	6073      	str	r3, [r6, #4]
  30923a:	e686      	b.n	308f4a <_ZN13ScriptManager6updateEi+0x5a>
  30923c:	46c0      	nop			(mov r8, r8)
  30923e:	46c0      	nop			(mov r8, r8)
  309240:	00000000 	.word	0x00000000
  309244:	00000000 	.word	0x00000000
  309248:	0036ac80 	.word	0x0036ac80
  30924c:	00002844 	.word	0x00002844
  309250:	0000103c 	.word	0x0000103c
  309254:	00000b18 	.word	0x00000b18
  309258:	00002568 	.word	0x00002568
  30925c:	00002b3c 	.word	0x00002b3c
  309260:	00000950 	.word	0x00000950
  309264:	004322e0 	.word	0x004322e0
  309268:	00000554 	.word	0x00000554
  30926c:	00002948 	.word	0x00002948
  309270:	6a60      	ldr	r0, [r4, #36]
  309272:	4649      	mov	r1, r9
  309274:	6803      	ldr	r3, [r0, #0]
  309276:	681b      	ldr	r3, [r3, #0]
  309278:	4798      	blx	r3
  30927a:	e6bb      	b.n	308ff4 <_ZN13ScriptManager6updateEi+0x104>
  30927c:	9a02      	ldr	r2, [sp, #8]
  30927e:	1c20      	adds	r0, r4, #0
  309280:	2182      	movs	r1, #130
  309282:	58ab      	ldr	r3, [r5, r2]
  309284:	681b      	ldr	r3, [r3, #0]
  309286:	4698      	mov	r8, r3
  309288:	f7fe fb34 	bl	3078f4 <_ZN13ScriptManager20rewindRunningScriptsEi>
  30928c:	4bdd      	ldr	r3, [pc, #884]	(309604 <_ZN13ScriptManager6updateEi+0x714>)
  30928e:	58eb      	ldr	r3, [r5, r3]
  309290:	681b      	ldr	r3, [r3, #0]
  309292:	4598      	cmp	r8, r3
  309294:	d006      	beq.n	3092a4 <_ZN13ScriptManager6updateEi+0x3b4>
  309296:	4640      	mov	r0, r8
  309298:	f01f fcb4 	bl	328c04 <_ZN6Player12switchPlayerEPS_>
  30929c:	6831      	ldr	r1, [r6, #0]
  30929e:	1c20      	adds	r0, r4, #0
  3092a0:	f7ff fd9c 	bl	308ddc <_ZN13ScriptManager17handleMissionFailEi>
  3092a4:	59eb      	ldr	r3, [r5, r7]
  3092a6:	2200      	movs	r2, #0
  3092a8:	601a      	str	r2, [r3, #0]
  3092aa:	f7c4 fd55 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  3092ae:	4649      	mov	r1, r9
  3092b0:	6840      	ldr	r0, [r0, #4]
  3092b2:	f7db fe51 	bl	2e4f58 <_ZN7Mission6updateEi>
  3092b6:	23be      	movs	r3, #190
  3092b8:	009b      	lsls	r3, r3, #2
  3092ba:	58e2      	ldr	r2, [r4, r3]
  3092bc:	2a00      	cmp	r2, #0
  3092be:	dc00      	bgt.n	3092c2 <_ZN13ScriptManager6updateEi+0x3d2>
  3092c0:	e6f2      	b.n	3090a8 <_ZN13ScriptManager6updateEi+0x1b8>
  3092c2:	27ba      	movs	r7, #186
  3092c4:	2600      	movs	r6, #0
  3092c6:	00bf      	lsls	r7, r7, #2
  3092c8:	469a      	mov	sl, r3
  3092ca:	e005      	b.n	3092d8 <_ZN13ScriptManager6updateEi+0x3e8>
  3092cc:	4651      	mov	r1, sl
  3092ce:	5863      	ldr	r3, [r4, r1]
  3092d0:	3601      	adds	r6, #1
  3092d2:	42b3      	cmp	r3, r6
  3092d4:	dc00      	bgt.n	3092d8 <_ZN13ScriptManager6updateEi+0x3e8>
  3092d6:	e6e7      	b.n	3090a8 <_ZN13ScriptManager6updateEi+0x1b8>
  3092d8:	00b3      	lsls	r3, r6, #2
  3092da:	4698      	mov	r8, r3
  3092dc:	59e3      	ldr	r3, [r4, r7]
  3092de:	4641      	mov	r1, r8
  3092e0:	5858      	ldr	r0, [r3, r1]
  3092e2:	f7de fc3d 	bl	2e7b60 <_ZNK6Script8getStateEv>
  3092e6:	2802      	cmp	r0, #2
  3092e8:	d1f0      	bne.n	3092cc <_ZN13ScriptManager6updateEi+0x3dc>
  3092ea:	59e3      	ldr	r3, [r4, r7]
  3092ec:	4642      	mov	r2, r8
  3092ee:	4649      	mov	r1, r9
  3092f0:	5898      	ldr	r0, [r3, r2]
  3092f2:	f7de fd59 	bl	2e7da8 <_ZN6Script6updateEi>
  3092f6:	e7e9      	b.n	3092cc <_ZN13ScriptManager6updateEi+0x3dc>
  3092f8:	23f4      	movs	r3, #244
  3092fa:	005b      	lsls	r3, r3, #1
  3092fc:	4659      	mov	r1, fp
  3092fe:	58cb      	ldr	r3, [r1, r3]
  309300:	6a98      	ldr	r0, [r3, #40]
  309302:	e6f1      	b.n	3090e8 <_ZN13ScriptManager6updateEi+0x1f8>
  309304:	4658      	mov	r0, fp
  309306:	f04b fb37 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  30930a:	2800      	cmp	r0, #0
  30930c:	dd00      	ble.n	309310 <_ZN13ScriptManager6updateEi+0x420>
  30930e:	e6ff      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  309310:	1c20      	adds	r0, r4, #0
  309312:	f7fd fd21 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  309316:	2800      	cmp	r0, #0
  309318:	d000      	beq.n	30931c <_ZN13ScriptManager6updateEi+0x42c>
  30931a:	e6f9      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  30931c:	9803      	ldr	r0, [sp, #12]
  30931e:	f7db fd17 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  309322:	2800      	cmp	r0, #0
  309324:	d000      	beq.n	309328 <_ZN13ScriptManager6updateEi+0x438>
  309326:	e1fb      	b.n	309720 <_ZN13ScriptManager6updateEi+0x830>
  309328:	6b63      	ldr	r3, [r4, #52]
  30932a:	2b00      	cmp	r3, #0
  30932c:	dd00      	ble.n	309330 <_ZN13ScriptManager6updateEi+0x440>
  30932e:	e6ef      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  309330:	4bb5      	ldr	r3, [pc, #724]	(309608 <_ZN13ScriptManager6updateEi+0x718>)
  309332:	58eb      	ldr	r3, [r5, r3]
  309334:	681b      	ldr	r3, [r3, #0]
  309336:	1c18      	adds	r0, r3, #0
  309338:	4698      	mov	r8, r3
  30933a:	f787 f9f9 	bl	290730 <_ZN11CHudManager21isAnyMessageDisplayedEv>
  30933e:	2800      	cmp	r0, #0
  309340:	d000      	beq.n	309344 <_ZN13ScriptManager6updateEi+0x454>
  309342:	e6e5      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  309344:	4bb1      	ldr	r3, [pc, #708]	(30960c <_ZN13ScriptManager6updateEi+0x71c>)
  309346:	58ef      	ldr	r7, [r5, r3]
  309348:	783b      	ldrb	r3, [r7, #0]
  30934a:	2b00      	cmp	r3, #0
  30934c:	d000      	beq.n	309350 <_ZN13ScriptManager6updateEi+0x460>
  30934e:	e6df      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  309350:	4baf      	ldr	r3, [pc, #700]	(309610 <_ZN13ScriptManager6updateEi+0x720>)
  309352:	9902      	ldr	r1, [sp, #8]
  309354:	58eb      	ldr	r3, [r5, r3]
  309356:	681e      	ldr	r6, [r3, #0]
  309358:	586b      	ldr	r3, [r5, r1]
  30935a:	6818      	ldr	r0, [r3, #0]
  30935c:	2390      	movs	r3, #144
  30935e:	6802      	ldr	r2, [r0, #0]
  309360:	58d3      	ldr	r3, [r2, r3]
  309362:	4798      	blx	r3
  309364:	1c01      	adds	r1, r0, #0
  309366:	1c30      	adds	r0, r6, #0
  309368:	f7be fac8 	bl	2c78fc <_ZN13WeaponManager18showWeaponSelectorER11WeaponInfos>
  30936c:	2800      	cmp	r0, #0
  30936e:	d100      	bne.n	309372 <_ZN13ScriptManager6updateEi+0x482>
  309370:	e6ce      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  309372:	f04c fdb3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  309376:	49a7      	ldr	r1, [pc, #668]	(309614 <_ZN13ScriptManager6updateEi+0x724>)
  309378:	4aa7      	ldr	r2, [pc, #668]	(309618 <_ZN13ScriptManager6updateEi+0x728>)
  30937a:	f04b faad 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  30937e:	f04c fdad 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  309382:	f04c f8ab 	bl	3554dc <_ZN11MenuManager12showTutorialEv>
  309386:	4640      	mov	r0, r8
  309388:	2106      	movs	r1, #6
  30938a:	f7ac fc3b 	bl	2b5c04 <_ZN11CHudManager5blinkEi>
  30938e:	2301      	movs	r3, #1
  309390:	703b      	strb	r3, [r7, #0]
  309392:	e6bd      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  309394:	1c20      	adds	r0, r4, #0
  309396:	f7fd fcdf 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  30939a:	2800      	cmp	r0, #0
  30939c:	d000      	beq.n	3093a0 <_ZN13ScriptManager6updateEi+0x4b0>
  30939e:	e68c      	b.n	3090ba <_ZN13ScriptManager6updateEi+0x1ca>
  3093a0:	6c63      	ldr	r3, [r4, #68]
  3093a2:	2b00      	cmp	r3, #0
  3093a4:	dd00      	ble.n	3093a8 <_ZN13ScriptManager6updateEi+0x4b8>
  3093a6:	e68b      	b.n	3090c0 <_ZN13ScriptManager6updateEi+0x1d0>
  3093a8:	1c38      	adds	r0, r7, #0
  3093aa:	f7c3 fdc7 	bl	2ccf3c <_ZN18AchievementManager23popCompletedAchievementEv>
  3093ae:	4f9b      	ldr	r7, [pc, #620]	(30961c <_ZN13ScriptManager6updateEi+0x72c>)
  3093b0:	465a      	mov	r2, fp
  3093b2:	2100      	movs	r1, #0
  3093b4:	19eb      	adds	r3, r5, r7
  3093b6:	62d8      	str	r0, [r3, #44]
  3093b8:	23f6      	movs	r3, #246
  3093ba:	005b      	lsls	r3, r3, #1
  3093bc:	58d3      	ldr	r3, [r2, r3]
  3093be:	4688      	mov	r8, r1
  3093c0:	2b0a      	cmp	r3, #10
  3093c2:	dd04      	ble.n	3093ce <_ZN13ScriptManager6updateEi+0x4de>
  3093c4:	23f4      	movs	r3, #244
  3093c6:	005b      	lsls	r3, r3, #1
  3093c8:	58d3      	ldr	r3, [r2, r3]
  3093ca:	6a9b      	ldr	r3, [r3, #40]
  3093cc:	4698      	mov	r8, r3
  3093ce:	4994      	ldr	r1, [pc, #592]	(309620 <_ZN13ScriptManager6updateEi+0x730>)
  3093d0:	4658      	mov	r0, fp
  3093d2:	19ef      	adds	r7, r5, r7
  3093d4:	1869      	adds	r1, r5, r1
  3093d6:	f04b ffa5 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  3093da:	6af9      	ldr	r1, [r7, #44]
  3093dc:	f050 ffe2 	bl	35a3a4 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE>
  3093e0:	4641      	mov	r1, r8
  3093e2:	680b      	ldr	r3, [r1, #0]
  3093e4:	4640      	mov	r0, r8
  3093e6:	685b      	ldr	r3, [r3, #4]
  3093e8:	4798      	blx	r3
  3093ea:	4642      	mov	r2, r8
  3093ec:	6813      	ldr	r3, [r2, #0]
  3093ee:	4640      	mov	r0, r8
  3093f0:	699b      	ldr	r3, [r3, #24]
  3093f2:	4798      	blx	r3
  3093f4:	f77b fdd2 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3093f8:	2300      	movs	r3, #0
  3093fa:	2169      	movs	r1, #105
  3093fc:	2200      	movs	r2, #0
  3093fe:	9300      	str	r3, [sp, #0]
  309400:	f065 fa94 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  309404:	4b87      	ldr	r3, [pc, #540]	(309624 <_ZN13ScriptManager6updateEi+0x734>)
  309406:	4658      	mov	r0, fp
  309408:	6463      	str	r3, [r4, #68]
  30940a:	f04b fa37 	bl	35487c <_ZN11MenuManager21resetWidgetVisibilityEv>
  30940e:	e654      	b.n	3090ba <_ZN13ScriptManager6updateEi+0x1ca>
  309410:	0499      	lsls	r1, r3, #18
  309412:	d500      	bpl.n	309416 <_ZN13ScriptManager6updateEi+0x526>
  309414:	e601      	b.n	30901a <_ZN13ScriptManager6updateEi+0x12a>
  309416:	1d10      	adds	r0, r2, #4
  309418:	6852      	ldr	r2, [r2, #4]
  30941a:	23ba      	movs	r3, #186
  30941c:	005b      	lsls	r3, r3, #1
  30941e:	58d3      	ldr	r3, [r2, r3]
  309420:	4798      	blx	r3
  309422:	2800      	cmp	r0, #0
  309424:	d000      	beq.n	309428 <_ZN13ScriptManager6updateEi+0x538>
  309426:	e5f8      	b.n	30901a <_ZN13ScriptManager6updateEi+0x12a>
  309428:	6832      	ldr	r2, [r6, #0]
  30942a:	2305      	movs	r3, #5
  30942c:	4313      	orrs	r3, r2
  30942e:	6033      	str	r3, [r6, #0]
  309430:	e607      	b.n	309042 <_ZN13ScriptManager6updateEi+0x152>
  309432:	4f7a      	ldr	r7, [pc, #488]	(30961c <_ZN13ScriptManager6updateEi+0x72c>)
  309434:	19eb      	adds	r3, r5, r7
  309436:	6ad9      	ldr	r1, [r3, #44]
  309438:	2900      	cmp	r1, #0
  30943a:	d100      	bne.n	30943e <_ZN13ScriptManager6updateEi+0x54e>
  30943c:	e65f      	b.n	3090fe <_ZN13ScriptManager6updateEi+0x20e>
  30943e:	59ab      	ldr	r3, [r5, r6]
  309440:	6818      	ldr	r0, [r3, #0]
  309442:	f7c3 fd93 	bl	2ccf6c <_ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE>
  309446:	e65a      	b.n	3090fe <_ZN13ScriptManager6updateEi+0x20e>
  309448:	9a02      	ldr	r2, [sp, #8]
  30944a:	58ab      	ldr	r3, [r5, r2]
  30944c:	6818      	ldr	r0, [r3, #0]
  30944e:	6803      	ldr	r3, [r0, #0]
  309450:	695b      	ldr	r3, [r3, #20]
  309452:	4798      	blx	r3
  309454:	2800      	cmp	r0, #0
  309456:	d000      	beq.n	30945a <_ZN13ScriptManager6updateEi+0x56a>
  309458:	e096      	b.n	309588 <_ZN13ScriptManager6updateEi+0x698>
  30945a:	6be1      	ldr	r1, [r4, #60]
  30945c:	6a60      	ldr	r0, [r4, #36]
  30945e:	2200      	movs	r2, #0
  309460:	f059 fe58 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  309464:	4648      	mov	r0, r9
  309466:	f775 ec94 	blx	27ed90 <_stack+0x1fed90>
  30946a:	6a66      	ldr	r6, [r4, #36]
  30946c:	1c01      	adds	r1, r0, #0
  30946e:	1c30      	adds	r0, r6, #0
  309470:	f059 fe66 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  309474:	2800      	cmp	r0, #0
  309476:	d000      	beq.n	30947a <_ZN13ScriptManager6updateEi+0x58a>
  309478:	e081      	b.n	30957e <_ZN13ScriptManager6updateEi+0x68e>
  30947a:	9902      	ldr	r1, [sp, #8]
  30947c:	586b      	ldr	r3, [r5, r1]
  30947e:	6818      	ldr	r0, [r3, #0]
  309480:	6803      	ldr	r3, [r0, #0]
  309482:	6c5b      	ldr	r3, [r3, #68]
  309484:	4798      	blx	r3
  309486:	2800      	cmp	r0, #0
  309488:	d100      	bne.n	30948c <_ZN13ScriptManager6updateEi+0x59c>
  30948a:	e5a8      	b.n	308fde <_ZN13ScriptManager6updateEi+0xee>
  30948c:	4b5e      	ldr	r3, [pc, #376]	(309608 <_ZN13ScriptManager6updateEi+0x718>)
  30948e:	58eb      	ldr	r3, [r5, r3]
  309490:	681b      	ldr	r3, [r3, #0]
  309492:	6f5a      	ldr	r2, [r3, #116]
  309494:	2360      	movs	r3, #96
  309496:	5cd3      	ldrb	r3, [r2, r3]
  309498:	2b00      	cmp	r3, #0
  30949a:	d100      	bne.n	30949e <_ZN13ScriptManager6updateEi+0x5ae>
  30949c:	e59f      	b.n	308fde <_ZN13ScriptManager6updateEi+0xee>
  30949e:	f77b fd7d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3094a2:	f065 fa9f 	bl	36e9e4 <_ZN12SoundManager9stopRadioEv>
  3094a6:	6a66      	ldr	r6, [r4, #36]
  3094a8:	e59a      	b.n	308fe0 <_ZN13ScriptManager6updateEi+0xf0>
  3094aa:	6ba1      	ldr	r1, [r4, #56]
  3094ac:	6a60      	ldr	r0, [r4, #36]
  3094ae:	2200      	movs	r2, #0
  3094b0:	f059 fe30 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  3094b4:	4648      	mov	r0, r9
  3094b6:	f775 ec6c 	blx	27ed90 <_stack+0x1fed90>
  3094ba:	6a66      	ldr	r6, [r4, #36]
  3094bc:	1c01      	adds	r1, r0, #0
  3094be:	1c30      	adds	r0, r6, #0
  3094c0:	f059 fe3e 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  3094c4:	2800      	cmp	r0, #0
  3094c6:	d16a      	bne.n	30959e <_ZN13ScriptManager6updateEi+0x6ae>
  3094c8:	9a02      	ldr	r2, [sp, #8]
  3094ca:	58ae      	ldr	r6, [r5, r2]
  3094cc:	6830      	ldr	r0, [r6, #0]
  3094ce:	6803      	ldr	r3, [r0, #0]
  3094d0:	6c5b      	ldr	r3, [r3, #68]
  3094d2:	4798      	blx	r3
  3094d4:	2800      	cmp	r0, #0
  3094d6:	d100      	bne.n	3094da <_ZN13ScriptManager6updateEi+0x5ea>
  3094d8:	e581      	b.n	308fde <_ZN13ScriptManager6updateEi+0xee>
  3094da:	4b4b      	ldr	r3, [pc, #300]	(309608 <_ZN13ScriptManager6updateEi+0x718>)
  3094dc:	58eb      	ldr	r3, [r5, r3]
  3094de:	681b      	ldr	r3, [r3, #0]
  3094e0:	6f5a      	ldr	r2, [r3, #116]
  3094e2:	2360      	movs	r3, #96
  3094e4:	5cd3      	ldrb	r3, [r2, r3]
  3094e6:	2b00      	cmp	r3, #0
  3094e8:	d100      	bne.n	3094ec <_ZN13ScriptManager6updateEi+0x5fc>
  3094ea:	e578      	b.n	308fde <_ZN13ScriptManager6updateEi+0xee>
  3094ec:	f77b fd56 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3094f0:	2101      	movs	r1, #1
  3094f2:	4249      	negs	r1, r1
  3094f4:	f065 fd7a 	bl	36efec <_ZN12SoundManager9playRadioEi>
  3094f8:	6830      	ldr	r0, [r6, #0]
  3094fa:	6803      	ldr	r3, [r0, #0]
  3094fc:	6c5b      	ldr	r3, [r3, #68]
  3094fe:	4798      	blx	r3
  309500:	4b49      	ldr	r3, [pc, #292]	(309628 <_ZN13ScriptManager6updateEi+0x738>)
  309502:	2201      	movs	r2, #1
  309504:	58eb      	ldr	r3, [r5, r3]
  309506:	701a      	strb	r2, [r3, #0]
  309508:	6a66      	ldr	r6, [r4, #36]
  30950a:	e569      	b.n	308fe0 <_ZN13ScriptManager6updateEi+0xf0>
  30950c:	7c3a      	ldrb	r2, [r7, #16]
  30950e:	2a00      	cmp	r2, #0
  309510:	d000      	beq.n	309514 <_ZN13ScriptManager6updateEi+0x624>
  309512:	e66a      	b.n	3091ea <_ZN13ScriptManager6updateEi+0x2fa>
  309514:	2301      	movs	r3, #1
  309516:	743b      	strb	r3, [r7, #16]
  309518:	f7c4 fc1e 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  30951c:	6840      	ldr	r0, [r0, #4]
  30951e:	f7db fbc1 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  309522:	6060      	str	r0, [r4, #4]
  309524:	f7c4 fc18 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  309528:	4940      	ldr	r1, [pc, #256]	(30962c <_ZN13ScriptManager6updateEi+0x73c>)
  30952a:	2200      	movs	r2, #0
  30952c:	f7c4 fd30 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  309530:	f7ff fc2a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  309534:	f7fe faba 	bl	307aac <_ZN13ScriptManager14suspendScriptsEv>
  309538:	e678      	b.n	30922c <_ZN13ScriptManager6updateEi+0x33c>
  30953a:	4648      	mov	r0, r9
  30953c:	f775 ec28 	blx	27ed90 <_stack+0x1fed90>
  309540:	6aa6      	ldr	r6, [r4, #40]
  309542:	1c01      	adds	r1, r0, #0
  309544:	1c30      	adds	r0, r6, #0
  309546:	f059 fdfb 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  30954a:	2800      	cmp	r0, #0
  30954c:	d140      	bne.n	3095d0 <_ZN13ScriptManager6updateEi+0x6e0>
  30954e:	6aa0      	ldr	r0, [r4, #40]
  309550:	4649      	mov	r1, r9
  309552:	6803      	ldr	r3, [r0, #0]
  309554:	681b      	ldr	r3, [r3, #0]
  309556:	4798      	blx	r3
  309558:	e51d      	b.n	308f96 <_ZN13ScriptManager6updateEi+0xa6>
  30955a:	9803      	ldr	r0, [sp, #12]
  30955c:	f7db fbf8 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  309560:	2804      	cmp	r0, #4
  309562:	d100      	bne.n	309566 <_ZN13ScriptManager6updateEi+0x676>
  309564:	e0c1      	b.n	3096ea <_ZN13ScriptManager6updateEi+0x7fa>
  309566:	9803      	ldr	r0, [sp, #12]
  309568:	f7db fbf2 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  30956c:	2804      	cmp	r0, #4
  30956e:	d100      	bne.n	309572 <_ZN13ScriptManager6updateEi+0x682>
  309570:	e0dd      	b.n	30972e <_ZN13ScriptManager6updateEi+0x83e>
  309572:	59eb      	ldr	r3, [r5, r7]
  309574:	681b      	ldr	r3, [r3, #0]
  309576:	2b00      	cmp	r3, #0
  309578:	d100      	bne.n	30957c <_ZN13ScriptManager6updateEi+0x68c>
  30957a:	e696      	b.n	3092aa <_ZN13ScriptManager6updateEi+0x3ba>
  30957c:	e561      	b.n	309042 <_ZN13ScriptManager6updateEi+0x152>
  30957e:	1c20      	adds	r0, r4, #0
  309580:	2102      	movs	r1, #2
  309582:	f7fe fb6d 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  309586:	e778      	b.n	30947a <_ZN13ScriptManager6updateEi+0x58a>
  309588:	f778 ff3e 	bl	282408 <_ZN11Application11GetInstanceEv>
  30958c:	4b28      	ldr	r3, [pc, #160]	(309630 <_ZN13ScriptManager6updateEi+0x740>)
  30958e:	2201      	movs	r2, #1
  309590:	58c0      	ldr	r0, [r0, r3]
  309592:	4b28      	ldr	r3, [pc, #160]	(309634 <_ZN13ScriptManager6updateEi+0x744>)
  309594:	58eb      	ldr	r3, [r5, r3]
  309596:	7819      	ldrb	r1, [r3, #0]
  309598:	f7b7 fe6c 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  30959c:	e75d      	b.n	30945a <_ZN13ScriptManager6updateEi+0x56a>
  30959e:	1c20      	adds	r0, r4, #0
  3095a0:	2100      	movs	r1, #0
  3095a2:	f7fe fb5d 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  3095a6:	1c20      	adds	r0, r4, #0
  3095a8:	f7fd fc36 	bl	306e18 <_ZN13ScriptManager21clearRandomAnimationsEv>
  3095ac:	2001      	movs	r0, #1
  3095ae:	f022 fd65 	bl	32c07c <_ZN9SpawnZone12EnableSpawnsEb>
  3095b2:	e789      	b.n	3094c8 <_ZN13ScriptManager6updateEi+0x5d8>
  3095b4:	2201      	movs	r2, #1
  3095b6:	54e2      	strb	r2, [r4, r3]
  3095b8:	f7ff fbe6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3095bc:	23ca      	movs	r3, #202
  3095be:	009b      	lsls	r3, r3, #2
  3095c0:	58e1      	ldr	r1, [r4, r3]
  3095c2:	f7ff fc71 	bl	308ea8 <_ZN13ScriptManager15returnToVehicleER7Vehicle>
  3095c6:	f7ff fbdf 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3095ca:	f7fe fa6f 	bl	307aac <_ZN13ScriptManager14suspendScriptsEv>
  3095ce:	e5f9      	b.n	3091c4 <_ZN13ScriptManager6updateEi+0x2d4>
  3095d0:	4658      	mov	r0, fp
  3095d2:	2100      	movs	r1, #0
  3095d4:	f04b f9e4 	bl	3549a0 <_ZNK11MenuManager9getTextIdENS_5eTextE>
  3095d8:	3001      	adds	r0, #1
  3095da:	d000      	beq.n	3095de <_ZN13ScriptManager6updateEi+0x6ee>
  3095dc:	e4db      	b.n	308f96 <_ZN13ScriptManager6updateEi+0xa6>
  3095de:	9902      	ldr	r1, [sp, #8]
  3095e0:	586b      	ldr	r3, [r5, r1]
  3095e2:	6818      	ldr	r0, [r3, #0]
  3095e4:	6803      	ldr	r3, [r0, #0]
  3095e6:	6c5b      	ldr	r3, [r3, #68]
  3095e8:	4798      	blx	r3
  3095ea:	2800      	cmp	r0, #0
  3095ec:	d100      	bne.n	3095f0 <_ZN13ScriptManager6updateEi+0x700>
  3095ee:	e4d2      	b.n	308f96 <_ZN13ScriptManager6updateEi+0xa6>
  3095f0:	23e6      	movs	r3, #230
  3095f2:	005b      	lsls	r3, r3, #1
  3095f4:	58c2      	ldr	r2, [r0, r3]
  3095f6:	2100      	movs	r1, #0
  3095f8:	4658      	mov	r0, fp
  3095fa:	2300      	movs	r3, #0
  3095fc:	f04b fe3a 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  309600:	e4c9      	b.n	308f96 <_ZN13ScriptManager6updateEi+0xa6>
  309602:	46c0      	nop			(mov r8, r8)
  309604:	000032cc 	.word	0x000032cc
  309608:	000034a4 	.word	0x000034a4
  30960c:	0000294c 	.word	0x0000294c
  309610:	00001224 	.word	0x00001224
  309614:	0000308b 	.word	0x0000308b
  309618:	0000308c 	.word	0x0000308c
  30961c:	004322e0 	.word	0x004322e0
  309620:	fff48ea0 	.word	0xfff48ea0
  309624:	00001388 	.word	0x00001388
  309628:	000004dc 	.word	0x000004dc
  30962c:	00003019 	.word	0x00003019
  309630:	000179e4 	.word	0x000179e4
  309634:	000010c8 	.word	0x000010c8
  309638:	6838      	ldr	r0, [r7, #0]
  30963a:	23b1      	movs	r3, #177
  30963c:	00db      	lsls	r3, r3, #3
  30963e:	58c3      	ldr	r3, [r0, r3]
  309640:	0059      	lsls	r1, r3, #1
  309642:	d500      	bpl.n	309646 <_ZN13ScriptManager6updateEi+0x756>
  309644:	e47b      	b.n	308f3e <_ZN13ScriptManager6updateEi+0x4e>
  309646:	6803      	ldr	r3, [r0, #0]
  309648:	216c      	movs	r1, #108
  30964a:	6adb      	ldr	r3, [r3, #44]
  30964c:	4798      	blx	r3
  30964e:	2800      	cmp	r0, #0
  309650:	d000      	beq.n	309654 <_ZN13ScriptManager6updateEi+0x764>
  309652:	e474      	b.n	308f3e <_ZN13ScriptManager6updateEi+0x4e>
  309654:	6838      	ldr	r0, [r7, #0]
  309656:	216b      	movs	r1, #107
  309658:	6803      	ldr	r3, [r0, #0]
  30965a:	6adb      	ldr	r3, [r3, #44]
  30965c:	4798      	blx	r3
  30965e:	4680      	mov	r8, r0
  309660:	2800      	cmp	r0, #0
  309662:	d000      	beq.n	309666 <_ZN13ScriptManager6updateEi+0x776>
  309664:	e46b      	b.n	308f3e <_ZN13ScriptManager6updateEi+0x4e>
  309666:	27cb      	movs	r7, #203
  309668:	00bf      	lsls	r7, r7, #2
  30966a:	5de3      	ldrb	r3, [r4, r7]
  30966c:	2b00      	cmp	r3, #0
  30966e:	d100      	bne.n	309672 <_ZN13ScriptManager6updateEi+0x782>
  309670:	e5ae      	b.n	3091d0 <_ZN13ScriptManager6updateEi+0x2e0>
  309672:	f7ff fb89 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  309676:	59a1      	ldr	r1, [r4, r6]
  309678:	f7ff fbfe 	bl	308e78 <_ZN13ScriptManager17returnedToVehicleER7Vehicle>
  30967c:	f7ff fb84 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  309680:	f7fe f912 	bl	3078a8 <_ZN13ScriptManager13resumeScriptsEv>
  309684:	4642      	mov	r2, r8
  309686:	55e2      	strb	r2, [r4, r7]
  309688:	e5a2      	b.n	3091d0 <_ZN13ScriptManager6updateEi+0x2e0>
  30968a:	1c20      	adds	r0, r4, #0
  30968c:	2105      	movs	r1, #5
  30968e:	f7fe fae7 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  309692:	6a66      	ldr	r6, [r4, #36]
  309694:	e4a4      	b.n	308fe0 <_ZN13ScriptManager6updateEi+0xf0>
  309696:	1c20      	adds	r0, r4, #0
  309698:	2100      	movs	r1, #0
  30969a:	f7fe fae1 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  30969e:	6a66      	ldr	r6, [r4, #36]
  3096a0:	e49e      	b.n	308fe0 <_ZN13ScriptManager6updateEi+0xf0>
  3096a2:	59af      	ldr	r7, [r5, r6]
  3096a4:	68bb      	ldr	r3, [r7, #8]
  3096a6:	2b00      	cmp	r3, #0
  3096a8:	dc00      	bgt.n	3096ac <_ZN13ScriptManager6updateEi+0x7bc>
  3096aa:	e5bf      	b.n	30922c <_ZN13ScriptManager6updateEi+0x33c>
  3096ac:	68fa      	ldr	r2, [r7, #12]
  3096ae:	4293      	cmp	r3, r2
  3096b0:	d028      	beq.n	309704 <_ZN13ScriptManager6updateEi+0x814>
  3096b2:	59aa      	ldr	r2, [r5, r6]
  3096b4:	4649      	mov	r1, r9
  3096b6:	1a5b      	subs	r3, r3, r1
  3096b8:	6093      	str	r3, [r2, #8]
  3096ba:	2b00      	cmp	r3, #0
  3096bc:	dd00      	ble.n	3096c0 <_ZN13ScriptManager6updateEi+0x7d0>
  3096be:	e5b5      	b.n	30922c <_ZN13ScriptManager6updateEi+0x33c>
  3096c0:	f77e ffac 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3096c4:	2100      	movs	r1, #0
  3096c6:	f7c0 fc2d 	bl	2c9f24 <_ZN18WantedLevelManager17setWantedLevelMinEi>
  3096ca:	e5af      	b.n	30922c <_ZN13ScriptManager6updateEi+0x33c>
  3096cc:	f778 fe9c 	bl	282408 <_ZN11Application11GetInstanceEv>
  3096d0:	4b1d      	ldr	r3, [pc, #116]	(309748 <_ZN13ScriptManager6updateEi+0x858>)
  3096d2:	2100      	movs	r1, #0
  3096d4:	2201      	movs	r2, #1
  3096d6:	58c0      	ldr	r0, [r0, r3]
  3096d8:	f7b7 fdcc 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  3096dc:	e4db      	b.n	309096 <_ZN13ScriptManager6updateEi+0x1a6>
  3096de:	59eb      	ldr	r3, [r5, r7]
  3096e0:	2201      	movs	r2, #1
  3096e2:	6819      	ldr	r1, [r3, #0]
  3096e4:	430a      	orrs	r2, r1
  3096e6:	601a      	str	r2, [r3, #0]
  3096e8:	e4ab      	b.n	309042 <_ZN13ScriptManager6updateEi+0x152>
  3096ea:	f7c4 fb35 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  3096ee:	f7c4 fb8b 	bl	2cde08 <_ZN12StoryManager13protectFailedEv>
  3096f2:	2800      	cmp	r0, #0
  3096f4:	d100      	bne.n	3096f8 <_ZN13ScriptManager6updateEi+0x808>
  3096f6:	e736      	b.n	309566 <_ZN13ScriptManager6updateEi+0x676>
  3096f8:	59eb      	ldr	r3, [r5, r7]
  3096fa:	2208      	movs	r2, #8
  3096fc:	6819      	ldr	r1, [r3, #0]
  3096fe:	430a      	orrs	r2, r1
  309700:	601a      	str	r2, [r3, #0]
  309702:	e49e      	b.n	309042 <_ZN13ScriptManager6updateEi+0x152>
  309704:	f7c4 fb28 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  309708:	6861      	ldr	r1, [r4, #4]
  30970a:	2200      	movs	r2, #0
  30970c:	f7c4 fc40 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  309710:	2300      	movs	r3, #0
  309712:	743b      	strb	r3, [r7, #16]
  309714:	f7ff fb38 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  309718:	f7fe f8c6 	bl	3078a8 <_ZN13ScriptManager13resumeScriptsEv>
  30971c:	68bb      	ldr	r3, [r7, #8]
  30971e:	e7c8      	b.n	3096b2 <_ZN13ScriptManager6updateEi+0x7c2>
  309720:	9803      	ldr	r0, [sp, #12]
  309722:	f7db fb15 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  309726:	2804      	cmp	r0, #4
  309728:	d000      	beq.n	30972c <_ZN13ScriptManager6updateEi+0x83c>
  30972a:	e4f1      	b.n	309110 <_ZN13ScriptManager6updateEi+0x220>
  30972c:	e5fc      	b.n	309328 <_ZN13ScriptManager6updateEi+0x438>
  30972e:	f7c4 fb13 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  309732:	f7c4 fb37 	bl	2cdda4 <_ZNK12StoryManager10isDetectedEv>
  309736:	2800      	cmp	r0, #0
  309738:	d100      	bne.n	30973c <_ZN13ScriptManager6updateEi+0x84c>
  30973a:	e71a      	b.n	309572 <_ZN13ScriptManager6updateEi+0x682>
  30973c:	59eb      	ldr	r3, [r5, r7]
  30973e:	2210      	movs	r2, #16
  309740:	6819      	ldr	r1, [r3, #0]
  309742:	430a      	orrs	r2, r1
  309744:	601a      	str	r2, [r3, #0]
  309746:	e47c      	b.n	309042 <_ZN13ScriptManager6updateEi+0x152>
  309748:	000179e4 	.word	0x000179e4
