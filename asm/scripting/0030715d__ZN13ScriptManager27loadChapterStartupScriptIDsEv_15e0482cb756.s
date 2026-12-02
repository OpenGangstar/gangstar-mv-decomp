/* _ZN13ScriptManager27loadChapterStartupScriptIDsEv
 * ScriptManager::loadChapterStartupScriptIDs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56253
 * Address: 0x0030715d  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56253
 * Status: analysis listing
 */

0030715c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv>:
  30715c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30715e:	465f      	mov	r7, fp
  307160:	4656      	mov	r6, sl
  307162:	464d      	mov	r5, r9
  307164:	4644      	mov	r4, r8
  307166:	b4f0      	push	{r4, r5, r6, r7}
  307168:	492e      	ldr	r1, [pc, #184]	(307224 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xc8>)
  30716a:	4a2f      	ldr	r2, [pc, #188]	(307228 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xcc>)
  30716c:	4c2f      	ldr	r4, [pc, #188]	(30722c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xd0>)
  30716e:	4689      	mov	r9, r1
  307170:	44f9      	add	r9, pc
  307172:	4649      	mov	r1, r9
  307174:	588b      	ldr	r3, [r1, r2]
  307176:	44a5      	add	sp, r4
  307178:	9201      	str	r2, [sp, #4]
  30717a:	4a2d      	ldr	r2, [pc, #180]	(307230 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xd4>)
  30717c:	681b      	ldr	r3, [r3, #0]
  30717e:	492d      	ldr	r1, [pc, #180]	(307234 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xd8>)
  307180:	446a      	add	r2, sp
  307182:	6013      	str	r3, [r2, #0]
  307184:	ab07      	add	r3, sp, #28
  307186:	1c05      	adds	r5, r0, #0
  307188:	4449      	add	r1, r9
  30718a:	1c18      	adds	r0, r3, #0
  30718c:	2201      	movs	r2, #1
  30718e:	469b      	mov	fp, r3
  307190:	f062 feb0 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  307194:	a903      	add	r1, sp, #12
  307196:	2200      	movs	r2, #0
  307198:	4688      	mov	r8, r1
  30719a:	1c08      	adds	r0, r1, #0
  30719c:	4659      	mov	r1, fp
  30719e:	f062 fbd5 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3071a2:	4640      	mov	r0, r8
  3071a4:	f062 fa5e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  3071a8:	4923      	ldr	r1, [pc, #140]	(307238 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xdc>)
  3071aa:	27ec      	movs	r7, #236
  3071ac:	00bf      	lsls	r7, r7, #2
  3071ae:	51e8      	str	r0, [r5, r7]
  3071b0:	4a22      	ldr	r2, [pc, #136]	(30723c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xe0>)
  3071b2:	2302      	movs	r3, #2
  3071b4:	0080      	lsls	r0, r0, #2
  3071b6:	4449      	add	r1, r9
  3071b8:	f77a f9b2 	bl	281520 <_Z11CustomAllocjPKcii>
  3071bc:	59ea      	ldr	r2, [r5, r7]
  3071be:	23ed      	movs	r3, #237
  3071c0:	009b      	lsls	r3, r3, #2
  3071c2:	1c06      	adds	r6, r0, #0
  3071c4:	50e8      	str	r0, [r5, r3]
  3071c6:	2a00      	cmp	r2, #0
  3071c8:	dd0d      	ble.n	3071e6 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x8a>
  3071ca:	2400      	movs	r4, #0
  3071cc:	469a      	mov	sl, r3
  3071ce:	e001      	b.n	3071d4 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x78>
  3071d0:	4652      	mov	r2, sl
  3071d2:	58ae      	ldr	r6, [r5, r2]
  3071d4:	4640      	mov	r0, r8
  3071d6:	f062 fa45 	bl	369664 <_ZN10DataStream7ReadIntEv>
  3071da:	00a3      	lsls	r3, r4, #2
  3071dc:	5198      	str	r0, [r3, r6]
  3071de:	59eb      	ldr	r3, [r5, r7]
  3071e0:	3401      	adds	r4, #1
  3071e2:	42a3      	cmp	r3, r4
  3071e4:	dcf4      	bgt.n	3071d0 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x74>
  3071e6:	4640      	mov	r0, r8
  3071e8:	f062 ff3a 	bl	36a060 <_ZN6Stream5CloseEv>
  3071ec:	4b14      	ldr	r3, [pc, #80]	(307240 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xe4>)
  3071ee:	4649      	mov	r1, r9
  3071f0:	4658      	mov	r0, fp
  3071f2:	58cb      	ldr	r3, [r1, r3]
  3071f4:	3308      	adds	r3, #8
  3071f6:	9303      	str	r3, [sp, #12]
  3071f8:	f062 fee2 	bl	369fc0 <_ZN9ResStreamD1Ev>
  3071fc:	9901      	ldr	r1, [sp, #4]
  3071fe:	464a      	mov	r2, r9
  307200:	5853      	ldr	r3, [r2, r1]
  307202:	490b      	ldr	r1, [pc, #44]	(307230 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xd4>)
  307204:	4469      	add	r1, sp
  307206:	680a      	ldr	r2, [r1, #0]
  307208:	681b      	ldr	r3, [r3, #0]
  30720a:	429a      	cmp	r2, r3
  30720c:	d107      	bne.n	30721e <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xc2>
  30720e:	4b0d      	ldr	r3, [pc, #52]	(307244 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xe8>)
  307210:	449d      	add	sp, r3
  307212:	bc3c      	pop	{r2, r3, r4, r5}
  307214:	4690      	mov	r8, r2
  307216:	4699      	mov	r9, r3
  307218:	46a2      	mov	sl, r4
  30721a:	46ab      	mov	fp, r5
  30721c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30721e:	f777 eb18 	blx	27e850 <_stack+0x1fe850>
  307222:	46c0      	nop			(mov r8, r8)
  307224:	0036ca14 	.word	0x0036ca14
  307228:	00002ec8 	.word	0x00002ec8
  30722c:	fffffbbc 	.word	0xfffffbbc
  307230:	0000043c 	.word	0x0000043c
  307234:	fff48e2c 	.word	0xfff48e2c
  307238:	fff48de8 	.word	0xfff48de8
  30723c:	0000072b 	.word	0x0000072b
  307240:	00002348 	.word	0x00002348
  307244:	00000444 	.word	0x00000444
