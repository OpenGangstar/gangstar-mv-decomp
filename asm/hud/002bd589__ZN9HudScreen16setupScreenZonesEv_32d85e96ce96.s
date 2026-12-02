/* _ZN9HudScreen16setupScreenZonesEv
 * HudScreen::setupScreenZones()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56187
 * Address: 0x002bd589  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56187
 * Status: analysis listing
 */

002bd588 <_ZN9HudScreen16setupScreenZonesEv>:
  2bd588:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bd58a:	465f      	mov	r7, fp
  2bd58c:	4656      	mov	r6, sl
  2bd58e:	464d      	mov	r5, r9
  2bd590:	4644      	mov	r4, r8
  2bd592:	b4f0      	push	{r4, r5, r6, r7}
  2bd594:	b083      	sub	sp, #12
  2bd596:	1c04      	adds	r4, r0, #0
  2bd598:	f7c4 ff36 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd59c:	466a      	mov	r2, sp
  2bd59e:	a901      	add	r1, sp, #4
  2bd5a0:	f7c6 f894 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  2bd5a4:	9e01      	ldr	r6, [sp, #4]
  2bd5a6:	9f00      	ldr	r7, [sp, #0]
  2bd5a8:	4d4f      	ldr	r5, [pc, #316]	(2bd6e8 <_ZN9HudScreen16setupScreenZonesEv+0x160>)
  2bd5aa:	1076      	asrs	r6, r6, #1
  2bd5ac:	1c30      	adds	r0, r6, #0
  2bd5ae:	f7c1 ebf0 	blx	27ed90 <_stack+0x1fed90>
  2bd5b2:	00b3      	lsls	r3, r6, #2
  2bd5b4:	199b      	adds	r3, r3, r6
  2bd5b6:	4680      	mov	r8, r0
  2bd5b8:	0098      	lsls	r0, r3, #2
  2bd5ba:	1818      	adds	r0, r3, r0
  2bd5bc:	f7c1 ebe8 	blx	27ed90 <_stack+0x1fed90>
  2bd5c0:	494a      	ldr	r1, [pc, #296]	(2bd6ec <_ZN9HudScreen16setupScreenZonesEv+0x164>)
  2bd5c2:	4681      	mov	r9, r0
  2bd5c4:	f7c1 ede2 	blx	27f18c <_stack+0x1ff18c>
  2bd5c8:	1c01      	adds	r1, r0, #0
  2bd5ca:	4640      	mov	r0, r8
  2bd5cc:	f7c1 ed06 	blx	27efdc <_stack+0x1fefdc>
  2bd5d0:	f7c1 e9e0 	blx	27e994 <_stack+0x1fe994>
  2bd5d4:	107f      	asrs	r7, r7, #1
  2bd5d6:	6760      	str	r0, [r4, #116]
  2bd5d8:	1c38      	adds	r0, r7, #0
  2bd5da:	f7c1 ebda 	blx	27ed90 <_stack+0x1fed90>
  2bd5de:	2332      	movs	r3, #50
  2bd5e0:	4682      	mov	sl, r0
  2bd5e2:	1c18      	adds	r0, r3, #0
  2bd5e4:	4378      	muls	r0, r7
  2bd5e6:	f7c1 ebd4 	blx	27ed90 <_stack+0x1fed90>
  2bd5ea:	4940      	ldr	r1, [pc, #256]	(2bd6ec <_ZN9HudScreen16setupScreenZonesEv+0x164>)
  2bd5ec:	4683      	mov	fp, r0
  2bd5ee:	f7c1 edce 	blx	27f18c <_stack+0x1ff18c>
  2bd5f2:	1c01      	adds	r1, r0, #0
  2bd5f4:	4650      	mov	r0, sl
  2bd5f6:	f7c1 ecf2 	blx	27efdc <_stack+0x1fefdc>
  2bd5fa:	f7c1 e9cc 	blx	27e994 <_stack+0x1fe994>
  2bd5fe:	493c      	ldr	r1, [pc, #240]	(2bd6f0 <_ZN9HudScreen16setupScreenZonesEv+0x168>)
  2bd600:	67a0      	str	r0, [r4, #120]
  2bd602:	4648      	mov	r0, r9
  2bd604:	f7c1 edc2 	blx	27f18c <_stack+0x1ff18c>
  2bd608:	1c01      	adds	r1, r0, #0
  2bd60a:	4640      	mov	r0, r8
  2bd60c:	f7c1 ece6 	blx	27efdc <_stack+0x1fefdc>
  2bd610:	f7c1 e9c0 	blx	27e994 <_stack+0x1fe994>
  2bd614:	4936      	ldr	r1, [pc, #216]	(2bd6f0 <_ZN9HudScreen16setupScreenZonesEv+0x168>)
  2bd616:	67e0      	str	r0, [r4, #124]
  2bd618:	4658      	mov	r0, fp
  2bd61a:	f7c1 edb8 	blx	27f18c <_stack+0x1ff18c>
  2bd61e:	1c01      	adds	r1, r0, #0
  2bd620:	4650      	mov	r0, sl
  2bd622:	f7c1 ecdc 	blx	27efdc <_stack+0x1fefdc>
  2bd626:	f7c1 e9b6 	blx	27e994 <_stack+0x1fe994>
  2bd62a:	2380      	movs	r3, #128
  2bd62c:	50e0      	str	r0, [r4, r3]
  2bd62e:	2332      	movs	r3, #50
  2bd630:	1c18      	adds	r0, r3, #0
  2bd632:	4370      	muls	r0, r6
  2bd634:	f7c1 ebac 	blx	27ed90 <_stack+0x1fed90>
  2bd638:	492c      	ldr	r1, [pc, #176]	(2bd6ec <_ZN9HudScreen16setupScreenZonesEv+0x164>)
  2bd63a:	4681      	mov	r9, r0
  2bd63c:	f7c1 eda6 	blx	27f18c <_stack+0x1ff18c>
  2bd640:	1c01      	adds	r1, r0, #0
  2bd642:	4640      	mov	r0, r8
  2bd644:	f7c1 ecca 	blx	27efdc <_stack+0x1fefdc>
  2bd648:	f7c1 e9a4 	blx	27e994 <_stack+0x1fe994>
  2bd64c:	2384      	movs	r3, #132
  2bd64e:	50e0      	str	r0, [r4, r3]
  2bd650:	00bb      	lsls	r3, r7, #2
  2bd652:	19db      	adds	r3, r3, r7
  2bd654:	0118      	lsls	r0, r3, #4
  2bd656:	1ac0      	subs	r0, r0, r3
  2bd658:	f7c1 eb9a 	blx	27ed90 <_stack+0x1fed90>
  2bd65c:	4923      	ldr	r1, [pc, #140]	(2bd6ec <_ZN9HudScreen16setupScreenZonesEv+0x164>)
  2bd65e:	4683      	mov	fp, r0
  2bd660:	f7c1 ed94 	blx	27f18c <_stack+0x1ff18c>
  2bd664:	1c01      	adds	r1, r0, #0
  2bd666:	4650      	mov	r0, sl
  2bd668:	f7c1 ecb8 	blx	27efdc <_stack+0x1fefdc>
  2bd66c:	f7c1 e992 	blx	27e994 <_stack+0x1fe994>
  2bd670:	2388      	movs	r3, #136
  2bd672:	50e0      	str	r0, [r4, r3]
  2bd674:	491e      	ldr	r1, [pc, #120]	(2bd6f0 <_ZN9HudScreen16setupScreenZonesEv+0x168>)
  2bd676:	4648      	mov	r0, r9
  2bd678:	f7c1 ed88 	blx	27f18c <_stack+0x1ff18c>
  2bd67c:	1c01      	adds	r1, r0, #0
  2bd67e:	4640      	mov	r0, r8
  2bd680:	f7c1 ecac 	blx	27efdc <_stack+0x1fefdc>
  2bd684:	f7c1 e986 	blx	27e994 <_stack+0x1fe994>
  2bd688:	238c      	movs	r3, #140
  2bd68a:	50e0      	str	r0, [r4, r3]
  2bd68c:	4918      	ldr	r1, [pc, #96]	(2bd6f0 <_ZN9HudScreen16setupScreenZonesEv+0x168>)
  2bd68e:	4658      	mov	r0, fp
  2bd690:	f7c1 ed7c 	blx	27f18c <_stack+0x1ff18c>
  2bd694:	1c01      	adds	r1, r0, #0
  2bd696:	4650      	mov	r0, sl
  2bd698:	f7c1 eca0 	blx	27efdc <_stack+0x1fefdc>
  2bd69c:	f7c1 e97a 	blx	27e994 <_stack+0x1fe994>
  2bd6a0:	2390      	movs	r3, #144
  2bd6a2:	50e0      	str	r0, [r4, r3]
  2bd6a4:	2064      	movs	r0, #100
  2bd6a6:	f7c4 f80f 	bl	2816c8 <_Znaj>
  2bd6aa:	4912      	ldr	r1, [pc, #72]	(2bd6f4 <_ZN9HudScreen16setupScreenZonesEv+0x16c>)
  2bd6ac:	447d      	add	r5, pc
  2bd6ae:	1c3b      	adds	r3, r7, #0
  2bd6b0:	1869      	adds	r1, r5, r1
  2bd6b2:	1c32      	adds	r2, r6, #0
  2bd6b4:	4680      	mov	r8, r0
  2bd6b6:	f7c1 ec14 	blx	27eee0 <_stack+0x1feee0>
  2bd6ba:	4640      	mov	r0, r8
  2bd6bc:	f7c3 feb2 	bl	281424 <_ZdlPv>
  2bd6c0:	2064      	movs	r0, #100
  2bd6c2:	f7c4 f801 	bl	2816c8 <_Znaj>
  2bd6c6:	490c      	ldr	r1, [pc, #48]	(2bd6f8 <_ZN9HudScreen16setupScreenZonesEv+0x170>)
  2bd6c8:	1c06      	adds	r6, r0, #0
  2bd6ca:	6f62      	ldr	r2, [r4, #116]
  2bd6cc:	1869      	adds	r1, r5, r1
  2bd6ce:	6fa3      	ldr	r3, [r4, #120]
  2bd6d0:	f7c1 ec06 	blx	27eee0 <_stack+0x1feee0>
  2bd6d4:	1c30      	adds	r0, r6, #0
  2bd6d6:	f7c3 fea5 	bl	281424 <_ZdlPv>
  2bd6da:	b003      	add	sp, #12
  2bd6dc:	bc3c      	pop	{r2, r3, r4, r5}
  2bd6de:	4690      	mov	r8, r2
  2bd6e0:	4699      	mov	r9, r3
  2bd6e2:	46a2      	mov	sl, r4
  2bd6e4:	46ab      	mov	fp, r5
  2bd6e6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bd6e8:	003b64d8 	.word	0x003b64d8
  2bd6ec:	bc23d70a 	.word	0xbc23d70a
  2bd6f0:	3c23d70a 	.word	0x3c23d70a
  2bd6f4:	fff46110 	.word	0xfff46110
  2bd6f8:	fff46128 	.word	0xfff46128
