/* _ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE
 * Menus::Achievement::SetAchievement(AchievementManager::Achievement const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48760
 * Address: 0x0035a3a5  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48760
 * Status: analysis listing
 */

0035a3a4 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE>:
  35a3a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  35a3a6:	4647      	mov	r7, r8
  35a3a8:	b480      	push	{r7}
  35a3aa:	4c24      	ldr	r4, [pc, #144]	(35a43c <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0x98>)
  35a3ac:	4a24      	ldr	r2, [pc, #144]	(35a440 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0x9c>)
  35a3ae:	b08a      	sub	sp, #40
  35a3b0:	447c      	add	r4, pc
  35a3b2:	58a3      	ldr	r3, [r4, r2]
  35a3b4:	1c0e      	adds	r6, r1, #0
  35a3b6:	4690      	mov	r8, r2
  35a3b8:	681b      	ldr	r3, [r3, #0]
  35a3ba:	2500      	movs	r5, #0
  35a3bc:	9309      	str	r3, [sp, #36]
  35a3be:	f7fb fd8d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a3c2:	23f6      	movs	r3, #246
  35a3c4:	005b      	lsls	r3, r3, #1
  35a3c6:	58c3      	ldr	r3, [r0, r3]
  35a3c8:	2b0a      	cmp	r3, #10
  35a3ca:	dd03      	ble.n	35a3d4 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0x30>
  35a3cc:	23f4      	movs	r3, #244
  35a3ce:	005b      	lsls	r3, r3, #1
  35a3d0:	58c3      	ldr	r3, [r0, r3]
  35a3d2:	6a9d      	ldr	r5, [r3, #40]
  35a3d4:	6931      	ldr	r1, [r6, #16]
  35a3d6:	1c28      	adds	r0, r5, #0
  35a3d8:	f003 fe42 	bl	35e060 <_ZN7Widgets11Achievement8SetTitleEi>
  35a3dc:	4b19      	ldr	r3, [pc, #100]	(35a444 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0xa0>)
  35a3de:	9305      	str	r3, [sp, #20]
  35a3e0:	4b19      	ldr	r3, [pc, #100]	(35a448 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0xa4>)
  35a3e2:	9306      	str	r3, [sp, #24]
  35a3e4:	4b19      	ldr	r3, [pc, #100]	(35a44c <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0xa8>)
  35a3e6:	9307      	str	r3, [sp, #28]
  35a3e8:	2300      	movs	r3, #0
  35a3ea:	9308      	str	r3, [sp, #32]
  35a3ec:	69b3      	ldr	r3, [r6, #24]
  35a3ee:	2b09      	cmp	r3, #9
  35a3f0:	dd19      	ble.n	35a426 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0x82>
  35a3f2:	4917      	ldr	r1, [pc, #92]	(35a450 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0xac>)
  35a3f4:	af01      	add	r7, sp, #4
  35a3f6:	1c38      	adds	r0, r7, #0
  35a3f8:	1861      	adds	r1, r4, r1
  35a3fa:	1c1a      	adds	r2, r3, #0
  35a3fc:	f724 ed70 	blx	27eee0 <_stack+0x1feee0>
  35a400:	ae05      	add	r6, sp, #20
  35a402:	1c39      	adds	r1, r7, #0
  35a404:	1c30      	adds	r0, r6, #0
  35a406:	f724 eec8 	blx	27f198 <_stack+0x1ff198>
  35a40a:	1c28      	adds	r0, r5, #0
  35a40c:	1c31      	adds	r1, r6, #0
  35a40e:	f006 f815 	bl	36043c <_ZN7Widgets11Achievement7SetIconEPKc>
  35a412:	4642      	mov	r2, r8
  35a414:	58a3      	ldr	r3, [r4, r2]
  35a416:	9a09      	ldr	r2, [sp, #36]
  35a418:	681b      	ldr	r3, [r3, #0]
  35a41a:	429a      	cmp	r2, r3
  35a41c:	d10b      	bne.n	35a436 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0x92>
  35a41e:	b00a      	add	sp, #40
  35a420:	bc04      	pop	{r2}
  35a422:	4690      	mov	r8, r2
  35a424:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35a426:	490b      	ldr	r1, [pc, #44]	(35a454 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0xb0>)
  35a428:	af01      	add	r7, sp, #4
  35a42a:	1c38      	adds	r0, r7, #0
  35a42c:	1861      	adds	r1, r4, r1
  35a42e:	2200      	movs	r2, #0
  35a430:	f724 ed56 	blx	27eee0 <_stack+0x1feee0>
  35a434:	e7e4      	b.n	35a400 <_ZN5Menus11Achievement14SetAchievementEPKN18AchievementManager11AchievementE+0x5c>
  35a436:	f724 ea0c 	blx	27e850 <_stack+0x1fe850>
  35a43a:	46c0      	nop			(mov r8, r8)
  35a43c:	003197d4 	.word	0x003197d4
  35a440:	00002ec8 	.word	0x00002ec8
  35a444:	69686361 	.word	0x69686361
  35a448:	6d657665 	.word	0x6d657665
  35a44c:	00746e65 	.word	0x00746e65
  35a450:	fff66350 	.word	0xfff66350
  35a454:	fff4fe0c 	.word	0xfff4fe0c
