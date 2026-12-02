/* _ZN5Menus5Infos8GotFocusEv
 * Menus::Infos::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62265
 * Address: 0x0035a735  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62265
 * Status: analysis listing
 */

0035a734 <_ZN5Menus5Infos8GotFocusEv>:
  35a734:	b570      	push	{r4, r5, r6, lr}
  35a736:	f7ff ffd3 	bl	35a6e0 <_ZN5Menus10InGameMenu8GotFocusEv>
  35a73a:	f7fb fbcf 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a73e:	4d23      	ldr	r5, [pc, #140]	(35a7cc <_ZN5Menus5Infos8GotFocusEv+0x98>)
  35a740:	4923      	ldr	r1, [pc, #140]	(35a7d0 <_ZN5Menus5Infos8GotFocusEv+0x9c>)
  35a742:	1c06      	adds	r6, r0, #0
  35a744:	447d      	add	r5, pc
  35a746:	1869      	adds	r1, r5, r1
  35a748:	f7fa fdec 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35a74c:	f7fe f9e0 	bl	358b10 <_ZNK9MenuState8GetDepthEv>
  35a750:	23f6      	movs	r3, #246
  35a752:	005b      	lsls	r3, r3, #1
  35a754:	58f3      	ldr	r3, [r6, r3]
  35a756:	2400      	movs	r4, #0
  35a758:	2b01      	cmp	r3, #1
  35a75a:	dd03      	ble.n	35a764 <_ZN5Menus5Infos8GotFocusEv+0x30>
  35a75c:	23f4      	movs	r3, #244
  35a75e:	005b      	lsls	r3, r3, #1
  35a760:	58f3      	ldr	r3, [r6, r3]
  35a762:	685c      	ldr	r4, [r3, #4]
  35a764:	1c20      	adds	r0, r4, #0
  35a766:	2100      	movs	r1, #0
  35a768:	4a1a      	ldr	r2, [pc, #104]	(35a7d4 <_ZN5Menus5Infos8GotFocusEv+0xa0>)
  35a76a:	2301      	movs	r3, #1
  35a76c:	f004 fa5a 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a770:	1c20      	adds	r0, r4, #0
  35a772:	2101      	movs	r1, #1
  35a774:	4a18      	ldr	r2, [pc, #96]	(35a7d8 <_ZN5Menus5Infos8GotFocusEv+0xa4>)
  35a776:	2301      	movs	r3, #1
  35a778:	f004 fa54 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a77c:	1c20      	adds	r0, r4, #0
  35a77e:	2102      	movs	r1, #2
  35a780:	4a16      	ldr	r2, [pc, #88]	(35a7dc <_ZN5Menus5Infos8GotFocusEv+0xa8>)
  35a782:	2301      	movs	r3, #1
  35a784:	f004 fa4e 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a788:	2301      	movs	r3, #1
  35a78a:	4a15      	ldr	r2, [pc, #84]	(35a7e0 <_ZN5Menus5Infos8GotFocusEv+0xac>)
  35a78c:	1c20      	adds	r0, r4, #0
  35a78e:	2103      	movs	r1, #3
  35a790:	f004 fa48 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a794:	1c20      	adds	r0, r4, #0
  35a796:	4913      	ldr	r1, [pc, #76]	(35a7e4 <_ZN5Menus5Infos8GotFocusEv+0xb0>)
  35a798:	f003 fc8c 	bl	35e0b4 <_ZN7Widgets6IGMenu12SetTitleTextEi>
  35a79c:	1c20      	adds	r0, r4, #0
  35a79e:	4912      	ldr	r1, [pc, #72]	(35a7e8 <_ZN5Menus5Infos8GotFocusEv+0xb4>)
  35a7a0:	f003 fc8a 	bl	35e0b8 <_ZN7Widgets6IGMenu17SetBackButtonTextEi>
  35a7a4:	4911      	ldr	r1, [pc, #68]	(35a7ec <_ZN5Menus5Infos8GotFocusEv+0xb8>)
  35a7a6:	1c20      	adds	r0, r4, #0
  35a7a8:	1869      	adds	r1, r5, r1
  35a7aa:	f005 fe37 	bl	36041c <_ZN7Widgets6IGMenu9GoToFrameEPKc>
  35a7ae:	23f6      	movs	r3, #246
  35a7b0:	005b      	lsls	r3, r3, #1
  35a7b2:	58f3      	ldr	r3, [r6, r3]
  35a7b4:	2000      	movs	r0, #0
  35a7b6:	2b1d      	cmp	r3, #29
  35a7b8:	dd03      	ble.n	35a7c2 <_ZN5Menus5Infos8GotFocusEv+0x8e>
  35a7ba:	23f4      	movs	r3, #244
  35a7bc:	005b      	lsls	r3, r3, #1
  35a7be:	58f3      	ldr	r3, [r6, r3]
  35a7c0:	6f58      	ldr	r0, [r3, #116]
  35a7c2:	2100      	movs	r1, #0
  35a7c4:	f007 fcee 	bl	3621a4 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE>
  35a7c8:	bd70      	pop	{r4, r5, r6, pc}
  35a7ca:	46c0      	nop			(mov r8, r8)
  35a7cc:	00319440 	.word	0x00319440
  35a7d0:	fff43c94 	.word	0xfff43c94
  35a7d4:	00001068 	.word	0x00001068
  35a7d8:	00001069 	.word	0x00001069
  35a7dc:	0000106a 	.word	0x0000106a
  35a7e0:	00001014 	.word	0x00001014
  35a7e4:	0000103c 	.word	0x0000103c
  35a7e8:	0000102c 	.word	0x0000102c
  35a7ec:	fff4fe14 	.word	0xfff4fe14
