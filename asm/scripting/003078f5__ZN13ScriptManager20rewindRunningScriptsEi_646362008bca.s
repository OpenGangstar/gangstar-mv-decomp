/* _ZN13ScriptManager20rewindRunningScriptsEi
 * ScriptManager::rewindRunningScripts(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61467
 * Address: 0x003078f5  Size: 0x1b8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61467
 * Status: analysis listing
 */

003078f4 <_ZN13ScriptManager20rewindRunningScriptsEi>:
  3078f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3078f6:	465f      	mov	r7, fp
  3078f8:	4656      	mov	r6, sl
  3078fa:	464d      	mov	r5, r9
  3078fc:	4644      	mov	r4, r8
  3078fe:	b4f0      	push	{r4, r5, r6, r7}
  307900:	4a63      	ldr	r2, [pc, #396]	(307a90 <_ZN13ScriptManager20rewindRunningScriptsEi+0x19c>)
  307902:	b085      	sub	sp, #20
  307904:	9103      	str	r1, [sp, #12]
  307906:	4691      	mov	r9, r2
  307908:	1c05      	adds	r5, r0, #0
  30790a:	f7c6 fa25 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  30790e:	6840      	ldr	r0, [r0, #4]
  307910:	f7dd fac6 	bl	2e4ea0 <_ZN7Mission4idleEv>
  307914:	4b5f      	ldr	r3, [pc, #380]	(307a94 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1a0>)
  307916:	44f9      	add	r9, pc
  307918:	4649      	mov	r1, r9
  30791a:	58ca      	ldr	r2, [r1, r3]
  30791c:	4b5e      	ldr	r3, [pc, #376]	(307a98 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1a4>)
  30791e:	24ca      	movs	r4, #202
  307920:	00a4      	lsls	r4, r4, #2
  307922:	6013      	str	r3, [r2, #0]
  307924:	4a5d      	ldr	r2, [pc, #372]	(307a9c <_ZN13ScriptManager20rewindRunningScriptsEi+0x1a8>)
  307926:	588a      	ldr	r2, [r1, r2]
  307928:	6013      	str	r3, [r2, #0]
  30792a:	5928      	ldr	r0, [r5, r4]
  30792c:	2800      	cmp	r0, #0
  30792e:	d00d      	beq.n	30794c <_ZN13ScriptManager20rewindRunningScriptsEi+0x58>
  307930:	2101      	movs	r1, #1
  307932:	4249      	negs	r1, r1
  307934:	f79a f9cc 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  307938:	5928      	ldr	r0, [r5, r4]
  30793a:	2100      	movs	r1, #0
  30793c:	2201      	movs	r2, #1
  30793e:	f7ae fffd 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  307942:	2300      	movs	r3, #0
  307944:	512b      	str	r3, [r5, r4]
  307946:	1c28      	adds	r0, r5, #0
  307948:	f7ff ffae 	bl	3078a8 <_ZN13ScriptManager13resumeScriptsEv>
  30794c:	4b54      	ldr	r3, [pc, #336]	(307aa0 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1ac>)
  30794e:	464a      	mov	r2, r9
  307950:	58d3      	ldr	r3, [r2, r3]
  307952:	7c5a      	ldrb	r2, [r3, #17]
  307954:	2a00      	cmp	r2, #0
  307956:	d000      	beq.n	30795a <_ZN13ScriptManager20rewindRunningScriptsEi+0x66>
  307958:	e093      	b.n	307a82 <_ZN13ScriptManager20rewindRunningScriptsEi+0x18e>
  30795a:	4b52      	ldr	r3, [pc, #328]	(307aa4 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1b0>)
  30795c:	4649      	mov	r1, r9
  30795e:	469b      	mov	fp, r3
  307960:	4459      	add	r1, fp
  307962:	680b      	ldr	r3, [r1, #0]
  307964:	6818      	ldr	r0, [r3, #0]
  307966:	4b50      	ldr	r3, [pc, #320]	(307aa8 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1b4>)
  307968:	58c3      	ldr	r3, [r0, r3]
  30796a:	469a      	mov	sl, r3
  30796c:	23be      	movs	r3, #190
  30796e:	009b      	lsls	r3, r3, #2
  307970:	58ea      	ldr	r2, [r5, r3]
  307972:	2a00      	cmp	r2, #0
  307974:	dd2c      	ble.n	3079d0 <_ZN13ScriptManager20rewindRunningScriptsEi+0xdc>
  307976:	26ba      	movs	r6, #186
  307978:	2400      	movs	r4, #0
  30797a:	00b6      	lsls	r6, r6, #2
  30797c:	4698      	mov	r8, r3
  30797e:	e004      	b.n	30798a <_ZN13ScriptManager20rewindRunningScriptsEi+0x96>
  307980:	4642      	mov	r2, r8
  307982:	58ab      	ldr	r3, [r5, r2]
  307984:	3401      	adds	r4, #1
  307986:	42a3      	cmp	r3, r4
  307988:	dd1e      	ble.n	3079c8 <_ZN13ScriptManager20rewindRunningScriptsEi+0xd4>
  30798a:	59ab      	ldr	r3, [r5, r6]
  30798c:	00a7      	lsls	r7, r4, #2
  30798e:	59d8      	ldr	r0, [r3, r7]
  307990:	6a03      	ldr	r3, [r0, #32]
  307992:	4553      	cmp	r3, sl
  307994:	d1f4      	bne.n	307980 <_ZN13ScriptManager20rewindRunningScriptsEi+0x8c>
  307996:	f7e0 f8e3 	bl	2e7b60 <_ZNK6Script8getStateEv>
  30799a:	2802      	cmp	r0, #2
  30799c:	d05e      	beq.n	307a5c <_ZN13ScriptManager20rewindRunningScriptsEi+0x168>
  30799e:	2803      	cmp	r0, #3
  3079a0:	d001      	beq.n	3079a6 <_ZN13ScriptManager20rewindRunningScriptsEi+0xb2>
  3079a2:	2801      	cmp	r0, #1
  3079a4:	d1ec      	bne.n	307980 <_ZN13ScriptManager20rewindRunningScriptsEi+0x8c>
  3079a6:	59ab      	ldr	r3, [r5, r6]
  3079a8:	9903      	ldr	r1, [sp, #12]
  3079aa:	59d8      	ldr	r0, [r3, r7]
  3079ac:	f7e0 f888 	bl	2e7ac0 <_ZN6Script6rewindEi>
  3079b0:	59ab      	ldr	r3, [r5, r6]
  3079b2:	2201      	movs	r2, #1
  3079b4:	4252      	negs	r2, r2
  3079b6:	59d8      	ldr	r0, [r3, r7]
  3079b8:	2102      	movs	r1, #2
  3079ba:	f7e0 f8a1 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  3079be:	4642      	mov	r2, r8
  3079c0:	58ab      	ldr	r3, [r5, r2]
  3079c2:	3401      	adds	r4, #1
  3079c4:	42a3      	cmp	r3, r4
  3079c6:	dce0      	bgt.n	30798a <_ZN13ScriptManager20rewindRunningScriptsEi+0x96>
  3079c8:	4649      	mov	r1, r9
  3079ca:	4459      	add	r1, fp
  3079cc:	680b      	ldr	r3, [r1, #0]
  3079ce:	6818      	ldr	r0, [r3, #0]
  3079d0:	3004      	adds	r0, #4
  3079d2:	f786 febd 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3079d6:	1e04      	subs	r4, r0, #0
  3079d8:	d01a      	beq.n	307a10 <_ZN13ScriptManager20rewindRunningScriptsEi+0x11c>
  3079da:	464a      	mov	r2, r9
  3079dc:	445a      	add	r2, fp
  3079de:	6814      	ldr	r4, [r2, #0]
  3079e0:	6820      	ldr	r0, [r4, #0]
  3079e2:	6803      	ldr	r3, [r0, #0]
  3079e4:	6c5b      	ldr	r3, [r3, #68]
  3079e6:	4798      	blx	r3
  3079e8:	f796 fd80 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  3079ec:	1e05      	subs	r5, r0, #0
  3079ee:	d026      	beq.n	307a3e <_ZN13ScriptManager20rewindRunningScriptsEi+0x14a>
  3079f0:	f049 fa3c 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3079f4:	1c05      	adds	r5, r0, #0
  3079f6:	6820      	ldr	r0, [r4, #0]
  3079f8:	6803      	ldr	r3, [r0, #0]
  3079fa:	6c5b      	ldr	r3, [r3, #68]
  3079fc:	4798      	blx	r3
  3079fe:	2300      	movs	r3, #0
  307a00:	1c02      	adds	r2, r0, #0
  307a02:	9300      	str	r3, [sp, #0]
  307a04:	1c28      	adds	r0, r5, #0
  307a06:	2102      	movs	r1, #2
  307a08:	2300      	movs	r3, #0
  307a0a:	f048 ffcd 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  307a0e:	e00f      	b.n	307a30 <_ZN13ScriptManager20rewindRunningScriptsEi+0x13c>
  307a10:	f049 fa2c 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  307a14:	4649      	mov	r1, r9
  307a16:	4459      	add	r1, fp
  307a18:	680b      	ldr	r3, [r1, #0]
  307a1a:	681b      	ldr	r3, [r3, #0]
  307a1c:	9400      	str	r4, [sp, #0]
  307a1e:	1d1a      	adds	r2, r3, #4
  307a20:	1e59      	subs	r1, r3, #1
  307a22:	418b      	sbcs	r3, r1
  307a24:	425b      	negs	r3, r3
  307a26:	401a      	ands	r2, r3
  307a28:	2100      	movs	r1, #0
  307a2a:	2300      	movs	r3, #0
  307a2c:	f048 ffbc 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  307a30:	b005      	add	sp, #20
  307a32:	bc3c      	pop	{r2, r3, r4, r5}
  307a34:	4690      	mov	r8, r2
  307a36:	4699      	mov	r9, r3
  307a38:	46a2      	mov	sl, r4
  307a3a:	46ab      	mov	fp, r5
  307a3c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  307a3e:	f049 fa15 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  307a42:	1c06      	adds	r6, r0, #0
  307a44:	6820      	ldr	r0, [r4, #0]
  307a46:	6803      	ldr	r3, [r0, #0]
  307a48:	6c5b      	ldr	r3, [r3, #68]
  307a4a:	4798      	blx	r3
  307a4c:	2101      	movs	r1, #1
  307a4e:	1c02      	adds	r2, r0, #0
  307a50:	2300      	movs	r3, #0
  307a52:	1c30      	adds	r0, r6, #0
  307a54:	9500      	str	r5, [sp, #0]
  307a56:	f048 ffa7 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  307a5a:	e7e9      	b.n	307a30 <_ZN13ScriptManager20rewindRunningScriptsEi+0x13c>
  307a5c:	59ab      	ldr	r3, [r5, r6]
  307a5e:	9903      	ldr	r1, [sp, #12]
  307a60:	59d8      	ldr	r0, [r3, r7]
  307a62:	f7e0 f82d 	bl	2e7ac0 <_ZN6Script6rewindEi>
  307a66:	59ab      	ldr	r3, [r5, r6]
  307a68:	59d8      	ldr	r0, [r3, r7]
  307a6a:	f7e0 f8c3 	bl	2e7bf4 <_ZNK6Script9getParentEv>
  307a6e:	2800      	cmp	r0, #0
  307a70:	d09e      	beq.n	3079b0 <_ZN13ScriptManager20rewindRunningScriptsEi+0xbc>
  307a72:	59ab      	ldr	r3, [r5, r6]
  307a74:	2201      	movs	r2, #1
  307a76:	2100      	movs	r1, #0
  307a78:	59d8      	ldr	r0, [r3, r7]
  307a7a:	4252      	negs	r2, r2
  307a7c:	f7e0 f840 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  307a80:	e77e      	b.n	307980 <_ZN13ScriptManager20rewindRunningScriptsEi+0x8c>
  307a82:	2200      	movs	r2, #0
  307a84:	745a      	strb	r2, [r3, #17]
  307a86:	1c28      	adds	r0, r5, #0
  307a88:	f7ff ff0e 	bl	3078a8 <_ZN13ScriptManager13resumeScriptsEv>
  307a8c:	e765      	b.n	30795a <_ZN13ScriptManager20rewindRunningScriptsEi+0x66>
  307a8e:	46c0      	nop			(mov r8, r8)
  307a90:	0036c26e 	.word	0x0036c26e
  307a94:	00000a9c 	.word	0x00000a9c
  307a98:	fffffc19 	.word	0xfffffc19
  307a9c:	0000103c 	.word	0x0000103c
  307aa0:	00002948 	.word	0x00002948
  307aa4:	00002844 	.word	0x00002844
  307aa8:	00000754 	.word	0x00000754
