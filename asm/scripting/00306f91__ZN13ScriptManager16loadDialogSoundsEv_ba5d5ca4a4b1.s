/* _ZN13ScriptManager16loadDialogSoundsEv
 * ScriptManager::loadDialogSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58593
 * Address: 0x00306f91  Size: 0x1cc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58593
 * Status: analysis listing
 */

00306f90 <_ZN13ScriptManager16loadDialogSoundsEv>:
  306f90:	b5f0      	push	{r4, r5, r6, r7, lr}
  306f92:	465f      	mov	r7, fp
  306f94:	4656      	mov	r6, sl
  306f96:	464d      	mov	r5, r9
  306f98:	4644      	mov	r4, r8
  306f9a:	b4f0      	push	{r4, r5, r6, r7}
  306f9c:	4967      	ldr	r1, [pc, #412]	(30713c <_ZN13ScriptManager16loadDialogSoundsEv+0x1ac>)
  306f9e:	4a68      	ldr	r2, [pc, #416]	(307140 <_ZN13ScriptManager16loadDialogSoundsEv+0x1b0>)
  306fa0:	1c04      	adds	r4, r0, #0
  306fa2:	4689      	mov	r9, r1
  306fa4:	44f9      	add	r9, pc
  306fa6:	4649      	mov	r1, r9
  306fa8:	588b      	ldr	r3, [r1, r2]
  306faa:	b085      	sub	sp, #20
  306fac:	9201      	str	r2, [sp, #4]
  306fae:	6818      	ldr	r0, [r3, #0]
  306fb0:	4964      	ldr	r1, [pc, #400]	(307144 <_ZN13ScriptManager16loadDialogSoundsEv+0x1b4>)
  306fb2:	af02      	add	r7, sp, #8
  306fb4:	6803      	ldr	r3, [r0, #0]
  306fb6:	4449      	add	r1, r9
  306fb8:	69db      	ldr	r3, [r3, #28]
  306fba:	4798      	blx	r3
  306fbc:	22c4      	movs	r2, #196
  306fbe:	0092      	lsls	r2, r2, #2
  306fc0:	18a5      	adds	r5, r4, r2
  306fc2:	1c29      	adds	r1, r5, #0
  306fc4:	9003      	str	r0, [sp, #12]
  306fc6:	f7c2 f84b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  306fca:	2301      	movs	r3, #1
  306fcc:	9302      	str	r3, [sp, #8]
  306fce:	783b      	ldrb	r3, [r7, #0]
  306fd0:	2b00      	cmp	r3, #0
  306fd2:	d10f      	bne.n	306ff4 <_ZN13ScriptManager16loadDialogSoundsEv+0x64>
  306fd4:	495c      	ldr	r1, [pc, #368]	(307148 <_ZN13ScriptManager16loadDialogSoundsEv+0x1b8>)
  306fd6:	1863      	adds	r3, r4, r1
  306fd8:	7819      	ldrb	r1, [r3, #0]
  306fda:	782a      	ldrb	r2, [r5, #0]
  306fdc:	404a      	eors	r2, r1
  306fde:	702a      	strb	r2, [r5, #0]
  306fe0:	7819      	ldrb	r1, [r3, #0]
  306fe2:	404a      	eors	r2, r1
  306fe4:	701a      	strb	r2, [r3, #0]
  306fe6:	7829      	ldrb	r1, [r5, #0]
  306fe8:	3b01      	subs	r3, #1
  306fea:	404a      	eors	r2, r1
  306fec:	702a      	strb	r2, [r5, #0]
  306fee:	3501      	adds	r5, #1
  306ff0:	429d      	cmp	r5, r3
  306ff2:	d3f1      	bcc.n	306fd8 <_ZN13ScriptManager16loadDialogSoundsEv+0x48>
  306ff4:	26c4      	movs	r6, #196
  306ff6:	00b6      	lsls	r6, r6, #2
  306ff8:	59a0      	ldr	r0, [r4, r6]
  306ffa:	2800      	cmp	r0, #0
  306ffc:	d165      	bne.n	3070ca <_ZN13ScriptManager16loadDialogSoundsEv+0x13a>
  306ffe:	21c2      	movs	r1, #194
  307000:	0089      	lsls	r1, r1, #2
  307002:	1865      	adds	r5, r4, r1
  307004:	9803      	ldr	r0, [sp, #12]
  307006:	1c29      	adds	r1, r5, #0
  307008:	f7c2 f82a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30700c:	2301      	movs	r3, #1
  30700e:	9302      	str	r3, [sp, #8]
  307010:	783b      	ldrb	r3, [r7, #0]
  307012:	2b00      	cmp	r3, #0
  307014:	d10f      	bne.n	307036 <_ZN13ScriptManager16loadDialogSoundsEv+0xa6>
  307016:	4a4d      	ldr	r2, [pc, #308]	(30714c <_ZN13ScriptManager16loadDialogSoundsEv+0x1bc>)
  307018:	18a3      	adds	r3, r4, r2
  30701a:	7819      	ldrb	r1, [r3, #0]
  30701c:	782a      	ldrb	r2, [r5, #0]
  30701e:	404a      	eors	r2, r1
  307020:	702a      	strb	r2, [r5, #0]
  307022:	7819      	ldrb	r1, [r3, #0]
  307024:	404a      	eors	r2, r1
  307026:	701a      	strb	r2, [r3, #0]
  307028:	7829      	ldrb	r1, [r5, #0]
  30702a:	3b01      	subs	r3, #1
  30702c:	404a      	eors	r2, r1
  30702e:	702a      	strb	r2, [r5, #0]
  307030:	3501      	adds	r5, #1
  307032:	429d      	cmp	r5, r3
  307034:	d3f1      	bcc.n	30701a <_ZN13ScriptManager16loadDialogSoundsEv+0x8a>
  307036:	26c2      	movs	r6, #194
  307038:	00b6      	lsls	r6, r6, #2
  30703a:	59a0      	ldr	r0, [r4, r6]
  30703c:	2800      	cmp	r0, #0
  30703e:	d10e      	bne.n	30705e <_ZN13ScriptManager16loadDialogSoundsEv+0xce>
  307040:	9a01      	ldr	r2, [sp, #4]
  307042:	4649      	mov	r1, r9
  307044:	588b      	ldr	r3, [r1, r2]
  307046:	a903      	add	r1, sp, #12
  307048:	6818      	ldr	r0, [r3, #0]
  30704a:	6803      	ldr	r3, [r0, #0]
  30704c:	695b      	ldr	r3, [r3, #20]
  30704e:	4798      	blx	r3
  307050:	b005      	add	sp, #20
  307052:	bc3c      	pop	{r2, r3, r4, r5}
  307054:	4690      	mov	r8, r2
  307056:	4699      	mov	r9, r3
  307058:	46a2      	mov	sl, r4
  30705a:	46ab      	mov	fp, r5
  30705c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30705e:	493c      	ldr	r1, [pc, #240]	(307150 <_ZN13ScriptManager16loadDialogSoundsEv+0x1c0>)
  307060:	4a3c      	ldr	r2, [pc, #240]	(307154 <_ZN13ScriptManager16loadDialogSoundsEv+0x1c4>)
  307062:	2302      	movs	r3, #2
  307064:	0080      	lsls	r0, r0, #2
  307066:	4449      	add	r1, r9
  307068:	f77a fa5a 	bl	281520 <_Z11CustomAllocjPKcii>
  30706c:	59a2      	ldr	r2, [r4, r6]
  30706e:	23c3      	movs	r3, #195
  307070:	009b      	lsls	r3, r3, #2
  307072:	50e0      	str	r0, [r4, r3]
  307074:	2a00      	cmp	r2, #0
  307076:	dde3      	ble.n	307040 <_ZN13ScriptManager16loadDialogSoundsEv+0xb0>
  307078:	469a      	mov	sl, r3
  30707a:	2301      	movs	r3, #1
  30707c:	2500      	movs	r5, #0
  30707e:	469b      	mov	fp, r3
  307080:	46b0      	mov	r8, r6
  307082:	00ae      	lsls	r6, r5, #2
  307084:	1981      	adds	r1, r0, r6
  307086:	9803      	ldr	r0, [sp, #12]
  307088:	f7c1 ffea 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30708c:	465b      	mov	r3, fp
  30708e:	9302      	str	r3, [sp, #8]
  307090:	783b      	ldrb	r3, [r7, #0]
  307092:	4651      	mov	r1, sl
  307094:	5862      	ldr	r2, [r4, r1]
  307096:	2b00      	cmp	r3, #0
  307098:	d10f      	bne.n	3070ba <_ZN13ScriptManager16loadDialogSoundsEv+0x12a>
  30709a:	1996      	adds	r6, r2, r6
  30709c:	1cf3      	adds	r3, r6, #3
  30709e:	7819      	ldrb	r1, [r3, #0]
  3070a0:	7832      	ldrb	r2, [r6, #0]
  3070a2:	404a      	eors	r2, r1
  3070a4:	7032      	strb	r2, [r6, #0]
  3070a6:	7819      	ldrb	r1, [r3, #0]
  3070a8:	404a      	eors	r2, r1
  3070aa:	701a      	strb	r2, [r3, #0]
  3070ac:	7831      	ldrb	r1, [r6, #0]
  3070ae:	3b01      	subs	r3, #1
  3070b0:	404a      	eors	r2, r1
  3070b2:	7032      	strb	r2, [r6, #0]
  3070b4:	3601      	adds	r6, #1
  3070b6:	429e      	cmp	r6, r3
  3070b8:	d3f1      	bcc.n	30709e <_ZN13ScriptManager16loadDialogSoundsEv+0x10e>
  3070ba:	4641      	mov	r1, r8
  3070bc:	5863      	ldr	r3, [r4, r1]
  3070be:	3501      	adds	r5, #1
  3070c0:	42ab      	cmp	r3, r5
  3070c2:	ddbd      	ble.n	307040 <_ZN13ScriptManager16loadDialogSoundsEv+0xb0>
  3070c4:	4652      	mov	r2, sl
  3070c6:	58a0      	ldr	r0, [r4, r2]
  3070c8:	e7db      	b.n	307082 <_ZN13ScriptManager16loadDialogSoundsEv+0xf2>
  3070ca:	4921      	ldr	r1, [pc, #132]	(307150 <_ZN13ScriptManager16loadDialogSoundsEv+0x1c0>)
  3070cc:	4a22      	ldr	r2, [pc, #136]	(307158 <_ZN13ScriptManager16loadDialogSoundsEv+0x1c8>)
  3070ce:	2302      	movs	r3, #2
  3070d0:	0080      	lsls	r0, r0, #2
  3070d2:	4449      	add	r1, r9
  3070d4:	f77a fa24 	bl	281520 <_Z11CustomAllocjPKcii>
  3070d8:	59a2      	ldr	r2, [r4, r6]
  3070da:	23c5      	movs	r3, #197
  3070dc:	009b      	lsls	r3, r3, #2
  3070de:	50e0      	str	r0, [r4, r3]
  3070e0:	2a00      	cmp	r2, #0
  3070e2:	dc00      	bgt.n	3070e6 <_ZN13ScriptManager16loadDialogSoundsEv+0x156>
  3070e4:	e78b      	b.n	306ffe <_ZN13ScriptManager16loadDialogSoundsEv+0x6e>
  3070e6:	2201      	movs	r2, #1
  3070e8:	2500      	movs	r5, #0
  3070ea:	469a      	mov	sl, r3
  3070ec:	4693      	mov	fp, r2
  3070ee:	46b0      	mov	r8, r6
  3070f0:	00ae      	lsls	r6, r5, #2
  3070f2:	1981      	adds	r1, r0, r6
  3070f4:	9803      	ldr	r0, [sp, #12]
  3070f6:	f7c1 ffb3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3070fa:	4659      	mov	r1, fp
  3070fc:	4653      	mov	r3, sl
  3070fe:	9102      	str	r1, [sp, #8]
  307100:	58e2      	ldr	r2, [r4, r3]
  307102:	783b      	ldrb	r3, [r7, #0]
  307104:	2b00      	cmp	r3, #0
  307106:	d10f      	bne.n	307128 <_ZN13ScriptManager16loadDialogSoundsEv+0x198>
  307108:	1996      	adds	r6, r2, r6
  30710a:	1cf3      	adds	r3, r6, #3
  30710c:	7819      	ldrb	r1, [r3, #0]
  30710e:	7832      	ldrb	r2, [r6, #0]
  307110:	404a      	eors	r2, r1
  307112:	7032      	strb	r2, [r6, #0]
  307114:	7819      	ldrb	r1, [r3, #0]
  307116:	404a      	eors	r2, r1
  307118:	701a      	strb	r2, [r3, #0]
  30711a:	7831      	ldrb	r1, [r6, #0]
  30711c:	3b01      	subs	r3, #1
  30711e:	404a      	eors	r2, r1
  307120:	7032      	strb	r2, [r6, #0]
  307122:	3601      	adds	r6, #1
  307124:	429e      	cmp	r6, r3
  307126:	d3f1      	bcc.n	30710c <_ZN13ScriptManager16loadDialogSoundsEv+0x17c>
  307128:	4642      	mov	r2, r8
  30712a:	58a3      	ldr	r3, [r4, r2]
  30712c:	3501      	adds	r5, #1
  30712e:	42ab      	cmp	r3, r5
  307130:	dc00      	bgt.n	307134 <_ZN13ScriptManager16loadDialogSoundsEv+0x1a4>
  307132:	e764      	b.n	306ffe <_ZN13ScriptManager16loadDialogSoundsEv+0x6e>
  307134:	4653      	mov	r3, sl
  307136:	58e0      	ldr	r0, [r4, r3]
  307138:	e7da      	b.n	3070f0 <_ZN13ScriptManager16loadDialogSoundsEv+0x160>
  30713a:	46c0      	nop			(mov r8, r8)
  30713c:	0036cbe0 	.word	0x0036cbe0
  307140:	00000aac 	.word	0x00000aac
  307144:	fff48dd0 	.word	0xfff48dd0
  307148:	00000313 	.word	0x00000313
  30714c:	0000030b 	.word	0x0000030b
  307150:	fff48de8 	.word	0xfff48de8
  307154:	0000022a 	.word	0x0000022a
  307158:	0000021d 	.word	0x0000021d
