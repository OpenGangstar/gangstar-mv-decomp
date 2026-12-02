/* _ZN5Menus9InfoAbout8GotFocusEv
 * Menus::InfoAbout::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65914
 * Address: 0x0035a87d  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65914
 * Status: analysis listing
 */

0035a87c <_ZN5Menus9InfoAbout8GotFocusEv>:
  35a87c:	b570      	push	{r4, r5, r6, lr}
  35a87e:	1c06      	adds	r6, r0, #0
  35a880:	f7ff ff58 	bl	35a734 <_ZN5Menus5Infos8GotFocusEv>
  35a884:	f7fb fb2a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a888:	23f6      	movs	r3, #246
  35a88a:	005b      	lsls	r3, r3, #1
  35a88c:	4c23      	ldr	r4, [pc, #140]	(35a91c <_ZN5Menus9InfoAbout8GotFocusEv+0xa0>)
  35a88e:	58c3      	ldr	r3, [r0, r3]
  35a890:	1c05      	adds	r5, r0, #0
  35a892:	447c      	add	r4, pc
  35a894:	2000      	movs	r0, #0
  35a896:	2b01      	cmp	r3, #1
  35a898:	dd03      	ble.n	35a8a2 <_ZN5Menus9InfoAbout8GotFocusEv+0x26>
  35a89a:	23f4      	movs	r3, #244
  35a89c:	005b      	lsls	r3, r3, #1
  35a89e:	58eb      	ldr	r3, [r5, r3]
  35a8a0:	6858      	ldr	r0, [r3, #4]
  35a8a2:	2103      	movs	r1, #3
  35a8a4:	2201      	movs	r2, #1
  35a8a6:	f007 fb1d 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35a8aa:	f727 fdad 	bl	282408 <_ZN11Application11GetInstanceEv>
  35a8ae:	4b1c      	ldr	r3, [pc, #112]	(35a920 <_ZN5Menus9InfoAbout8GotFocusEv+0xa4>)
  35a8b0:	58c3      	ldr	r3, [r0, r3]
  35a8b2:	685b      	ldr	r3, [r3, #4]
  35a8b4:	2b06      	cmp	r3, #6
  35a8b6:	d027      	beq.n	35a908 <_ZN5Menus9InfoAbout8GotFocusEv+0x8c>
  35a8b8:	23f6      	movs	r3, #246
  35a8ba:	005b      	lsls	r3, r3, #1
  35a8bc:	58eb      	ldr	r3, [r5, r3]
  35a8be:	2400      	movs	r4, #0
  35a8c0:	2b12      	cmp	r3, #18
  35a8c2:	dd03      	ble.n	35a8cc <_ZN5Menus9InfoAbout8GotFocusEv+0x50>
  35a8c4:	23f4      	movs	r3, #244
  35a8c6:	005b      	lsls	r3, r3, #1
  35a8c8:	58eb      	ldr	r3, [r5, r3]
  35a8ca:	6c9c      	ldr	r4, [r3, #72]
  35a8cc:	1c20      	adds	r0, r4, #0
  35a8ce:	f003 fbf9 	bl	35e0c4 <_ZN7Widgets6Arrows16ResetCurrentPageEv>
  35a8d2:	2200      	movs	r2, #0
  35a8d4:	2301      	movs	r3, #1
  35a8d6:	1c20      	adds	r0, r4, #0
  35a8d8:	2102      	movs	r1, #2
  35a8da:	f003 fbf7 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  35a8de:	1c20      	adds	r0, r4, #0
  35a8e0:	1c31      	adds	r1, r6, #0
  35a8e2:	f003 fba5 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35a8e6:	f7fb faf9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a8ea:	23f6      	movs	r3, #246
  35a8ec:	005b      	lsls	r3, r3, #1
  35a8ee:	58c2      	ldr	r2, [r0, r3]
  35a8f0:	2300      	movs	r3, #0
  35a8f2:	2a0e      	cmp	r2, #14
  35a8f4:	dd03      	ble.n	35a8fe <_ZN5Menus9InfoAbout8GotFocusEv+0x82>
  35a8f6:	23f4      	movs	r3, #244
  35a8f8:	005b      	lsls	r3, r3, #1
  35a8fa:	58c3      	ldr	r3, [r0, r3]
  35a8fc:	6b9b      	ldr	r3, [r3, #56]
  35a8fe:	1c31      	adds	r1, r6, #0
  35a900:	1c18      	adds	r0, r3, #0
  35a902:	f003 fb95 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35a906:	bd70      	pop	{r4, r5, r6, pc}
  35a908:	1c28      	adds	r0, r5, #0
  35a90a:	f7fa f831 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  35a90e:	4905      	ldr	r1, [pc, #20]	(35a924 <_ZN5Menus9InfoAbout8GotFocusEv+0xa8>)
  35a910:	2201      	movs	r2, #1
  35a912:	1861      	adds	r1, r4, r1
  35a914:	f057 f80e 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35a918:	e7ce      	b.n	35a8b8 <_ZN5Menus9InfoAbout8GotFocusEv+0x3c>
  35a91a:	46c0      	nop			(mov r8, r8)
  35a91c:	003192f2 	.word	0x003192f2
  35a920:	000179e0 	.word	0x000179e0
  35a924:	fff452c0 	.word	0xfff452c0
