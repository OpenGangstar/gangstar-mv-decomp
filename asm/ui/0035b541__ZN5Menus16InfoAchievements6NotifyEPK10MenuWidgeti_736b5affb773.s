/* _ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti
 * Menus::InfoAchievements::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58555
 * Address: 0x0035b541  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58555
 * Status: analysis listing
 */

0035b540 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti>:
  35b540:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35b542:	4c30      	ldr	r4, [pc, #192]	(35b604 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0xc4>)
  35b544:	1c0d      	adds	r5, r1, #0
  35b546:	1c16      	adds	r6, r2, #0
  35b548:	447c      	add	r4, pc
  35b54a:	f7ff ff7b 	bl	35b444 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti>
  35b54e:	2800      	cmp	r0, #0
  35b550:	d001      	beq.n	35b556 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x16>
  35b552:	2001      	movs	r0, #1
  35b554:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35b556:	f7fa fcc1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b55a:	23f6      	movs	r3, #246
  35b55c:	005b      	lsls	r3, r3, #1
  35b55e:	58c3      	ldr	r3, [r0, r3]
  35b560:	2700      	movs	r7, #0
  35b562:	2b12      	cmp	r3, #18
  35b564:	dc03      	bgt.n	35b56e <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x2e>
  35b566:	42bd      	cmp	r5, r7
  35b568:	d007      	beq.n	35b57a <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x3a>
  35b56a:	2000      	movs	r0, #0
  35b56c:	e7f2      	b.n	35b554 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x14>
  35b56e:	23f4      	movs	r3, #244
  35b570:	005b      	lsls	r3, r3, #1
  35b572:	58c3      	ldr	r3, [r0, r3]
  35b574:	6c9f      	ldr	r7, [r3, #72]
  35b576:	42bd      	cmp	r5, r7
  35b578:	d1f7      	bne.n	35b56a <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x2a>
  35b57a:	1e73      	subs	r3, r6, #1
  35b57c:	2b01      	cmp	r3, #1
  35b57e:	d8f4      	bhi.n	35b56a <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x2a>
  35b580:	f7fa fcac 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b584:	23f6      	movs	r3, #246
  35b586:	005b      	lsls	r3, r3, #1
  35b588:	58c3      	ldr	r3, [r0, r3]
  35b58a:	2500      	movs	r5, #0
  35b58c:	2b0f      	cmp	r3, #15
  35b58e:	dd03      	ble.n	35b598 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x58>
  35b590:	23f4      	movs	r3, #244
  35b592:	005b      	lsls	r3, r3, #1
  35b594:	58c3      	ldr	r3, [r0, r3]
  35b596:	6bdd      	ldr	r5, [r3, #60]
  35b598:	1c38      	adds	r0, r7, #0
  35b59a:	f002 fdcf 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35b59e:	4b1a      	ldr	r3, [pc, #104]	(35b608 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0xc8>)
  35b5a0:	00c0      	lsls	r0, r0, #3
  35b5a2:	18e4      	adds	r4, r4, r3
  35b5a4:	5901      	ldr	r1, [r0, r4]
  35b5a6:	1c28      	adds	r0, r5, #0
  35b5a8:	f002 fd54 	bl	35e054 <_ZN7Widgets5Title9SetTextIdEi>
  35b5ac:	1c38      	adds	r0, r7, #0
  35b5ae:	f002 fdc5 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35b5b2:	00c0      	lsls	r0, r0, #3
  35b5b4:	1824      	adds	r4, r4, r0
  35b5b6:	6861      	ldr	r1, [r4, #4]
  35b5b8:	1c28      	adds	r0, r5, #0
  35b5ba:	f005 fb11 	bl	360be0 <_ZN7Widgets5Title7SetIconEPKc>
  35b5be:	682b      	ldr	r3, [r5, #0]
  35b5c0:	1c28      	adds	r0, r5, #0
  35b5c2:	2400      	movs	r4, #0
  35b5c4:	699b      	ldr	r3, [r3, #24]
  35b5c6:	4798      	blx	r3
  35b5c8:	f7fa fc88 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b5cc:	23f6      	movs	r3, #246
  35b5ce:	005b      	lsls	r3, r3, #1
  35b5d0:	58c3      	ldr	r3, [r0, r3]
  35b5d2:	2b0b      	cmp	r3, #11
  35b5d4:	dd03      	ble.n	35b5de <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x9e>
  35b5d6:	23f4      	movs	r3, #244
  35b5d8:	005b      	lsls	r3, r3, #1
  35b5da:	58c3      	ldr	r3, [r0, r3]
  35b5dc:	6adc      	ldr	r4, [r3, #44]
  35b5de:	1c38      	adds	r0, r7, #0
  35b5e0:	f002 fdac 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35b5e4:	1c01      	adds	r1, r0, #0
  35b5e6:	1c20      	adds	r0, r4, #0
  35b5e8:	f004 fe8e 	bl	360308 <_ZN7Widgets12Achievements11SetCategoryEi>
  35b5ec:	2e01      	cmp	r6, #1
  35b5ee:	d1b0      	bne.n	35b552 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x12>
  35b5f0:	1c20      	adds	r0, r4, #0
  35b5f2:	f003 fc69 	bl	35eec8 <_ZN7Widgets12Achievements5ResetEv>
  35b5f6:	6823      	ldr	r3, [r4, #0]
  35b5f8:	1c20      	adds	r0, r4, #0
  35b5fa:	699b      	ldr	r3, [r3, #24]
  35b5fc:	4798      	blx	r3
  35b5fe:	2001      	movs	r0, #1
  35b600:	e7a8      	b.n	35b554 <_ZN5Menus16InfoAchievements6NotifyEPK10MenuWidgeti+0x14>
  35b602:	46c0      	nop			(mov r8, r8)
  35b604:	0031863c 	.word	0x0031863c
  35b608:	fffc9968 	.word	0xfffc9968
