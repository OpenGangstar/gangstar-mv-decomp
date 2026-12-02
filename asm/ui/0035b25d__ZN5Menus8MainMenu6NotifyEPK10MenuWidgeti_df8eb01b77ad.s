/* _ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti
 * Menus::MainMenu::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57268
 * Address: 0x0035b25d  Size: 0x1d0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57268
 * Status: analysis listing
 */

0035b25c <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti>:
  35b25c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35b25e:	4647      	mov	r7, r8
  35b260:	b480      	push	{r7}
  35b262:	4c69      	ldr	r4, [pc, #420]	(35b408 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1ac>)
  35b264:	b082      	sub	sp, #8
  35b266:	1c07      	adds	r7, r0, #0
  35b268:	447c      	add	r4, pc
  35b26a:	1c0d      	adds	r5, r1, #0
  35b26c:	1c16      	adds	r6, r2, #0
  35b26e:	f7fd fc4d 	bl	358b0c <_ZN9MenuState6NotifyEPK10MenuWidgeti>
  35b272:	2800      	cmp	r0, #0
  35b274:	d004      	beq.n	35b280 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x24>
  35b276:	2001      	movs	r0, #1
  35b278:	b002      	add	sp, #8
  35b27a:	bc04      	pop	{r2}
  35b27c:	4690      	mov	r8, r2
  35b27e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35b280:	f7fa fe2c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b284:	23f6      	movs	r3, #246
  35b286:	005b      	lsls	r3, r3, #1
  35b288:	58c2      	ldr	r2, [r0, r3]
  35b28a:	4680      	mov	r8, r0
  35b28c:	2300      	movs	r3, #0
  35b28e:	2a00      	cmp	r2, #0
  35b290:	dd04      	ble.n	35b29c <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x40>
  35b292:	23f4      	movs	r3, #244
  35b294:	005b      	lsls	r3, r3, #1
  35b296:	4641      	mov	r1, r8
  35b298:	58cb      	ldr	r3, [r1, r3]
  35b29a:	681b      	ldr	r3, [r3, #0]
  35b29c:	429d      	cmp	r5, r3
  35b29e:	d001      	beq.n	35b2a4 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x48>
  35b2a0:	2000      	movs	r0, #0
  35b2a2:	e7e9      	b.n	35b278 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c>
  35b2a4:	2e03      	cmp	r6, #3
  35b2a6:	d044      	beq.n	35b332 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0xd6>
  35b2a8:	2e04      	cmp	r6, #4
  35b2aa:	d014      	beq.n	35b2d6 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x7a>
  35b2ac:	2e01      	cmp	r6, #1
  35b2ae:	d1f7      	bne.n	35b2a0 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x44>
  35b2b0:	1c28      	adds	r0, r5, #0
  35b2b2:	f002 ffe5 	bl	35e280 <_ZNK7Widgets8MainMenu16GetPressedButtonEv>
  35b2b6:	1c05      	adds	r5, r0, #0
  35b2b8:	2801      	cmp	r0, #1
  35b2ba:	d05f      	beq.n	35b37c <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x120>
  35b2bc:	2801      	cmp	r0, #1
  35b2be:	dd73      	ble.n	35b3a8 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x14c>
  35b2c0:	2802      	cmp	r0, #2
  35b2c2:	d059      	beq.n	35b378 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x11c>
  35b2c4:	2803      	cmp	r0, #3
  35b2c6:	d1d6      	bne.n	35b276 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1a>
  35b2c8:	4950      	ldr	r1, [pc, #320]	(35b40c <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1b0>)
  35b2ca:	1861      	adds	r1, r4, r1
  35b2cc:	4640      	mov	r0, r8
  35b2ce:	2200      	movs	r2, #0
  35b2d0:	f7fa f8c8 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35b2d4:	e7cf      	b.n	35b276 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1a>
  35b2d6:	4b4e      	ldr	r3, [pc, #312]	(35b410 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1b4>)
  35b2d8:	58e3      	ldr	r3, [r4, r3]
  35b2da:	781b      	ldrb	r3, [r3, #0]
  35b2dc:	2b00      	cmp	r3, #0
  35b2de:	d0df      	beq.n	35b2a0 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x44>
  35b2e0:	484c      	ldr	r0, [pc, #304]	(35b414 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1b8>)
  35b2e2:	494d      	ldr	r1, [pc, #308]	(35b418 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1bc>)
  35b2e4:	1820      	adds	r0, r4, r0
  35b2e6:	1861      	adds	r1, r4, r1
  35b2e8:	f018 fa9a 	bl	373820 <appDebugLog>
  35b2ec:	f729 fe56 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b2f0:	2300      	movs	r3, #0
  35b2f2:	2160      	movs	r1, #96
  35b2f4:	2200      	movs	r2, #0
  35b2f6:	9300      	str	r3, [sp, #0]
  35b2f8:	f013 fb18 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b2fc:	4640      	mov	r0, r8
  35b2fe:	f7fa ff21 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  35b302:	f729 fe4b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b306:	f014 fa39 	bl	36f77c <_ZN12SoundManager14pauseAllSoundsEv>
  35b30a:	f729 fe47 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b30e:	f013 fafd 	bl	36e90c <_ZN12SoundManager15stopLowFpsMusicEv>
  35b312:	f727 f879 	bl	282408 <_ZN11Application11GetInstanceEv>
  35b316:	1c04      	adds	r4, r0, #0
  35b318:	f727 f876 	bl	282408 <_ZN11Application11GetInstanceEv>
  35b31c:	4b3f      	ldr	r3, [pc, #252]	(35b41c <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c0>)
  35b31e:	2200      	movs	r2, #0
  35b320:	58c3      	ldr	r3, [r0, r3]
  35b322:	1c20      	adds	r0, r4, #0
  35b324:	6859      	ldr	r1, [r3, #4]
  35b326:	f728 f963 	bl	2835f0 <_ZN11Application23IGPGLLIVELanguageSwitchEib>
  35b32a:	f7ff ff81 	bl	35b230 <_Z9createIGPi>
  35b32e:	2000      	movs	r0, #0
  35b330:	e7a2      	b.n	35b278 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c>
  35b332:	f729 fe33 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b336:	2300      	movs	r3, #0
  35b338:	2160      	movs	r1, #96
  35b33a:	2200      	movs	r2, #0
  35b33c:	9300      	str	r3, [sp, #0]
  35b33e:	f013 faf5 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b342:	4640      	mov	r0, r8
  35b344:	f7fa fefe 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  35b348:	f729 fe28 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b34c:	f014 fa16 	bl	36f77c <_ZN12SoundManager14pauseAllSoundsEv>
  35b350:	f729 fe24 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b354:	f013 fada 	bl	36e90c <_ZN12SoundManager15stopLowFpsMusicEv>
  35b358:	f727 f856 	bl	282408 <_ZN11Application11GetInstanceEv>
  35b35c:	1c04      	adds	r4, r0, #0
  35b35e:	f727 f853 	bl	282408 <_ZN11Application11GetInstanceEv>
  35b362:	4b2e      	ldr	r3, [pc, #184]	(35b41c <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c0>)
  35b364:	2201      	movs	r2, #1
  35b366:	58c3      	ldr	r3, [r0, r3]
  35b368:	1c20      	adds	r0, r4, #0
  35b36a:	6859      	ldr	r1, [r3, #4]
  35b36c:	f728 f940 	bl	2835f0 <_ZN11Application23IGPGLLIVELanguageSwitchEib>
  35b370:	f7ff ff70 	bl	35b254 <_Z12CreateGLLivei>
  35b374:	2000      	movs	r0, #0
  35b376:	e77f      	b.n	35b278 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c>
  35b378:	4929      	ldr	r1, [pc, #164]	(35b420 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c4>)
  35b37a:	e7a6      	b.n	35b2ca <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x6e>
  35b37c:	f770 f9a6 	bl	2cb6cc <_ZN8SaveGame6ExistsEv>
  35b380:	1e05      	subs	r5, r0, #0
  35b382:	d02c      	beq.n	35b3de <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x182>
  35b384:	2371      	movs	r3, #113
  35b386:	54fe      	strb	r6, [r7, r3]
  35b388:	4b26      	ldr	r3, [pc, #152]	(35b424 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c8>)
  35b38a:	4640      	mov	r0, r8
  35b38c:	18e4      	adds	r4, r4, r3
  35b38e:	1c21      	adds	r1, r4, #0
  35b390:	f7f9 ffc8 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35b394:	4924      	ldr	r1, [pc, #144]	(35b428 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1cc>)
  35b396:	f7fd fdb1 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  35b39a:	4640      	mov	r0, r8
  35b39c:	1c21      	adds	r1, r4, #0
  35b39e:	2200      	movs	r2, #0
  35b3a0:	f7fa f860 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35b3a4:	2001      	movs	r0, #1
  35b3a6:	e767      	b.n	35b278 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c>
  35b3a8:	2800      	cmp	r0, #0
  35b3aa:	d000      	beq.n	35b3ae <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x152>
  35b3ac:	e763      	b.n	35b276 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1a>
  35b3ae:	f729 fdf5 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b3b2:	2160      	movs	r1, #96
  35b3b4:	2200      	movs	r2, #0
  35b3b6:	2300      	movs	r3, #0
  35b3b8:	9500      	str	r5, [sp, #0]
  35b3ba:	f013 fab7 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b3be:	2370      	movs	r3, #112
  35b3c0:	54fe      	strb	r6, [r7, r3]
  35b3c2:	f7ff f889 	bl	35a4d8 <_ZN5Menus12loadProgressEv>
  35b3c6:	f729 fde9 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b3ca:	f013 fa9f 	bl	36e90c <_ZN12SoundManager15stopLowFpsMusicEv>
  35b3ce:	f729 fe03 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35b3d2:	f732 ff4f 	bl	28e274 <_ZN12StateMachine8popStateEv>
  35b3d6:	f733 fc71 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  35b3da:	2001      	movs	r0, #1
  35b3dc:	e74c      	b.n	35b278 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c>
  35b3de:	f729 fddd 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b3e2:	2160      	movs	r1, #96
  35b3e4:	2200      	movs	r2, #0
  35b3e6:	2300      	movs	r3, #0
  35b3e8:	9500      	str	r5, [sp, #0]
  35b3ea:	f013 fa9f 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b3ee:	f7ff f873 	bl	35a4d8 <_ZN5Menus12loadProgressEv>
  35b3f2:	f729 fdd3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b3f6:	f013 fa89 	bl	36e90c <_ZN12SoundManager15stopLowFpsMusicEv>
  35b3fa:	f729 fded 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35b3fe:	f732 ff39 	bl	28e274 <_ZN12StateMachine8popStateEv>
  35b402:	2001      	movs	r0, #1
  35b404:	e738      	b.n	35b278 <_ZN5Menus8MainMenu6NotifyEPK10MenuWidgeti+0x1c>
  35b406:	46c0      	nop			(mov r8, r8)
  35b408:	0031891c 	.word	0x0031891c
  35b40c:	fff4fdf8 	.word	0xfff4fdf8
  35b410:	0000088c 	.word	0x0000088c
  35b414:	fff4fe38 	.word	0xfff4fe38
  35b418:	fff4fe4c 	.word	0xfff4fe4c
  35b41c:	000179e0 	.word	0x000179e0
  35b420:	fff43b30 	.word	0xfff43b30
  35b424:	fff453bc 	.word	0xfff453bc
  35b428:	00001027 	.word	0x00001027
