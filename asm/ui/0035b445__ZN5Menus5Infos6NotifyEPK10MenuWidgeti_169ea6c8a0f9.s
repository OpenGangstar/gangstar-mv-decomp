/* _ZN5Menus5Infos6NotifyEPK10MenuWidgeti
 * Menus::Infos::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69042
 * Address: 0x0035b445  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69042
 * Status: analysis listing
 */

0035b444 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti>:
  35b444:	b5f0      	push	{r4, r5, r6, r7, lr}
  35b446:	4c36      	ldr	r4, [pc, #216]	(35b520 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xdc>)
  35b448:	b083      	sub	sp, #12
  35b44a:	1c0d      	adds	r5, r1, #0
  35b44c:	447c      	add	r4, pc
  35b44e:	1c16      	adds	r6, r2, #0
  35b450:	f7fe f9d0 	bl	3597f4 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti>
  35b454:	2800      	cmp	r0, #0
  35b456:	d002      	beq.n	35b45e <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x1a>
  35b458:	2001      	movs	r0, #1
  35b45a:	b003      	add	sp, #12
  35b45c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35b45e:	f7fa fd3d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b462:	23f6      	movs	r3, #246
  35b464:	005b      	lsls	r3, r3, #1
  35b466:	58c2      	ldr	r2, [r0, r3]
  35b468:	1c07      	adds	r7, r0, #0
  35b46a:	2300      	movs	r3, #0
  35b46c:	2a01      	cmp	r2, #1
  35b46e:	dd03      	ble.n	35b478 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x34>
  35b470:	23f4      	movs	r3, #244
  35b472:	005b      	lsls	r3, r3, #1
  35b474:	58c3      	ldr	r3, [r0, r3]
  35b476:	685b      	ldr	r3, [r3, #4]
  35b478:	429d      	cmp	r5, r3
  35b47a:	d001      	beq.n	35b480 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x3c>
  35b47c:	2000      	movs	r0, #0
  35b47e:	e7ec      	b.n	35b45a <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x16>
  35b480:	2e02      	cmp	r6, #2
  35b482:	d1fb      	bne.n	35b47c <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x38>
  35b484:	4b27      	ldr	r3, [pc, #156]	(35b524 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xe0>)
  35b486:	58e3      	ldr	r3, [r4, r3]
  35b488:	781b      	ldrb	r3, [r3, #0]
  35b48a:	2b00      	cmp	r3, #0
  35b48c:	d1f6      	bne.n	35b47c <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x38>
  35b48e:	1c28      	adds	r0, r5, #0
  35b490:	f002 fe14 	bl	35e0bc <_ZNK7Widgets6IGMenu20GetLastPressedButtonEv>
  35b494:	2804      	cmp	r0, #4
  35b496:	d8df      	bhi.n	35b458 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x14>
  35b498:	4b23      	ldr	r3, [pc, #140]	(35b528 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xe4>)
  35b49a:	0080      	lsls	r0, r0, #2
  35b49c:	18e3      	adds	r3, r4, r3
  35b49e:	581a      	ldr	r2, [r3, r0]
  35b4a0:	18d3      	adds	r3, r2, r3
  35b4a2:	469f      	mov	pc, r3
  35b4a4:	f729 fd7a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b4a8:	2300      	movs	r3, #0
  35b4aa:	2163      	movs	r1, #99
  35b4ac:	2200      	movs	r2, #0
  35b4ae:	9300      	str	r3, [sp, #0]
  35b4b0:	f013 fa3c 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b4b4:	491d      	ldr	r1, [pc, #116]	(35b52c <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xe8>)
  35b4b6:	1861      	adds	r1, r4, r1
  35b4b8:	1c38      	adds	r0, r7, #0
  35b4ba:	2200      	movs	r2, #0
  35b4bc:	f7fa fd38 	bl	355f30 <_ZN11MenuManager8switchToEPKcb>
  35b4c0:	e7ca      	b.n	35b458 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x14>
  35b4c2:	f729 fd6b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b4c6:	2300      	movs	r3, #0
  35b4c8:	2163      	movs	r1, #99
  35b4ca:	2200      	movs	r2, #0
  35b4cc:	9300      	str	r3, [sp, #0]
  35b4ce:	f013 fa2d 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b4d2:	4917      	ldr	r1, [pc, #92]	(35b530 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xec>)
  35b4d4:	e7ef      	b.n	35b4b6 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x72>
  35b4d6:	f729 fd61 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b4da:	2300      	movs	r3, #0
  35b4dc:	2163      	movs	r1, #99
  35b4de:	2200      	movs	r2, #0
  35b4e0:	9300      	str	r3, [sp, #0]
  35b4e2:	f013 fa23 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b4e6:	4913      	ldr	r1, [pc, #76]	(35b534 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xf0>)
  35b4e8:	e7e5      	b.n	35b4b6 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x72>
  35b4ea:	f729 fd57 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b4ee:	2300      	movs	r3, #0
  35b4f0:	2163      	movs	r1, #99
  35b4f2:	2200      	movs	r2, #0
  35b4f4:	9300      	str	r3, [sp, #0]
  35b4f6:	f013 fa19 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b4fa:	490f      	ldr	r1, [pc, #60]	(35b538 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xf4>)
  35b4fc:	e7db      	b.n	35b4b6 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x72>
  35b4fe:	1c38      	adds	r0, r7, #0
  35b500:	f7fa fe20 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  35b504:	f73f fc56 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  35b508:	2800      	cmp	r0, #0
  35b50a:	d0a5      	beq.n	35b458 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x14>
  35b50c:	f726 ff7c 	bl	282408 <_ZN11Application11GetInstanceEv>
  35b510:	4b0a      	ldr	r3, [pc, #40]	(35b53c <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0xf8>)
  35b512:	58c3      	ldr	r3, [r0, r3]
  35b514:	6858      	ldr	r0, [r3, #4]
  35b516:	f7ff ff89 	bl	35b42c <_Z13launchTwitteri>
  35b51a:	2001      	movs	r0, #1
  35b51c:	e79d      	b.n	35b45a <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti+0x16>
  35b51e:	46c0      	nop			(mov r8, r8)
  35b520:	00318738 	.word	0x00318738
  35b524:	000020a0 	.word	0x000020a0
  35b528:	fff4fbf0 	.word	0xfff4fbf0
  35b52c:	fff4fed8 	.word	0xfff4fed8
  35b530:	fff4fecc 	.word	0xfff4fecc
  35b534:	fff4febc 	.word	0xfff4febc
  35b538:	fff4fdf8 	.word	0xfff4fdf8
  35b53c:	000179e0 	.word	0x000179e0
