/* _ZN5Menus18OptionGameSettingsC1Ev
 * Menus::OptionGameSettings::OptionGameSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62738
 * Address: 0x0035d49d  Size: 0x190
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62738
 * Status: analysis listing
 */

0035d49c <_ZN5Menus18OptionGameSettingsC1Ev>:
  35d49c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35d49e:	465f      	mov	r7, fp
  35d4a0:	4656      	mov	r6, sl
  35d4a2:	464d      	mov	r5, r9
  35d4a4:	4644      	mov	r4, r8
  35d4a6:	b4f0      	push	{r4, r5, r6, r7}
  35d4a8:	4954      	ldr	r1, [pc, #336]	(35d5fc <_ZN5Menus18OptionGameSettingsC1Ev+0x160>)
  35d4aa:	4a55      	ldr	r2, [pc, #340]	(35d600 <_ZN5Menus18OptionGameSettingsC1Ev+0x164>)
  35d4ac:	4c55      	ldr	r4, [pc, #340]	(35d604 <_ZN5Menus18OptionGameSettingsC1Ev+0x168>)
  35d4ae:	4479      	add	r1, pc
  35d4b0:	588b      	ldr	r3, [r1, r2]
  35d4b2:	44a5      	add	sp, r4
  35d4b4:	9103      	str	r1, [sp, #12]
  35d4b6:	4954      	ldr	r1, [pc, #336]	(35d608 <_ZN5Menus18OptionGameSettingsC1Ev+0x16c>)
  35d4b8:	681b      	ldr	r3, [r3, #0]
  35d4ba:	9205      	str	r2, [sp, #20]
  35d4bc:	4469      	add	r1, sp
  35d4be:	600b      	str	r3, [r1, #0]
  35d4c0:	9a03      	ldr	r2, [sp, #12]
  35d4c2:	4952      	ldr	r1, [pc, #328]	(35d60c <_ZN5Menus18OptionGameSettingsC1Ev+0x170>)
  35d4c4:	1c06      	adds	r6, r0, #0
  35d4c6:	4c52      	ldr	r4, [pc, #328]	(35d610 <_ZN5Menus18OptionGameSettingsC1Ev+0x174>)
  35d4c8:	1851      	adds	r1, r2, r1
  35d4ca:	f7ff ffcb 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d4ce:	9903      	ldr	r1, [sp, #12]
  35d4d0:	4b50      	ldr	r3, [pc, #320]	(35d614 <_ZN5Menus18OptionGameSettingsC1Ev+0x178>)
  35d4d2:	1c30      	adds	r0, r6, #0
  35d4d4:	305c      	adds	r0, #92
  35d4d6:	58cb      	ldr	r3, [r1, r3]
  35d4d8:	a90b      	add	r1, sp, #44
  35d4da:	2202      	movs	r2, #2
  35d4dc:	3308      	adds	r3, #8
  35d4de:	6033      	str	r3, [r6, #0]
  35d4e0:	2312      	movs	r3, #18
  35d4e2:	930b      	str	r3, [sp, #44]
  35d4e4:	231c      	movs	r3, #28
  35d4e6:	604b      	str	r3, [r1, #4]
  35d4e8:	f7ff fc10 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d4ec:	1c33      	adds	r3, r6, #0
  35d4ee:	2200      	movs	r2, #0
  35d4f0:	3380      	adds	r3, #128
  35d4f2:	6732      	str	r2, [r6, #112]
  35d4f4:	6772      	str	r2, [r6, #116]
  35d4f6:	67b2      	str	r2, [r6, #120]
  35d4f8:	67f2      	str	r2, [r6, #124]
  35d4fa:	601a      	str	r2, [r3, #0]
  35d4fc:	3304      	adds	r3, #4
  35d4fe:	601a      	str	r2, [r3, #0]
  35d500:	3304      	adds	r3, #4
  35d502:	601a      	str	r2, [r3, #0]
  35d504:	3304      	adds	r3, #4
  35d506:	601a      	str	r2, [r3, #0]
  35d508:	3304      	adds	r3, #4
  35d50a:	601a      	str	r2, [r3, #0]
  35d50c:	9b03      	ldr	r3, [sp, #12]
  35d50e:	4942      	ldr	r1, [pc, #264]	(35d618 <_ZN5Menus18OptionGameSettingsC1Ev+0x17c>)
  35d510:	466a      	mov	r2, sp
  35d512:	3234      	adds	r2, #52
  35d514:	1859      	adds	r1, r3, r1
  35d516:	9204      	str	r2, [sp, #16]
  35d518:	1c10      	adds	r0, r2, #0
  35d51a:	2201      	movs	r2, #1
  35d51c:	f00c fcea 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  35d520:	a907      	add	r1, sp, #28
  35d522:	2200      	movs	r2, #0
  35d524:	1c08      	adds	r0, r1, #0
  35d526:	4689      	mov	r9, r1
  35d528:	9904      	ldr	r1, [sp, #16]
  35d52a:	f00c fa0f 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  35d52e:	f7ab fc2b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35d532:	23ec      	movs	r3, #236
  35d534:	009b      	lsls	r3, r3, #2
  35d536:	58c3      	ldr	r3, [r0, r3]
  35d538:	9a03      	ldr	r2, [sp, #12]
  35d53a:	009d      	lsls	r5, r3, #2
  35d53c:	1914      	adds	r4, r2, r4
  35d53e:	22ea      	movs	r2, #234
  35d540:	9301      	str	r3, [sp, #4]
  35d542:	1c21      	adds	r1, r4, #0
  35d544:	00d2      	lsls	r2, r2, #3
  35d546:	2302      	movs	r3, #2
  35d548:	1c28      	adds	r0, r5, #0
  35d54a:	f723 ffe9 	bl	281520 <_Z11CustomAllocjPKcii>
  35d54e:	2394      	movs	r3, #148
  35d550:	50f0      	str	r0, [r6, r3]
  35d552:	1c21      	adds	r1, r4, #0
  35d554:	2302      	movs	r3, #2
  35d556:	1c28      	adds	r0, r5, #0
  35d558:	4a30      	ldr	r2, [pc, #192]	(35d61c <_ZN5Menus18OptionGameSettingsC1Ev+0x180>)
  35d55a:	f723 ffe1 	bl	281520 <_Z11CustomAllocjPKcii>
  35d55e:	2398      	movs	r3, #152
  35d560:	50f0      	str	r0, [r6, r3]
  35d562:	9b01      	ldr	r3, [sp, #4]
  35d564:	2b00      	cmp	r3, #0
  35d566:	dd2c      	ble.n	35d5c2 <_ZN5Menus18OptionGameSettingsC1Ev+0x126>
  35d568:	2100      	movs	r1, #0
  35d56a:	468b      	mov	fp, r1
  35d56c:	2794      	movs	r7, #148
  35d56e:	9402      	str	r4, [sp, #8]
  35d570:	4648      	mov	r0, r9
  35d572:	f00c f877 	bl	369664 <_ZN10DataStream7ReadIntEv>
  35d576:	465a      	mov	r2, fp
  35d578:	0092      	lsls	r2, r2, #2
  35d57a:	4692      	mov	sl, r2
  35d57c:	4680      	mov	r8, r0
  35d57e:	9902      	ldr	r1, [sp, #8]
  35d580:	4a27      	ldr	r2, [pc, #156]	(35d620 <_ZN5Menus18OptionGameSettingsC1Ev+0x184>)
  35d582:	2302      	movs	r3, #2
  35d584:	0080      	lsls	r0, r0, #2
  35d586:	59f4      	ldr	r4, [r6, r7]
  35d588:	f723 ffca 	bl	281520 <_Z11CustomAllocjPKcii>
  35d58c:	4454      	add	r4, sl
  35d58e:	6020      	str	r0, [r4, #0]
  35d590:	2198      	movs	r1, #152
  35d592:	5873      	ldr	r3, [r6, r1]
  35d594:	4652      	mov	r2, sl
  35d596:	4641      	mov	r1, r8
  35d598:	5099      	str	r1, [r3, r2]
  35d59a:	2900      	cmp	r1, #0
  35d59c:	dd0c      	ble.n	35d5b8 <_ZN5Menus18OptionGameSettingsC1Ev+0x11c>
  35d59e:	2400      	movs	r4, #0
  35d5a0:	59f2      	ldr	r2, [r6, r7]
  35d5a2:	4651      	mov	r1, sl
  35d5a4:	00a3      	lsls	r3, r4, #2
  35d5a6:	5855      	ldr	r5, [r2, r1]
  35d5a8:	4648      	mov	r0, r9
  35d5aa:	3401      	adds	r4, #1
  35d5ac:	18ed      	adds	r5, r5, r3
  35d5ae:	f00c f859 	bl	369664 <_ZN10DataStream7ReadIntEv>
  35d5b2:	6028      	str	r0, [r5, #0]
  35d5b4:	45a0      	cmp	r8, r4
  35d5b6:	dcf3      	bgt.n	35d5a0 <_ZN5Menus18OptionGameSettingsC1Ev+0x104>
  35d5b8:	9b01      	ldr	r3, [sp, #4]
  35d5ba:	2201      	movs	r2, #1
  35d5bc:	4493      	add	fp, r2
  35d5be:	459b      	cmp	fp, r3
  35d5c0:	dbd6      	blt.n	35d570 <_ZN5Menus18OptionGameSettingsC1Ev+0xd4>
  35d5c2:	9903      	ldr	r1, [sp, #12]
  35d5c4:	4b17      	ldr	r3, [pc, #92]	(35d624 <_ZN5Menus18OptionGameSettingsC1Ev+0x188>)
  35d5c6:	9804      	ldr	r0, [sp, #16]
  35d5c8:	58cb      	ldr	r3, [r1, r3]
  35d5ca:	3308      	adds	r3, #8
  35d5cc:	9307      	str	r3, [sp, #28]
  35d5ce:	f00c fcf7 	bl	369fc0 <_ZN9ResStreamD1Ev>
  35d5d2:	9a03      	ldr	r2, [sp, #12]
  35d5d4:	9905      	ldr	r1, [sp, #20]
  35d5d6:	1c30      	adds	r0, r6, #0
  35d5d8:	5853      	ldr	r3, [r2, r1]
  35d5da:	490b      	ldr	r1, [pc, #44]	(35d608 <_ZN5Menus18OptionGameSettingsC1Ev+0x16c>)
  35d5dc:	4469      	add	r1, sp
  35d5de:	680a      	ldr	r2, [r1, #0]
  35d5e0:	681b      	ldr	r3, [r3, #0]
  35d5e2:	429a      	cmp	r2, r3
  35d5e4:	d107      	bne.n	35d5f6 <_ZN5Menus18OptionGameSettingsC1Ev+0x15a>
  35d5e6:	4b10      	ldr	r3, [pc, #64]	(35d628 <_ZN5Menus18OptionGameSettingsC1Ev+0x18c>)
  35d5e8:	449d      	add	sp, r3
  35d5ea:	bc3c      	pop	{r2, r3, r4, r5}
  35d5ec:	4690      	mov	r8, r2
  35d5ee:	4699      	mov	r9, r3
  35d5f0:	46a2      	mov	sl, r4
  35d5f2:	46ab      	mov	fp, r5
  35d5f4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35d5f6:	f721 e92c 	blx	27e850 <_stack+0x1fe850>
  35d5fa:	46c0      	nop			(mov r8, r8)
  35d5fc:	003166d6 	.word	0x003166d6
  35d600:	00002ec8 	.word	0x00002ec8
  35d604:	fffffba4 	.word	0xfffffba4
  35d608:	00000454 	.word	0x00000454
  35d60c:	fff4f748 	.word	0xfff4f748
  35d610:	fff4ff14 	.word	0xfff4ff14
  35d614:	00000bf0 	.word	0x00000bf0
  35d618:	fff4fef8 	.word	0xfff4fef8
  35d61c:	00000751 	.word	0x00000751
  35d620:	00000755 	.word	0x00000755
  35d624:	00002348 	.word	0x00002348
  35d628:	0000045c 	.word	0x0000045c
