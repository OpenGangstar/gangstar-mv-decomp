/* _ZN7Widgets6IGMenu18UpdateLocalizationEv
 * Widgets::IGMenu::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70900
 * Address: 0x0035f3a5  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70900
 * Status: analysis listing
 */

0035f3a4 <_ZN7Widgets6IGMenu18UpdateLocalizationEv>:
  35f3a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  35f3a6:	465f      	mov	r7, fp
  35f3a8:	4656      	mov	r6, sl
  35f3aa:	464d      	mov	r5, r9
  35f3ac:	4644      	mov	r4, r8
  35f3ae:	b4f0      	push	{r4, r5, r6, r7}
  35f3b0:	4e36      	ldr	r6, [pc, #216]	(35f48c <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xe8>)
  35f3b2:	4a37      	ldr	r2, [pc, #220]	(35f490 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xec>)
  35f3b4:	b0a7      	sub	sp, #156
  35f3b6:	447e      	add	r6, pc
  35f3b8:	58b3      	ldr	r3, [r6, r2]
  35f3ba:	1c07      	adds	r7, r0, #0
  35f3bc:	9203      	str	r2, [sp, #12]
  35f3be:	681b      	ldr	r3, [r3, #0]
  35f3c0:	9325      	str	r3, [sp, #148]
  35f3c2:	f7fe fe33 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  35f3c6:	f7f6 fd89 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35f3ca:	4680      	mov	r8, r0
  35f3cc:	f723 f81c 	bl	282408 <_ZN11Application11GetInstanceEv>
  35f3d0:	4b30      	ldr	r3, [pc, #192]	(35f494 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xf0>)
  35f3d2:	6bf9      	ldr	r1, [r7, #60]
  35f3d4:	58c3      	ldr	r3, [r0, r3]
  35f3d6:	4699      	mov	r9, r3
  35f3d8:	1c4b      	adds	r3, r1, #1
  35f3da:	d051      	beq.n	35f480 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xdc>
  35f3dc:	4648      	mov	r0, r9
  35f3de:	f007 fac7 	bl	366970 <_ZNK13StringManager9getStringEi>
  35f3e2:	1c02      	adds	r2, r0, #0
  35f3e4:	492c      	ldr	r1, [pc, #176]	(35f498 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xf4>)
  35f3e6:	2300      	movs	r3, #0
  35f3e8:	9300      	str	r3, [sp, #0]
  35f3ea:	1871      	adds	r1, r6, r1
  35f3ec:	4640      	mov	r0, r8
  35f3ee:	2301      	movs	r3, #1
  35f3f0:	f7f5 fc44 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  35f3f4:	4b29      	ldr	r3, [pc, #164]	(35f49c <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xf8>)
  35f3f6:	aa05      	add	r2, sp, #20
  35f3f8:	1c3d      	adds	r5, r7, #0
  35f3fa:	199b      	adds	r3, r3, r6
  35f3fc:	4692      	mov	sl, r2
  35f3fe:	1c32      	adds	r2, r6, #0
  35f400:	464f      	mov	r7, r9
  35f402:	4646      	mov	r6, r8
  35f404:	2400      	movs	r4, #0
  35f406:	469b      	mov	fp, r3
  35f408:	4690      	mov	r8, r2
  35f40a:	46a9      	mov	r9, r5
  35f40c:	696b      	ldr	r3, [r5, #20]
  35f40e:	3301      	adds	r3, #1
  35f410:	d010      	beq.n	35f434 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0x90>
  35f412:	1c22      	adds	r2, r4, #0
  35f414:	4659      	mov	r1, fp
  35f416:	4650      	mov	r0, sl
  35f418:	f71f ed62 	blx	27eee0 <_stack+0x1feee0>
  35f41c:	6969      	ldr	r1, [r5, #20]
  35f41e:	1c38      	adds	r0, r7, #0
  35f420:	f007 faa6 	bl	366970 <_ZNK13StringManager9getStringEi>
  35f424:	2300      	movs	r3, #0
  35f426:	1c02      	adds	r2, r0, #0
  35f428:	9300      	str	r3, [sp, #0]
  35f42a:	1c30      	adds	r0, r6, #0
  35f42c:	4651      	mov	r1, sl
  35f42e:	2301      	movs	r3, #1
  35f430:	f7f5 fc24 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  35f434:	3401      	adds	r4, #1
  35f436:	3508      	adds	r5, #8
  35f438:	2c05      	cmp	r4, #5
  35f43a:	d1e7      	bne.n	35f40c <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0x68>
  35f43c:	464b      	mov	r3, r9
  35f43e:	46b9      	mov	r9, r7
  35f440:	4642      	mov	r2, r8
  35f442:	6c19      	ldr	r1, [r3, #64]
  35f444:	4648      	mov	r0, r9
  35f446:	46b0      	mov	r8, r6
  35f448:	1c16      	adds	r6, r2, #0
  35f44a:	f007 fa91 	bl	366970 <_ZNK13StringManager9getStringEi>
  35f44e:	4914      	ldr	r1, [pc, #80]	(35f4a0 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xfc>)
  35f450:	2300      	movs	r3, #0
  35f452:	1c02      	adds	r2, r0, #0
  35f454:	1871      	adds	r1, r6, r1
  35f456:	9300      	str	r3, [sp, #0]
  35f458:	4640      	mov	r0, r8
  35f45a:	2301      	movs	r3, #1
  35f45c:	f7f5 fc0e 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  35f460:	4640      	mov	r0, r8
  35f462:	f7f6 fe6f 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  35f466:	9a03      	ldr	r2, [sp, #12]
  35f468:	58b3      	ldr	r3, [r6, r2]
  35f46a:	9a25      	ldr	r2, [sp, #148]
  35f46c:	681b      	ldr	r3, [r3, #0]
  35f46e:	429a      	cmp	r2, r3
  35f470:	d109      	bne.n	35f486 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0xe2>
  35f472:	b027      	add	sp, #156
  35f474:	bc3c      	pop	{r2, r3, r4, r5}
  35f476:	4690      	mov	r8, r2
  35f478:	4699      	mov	r9, r3
  35f47a:	46a2      	mov	sl, r4
  35f47c:	46ab      	mov	fp, r5
  35f47e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35f480:	4a08      	ldr	r2, [pc, #32]	(35f4a4 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0x100>)
  35f482:	18b2      	adds	r2, r6, r2
  35f484:	e7ae      	b.n	35f3e4 <_ZN7Widgets6IGMenu18UpdateLocalizationEv+0x40>
  35f486:	f71f e9e4 	blx	27e850 <_stack+0x1fe850>
  35f48a:	46c0      	nop			(mov r8, r8)
  35f48c:	003147ce 	.word	0x003147ce
  35f490:	00002ec8 	.word	0x00002ec8
  35f494:	000179e0 	.word	0x000179e0
  35f498:	fff4f9f4 	.word	0xfff4f9f4
  35f49c:	fff50418 	.word	0xfff50418
  35f4a0:	fff50444 	.word	0xfff50444
  35f4a4:	fff87614 	.word	0xfff87614
