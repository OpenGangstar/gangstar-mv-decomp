/* _ZN5Menus18OptionGameSettingsC2Ev
 * Menus::OptionGameSettings::OptionGameSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59667
 * Address: 0x0035d62d  Size: 0x190
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59667
 * Status: analysis listing
 */

0035d62c <_ZN5Menus18OptionGameSettingsC2Ev>:
  35d62c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35d62e:	465f      	mov	r7, fp
  35d630:	4656      	mov	r6, sl
  35d632:	464d      	mov	r5, r9
  35d634:	4644      	mov	r4, r8
  35d636:	b4f0      	push	{r4, r5, r6, r7}
  35d638:	4954      	ldr	r1, [pc, #336]	(35d78c <_ZN5Menus18OptionGameSettingsC2Ev+0x160>)
  35d63a:	4a55      	ldr	r2, [pc, #340]	(35d790 <_ZN5Menus18OptionGameSettingsC2Ev+0x164>)
  35d63c:	4c55      	ldr	r4, [pc, #340]	(35d794 <_ZN5Menus18OptionGameSettingsC2Ev+0x168>)
  35d63e:	4479      	add	r1, pc
  35d640:	588b      	ldr	r3, [r1, r2]
  35d642:	44a5      	add	sp, r4
  35d644:	9103      	str	r1, [sp, #12]
  35d646:	4954      	ldr	r1, [pc, #336]	(35d798 <_ZN5Menus18OptionGameSettingsC2Ev+0x16c>)
  35d648:	681b      	ldr	r3, [r3, #0]
  35d64a:	9205      	str	r2, [sp, #20]
  35d64c:	4469      	add	r1, sp
  35d64e:	600b      	str	r3, [r1, #0]
  35d650:	9a03      	ldr	r2, [sp, #12]
  35d652:	4952      	ldr	r1, [pc, #328]	(35d79c <_ZN5Menus18OptionGameSettingsC2Ev+0x170>)
  35d654:	1c06      	adds	r6, r0, #0
  35d656:	4c52      	ldr	r4, [pc, #328]	(35d7a0 <_ZN5Menus18OptionGameSettingsC2Ev+0x174>)
  35d658:	1851      	adds	r1, r2, r1
  35d65a:	f7ff ff03 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d65e:	9903      	ldr	r1, [sp, #12]
  35d660:	4b50      	ldr	r3, [pc, #320]	(35d7a4 <_ZN5Menus18OptionGameSettingsC2Ev+0x178>)
  35d662:	1c30      	adds	r0, r6, #0
  35d664:	305c      	adds	r0, #92
  35d666:	58cb      	ldr	r3, [r1, r3]
  35d668:	a90b      	add	r1, sp, #44
  35d66a:	2202      	movs	r2, #2
  35d66c:	3308      	adds	r3, #8
  35d66e:	6033      	str	r3, [r6, #0]
  35d670:	2312      	movs	r3, #18
  35d672:	930b      	str	r3, [sp, #44]
  35d674:	231c      	movs	r3, #28
  35d676:	604b      	str	r3, [r1, #4]
  35d678:	f7ff fb48 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d67c:	1c33      	adds	r3, r6, #0
  35d67e:	2200      	movs	r2, #0
  35d680:	3380      	adds	r3, #128
  35d682:	6732      	str	r2, [r6, #112]
  35d684:	6772      	str	r2, [r6, #116]
  35d686:	67b2      	str	r2, [r6, #120]
  35d688:	67f2      	str	r2, [r6, #124]
  35d68a:	601a      	str	r2, [r3, #0]
  35d68c:	3304      	adds	r3, #4
  35d68e:	601a      	str	r2, [r3, #0]
  35d690:	3304      	adds	r3, #4
  35d692:	601a      	str	r2, [r3, #0]
  35d694:	3304      	adds	r3, #4
  35d696:	601a      	str	r2, [r3, #0]
  35d698:	3304      	adds	r3, #4
  35d69a:	601a      	str	r2, [r3, #0]
  35d69c:	9b03      	ldr	r3, [sp, #12]
  35d69e:	4942      	ldr	r1, [pc, #264]	(35d7a8 <_ZN5Menus18OptionGameSettingsC2Ev+0x17c>)
  35d6a0:	466a      	mov	r2, sp
  35d6a2:	3234      	adds	r2, #52
  35d6a4:	1859      	adds	r1, r3, r1
  35d6a6:	9204      	str	r2, [sp, #16]
  35d6a8:	1c10      	adds	r0, r2, #0
  35d6aa:	2201      	movs	r2, #1
  35d6ac:	f00c fc22 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  35d6b0:	a907      	add	r1, sp, #28
  35d6b2:	2200      	movs	r2, #0
  35d6b4:	1c08      	adds	r0, r1, #0
  35d6b6:	4689      	mov	r9, r1
  35d6b8:	9904      	ldr	r1, [sp, #16]
  35d6ba:	f00c f947 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  35d6be:	f7ab fb63 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35d6c2:	23ec      	movs	r3, #236
  35d6c4:	009b      	lsls	r3, r3, #2
  35d6c6:	58c3      	ldr	r3, [r0, r3]
  35d6c8:	9a03      	ldr	r2, [sp, #12]
  35d6ca:	009d      	lsls	r5, r3, #2
  35d6cc:	1914      	adds	r4, r2, r4
  35d6ce:	22ea      	movs	r2, #234
  35d6d0:	9301      	str	r3, [sp, #4]
  35d6d2:	1c21      	adds	r1, r4, #0
  35d6d4:	00d2      	lsls	r2, r2, #3
  35d6d6:	2302      	movs	r3, #2
  35d6d8:	1c28      	adds	r0, r5, #0
  35d6da:	f723 ff21 	bl	281520 <_Z11CustomAllocjPKcii>
  35d6de:	2394      	movs	r3, #148
  35d6e0:	50f0      	str	r0, [r6, r3]
  35d6e2:	1c21      	adds	r1, r4, #0
  35d6e4:	2302      	movs	r3, #2
  35d6e6:	1c28      	adds	r0, r5, #0
  35d6e8:	4a30      	ldr	r2, [pc, #192]	(35d7ac <_ZN5Menus18OptionGameSettingsC2Ev+0x180>)
  35d6ea:	f723 ff19 	bl	281520 <_Z11CustomAllocjPKcii>
  35d6ee:	2398      	movs	r3, #152
  35d6f0:	50f0      	str	r0, [r6, r3]
  35d6f2:	9b01      	ldr	r3, [sp, #4]
  35d6f4:	2b00      	cmp	r3, #0
  35d6f6:	dd2c      	ble.n	35d752 <_ZN5Menus18OptionGameSettingsC2Ev+0x126>
  35d6f8:	2100      	movs	r1, #0
  35d6fa:	468b      	mov	fp, r1
  35d6fc:	2794      	movs	r7, #148
  35d6fe:	9402      	str	r4, [sp, #8]
  35d700:	4648      	mov	r0, r9
  35d702:	f00b ffaf 	bl	369664 <_ZN10DataStream7ReadIntEv>
  35d706:	465a      	mov	r2, fp
  35d708:	0092      	lsls	r2, r2, #2
  35d70a:	4692      	mov	sl, r2
  35d70c:	4680      	mov	r8, r0
  35d70e:	9902      	ldr	r1, [sp, #8]
  35d710:	4a27      	ldr	r2, [pc, #156]	(35d7b0 <_ZN5Menus18OptionGameSettingsC2Ev+0x184>)
  35d712:	2302      	movs	r3, #2
  35d714:	0080      	lsls	r0, r0, #2
  35d716:	59f4      	ldr	r4, [r6, r7]
  35d718:	f723 ff02 	bl	281520 <_Z11CustomAllocjPKcii>
  35d71c:	4454      	add	r4, sl
  35d71e:	6020      	str	r0, [r4, #0]
  35d720:	2198      	movs	r1, #152
  35d722:	5873      	ldr	r3, [r6, r1]
  35d724:	4652      	mov	r2, sl
  35d726:	4641      	mov	r1, r8
  35d728:	5099      	str	r1, [r3, r2]
  35d72a:	2900      	cmp	r1, #0
  35d72c:	dd0c      	ble.n	35d748 <_ZN5Menus18OptionGameSettingsC2Ev+0x11c>
  35d72e:	2400      	movs	r4, #0
  35d730:	59f2      	ldr	r2, [r6, r7]
  35d732:	4651      	mov	r1, sl
  35d734:	00a3      	lsls	r3, r4, #2
  35d736:	5855      	ldr	r5, [r2, r1]
  35d738:	4648      	mov	r0, r9
  35d73a:	3401      	adds	r4, #1
  35d73c:	18ed      	adds	r5, r5, r3
  35d73e:	f00b ff91 	bl	369664 <_ZN10DataStream7ReadIntEv>
  35d742:	6028      	str	r0, [r5, #0]
  35d744:	45a0      	cmp	r8, r4
  35d746:	dcf3      	bgt.n	35d730 <_ZN5Menus18OptionGameSettingsC2Ev+0x104>
  35d748:	9b01      	ldr	r3, [sp, #4]
  35d74a:	2201      	movs	r2, #1
  35d74c:	4493      	add	fp, r2
  35d74e:	459b      	cmp	fp, r3
  35d750:	dbd6      	blt.n	35d700 <_ZN5Menus18OptionGameSettingsC2Ev+0xd4>
  35d752:	9903      	ldr	r1, [sp, #12]
  35d754:	4b17      	ldr	r3, [pc, #92]	(35d7b4 <_ZN5Menus18OptionGameSettingsC2Ev+0x188>)
  35d756:	9804      	ldr	r0, [sp, #16]
  35d758:	58cb      	ldr	r3, [r1, r3]
  35d75a:	3308      	adds	r3, #8
  35d75c:	9307      	str	r3, [sp, #28]
  35d75e:	f00c fc2f 	bl	369fc0 <_ZN9ResStreamD1Ev>
  35d762:	9a03      	ldr	r2, [sp, #12]
  35d764:	9905      	ldr	r1, [sp, #20]
  35d766:	1c30      	adds	r0, r6, #0
  35d768:	5853      	ldr	r3, [r2, r1]
  35d76a:	490b      	ldr	r1, [pc, #44]	(35d798 <_ZN5Menus18OptionGameSettingsC2Ev+0x16c>)
  35d76c:	4469      	add	r1, sp
  35d76e:	680a      	ldr	r2, [r1, #0]
  35d770:	681b      	ldr	r3, [r3, #0]
  35d772:	429a      	cmp	r2, r3
  35d774:	d107      	bne.n	35d786 <_ZN5Menus18OptionGameSettingsC2Ev+0x15a>
  35d776:	4b10      	ldr	r3, [pc, #64]	(35d7b8 <_ZN5Menus18OptionGameSettingsC2Ev+0x18c>)
  35d778:	449d      	add	sp, r3
  35d77a:	bc3c      	pop	{r2, r3, r4, r5}
  35d77c:	4690      	mov	r8, r2
  35d77e:	4699      	mov	r9, r3
  35d780:	46a2      	mov	sl, r4
  35d782:	46ab      	mov	fp, r5
  35d784:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35d786:	f721 e864 	blx	27e850 <_stack+0x1fe850>
  35d78a:	46c0      	nop			(mov r8, r8)
  35d78c:	00316546 	.word	0x00316546
  35d790:	00002ec8 	.word	0x00002ec8
  35d794:	fffffba4 	.word	0xfffffba4
  35d798:	00000454 	.word	0x00000454
  35d79c:	fff4f748 	.word	0xfff4f748
  35d7a0:	fff4ff14 	.word	0xfff4ff14
  35d7a4:	00000bf0 	.word	0x00000bf0
  35d7a8:	fff4fef8 	.word	0xfff4fef8
  35d7ac:	00000751 	.word	0x00000751
  35d7b0:	00000755 	.word	0x00000755
  35d7b4:	00002348 	.word	0x00002348
  35d7b8:	0000045c 	.word	0x0000045c
