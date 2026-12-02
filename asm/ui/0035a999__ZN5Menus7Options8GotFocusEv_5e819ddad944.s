/* _ZN5Menus7Options8GotFocusEv
 * Menus::Options::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50561
 * Address: 0x0035a999  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50561
 * Status: analysis listing
 */

0035a998 <_ZN5Menus7Options8GotFocusEv>:
  35a998:	b570      	push	{r4, r5, r6, lr}
  35a99a:	f7ff fea1 	bl	35a6e0 <_ZN5Menus10InGameMenu8GotFocusEv>
  35a99e:	f7fb fa9d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a9a2:	23f6      	movs	r3, #246
  35a9a4:	005b      	lsls	r3, r3, #1
  35a9a6:	4d1f      	ldr	r5, [pc, #124]	(35aa24 <_ZN5Menus7Options8GotFocusEv+0x8c>)
  35a9a8:	58c3      	ldr	r3, [r0, r3]
  35a9aa:	1c06      	adds	r6, r0, #0
  35a9ac:	447d      	add	r5, pc
  35a9ae:	2400      	movs	r4, #0
  35a9b0:	2b01      	cmp	r3, #1
  35a9b2:	dd03      	ble.n	35a9bc <_ZN5Menus7Options8GotFocusEv+0x24>
  35a9b4:	23f4      	movs	r3, #244
  35a9b6:	005b      	lsls	r3, r3, #1
  35a9b8:	58c3      	ldr	r3, [r0, r3]
  35a9ba:	685c      	ldr	r4, [r3, #4]
  35a9bc:	1c20      	adds	r0, r4, #0
  35a9be:	2100      	movs	r1, #0
  35a9c0:	4a19      	ldr	r2, [pc, #100]	(35aa28 <_ZN5Menus7Options8GotFocusEv+0x90>)
  35a9c2:	2301      	movs	r3, #1
  35a9c4:	f004 f92e 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a9c8:	1c20      	adds	r0, r4, #0
  35a9ca:	2101      	movs	r1, #1
  35a9cc:	4a17      	ldr	r2, [pc, #92]	(35aa2c <_ZN5Menus7Options8GotFocusEv+0x94>)
  35a9ce:	2301      	movs	r3, #1
  35a9d0:	f004 f928 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a9d4:	1c20      	adds	r0, r4, #0
  35a9d6:	2102      	movs	r1, #2
  35a9d8:	4a15      	ldr	r2, [pc, #84]	(35aa30 <_ZN5Menus7Options8GotFocusEv+0x98>)
  35a9da:	2301      	movs	r3, #1
  35a9dc:	f004 f922 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a9e0:	2301      	movs	r3, #1
  35a9e2:	4a14      	ldr	r2, [pc, #80]	(35aa34 <_ZN5Menus7Options8GotFocusEv+0x9c>)
  35a9e4:	1c20      	adds	r0, r4, #0
  35a9e6:	2103      	movs	r1, #3
  35a9e8:	f004 f91c 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35a9ec:	1c20      	adds	r0, r4, #0
  35a9ee:	4912      	ldr	r1, [pc, #72]	(35aa38 <_ZN5Menus7Options8GotFocusEv+0xa0>)
  35a9f0:	f003 fb60 	bl	35e0b4 <_ZN7Widgets6IGMenu12SetTitleTextEi>
  35a9f4:	1c20      	adds	r0, r4, #0
  35a9f6:	4911      	ldr	r1, [pc, #68]	(35aa3c <_ZN5Menus7Options8GotFocusEv+0xa4>)
  35a9f8:	f003 fb5e 	bl	35e0b8 <_ZN7Widgets6IGMenu17SetBackButtonTextEi>
  35a9fc:	4910      	ldr	r1, [pc, #64]	(35aa40 <_ZN5Menus7Options8GotFocusEv+0xa8>)
  35a9fe:	1c20      	adds	r0, r4, #0
  35aa00:	1869      	adds	r1, r5, r1
  35aa02:	f005 fd0b 	bl	36041c <_ZN7Widgets6IGMenu9GoToFrameEPKc>
  35aa06:	23f6      	movs	r3, #246
  35aa08:	005b      	lsls	r3, r3, #1
  35aa0a:	58f3      	ldr	r3, [r6, r3]
  35aa0c:	2000      	movs	r0, #0
  35aa0e:	2b1d      	cmp	r3, #29
  35aa10:	dd03      	ble.n	35aa1a <_ZN5Menus7Options8GotFocusEv+0x82>
  35aa12:	23f4      	movs	r3, #244
  35aa14:	005b      	lsls	r3, r3, #1
  35aa16:	58f3      	ldr	r3, [r6, r3]
  35aa18:	6f58      	ldr	r0, [r3, #116]
  35aa1a:	2100      	movs	r1, #0
  35aa1c:	f007 fbc2 	bl	3621a4 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE>
  35aa20:	bd70      	pop	{r4, r5, r6, pc}
  35aa22:	46c0      	nop			(mov r8, r8)
  35aa24:	003191d8 	.word	0x003191d8
  35aa28:	00001017 	.word	0x00001017
  35aa2c:	00001013 	.word	0x00001013
  35aa30:	00001004 	.word	0x00001004
  35aa34:	0000101e 	.word	0x0000101e
  35aa38:	0000103b 	.word	0x0000103b
  35aa3c:	0000102c 	.word	0x0000102c
  35aa40:	fff4fe1c 	.word	0xfff4fe1c
