/* _ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti
 * Menus::InfoAbout::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64019
 * Address: 0x0035b60d  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64019
 * Status: analysis listing
 */

0035b60c <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti>:
  35b60c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35b60e:	4647      	mov	r7, r8
  35b610:	b480      	push	{r7}
  35b612:	1c07      	adds	r7, r0, #0
  35b614:	1c0d      	adds	r5, r1, #0
  35b616:	1c16      	adds	r6, r2, #0
  35b618:	f7ff ff14 	bl	35b444 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti>
  35b61c:	4c36      	ldr	r4, [pc, #216]	(35b6f8 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0xec>)
  35b61e:	2301      	movs	r3, #1
  35b620:	447c      	add	r4, pc
  35b622:	2800      	cmp	r0, #0
  35b624:	d003      	beq.n	35b62e <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x22>
  35b626:	1c18      	adds	r0, r3, #0
  35b628:	bc04      	pop	{r2}
  35b62a:	4690      	mov	r8, r2
  35b62c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35b62e:	f7fa fc55 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b632:	23f6      	movs	r3, #246
  35b634:	005b      	lsls	r3, r3, #1
  35b636:	58c2      	ldr	r2, [r0, r3]
  35b638:	4680      	mov	r8, r0
  35b63a:	2300      	movs	r3, #0
  35b63c:	2a12      	cmp	r2, #18
  35b63e:	dc0d      	bgt.n	35b65c <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x50>
  35b640:	429d      	cmp	r5, r3
  35b642:	d012      	beq.n	35b66a <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x5e>
  35b644:	f7fa fc4a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b648:	23f6      	movs	r3, #246
  35b64a:	005b      	lsls	r3, r3, #1
  35b64c:	58c2      	ldr	r2, [r0, r3]
  35b64e:	2300      	movs	r3, #0
  35b650:	2a0e      	cmp	r2, #14
  35b652:	dc27      	bgt.n	35b6a4 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x98>
  35b654:	429d      	cmp	r5, r3
  35b656:	d02b      	beq.n	35b6b0 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0xa4>
  35b658:	2300      	movs	r3, #0
  35b65a:	e7e4      	b.n	35b626 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x1a>
  35b65c:	23f4      	movs	r3, #244
  35b65e:	005b      	lsls	r3, r3, #1
  35b660:	4641      	mov	r1, r8
  35b662:	58cb      	ldr	r3, [r1, r3]
  35b664:	6c9b      	ldr	r3, [r3, #72]
  35b666:	429d      	cmp	r5, r3
  35b668:	d1ec      	bne.n	35b644 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x38>
  35b66a:	1e73      	subs	r3, r6, #1
  35b66c:	2b01      	cmp	r3, #1
  35b66e:	d8e9      	bhi.n	35b644 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x38>
  35b670:	1c28      	adds	r0, r5, #0
  35b672:	f002 fd63 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35b676:	2801      	cmp	r0, #1
  35b678:	d039      	beq.n	35b6ee <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0xe2>
  35b67a:	4d20      	ldr	r5, [pc, #128]	(35b6fc <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0xf0>)
  35b67c:	2400      	movs	r4, #0
  35b67e:	f7fa fc2d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b682:	23f6      	movs	r3, #246
  35b684:	005b      	lsls	r3, r3, #1
  35b686:	58c2      	ldr	r2, [r0, r3]
  35b688:	2300      	movs	r3, #0
  35b68a:	2a0e      	cmp	r2, #14
  35b68c:	dd03      	ble.n	35b696 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x8a>
  35b68e:	23f4      	movs	r3, #244
  35b690:	005b      	lsls	r3, r3, #1
  35b692:	58c3      	ldr	r3, [r0, r3]
  35b694:	6b9b      	ldr	r3, [r3, #56]
  35b696:	1c18      	adds	r0, r3, #0
  35b698:	1c21      	adds	r1, r4, #0
  35b69a:	1c2a      	adds	r2, r5, #0
  35b69c:	f003 fc20 	bl	35eee0 <_ZN7Widgets5About12SetStringIDsEii>
  35b6a0:	2301      	movs	r3, #1
  35b6a2:	e7c0      	b.n	35b626 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x1a>
  35b6a4:	23f4      	movs	r3, #244
  35b6a6:	005b      	lsls	r3, r3, #1
  35b6a8:	58c3      	ldr	r3, [r0, r3]
  35b6aa:	6b9b      	ldr	r3, [r3, #56]
  35b6ac:	429d      	cmp	r5, r3
  35b6ae:	d1d3      	bne.n	35b658 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x4c>
  35b6b0:	2e01      	cmp	r6, #1
  35b6b2:	d1d1      	bne.n	35b658 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x4c>
  35b6b4:	4b12      	ldr	r3, [pc, #72]	(35b700 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0xf4>)
  35b6b6:	4640      	mov	r0, r8
  35b6b8:	18e4      	adds	r4, r4, r3
  35b6ba:	1c21      	adds	r1, r4, #0
  35b6bc:	f7f9 fe32 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35b6c0:	1c05      	adds	r5, r0, #0
  35b6c2:	f772 fb49 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35b6c6:	6840      	ldr	r0, [r0, #4]
  35b6c8:	f789 fb42 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  35b6cc:	1f01      	subs	r1, r0, #4
  35b6ce:	1e4b      	subs	r3, r1, #1
  35b6d0:	4199      	sbcs	r1, r3
  35b6d2:	4b0c      	ldr	r3, [pc, #48]	(35b704 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0xf8>)
  35b6d4:	1c28      	adds	r0, r5, #0
  35b6d6:	1a59      	subs	r1, r3, r1
  35b6d8:	f7fd fc10 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  35b6dc:	4640      	mov	r0, r8
  35b6de:	1c21      	adds	r1, r4, #0
  35b6e0:	2200      	movs	r2, #0
  35b6e2:	f7f9 febf 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35b6e6:	2371      	movs	r3, #113
  35b6e8:	54fe      	strb	r6, [r7, r3]
  35b6ea:	2301      	movs	r3, #1
  35b6ec:	e79b      	b.n	35b626 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x1a>
  35b6ee:	24b0      	movs	r4, #176
  35b6f0:	4d05      	ldr	r5, [pc, #20]	(35b708 <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0xfc>)
  35b6f2:	0224      	lsls	r4, r4, #8
  35b6f4:	e7c3      	b.n	35b67e <_ZN5Menus9InfoAbout6NotifyEPK10MenuWidgeti+0x72>
  35b6f6:	46c0      	nop			(mov r8, r8)
  35b6f8:	00318564 	.word	0x00318564
  35b6fc:	00000169 	.word	0x00000169
  35b700:	fff453bc 	.word	0xfff453bc
  35b704:	00001025 	.word	0x00001025
  35b708:	0000b063 	.word	0x0000b063
