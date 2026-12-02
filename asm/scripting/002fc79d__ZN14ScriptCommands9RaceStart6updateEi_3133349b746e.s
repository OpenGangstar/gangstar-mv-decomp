/* _ZN14ScriptCommands9RaceStart6updateEi
 * ScriptCommands::RaceStart::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53571
 * Address: 0x002fc79d  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53571
 * Status: analysis listing
 */

002fc79c <_ZN14ScriptCommands9RaceStart6updateEi>:
  2fc79c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fc79e:	4657      	mov	r7, sl
  2fc7a0:	4646      	mov	r6, r8
  2fc7a2:	b4c0      	push	{r6, r7}
  2fc7a4:	b083      	sub	sp, #12
  2fc7a6:	468a      	mov	sl, r1
  2fc7a8:	1c06      	adds	r6, r0, #0
  2fc7aa:	f788 fbf7 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc7ae:	1c07      	adds	r7, r0, #0
  2fc7b0:	f059 fb94 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fc7b4:	4c3d      	ldr	r4, [pc, #244]	(2fc8ac <_ZN14ScriptCommands9RaceStart6updateEi+0x110>)
  2fc7b6:	4680      	mov	r8, r0
  2fc7b8:	447c      	add	r4, pc
  2fc7ba:	f00c fae5 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fc7be:	f00a fac5 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2fc7c2:	2800      	cmp	r0, #0
  2fc7c4:	d02b      	beq.n	2fc81e <_ZN14ScriptCommands9RaceStart6updateEi+0x82>
  2fc7c6:	4d3a      	ldr	r5, [pc, #232]	(2fc8b0 <_ZN14ScriptCommands9RaceStart6updateEi+0x114>)
  2fc7c8:	2200      	movs	r2, #0
  2fc7ca:	2300      	movs	r3, #0
  2fc7cc:	1c38      	adds	r0, r7, #0
  2fc7ce:	2168      	movs	r1, #104
  2fc7d0:	9300      	str	r3, [sp, #0]
  2fc7d2:	f072 f8ab 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2fc7d6:	f7d1 fabf 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fc7da:	6873      	ldr	r3, [r6, #4]
  2fc7dc:	6887      	ldr	r7, [r0, #8]
  2fc7de:	6959      	ldr	r1, [r3, #20]
  2fc7e0:	1c38      	adds	r0, r7, #0
  2fc7e2:	f7eb f8b1 	bl	2e7948 <_ZN4Race13setPlayerPathEPK4Path>
  2fc7e6:	1c38      	adds	r0, r7, #0
  2fc7e8:	f7ea fc8a 	bl	2e7100 <_ZN4Race2goEv>
  2fc7ec:	210d      	movs	r1, #13
  2fc7ee:	4a31      	ldr	r2, [pc, #196]	(2fc8b4 <_ZN14ScriptCommands9RaceStart6updateEi+0x118>)
  2fc7f0:	2300      	movs	r3, #0
  2fc7f2:	4640      	mov	r0, r8
  2fc7f4:	f058 fd3e 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fc7f8:	4b2f      	ldr	r3, [pc, #188]	(2fc8b8 <_ZN14ScriptCommands9RaceStart6updateEi+0x11c>)
  2fc7fa:	58e3      	ldr	r3, [r4, r3]
  2fc7fc:	681e      	ldr	r6, [r3, #0]
  2fc7fe:	1c30      	adds	r0, r6, #0
  2fc800:	f7b8 ff64 	bl	2b56cc <_ZN11CHudManager4showEv>
  2fc804:	5962      	ldr	r2, [r4, r5]
  2fc806:	23fa      	movs	r3, #250
  2fc808:	00db      	lsls	r3, r3, #3
  2fc80a:	1c30      	adds	r0, r6, #0
  2fc80c:	6013      	str	r3, [r2, #0]
  2fc80e:	f7b9 f811 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  2fc812:	2001      	movs	r0, #1
  2fc814:	b003      	add	sp, #12
  2fc816:	bc0c      	pop	{r2, r3}
  2fc818:	4690      	mov	r8, r2
  2fc81a:	469a      	mov	sl, r3
  2fc81c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fc81e:	4d24      	ldr	r5, [pc, #144]	(2fc8b0 <_ZN14ScriptCommands9RaceStart6updateEi+0x114>)
  2fc820:	5963      	ldr	r3, [r4, r5]
  2fc822:	681b      	ldr	r3, [r3, #0]
  2fc824:	2b00      	cmp	r3, #0
  2fc826:	ddcf      	ble.n	2fc7c8 <_ZN14ScriptCommands9RaceStart6updateEi+0x2c>
  2fc828:	4b24      	ldr	r3, [pc, #144]	(2fc8bc <_ZN14ScriptCommands9RaceStart6updateEi+0x120>)
  2fc82a:	58e6      	ldr	r6, [r4, r3]
  2fc82c:	6830      	ldr	r0, [r6, #0]
  2fc82e:	3004      	adds	r0, #4
  2fc830:	f791 ff8e 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fc834:	2800      	cmp	r0, #0
  2fc836:	d003      	beq.n	2fc840 <_ZN14ScriptCommands9RaceStart6updateEi+0xa4>
  2fc838:	6830      	ldr	r0, [r6, #0]
  2fc83a:	6803      	ldr	r3, [r0, #0]
  2fc83c:	6a1b      	ldr	r3, [r3, #32]
  2fc83e:	4798      	blx	r3
  2fc840:	5963      	ldr	r3, [r4, r5]
  2fc842:	4652      	mov	r2, sl
  2fc844:	6818      	ldr	r0, [r3, #0]
  2fc846:	1a80      	subs	r0, r0, r2
  2fc848:	6018      	str	r0, [r3, #0]
  2fc84a:	2800      	cmp	r0, #0
  2fc84c:	db29      	blt.n	2fc8a2 <_ZN14ScriptCommands9RaceStart6updateEi+0x106>
  2fc84e:	23fa      	movs	r3, #250
  2fc850:	009b      	lsls	r3, r3, #2
  2fc852:	21fa      	movs	r1, #250
  2fc854:	18c0      	adds	r0, r0, r3
  2fc856:	0089      	lsls	r1, r1, #2
  2fc858:	f781 efd0 	blx	27e7fc <_stack+0x1fe7fc>
  2fc85c:	1c02      	adds	r2, r0, #0
  2fc85e:	4b18      	ldr	r3, [pc, #96]	(2fc8c0 <_ZN14ScriptCommands9RaceStart6updateEi+0x124>)
  2fc860:	58e3      	ldr	r3, [r4, r3]
  2fc862:	6819      	ldr	r1, [r3, #0]
  2fc864:	4291      	cmp	r1, r2
  2fc866:	d015      	beq.n	2fc894 <_ZN14ScriptCommands9RaceStart6updateEi+0xf8>
  2fc868:	4d16      	ldr	r5, [pc, #88]	(2fc8c4 <_ZN14ScriptCommands9RaceStart6updateEi+0x128>)
  2fc86a:	4917      	ldr	r1, [pc, #92]	(2fc8c8 <_ZN14ScriptCommands9RaceStart6updateEi+0x12c>)
  2fc86c:	601a      	str	r2, [r3, #0]
  2fc86e:	1965      	adds	r5, r4, r5
  2fc870:	353c      	adds	r5, #60
  2fc872:	1861      	adds	r1, r4, r1
  2fc874:	1c28      	adds	r0, r5, #0
  2fc876:	f782 eb34 	blx	27eee0 <_stack+0x1feee0>
  2fc87a:	210d      	movs	r1, #13
  2fc87c:	1c2a      	adds	r2, r5, #0
  2fc87e:	2300      	movs	r3, #0
  2fc880:	4640      	mov	r0, r8
  2fc882:	f058 fac1 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2fc886:	2300      	movs	r3, #0
  2fc888:	1c38      	adds	r0, r7, #0
  2fc88a:	2166      	movs	r1, #102
  2fc88c:	2200      	movs	r2, #0
  2fc88e:	9300      	str	r3, [sp, #0]
  2fc890:	f072 f84c 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2fc894:	4b08      	ldr	r3, [pc, #32]	(2fc8b8 <_ZN14ScriptCommands9RaceStart6updateEi+0x11c>)
  2fc896:	58e3      	ldr	r3, [r4, r3]
  2fc898:	6818      	ldr	r0, [r3, #0]
  2fc89a:	f7b8 ffd1 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  2fc89e:	2000      	movs	r0, #0
  2fc8a0:	e7b8      	b.n	2fc814 <_ZN14ScriptCommands9RaceStart6updateEi+0x78>
  2fc8a2:	2200      	movs	r2, #0
  2fc8a4:	601a      	str	r2, [r3, #0]
  2fc8a6:	2201      	movs	r2, #1
  2fc8a8:	e7d9      	b.n	2fc85e <_ZN14ScriptCommands9RaceStart6updateEi+0xc2>
  2fc8aa:	46c0      	nop			(mov r8, r8)
  2fc8ac:	003773cc 	.word	0x003773cc
  2fc8b0:	00001ce4 	.word	0x00001ce4
  2fc8b4:	0000313b 	.word	0x0000313b
  2fc8b8:	000034a4 	.word	0x000034a4
  2fc8bc:	00002844 	.word	0x00002844
  2fc8c0:	00000de8 	.word	0x00000de8
  2fc8c4:	00431e90 	.word	0x00431e90
  2fc8c8:	fff66350 	.word	0xfff66350
