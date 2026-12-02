/* _ZN7Widgets12Achievements18UpdateLocalizationEv
 * Widgets::Achievements::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48553
 * Address: 0x0036045d  Size: 0x21c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48553
 * Status: analysis listing
 */

0036045c <_ZN7Widgets12Achievements18UpdateLocalizationEv>:
  36045c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36045e:	465f      	mov	r7, fp
  360460:	4656      	mov	r6, sl
  360462:	464d      	mov	r5, r9
  360464:	4644      	mov	r4, r8
  360466:	b4f0      	push	{r4, r5, r6, r7}
  360468:	4975      	ldr	r1, [pc, #468]	(360640 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1e4>)
  36046a:	4a76      	ldr	r2, [pc, #472]	(360644 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1e8>)
  36046c:	4c76      	ldr	r4, [pc, #472]	(360648 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1ec>)
  36046e:	4688      	mov	r8, r1
  360470:	44f8      	add	r8, pc
  360472:	4641      	mov	r1, r8
  360474:	588b      	ldr	r3, [r1, r2]
  360476:	44a5      	add	sp, r4
  360478:	9208      	str	r2, [sp, #32]
  36047a:	681b      	ldr	r3, [r3, #0]
  36047c:	1c06      	adds	r6, r0, #0
  36047e:	2500      	movs	r5, #0
  360480:	93ad      	str	r3, [sp, #692]
  360482:	f721 ffc1 	bl	282408 <_ZN11Application11GetInstanceEv>
  360486:	4b71      	ldr	r3, [pc, #452]	(36064c <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1f0>)
  360488:	ac8d      	add	r4, sp, #564
  36048a:	58c3      	ldr	r3, [r0, r3]
  36048c:	469b      	mov	fp, r3
  36048e:	f7f5 fd25 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  360492:	4b6f      	ldr	r3, [pc, #444]	(360650 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1f4>)
  360494:	4642      	mov	r2, r8
  360496:	496f      	ldr	r1, [pc, #444]	(360654 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1f8>)
  360498:	58d3      	ldr	r3, [r2, r3]
  36049a:	4a6f      	ldr	r2, [pc, #444]	(360658 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1fc>)
  36049c:	4681      	mov	r9, r0
  36049e:	681b      	ldr	r3, [r3, #0]
  3604a0:	9104      	str	r1, [sp, #16]
  3604a2:	9205      	str	r2, [sp, #20]
  3604a4:	9307      	str	r3, [sp, #28]
  3604a6:	4b6d      	ldr	r3, [pc, #436]	(36065c <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x200>)
  3604a8:	9303      	str	r3, [sp, #12]
  3604aa:	4b6d      	ldr	r3, [pc, #436]	(360660 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x204>)
  3604ac:	4443      	add	r3, r8
  3604ae:	9306      	str	r3, [sp, #24]
  3604b0:	4b6c      	ldr	r3, [pc, #432]	(360664 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x208>)
  3604b2:	4443      	add	r3, r8
  3604b4:	9309      	str	r3, [sp, #36]
  3604b6:	4b6c      	ldr	r3, [pc, #432]	(360668 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x20c>)
  3604b8:	4443      	add	r3, r8
  3604ba:	930a      	str	r3, [sp, #40]
  3604bc:	4b6b      	ldr	r3, [pc, #428]	(36066c <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x210>)
  3604be:	4443      	add	r3, r8
  3604c0:	930b      	str	r3, [sp, #44]
  3604c2:	238c      	movs	r3, #140
  3604c4:	58f7      	ldr	r7, [r6, r3]
  3604c6:	6970      	ldr	r0, [r6, #20]
  3604c8:	1cbb      	adds	r3, r7, #2
  3604ca:	1828      	adds	r0, r5, r0
  3604cc:	1c19      	adds	r1, r3, #0
  3604ce:	469a      	mov	sl, r3
  3604d0:	f71e ec2e 	blx	27ed30 <_stack+0x1fed30>
  3604d4:	2900      	cmp	r1, #0
  3604d6:	da00      	bge.n	3604da <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x7e>
  3604d8:	e0a1      	b.n	36061e <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1c2>
  3604da:	42b9      	cmp	r1, r7
  3604dc:	db00      	blt.n	3604e0 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x84>
  3604de:	e074      	b.n	3605ca <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x16e>
  3604e0:	310a      	adds	r1, #10
  3604e2:	0089      	lsls	r1, r1, #2
  3604e4:	1871      	adds	r1, r6, r1
  3604e6:	6849      	ldr	r1, [r1, #4]
  3604e8:	9807      	ldr	r0, [sp, #28]
  3604ea:	f76c fb87 	bl	2ccbfc <_ZNK18AchievementManager20getAchievementFromIDEi>
  3604ee:	9a03      	ldr	r2, [sp, #12]
  3604f0:	1c07      	adds	r7, r0, #0
  3604f2:	1c20      	adds	r0, r4, #0
  3604f4:	1c11      	adds	r1, r2, #0
  3604f6:	4441      	add	r1, r8
  3604f8:	1c2a      	adds	r2, r5, #0
  3604fa:	f71e ecf2 	blx	27eee0 <_stack+0x1feee0>
  3604fe:	6939      	ldr	r1, [r7, #16]
  360500:	4658      	mov	r0, fp
  360502:	f006 fa35 	bl	366970 <_ZNK13StringManager9getStringEi>
  360506:	2300      	movs	r3, #0
  360508:	1c02      	adds	r2, r0, #0
  36050a:	9300      	str	r3, [sp, #0]
  36050c:	4648      	mov	r0, r9
  36050e:	1c21      	adds	r1, r4, #0
  360510:	469a      	mov	sl, r3
  360512:	2301      	movs	r3, #1
  360514:	f7f4 fbb2 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  360518:	9a04      	ldr	r2, [sp, #16]
  36051a:	1c20      	adds	r0, r4, #0
  36051c:	1c11      	adds	r1, r2, #0
  36051e:	4441      	add	r1, r8
  360520:	1c2a      	adds	r2, r5, #0
  360522:	f71e ecde 	blx	27eee0 <_stack+0x1feee0>
  360526:	697a      	ldr	r2, [r7, #20]
  360528:	2302      	movs	r3, #2
  36052a:	1c11      	adds	r1, r2, #0
  36052c:	4019      	ands	r1, r3
  36052e:	9102      	str	r1, [sp, #8]
  360530:	d100      	bne.n	360534 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0xd8>
  360532:	e076      	b.n	360622 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1c6>
  360534:	68f9      	ldr	r1, [r7, #12]
  360536:	4658      	mov	r0, fp
  360538:	f006 fa1a 	bl	366970 <_ZNK13StringManager9getStringEi>
  36053c:	494c      	ldr	r1, [pc, #304]	(360670 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x214>)
  36053e:	466b      	mov	r3, sp
  360540:	3334      	adds	r3, #52
  360542:	1c02      	adds	r2, r0, #0
  360544:	4441      	add	r1, r8
  360546:	1c18      	adds	r0, r3, #0
  360548:	9302      	str	r3, [sp, #8]
  36054a:	f71e ecca 	blx	27eee0 <_stack+0x1feee0>
  36054e:	4651      	mov	r1, sl
  360550:	9100      	str	r1, [sp, #0]
  360552:	4648      	mov	r0, r9
  360554:	1c21      	adds	r1, r4, #0
  360556:	9a02      	ldr	r2, [sp, #8]
  360558:	2301      	movs	r3, #1
  36055a:	f7f4 fb8f 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  36055e:	9a05      	ldr	r2, [sp, #20]
  360560:	1c20      	adds	r0, r4, #0
  360562:	1c11      	adds	r1, r2, #0
  360564:	4441      	add	r1, r8
  360566:	1c2a      	adds	r2, r5, #0
  360568:	f71e ecba 	blx	27eee0 <_stack+0x1feee0>
  36056c:	68b0      	ldr	r0, [r6, #8]
  36056e:	2201      	movs	r2, #1
  360570:	1c21      	adds	r1, r4, #0
  360572:	f051 f9df 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  360576:	697b      	ldr	r3, [r7, #20]
  360578:	68b0      	ldr	r0, [r6, #8]
  36057a:	9a0b      	ldr	r2, [sp, #44]
  36057c:	0799      	lsls	r1, r3, #30
  36057e:	d401      	bmi.n	360584 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x128>
  360580:	4a3c      	ldr	r2, [pc, #240]	(360674 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x218>)
  360582:	4442      	add	r2, r8
  360584:	2300      	movs	r3, #0
  360586:	1c21      	adds	r1, r4, #0
  360588:	f053 f8da 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  36058c:	9909      	ldr	r1, [sp, #36]
  36058e:	1c2a      	adds	r2, r5, #0
  360590:	1c20      	adds	r0, r4, #0
  360592:	f71e eca6 	blx	27eee0 <_stack+0x1feee0>
  360596:	2300      	movs	r3, #0
  360598:	68b0      	ldr	r0, [r6, #8]
  36059a:	1c21      	adds	r1, r4, #0
  36059c:	9a0a      	ldr	r2, [sp, #40]
  36059e:	9300      	str	r3, [sp, #0]
  3605a0:	f054 fa78 	bl	3b4a94 <_ZN8RenderFX16InvokeASCallbackEPKcS1_PKN7gameswf8as_valueEi>
  3605a4:	3501      	adds	r5, #1
  3605a6:	2d04      	cmp	r5, #4
  3605a8:	d18b      	bne.n	3604c2 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x66>
  3605aa:	9a08      	ldr	r2, [sp, #32]
  3605ac:	4641      	mov	r1, r8
  3605ae:	588b      	ldr	r3, [r1, r2]
  3605b0:	9aad      	ldr	r2, [sp, #692]
  3605b2:	681b      	ldr	r3, [r3, #0]
  3605b4:	429a      	cmp	r2, r3
  3605b6:	d141      	bne.n	36063c <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x1e0>
  3605b8:	23af      	movs	r3, #175
  3605ba:	009b      	lsls	r3, r3, #2
  3605bc:	449d      	add	sp, r3
  3605be:	bc3c      	pop	{r2, r3, r4, r5}
  3605c0:	4690      	mov	r8, r2
  3605c2:	4699      	mov	r9, r3
  3605c4:	46a2      	mov	sl, r4
  3605c6:	46ab      	mov	fp, r5
  3605c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3605ca:	9a03      	ldr	r2, [sp, #12]
  3605cc:	1c20      	adds	r0, r4, #0
  3605ce:	2700      	movs	r7, #0
  3605d0:	1c11      	adds	r1, r2, #0
  3605d2:	4441      	add	r1, r8
  3605d4:	1c2a      	adds	r2, r5, #0
  3605d6:	f71e ec84 	blx	27eee0 <_stack+0x1feee0>
  3605da:	4648      	mov	r0, r9
  3605dc:	1c21      	adds	r1, r4, #0
  3605de:	9a06      	ldr	r2, [sp, #24]
  3605e0:	2300      	movs	r3, #0
  3605e2:	9700      	str	r7, [sp, #0]
  3605e4:	f7f4 fb4a 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  3605e8:	9b04      	ldr	r3, [sp, #16]
  3605ea:	1c2a      	adds	r2, r5, #0
  3605ec:	1c20      	adds	r0, r4, #0
  3605ee:	1c19      	adds	r1, r3, #0
  3605f0:	4441      	add	r1, r8
  3605f2:	f71e ec76 	blx	27eee0 <_stack+0x1feee0>
  3605f6:	4648      	mov	r0, r9
  3605f8:	1c21      	adds	r1, r4, #0
  3605fa:	9a06      	ldr	r2, [sp, #24]
  3605fc:	2300      	movs	r3, #0
  3605fe:	9700      	str	r7, [sp, #0]
  360600:	f7f4 fb3c 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  360604:	9a05      	ldr	r2, [sp, #20]
  360606:	1c20      	adds	r0, r4, #0
  360608:	1c11      	adds	r1, r2, #0
  36060a:	4441      	add	r1, r8
  36060c:	1c2a      	adds	r2, r5, #0
  36060e:	f71e ec68 	blx	27eee0 <_stack+0x1feee0>
  360612:	68b0      	ldr	r0, [r6, #8]
  360614:	1c21      	adds	r1, r4, #0
  360616:	2200      	movs	r2, #0
  360618:	f051 f98c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  36061c:	e7c2      	b.n	3605a4 <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x148>
  36061e:	4451      	add	r1, sl
  360620:	e75b      	b.n	3604da <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x7e>
  360622:	68f9      	ldr	r1, [r7, #12]
  360624:	4658      	mov	r0, fp
  360626:	f006 f9a3 	bl	366970 <_ZNK13StringManager9getStringEi>
  36062a:	9b02      	ldr	r3, [sp, #8]
  36062c:	1c02      	adds	r2, r0, #0
  36062e:	1c21      	adds	r1, r4, #0
  360630:	9300      	str	r3, [sp, #0]
  360632:	4648      	mov	r0, r9
  360634:	2301      	movs	r3, #1
  360636:	f7f4 fb21 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  36063a:	e790      	b.n	36055e <_ZN7Widgets12Achievements18UpdateLocalizationEv+0x102>
  36063c:	f71e e908 	blx	27e850 <_stack+0x1fe850>
  360640:	00313714 	.word	0x00313714
  360644:	00002ec8 	.word	0x00002ec8
  360648:	fffffd44 	.word	0xfffffd44
  36064c:	000179e0 	.word	0x000179e0
  360650:	00000950 	.word	0x00000950
  360654:	fff506f4 	.word	0xfff506f4
  360658:	fff50758 	.word	0xfff50758
  36065c:	fff506b8 	.word	0xfff506b8
  360660:	fff87614 	.word	0xfff87614
  360664:	fff507a0 	.word	0xfff507a0
  360668:	fff507d4 	.word	0xfff507d4
  36066c:	fff50798 	.word	0xfff50798
  360670:	fff50738 	.word	0xfff50738
  360674:	fff50790 	.word	0xfff50790
