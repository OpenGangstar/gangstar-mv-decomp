/* _ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti
 * Menus::InfoHelp::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67804
 * Address: 0x0035b70d  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67804
 * Status: analysis listing
 */

0035b70c <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti>:
  35b70c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35b70e:	4657      	mov	r7, sl
  35b710:	464e      	mov	r6, r9
  35b712:	4645      	mov	r5, r8
  35b714:	b4e0      	push	{r5, r6, r7}
  35b716:	4c47      	ldr	r4, [pc, #284]	(35b834 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x128>)
  35b718:	1c0d      	adds	r5, r1, #0
  35b71a:	1c16      	adds	r6, r2, #0
  35b71c:	447c      	add	r4, pc
  35b71e:	f7ff fe91 	bl	35b444 <_ZN5Menus5Infos6NotifyEPK10MenuWidgeti>
  35b722:	2800      	cmp	r0, #0
  35b724:	d005      	beq.n	35b732 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x26>
  35b726:	2001      	movs	r0, #1
  35b728:	bc1c      	pop	{r2, r3, r4}
  35b72a:	4690      	mov	r8, r2
  35b72c:	4699      	mov	r9, r3
  35b72e:	46a2      	mov	sl, r4
  35b730:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35b732:	f7fa fbd3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b736:	23f6      	movs	r3, #246
  35b738:	005b      	lsls	r3, r3, #1
  35b73a:	58c2      	ldr	r2, [r0, r3]
  35b73c:	1c07      	adds	r7, r0, #0
  35b73e:	2300      	movs	r3, #0
  35b740:	2a12      	cmp	r2, #18
  35b742:	dc03      	bgt.n	35b74c <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x40>
  35b744:	429d      	cmp	r5, r3
  35b746:	d007      	beq.n	35b758 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x4c>
  35b748:	2000      	movs	r0, #0
  35b74a:	e7ed      	b.n	35b728 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x1c>
  35b74c:	23f4      	movs	r3, #244
  35b74e:	005b      	lsls	r3, r3, #1
  35b750:	58c3      	ldr	r3, [r0, r3]
  35b752:	6c9b      	ldr	r3, [r3, #72]
  35b754:	429d      	cmp	r5, r3
  35b756:	d1f7      	bne.n	35b748 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x3c>
  35b758:	3e01      	subs	r6, #1
  35b75a:	2e01      	cmp	r6, #1
  35b75c:	d8f4      	bhi.n	35b748 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x3c>
  35b75e:	1c28      	adds	r0, r5, #0
  35b760:	f002 fcec 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35b764:	4684      	mov	ip, r0
  35b766:	2800      	cmp	r0, #0
  35b768:	dd14      	ble.n	35b794 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x88>
  35b76a:	4a33      	ldr	r2, [pc, #204]	(35b838 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x12c>)
  35b76c:	2101      	movs	r1, #1
  35b76e:	18a3      	adds	r3, r4, r2
  35b770:	4692      	mov	sl, r2
  35b772:	3310      	adds	r3, #16
  35b774:	2201      	movs	r2, #1
  35b776:	e000      	b.n	35b77a <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x6e>
  35b778:	1809      	adds	r1, r1, r0
  35b77a:	685d      	ldr	r5, [r3, #4]
  35b77c:	681e      	ldr	r6, [r3, #0]
  35b77e:	1ba8      	subs	r0, r5, r6
  35b780:	4665      	mov	r5, ip
  35b782:	1a6d      	subs	r5, r5, r1
  35b784:	46a9      	mov	r9, r5
  35b786:	4548      	cmp	r0, r9
  35b788:	dc09      	bgt.n	35b79e <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x92>
  35b78a:	3201      	adds	r2, #1
  35b78c:	330c      	adds	r3, #12
  35b78e:	2a08      	cmp	r2, #8
  35b790:	d1f2      	bne.n	35b778 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x6c>
  35b792:	e7c8      	b.n	35b726 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x1a>
  35b794:	4928      	ldr	r1, [pc, #160]	(35b838 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x12c>)
  35b796:	4e29      	ldr	r6, [pc, #164]	(35b83c <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x130>)
  35b798:	46e1      	mov	r9, ip
  35b79a:	2200      	movs	r2, #0
  35b79c:	468a      	mov	sl, r1
  35b79e:	23f6      	movs	r3, #246
  35b7a0:	005b      	lsls	r3, r3, #1
  35b7a2:	58fb      	ldr	r3, [r7, r3]
  35b7a4:	2100      	movs	r1, #0
  35b7a6:	4688      	mov	r8, r1
  35b7a8:	2b0f      	cmp	r3, #15
  35b7aa:	dd04      	ble.n	35b7b6 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0xaa>
  35b7ac:	23f4      	movs	r3, #244
  35b7ae:	005b      	lsls	r3, r3, #1
  35b7b0:	58fb      	ldr	r3, [r7, r3]
  35b7b2:	6bdb      	ldr	r3, [r3, #60]
  35b7b4:	4698      	mov	r8, r3
  35b7b6:	0051      	lsls	r1, r2, #1
  35b7b8:	4655      	mov	r5, sl
  35b7ba:	188a      	adds	r2, r1, r2
  35b7bc:	1963      	adds	r3, r4, r5
  35b7be:	0092      	lsls	r2, r2, #2
  35b7c0:	58d1      	ldr	r1, [r2, r3]
  35b7c2:	4640      	mov	r0, r8
  35b7c4:	f002 fc46 	bl	35e054 <_ZN7Widgets5Title9SetTextIdEi>
  35b7c8:	4641      	mov	r1, r8
  35b7ca:	680b      	ldr	r3, [r1, #0]
  35b7cc:	4640      	mov	r0, r8
  35b7ce:	699b      	ldr	r3, [r3, #24]
  35b7d0:	4798      	blx	r3
  35b7d2:	23f6      	movs	r3, #246
  35b7d4:	005b      	lsls	r3, r3, #1
  35b7d6:	58fb      	ldr	r3, [r7, r3]
  35b7d8:	464a      	mov	r2, r9
  35b7da:	1995      	adds	r5, r2, r6
  35b7dc:	2600      	movs	r6, #0
  35b7de:	2b0d      	cmp	r3, #13
  35b7e0:	dd03      	ble.n	35b7ea <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0xde>
  35b7e2:	23f4      	movs	r3, #244
  35b7e4:	005b      	lsls	r3, r3, #1
  35b7e6:	58fb      	ldr	r3, [r7, r3]
  35b7e8:	6b5e      	ldr	r6, [r3, #52]
  35b7ea:	1c30      	adds	r0, r6, #0
  35b7ec:	1c29      	adds	r1, r5, #0
  35b7ee:	f002 fccd 	bl	35e18c <_ZN7Widgets4Help9SetTextIdEi>
  35b7f2:	4b12      	ldr	r3, [pc, #72]	(35b83c <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x130>)
  35b7f4:	429d      	cmp	r5, r3
  35b7f6:	d015      	beq.n	35b824 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x118>
  35b7f8:	4811      	ldr	r0, [pc, #68]	(35b840 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x134>)
  35b7fa:	2301      	movs	r3, #1
  35b7fc:	1822      	adds	r2, r4, r0
  35b7fe:	3220      	adds	r2, #32
  35b800:	6811      	ldr	r1, [r2, #0]
  35b802:	42a9      	cmp	r1, r5
  35b804:	d010      	beq.n	35b828 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x11c>
  35b806:	3301      	adds	r3, #1
  35b808:	3208      	adds	r2, #8
  35b80a:	2b0c      	cmp	r3, #12
  35b80c:	d1f8      	bne.n	35b800 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0xf4>
  35b80e:	490d      	ldr	r1, [pc, #52]	(35b844 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x138>)
  35b810:	1861      	adds	r1, r4, r1
  35b812:	1c30      	adds	r0, r6, #0
  35b814:	f004 fdb8 	bl	360388 <_ZN7Widgets4Help7SetIconEPKc>
  35b818:	6833      	ldr	r3, [r6, #0]
  35b81a:	1c30      	adds	r0, r6, #0
  35b81c:	699b      	ldr	r3, [r3, #24]
  35b81e:	4798      	blx	r3
  35b820:	2001      	movs	r0, #1
  35b822:	e781      	b.n	35b728 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x1c>
  35b824:	4806      	ldr	r0, [pc, #24]	(35b840 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x134>)
  35b826:	2300      	movs	r3, #0
  35b828:	1820      	adds	r0, r4, r0
  35b82a:	00db      	lsls	r3, r3, #3
  35b82c:	18c3      	adds	r3, r0, r3
  35b82e:	69d9      	ldr	r1, [r3, #28]
  35b830:	e7ef      	b.n	35b812 <_ZN5Menus8InfoHelp6NotifyEPK10MenuWidgeti+0x106>
  35b832:	46c0      	nop			(mov r8, r8)
  35b834:	00318468 	.word	0x00318468
  35b838:	fff4fcf4 	.word	0xfff4fcf4
  35b83c:	0000106c 	.word	0x0000106c
  35b840:	fffc9968 	.word	0xfffc9968
  35b844:	fff4fee4 	.word	0xfff4fee4
