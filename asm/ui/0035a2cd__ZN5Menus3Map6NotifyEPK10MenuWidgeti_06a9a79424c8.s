/* _ZN5Menus3Map6NotifyEPK10MenuWidgeti
 * Menus::Map::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69009
 * Address: 0x0035a2cd  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69009
 * Status: analysis listing
 */

0035a2cc <_ZN5Menus3Map6NotifyEPK10MenuWidgeti>:
  35a2cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  35a2ce:	4647      	mov	r7, r8
  35a2d0:	b480      	push	{r7}
  35a2d2:	4c2e      	ldr	r4, [pc, #184]	(35a38c <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xc0>)
  35a2d4:	1c07      	adds	r7, r0, #0
  35a2d6:	1c0d      	adds	r5, r1, #0
  35a2d8:	447c      	add	r4, pc
  35a2da:	1c16      	adds	r6, r2, #0
  35a2dc:	f7ff fa8a 	bl	3597f4 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti>
  35a2e0:	2800      	cmp	r0, #0
  35a2e2:	d003      	beq.n	35a2ec <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x20>
  35a2e4:	2001      	movs	r0, #1
  35a2e6:	bc04      	pop	{r2}
  35a2e8:	4690      	mov	r8, r2
  35a2ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35a2ec:	f7fb fdf6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a2f0:	23f6      	movs	r3, #246
  35a2f2:	005b      	lsls	r3, r3, #1
  35a2f4:	58c2      	ldr	r2, [r0, r3]
  35a2f6:	4680      	mov	r8, r0
  35a2f8:	2300      	movs	r3, #0
  35a2fa:	2a01      	cmp	r2, #1
  35a2fc:	dd04      	ble.n	35a308 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x3c>
  35a2fe:	23f4      	movs	r3, #244
  35a300:	005b      	lsls	r3, r3, #1
  35a302:	4641      	mov	r1, r8
  35a304:	58cb      	ldr	r3, [r1, r3]
  35a306:	685b      	ldr	r3, [r3, #4]
  35a308:	429d      	cmp	r5, r3
  35a30a:	d001      	beq.n	35a310 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x44>
  35a30c:	2000      	movs	r0, #0
  35a30e:	e7ea      	b.n	35a2e6 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x1a>
  35a310:	2e02      	cmp	r6, #2
  35a312:	d1fb      	bne.n	35a30c <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x40>
  35a314:	1c28      	adds	r0, r5, #0
  35a316:	f003 fed1 	bl	35e0bc <_ZNK7Widgets6IGMenu20GetLastPressedButtonEv>
  35a31a:	2801      	cmp	r0, #1
  35a31c:	d023      	beq.n	35a366 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x9a>
  35a31e:	2801      	cmp	r0, #1
  35a320:	dd30      	ble.n	35a384 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xb8>
  35a322:	2802      	cmp	r0, #2
  35a324:	d027      	beq.n	35a376 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xaa>
  35a326:	2803      	cmp	r0, #3
  35a328:	d1dc      	bne.n	35a2e4 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x18>
  35a32a:	2201      	movs	r2, #1
  35a32c:	2370      	movs	r3, #112
  35a32e:	54fa      	strb	r2, [r7, r3]
  35a330:	4b17      	ldr	r3, [pc, #92]	(35a390 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xc4>)
  35a332:	4640      	mov	r0, r8
  35a334:	18e4      	adds	r4, r4, r3
  35a336:	1c21      	adds	r1, r4, #0
  35a338:	f7fa fff4 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35a33c:	1c05      	adds	r5, r0, #0
  35a33e:	f773 fd0b 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35a342:	6840      	ldr	r0, [r0, #4]
  35a344:	f78a fd04 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  35a348:	1f01      	subs	r1, r0, #4
  35a34a:	1e4b      	subs	r3, r1, #1
  35a34c:	4199      	sbcs	r1, r3
  35a34e:	4b11      	ldr	r3, [pc, #68]	(35a394 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xc8>)
  35a350:	1c28      	adds	r0, r5, #0
  35a352:	1a59      	subs	r1, r3, r1
  35a354:	f7fe fdd2 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  35a358:	4640      	mov	r0, r8
  35a35a:	1c21      	adds	r1, r4, #0
  35a35c:	2200      	movs	r2, #0
  35a35e:	f7fb f881 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35a362:	2001      	movs	r0, #1
  35a364:	e7bf      	b.n	35a2e6 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x1a>
  35a366:	490c      	ldr	r1, [pc, #48]	(35a398 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xcc>)
  35a368:	4640      	mov	r0, r8
  35a36a:	2200      	movs	r2, #0
  35a36c:	1861      	adds	r1, r4, r1
  35a36e:	f7fb f879 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35a372:	2001      	movs	r0, #1
  35a374:	e7b7      	b.n	35a2e6 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x1a>
  35a376:	4909      	ldr	r1, [pc, #36]	(35a39c <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xd0>)
  35a378:	1861      	adds	r1, r4, r1
  35a37a:	4640      	mov	r0, r8
  35a37c:	2200      	movs	r2, #0
  35a37e:	f7fb f871 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35a382:	e7af      	b.n	35a2e4 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x18>
  35a384:	2800      	cmp	r0, #0
  35a386:	d1ad      	bne.n	35a2e4 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0x18>
  35a388:	4905      	ldr	r1, [pc, #20]	(35a3a0 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xd4>)
  35a38a:	e7f5      	b.n	35a378 <_ZN5Menus3Map6NotifyEPK10MenuWidgeti+0xac>
  35a38c:	003198ac 	.word	0x003198ac
  35a390:	fff453bc 	.word	0xfff453bc
  35a394:	00001025 	.word	0x00001025
  35a398:	fff43b30 	.word	0xfff43b30
  35a39c:	fff4fdf8 	.word	0xfff4fdf8
  35a3a0:	fff4fdac 	.word	0xfff4fdac
