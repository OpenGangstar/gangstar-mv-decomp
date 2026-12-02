/* _ZN13ScriptManager11loadScriptsEv
 * ScriptManager::loadScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68521
 * Address: 0x0030a4e9  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68521
 * Status: analysis listing
 */

0030a4e8 <_ZN13ScriptManager11loadScriptsEv>:
  30a4e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  30a4ea:	465f      	mov	r7, fp
  30a4ec:	4656      	mov	r6, sl
  30a4ee:	464d      	mov	r5, r9
  30a4f0:	4644      	mov	r4, r8
  30a4f2:	b4f0      	push	{r4, r5, r6, r7}
  30a4f4:	4e3f      	ldr	r6, [pc, #252]	(30a5f4 <_ZN13ScriptManager11loadScriptsEv+0x10c>)
  30a4f6:	4940      	ldr	r1, [pc, #256]	(30a5f8 <_ZN13ScriptManager11loadScriptsEv+0x110>)
  30a4f8:	b085      	sub	sp, #20
  30a4fa:	447e      	add	r6, pc
  30a4fc:	1871      	adds	r1, r6, r1
  30a4fe:	2200      	movs	r2, #0
  30a500:	1c04      	adds	r4, r0, #0
  30a502:	f7ff fee9 	bl	30a2d8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>
  30a506:	493d      	ldr	r1, [pc, #244]	(30a5fc <_ZN13ScriptManager11loadScriptsEv+0x114>)
  30a508:	2201      	movs	r2, #1
  30a50a:	1c20      	adds	r0, r4, #0
  30a50c:	1871      	adds	r1, r6, r1
  30a50e:	f7ff fee3 	bl	30a2d8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>
  30a512:	493b      	ldr	r1, [pc, #236]	(30a600 <_ZN13ScriptManager11loadScriptsEv+0x118>)
  30a514:	5873      	ldr	r3, [r6, r1]
  30a516:	9101      	str	r1, [sp, #4]
  30a518:	493a      	ldr	r1, [pc, #232]	(30a604 <_ZN13ScriptManager11loadScriptsEv+0x11c>)
  30a51a:	6818      	ldr	r0, [r3, #0]
  30a51c:	1871      	adds	r1, r6, r1
  30a51e:	6803      	ldr	r3, [r0, #0]
  30a520:	69db      	ldr	r3, [r3, #28]
  30a522:	4798      	blx	r3
  30a524:	22c0      	movs	r2, #192
  30a526:	0092      	lsls	r2, r2, #2
  30a528:	18a5      	adds	r5, r4, r2
  30a52a:	1c29      	adds	r1, r5, #0
  30a52c:	9003      	str	r0, [sp, #12]
  30a52e:	f7be fd97 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30a532:	2301      	movs	r3, #1
  30a534:	9302      	str	r3, [sp, #8]
  30a536:	ab02      	add	r3, sp, #8
  30a538:	4699      	mov	r9, r3
  30a53a:	781b      	ldrb	r3, [r3, #0]
  30a53c:	2b00      	cmp	r3, #0
  30a53e:	d10f      	bne.n	30a560 <_ZN13ScriptManager11loadScriptsEv+0x78>
  30a540:	4931      	ldr	r1, [pc, #196]	(30a608 <_ZN13ScriptManager11loadScriptsEv+0x120>)
  30a542:	1863      	adds	r3, r4, r1
  30a544:	7819      	ldrb	r1, [r3, #0]
  30a546:	782a      	ldrb	r2, [r5, #0]
  30a548:	404a      	eors	r2, r1
  30a54a:	702a      	strb	r2, [r5, #0]
  30a54c:	7819      	ldrb	r1, [r3, #0]
  30a54e:	404a      	eors	r2, r1
  30a550:	701a      	strb	r2, [r3, #0]
  30a552:	7829      	ldrb	r1, [r5, #0]
  30a554:	3b01      	subs	r3, #1
  30a556:	404a      	eors	r2, r1
  30a558:	702a      	strb	r2, [r5, #0]
  30a55a:	3501      	adds	r5, #1
  30a55c:	429d      	cmp	r5, r3
  30a55e:	d3f1      	bcc.n	30a544 <_ZN13ScriptManager11loadScriptsEv+0x5c>
  30a560:	27c0      	movs	r7, #192
  30a562:	00bf      	lsls	r7, r7, #2
  30a564:	59e0      	ldr	r0, [r4, r7]
  30a566:	2800      	cmp	r0, #0
  30a568:	d10d      	bne.n	30a586 <_ZN13ScriptManager11loadScriptsEv+0x9e>
  30a56a:	9901      	ldr	r1, [sp, #4]
  30a56c:	5873      	ldr	r3, [r6, r1]
  30a56e:	a903      	add	r1, sp, #12
  30a570:	6818      	ldr	r0, [r3, #0]
  30a572:	6803      	ldr	r3, [r0, #0]
  30a574:	695b      	ldr	r3, [r3, #20]
  30a576:	4798      	blx	r3
  30a578:	b005      	add	sp, #20
  30a57a:	bc3c      	pop	{r2, r3, r4, r5}
  30a57c:	4690      	mov	r8, r2
  30a57e:	4699      	mov	r9, r3
  30a580:	46a2      	mov	sl, r4
  30a582:	46ab      	mov	fp, r5
  30a584:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30a586:	4921      	ldr	r1, [pc, #132]	(30a60c <_ZN13ScriptManager11loadScriptsEv+0x124>)
  30a588:	4a21      	ldr	r2, [pc, #132]	(30a610 <_ZN13ScriptManager11loadScriptsEv+0x128>)
  30a58a:	2302      	movs	r3, #2
  30a58c:	0080      	lsls	r0, r0, #2
  30a58e:	1871      	adds	r1, r6, r1
  30a590:	f776 ffc6 	bl	281520 <_Z11CustomAllocjPKcii>
  30a594:	59e2      	ldr	r2, [r4, r7]
  30a596:	23c1      	movs	r3, #193
  30a598:	009b      	lsls	r3, r3, #2
  30a59a:	50e0      	str	r0, [r4, r3]
  30a59c:	2a00      	cmp	r2, #0
  30a59e:	dde4      	ble.n	30a56a <_ZN13ScriptManager11loadScriptsEv+0x82>
  30a5a0:	2201      	movs	r2, #1
  30a5a2:	2500      	movs	r5, #0
  30a5a4:	469a      	mov	sl, r3
  30a5a6:	4693      	mov	fp, r2
  30a5a8:	46b8      	mov	r8, r7
  30a5aa:	00af      	lsls	r7, r5, #2
  30a5ac:	19c1      	adds	r1, r0, r7
  30a5ae:	9803      	ldr	r0, [sp, #12]
  30a5b0:	f7be fd56 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30a5b4:	4659      	mov	r1, fp
  30a5b6:	4653      	mov	r3, sl
  30a5b8:	9102      	str	r1, [sp, #8]
  30a5ba:	4649      	mov	r1, r9
  30a5bc:	58e2      	ldr	r2, [r4, r3]
  30a5be:	780b      	ldrb	r3, [r1, #0]
  30a5c0:	2b00      	cmp	r3, #0
  30a5c2:	d10f      	bne.n	30a5e4 <_ZN13ScriptManager11loadScriptsEv+0xfc>
  30a5c4:	19d7      	adds	r7, r2, r7
  30a5c6:	1cfb      	adds	r3, r7, #3
  30a5c8:	7819      	ldrb	r1, [r3, #0]
  30a5ca:	783a      	ldrb	r2, [r7, #0]
  30a5cc:	404a      	eors	r2, r1
  30a5ce:	703a      	strb	r2, [r7, #0]
  30a5d0:	7819      	ldrb	r1, [r3, #0]
  30a5d2:	404a      	eors	r2, r1
  30a5d4:	701a      	strb	r2, [r3, #0]
  30a5d6:	7839      	ldrb	r1, [r7, #0]
  30a5d8:	3b01      	subs	r3, #1
  30a5da:	404a      	eors	r2, r1
  30a5dc:	703a      	strb	r2, [r7, #0]
  30a5de:	3701      	adds	r7, #1
  30a5e0:	429f      	cmp	r7, r3
  30a5e2:	d3f1      	bcc.n	30a5c8 <_ZN13ScriptManager11loadScriptsEv+0xe0>
  30a5e4:	4642      	mov	r2, r8
  30a5e6:	58a3      	ldr	r3, [r4, r2]
  30a5e8:	3501      	adds	r5, #1
  30a5ea:	42ab      	cmp	r3, r5
  30a5ec:	ddbd      	ble.n	30a56a <_ZN13ScriptManager11loadScriptsEv+0x82>
  30a5ee:	4653      	mov	r3, sl
  30a5f0:	58e0      	ldr	r0, [r4, r3]
  30a5f2:	e7da      	b.n	30a5aa <_ZN13ScriptManager11loadScriptsEv+0xc2>
  30a5f4:	0036968a 	.word	0x0036968a
  30a5f8:	fff48eac 	.word	0xfff48eac
  30a5fc:	fff48ec8 	.word	0xfff48ec8
  30a600:	00000aac 	.word	0x00000aac
  30a604:	fff48ee0 	.word	0xfff48ee0
  30a608:	00000303 	.word	0x00000303
  30a60c:	fff48de8 	.word	0xfff48de8
  30a610:	0000020a 	.word	0x0000020a
