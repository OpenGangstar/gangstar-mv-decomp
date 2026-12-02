/* _ZN5Menus15ServiceMissions6UpdateEi
 * Menus::ServiceMissions::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70119
 * Address: 0x00359501  Size: 0x294
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70119
 * Status: analysis listing
 */

00359500 <_ZN5Menus15ServiceMissions6UpdateEi>:
  359500:	b5f0      	push	{r4, r5, r6, r7, lr}
  359502:	4657      	mov	r7, sl
  359504:	4646      	mov	r6, r8
  359506:	b4c0      	push	{r6, r7}
  359508:	b085      	sub	sp, #20
  35950a:	1c04      	adds	r4, r0, #0
  35950c:	f7fc fce6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359510:	4d9d      	ldr	r5, [pc, #628]	(359788 <_ZN5Menus15ServiceMissions6UpdateEi+0x288>)
  359512:	499e      	ldr	r1, [pc, #632]	(35978c <_ZN5Menus15ServiceMissions6UpdateEi+0x28c>)
  359514:	1c06      	adds	r6, r0, #0
  359516:	447d      	add	r5, pc
  359518:	1869      	adds	r1, r5, r1
  35951a:	f7fb ff03 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35951e:	2370      	movs	r3, #112
  359520:	5ce2      	ldrb	r2, [r4, r3]
  359522:	1c07      	adds	r7, r0, #0
  359524:	2a00      	cmp	r2, #0
  359526:	d000      	beq.n	35952a <_ZN5Menus15ServiceMissions6UpdateEi+0x2a>
  359528:	e0c7      	b.n	3596ba <_ZN5Menus15ServiceMissions6UpdateEi+0x1ba>
  35952a:	2371      	movs	r3, #113
  35952c:	5ce2      	ldrb	r2, [r4, r3]
  35952e:	2a00      	cmp	r2, #0
  359530:	d000      	beq.n	359534 <_ZN5Menus15ServiceMissions6UpdateEi+0x34>
  359532:	e088      	b.n	359646 <_ZN5Menus15ServiceMissions6UpdateEi+0x146>
  359534:	2372      	movs	r3, #114
  359536:	5ce2      	ldrb	r2, [r4, r3]
  359538:	2a00      	cmp	r2, #0
  35953a:	d14f      	bne.n	3595dc <_ZN5Menus15ServiceMissions6UpdateEi+0xdc>
  35953c:	2373      	movs	r3, #115
  35953e:	5ce2      	ldrb	r2, [r4, r3]
  359540:	2a00      	cmp	r2, #0
  359542:	d104      	bne.n	35954e <_ZN5Menus15ServiceMissions6UpdateEi+0x4e>
  359544:	b005      	add	sp, #20
  359546:	bc0c      	pop	{r2, r3}
  359548:	4690      	mov	r8, r2
  35954a:	469a      	mov	sl, r3
  35954c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35954e:	2200      	movs	r2, #0
  359550:	54e2      	strb	r2, [r4, r3]
  359552:	1c38      	adds	r0, r7, #0
  359554:	4690      	mov	r8, r2
  359556:	f7ff faf7 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  35955a:	1e04      	subs	r4, r0, #0
  35955c:	d100      	bne.n	359560 <_ZN5Menus15ServiceMissions6UpdateEi+0x60>
  35955e:	e0db      	b.n	359718 <_ZN5Menus15ServiceMissions6UpdateEi+0x218>
  359560:	f72b fd1c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359564:	4643      	mov	r3, r8
  359566:	2160      	movs	r1, #96
  359568:	2200      	movs	r2, #0
  35956a:	9300      	str	r3, [sp, #0]
  35956c:	f015 f9de 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359570:	23f6      	movs	r3, #246
  359572:	005b      	lsls	r3, r3, #1
  359574:	58f3      	ldr	r3, [r6, r3]
  359576:	2400      	movs	r4, #0
  359578:	2b06      	cmp	r3, #6
  35957a:	dd03      	ble.n	359584 <_ZN5Menus15ServiceMissions6UpdateEi+0x84>
  35957c:	23f4      	movs	r3, #244
  35957e:	005b      	lsls	r3, r3, #1
  359580:	58f3      	ldr	r3, [r6, r3]
  359582:	699c      	ldr	r4, [r3, #24]
  359584:	af02      	add	r7, sp, #8
  359586:	1c38      	adds	r0, r7, #0
  359588:	f772 fc5e 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  35958c:	69a2      	ldr	r2, [r4, #24]
  35958e:	6963      	ldr	r3, [r4, #20]
  359590:	429a      	cmp	r2, r3
  359592:	d100      	bne.n	359596 <_ZN5Menus15ServiceMissions6UpdateEi+0x96>
  359594:	e0f3      	b.n	35977e <_ZN5Menus15ServiceMissions6UpdateEi+0x27e>
  359596:	1c38      	adds	r0, r7, #0
  359598:	f771 fe8e 	bl	2cb2b8 <_ZNK8SaveGame24MiniSaveCurrentMissionIDEv>
  35959c:	4680      	mov	r8, r0
  35959e:	6960      	ldr	r0, [r4, #20]
  3595a0:	f78e fb86 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  3595a4:	4580      	cmp	r8, r0
  3595a6:	d100      	bne.n	3595aa <_ZN5Menus15ServiceMissions6UpdateEi+0xaa>
  3595a8:	e0e3      	b.n	359772 <_ZN5Menus15ServiceMissions6UpdateEi+0x272>
  3595aa:	1c20      	adds	r0, r4, #0
  3595ac:	f008 fb92 	bl	361cd4 <_ZN7Widgets7Mission5StartEv>
  3595b0:	f7ff fdba 	bl	359128 <_ZN5Menus8arrowFixEv>
  3595b4:	4976      	ldr	r1, [pc, #472]	(359790 <_ZN5Menus15ServiceMissions6UpdateEi+0x290>)
  3595b6:	1c30      	adds	r0, r6, #0
  3595b8:	2201      	movs	r2, #1
  3595ba:	1869      	adds	r1, r5, r1
  3595bc:	2301      	movs	r3, #1
  3595be:	f7fb ff01 	bl	3553c4 <_ZN11MenuManager5popToEPKcbb>
  3595c2:	1c30      	adds	r0, r6, #0
  3595c4:	f7fb ff36 	bl	355434 <_ZN11MenuManager13closeTutorialEv>
  3595c8:	23fc      	movs	r3, #252
  3595ca:	005b      	lsls	r3, r3, #1
  3595cc:	2201      	movs	r2, #1
  3595ce:	54f2      	strb	r2, [r6, r3]
  3595d0:	f735 fb74 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  3595d4:	1c38      	adds	r0, r7, #0
  3595d6:	f772 fc0d 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  3595da:	e7b3      	b.n	359544 <_ZN5Menus15ServiceMissions6UpdateEi+0x44>
  3595dc:	2200      	movs	r2, #0
  3595de:	54e2      	strb	r2, [r4, r3]
  3595e0:	1c38      	adds	r0, r7, #0
  3595e2:	4690      	mov	r8, r2
  3595e4:	f7ff fab0 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  3595e8:	4682      	mov	sl, r0
  3595ea:	2800      	cmp	r0, #0
  3595ec:	d100      	bne.n	3595f0 <_ZN5Menus15ServiceMissions6UpdateEi+0xf0>
  3595ee:	e0b4      	b.n	35975a <_ZN5Menus15ServiceMissions6UpdateEi+0x25a>
  3595f0:	f72b fcd4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3595f4:	4643      	mov	r3, r8
  3595f6:	2160      	movs	r1, #96
  3595f8:	2200      	movs	r2, #0
  3595fa:	9300      	str	r3, [sp, #0]
  3595fc:	f015 f996 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359600:	23f6      	movs	r3, #246
  359602:	005b      	lsls	r3, r3, #1
  359604:	58f3      	ldr	r3, [r6, r3]
  359606:	2b06      	cmp	r3, #6
  359608:	dd04      	ble.n	359614 <_ZN5Menus15ServiceMissions6UpdateEi+0x114>
  35960a:	23f4      	movs	r3, #244
  35960c:	005b      	lsls	r3, r3, #1
  35960e:	58f3      	ldr	r3, [r6, r3]
  359610:	699b      	ldr	r3, [r3, #24]
  359612:	4698      	mov	r8, r3
  359614:	4640      	mov	r0, r8
  359616:	f008 fb47 	bl	361ca8 <_ZN7Widgets7Mission5AbortEv>
  35961a:	4640      	mov	r0, r8
  35961c:	f008 fb5a 	bl	361cd4 <_ZN7Widgets7Mission5StartEv>
  359620:	f7ff fd82 	bl	359128 <_ZN5Menus8arrowFixEv>
  359624:	495a      	ldr	r1, [pc, #360]	(359790 <_ZN5Menus15ServiceMissions6UpdateEi+0x290>)
  359626:	1c30      	adds	r0, r6, #0
  359628:	2201      	movs	r2, #1
  35962a:	1869      	adds	r1, r5, r1
  35962c:	2301      	movs	r3, #1
  35962e:	f7fb fec9 	bl	3553c4 <_ZN11MenuManager5popToEPKcbb>
  359632:	1c30      	adds	r0, r6, #0
  359634:	f7fb fefe 	bl	355434 <_ZN11MenuManager13closeTutorialEv>
  359638:	23fc      	movs	r3, #252
  35963a:	005b      	lsls	r3, r3, #1
  35963c:	2201      	movs	r2, #1
  35963e:	54f2      	strb	r2, [r6, r3]
  359640:	f735 fb3c 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  359644:	e77a      	b.n	35953c <_ZN5Menus15ServiceMissions6UpdateEi+0x3c>
  359646:	2200      	movs	r2, #0
  359648:	54e2      	strb	r2, [r4, r3]
  35964a:	1c38      	adds	r0, r7, #0
  35964c:	4690      	mov	r8, r2
  35964e:	f7ff fa7b 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  359652:	4682      	mov	sl, r0
  359654:	2800      	cmp	r0, #0
  359656:	d074      	beq.n	359742 <_ZN5Menus15ServiceMissions6UpdateEi+0x242>
  359658:	f72b fca0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35965c:	4643      	mov	r3, r8
  35965e:	2160      	movs	r1, #96
  359660:	2200      	movs	r2, #0
  359662:	9300      	str	r3, [sp, #0]
  359664:	f015 f962 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359668:	23f6      	movs	r3, #246
  35966a:	005b      	lsls	r3, r3, #1
  35966c:	58f3      	ldr	r3, [r6, r3]
  35966e:	2000      	movs	r0, #0
  359670:	2b06      	cmp	r3, #6
  359672:	dd03      	ble.n	35967c <_ZN5Menus15ServiceMissions6UpdateEi+0x17c>
  359674:	23f4      	movs	r3, #244
  359676:	005b      	lsls	r3, r3, #1
  359678:	58f3      	ldr	r3, [r6, r3]
  35967a:	6998      	ldr	r0, [r3, #24]
  35967c:	f008 fb14 	bl	361ca8 <_ZN7Widgets7Mission5AbortEv>
  359680:	f7ff fd52 	bl	359128 <_ZN5Menus8arrowFixEv>
  359684:	4942      	ldr	r1, [pc, #264]	(359790 <_ZN5Menus15ServiceMissions6UpdateEi+0x290>)
  359686:	2201      	movs	r2, #1
  359688:	2301      	movs	r3, #1
  35968a:	1869      	adds	r1, r5, r1
  35968c:	1c30      	adds	r0, r6, #0
  35968e:	f7fb fe99 	bl	3553c4 <_ZN11MenuManager5popToEPKcbb>
  359692:	1c30      	adds	r0, r6, #0
  359694:	f7fb fece 	bl	355434 <_ZN11MenuManager13closeTutorialEv>
  359698:	f7af fb76 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35969c:	4680      	mov	r8, r0
  35969e:	f7af fb73 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3596a2:	6941      	ldr	r1, [r0, #20]
  3596a4:	4640      	mov	r0, r8
  3596a6:	f7ad fbed 	bl	306e84 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  3596aa:	2800      	cmp	r0, #0
  3596ac:	d100      	bne.n	3596b0 <_ZN5Menus15ServiceMissions6UpdateEi+0x1b0>
  3596ae:	e741      	b.n	359534 <_ZN5Menus15ServiceMissions6UpdateEi+0x34>
  3596b0:	23fc      	movs	r3, #252
  3596b2:	005b      	lsls	r3, r3, #1
  3596b4:	2201      	movs	r2, #1
  3596b6:	54f2      	strb	r2, [r6, r3]
  3596b8:	e73c      	b.n	359534 <_ZN5Menus15ServiceMissions6UpdateEi+0x34>
  3596ba:	2200      	movs	r2, #0
  3596bc:	54e2      	strb	r2, [r4, r3]
  3596be:	4690      	mov	r8, r2
  3596c0:	f7ff fa42 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  3596c4:	4682      	mov	sl, r0
  3596c6:	2800      	cmp	r0, #0
  3596c8:	d031      	beq.n	35972e <_ZN5Menus15ServiceMissions6UpdateEi+0x22e>
  3596ca:	f72b fc67 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3596ce:	4643      	mov	r3, r8
  3596d0:	2160      	movs	r1, #96
  3596d2:	2200      	movs	r2, #0
  3596d4:	9300      	str	r3, [sp, #0]
  3596d6:	f015 f929 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  3596da:	23f6      	movs	r3, #246
  3596dc:	005b      	lsls	r3, r3, #1
  3596de:	58f3      	ldr	r3, [r6, r3]
  3596e0:	2000      	movs	r0, #0
  3596e2:	2b06      	cmp	r3, #6
  3596e4:	dd03      	ble.n	3596ee <_ZN5Menus15ServiceMissions6UpdateEi+0x1ee>
  3596e6:	23f4      	movs	r3, #244
  3596e8:	005b      	lsls	r3, r3, #1
  3596ea:	58f3      	ldr	r3, [r6, r3]
  3596ec:	6998      	ldr	r0, [r3, #24]
  3596ee:	f008 faf1 	bl	361cd4 <_ZN7Widgets7Mission5StartEv>
  3596f2:	f7ff fd19 	bl	359128 <_ZN5Menus8arrowFixEv>
  3596f6:	4926      	ldr	r1, [pc, #152]	(359790 <_ZN5Menus15ServiceMissions6UpdateEi+0x290>)
  3596f8:	1c30      	adds	r0, r6, #0
  3596fa:	2201      	movs	r2, #1
  3596fc:	1869      	adds	r1, r5, r1
  3596fe:	2301      	movs	r3, #1
  359700:	f7fb fe60 	bl	3553c4 <_ZN11MenuManager5popToEPKcbb>
  359704:	1c30      	adds	r0, r6, #0
  359706:	f7fb fe95 	bl	355434 <_ZN11MenuManager13closeTutorialEv>
  35970a:	23fc      	movs	r3, #252
  35970c:	005b      	lsls	r3, r3, #1
  35970e:	2201      	movs	r2, #1
  359710:	54f2      	strb	r2, [r6, r3]
  359712:	f735 fad3 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  359716:	e708      	b.n	35952a <_ZN5Menus15ServiceMissions6UpdateEi+0x2a>
  359718:	f72b fc40 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35971c:	215d      	movs	r1, #93
  35971e:	2200      	movs	r2, #0
  359720:	2300      	movs	r3, #0
  359722:	9400      	str	r4, [sp, #0]
  359724:	f015 f902 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359728:	f7ff fcfe 	bl	359128 <_ZN5Menus8arrowFixEv>
  35972c:	e70a      	b.n	359544 <_ZN5Menus15ServiceMissions6UpdateEi+0x44>
  35972e:	f72b fc35 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359732:	4652      	mov	r2, sl
  359734:	9200      	str	r2, [sp, #0]
  359736:	215d      	movs	r1, #93
  359738:	2200      	movs	r2, #0
  35973a:	2300      	movs	r3, #0
  35973c:	f015 f8f6 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359740:	e6f3      	b.n	35952a <_ZN5Menus15ServiceMissions6UpdateEi+0x2a>
  359742:	f72b fc2b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359746:	4652      	mov	r2, sl
  359748:	9200      	str	r2, [sp, #0]
  35974a:	215d      	movs	r1, #93
  35974c:	2200      	movs	r2, #0
  35974e:	2300      	movs	r3, #0
  359750:	f015 f8ec 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359754:	f7ff fce8 	bl	359128 <_ZN5Menus8arrowFixEv>
  359758:	e6ec      	b.n	359534 <_ZN5Menus15ServiceMissions6UpdateEi+0x34>
  35975a:	f72b fc1f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35975e:	4653      	mov	r3, sl
  359760:	9300      	str	r3, [sp, #0]
  359762:	215d      	movs	r1, #93
  359764:	2200      	movs	r2, #0
  359766:	2300      	movs	r3, #0
  359768:	f015 f8e0 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35976c:	f7ff fcdc 	bl	359128 <_ZN5Menus8arrowFixEv>
  359770:	e6e4      	b.n	35953c <_ZN5Menus15ServiceMissions6UpdateEi+0x3c>
  359772:	1c38      	adds	r0, r7, #0
  359774:	f771 ff6c 	bl	2cb650 <_ZN8SaveGame12MiniSaveLoadEv>
  359778:	6963      	ldr	r3, [r4, #20]
  35977a:	61a3      	str	r3, [r4, #24]
  35977c:	e718      	b.n	3595b0 <_ZN5Menus15ServiceMissions6UpdateEi+0xb0>
  35977e:	1c20      	adds	r0, r4, #0
  359780:	f008 fa92 	bl	361ca8 <_ZN7Widgets7Mission5AbortEv>
  359784:	e707      	b.n	359596 <_ZN5Menus15ServiceMissions6UpdateEi+0x96>
  359786:	46c0      	nop			(mov r8, r8)
  359788:	0031a66e 	.word	0x0031a66e
  35978c:	fff453bc 	.word	0xfff453bc
  359790:	fff43c94 	.word	0xfff43c94
