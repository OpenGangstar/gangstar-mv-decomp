/* _ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti
 * Menus::InGameMenu::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65571
 * Address: 0x003597f5  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65571
 * Status: analysis listing
 */

003597f4 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti>:
  3597f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3597f6:	4647      	mov	r7, r8
  3597f8:	b480      	push	{r7}
  3597fa:	b086      	sub	sp, #24
  3597fc:	1c17      	adds	r7, r2, #0
  3597fe:	4680      	mov	r8, r0
  359800:	1c0e      	adds	r6, r1, #0
  359802:	f7fc fb6b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359806:	23f6      	movs	r3, #246
  359808:	005b      	lsls	r3, r3, #1
  35980a:	4c33      	ldr	r4, [pc, #204]	(3598d8 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xe4>)
  35980c:	58c2      	ldr	r2, [r0, r3]
  35980e:	1c05      	adds	r5, r0, #0
  359810:	447c      	add	r4, pc
  359812:	2300      	movs	r3, #0
  359814:	2a01      	cmp	r2, #1
  359816:	dd03      	ble.n	359820 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x2c>
  359818:	23f4      	movs	r3, #244
  35981a:	005b      	lsls	r3, r3, #1
  35981c:	58c3      	ldr	r3, [r0, r3]
  35981e:	685b      	ldr	r3, [r3, #4]
  359820:	429e      	cmp	r6, r3
  359822:	d004      	beq.n	35982e <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x3a>
  359824:	2000      	movs	r0, #0
  359826:	b006      	add	sp, #24
  359828:	bc04      	pop	{r2}
  35982a:	4690      	mov	r8, r2
  35982c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35982e:	2f01      	cmp	r7, #1
  359830:	d1f8      	bne.n	359824 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x30>
  359832:	1c28      	adds	r0, r5, #0
  359834:	f7fb f8a6 	bl	354984 <_ZNK11MenuManager12isInGameMenuEv>
  359838:	1c06      	adds	r6, r0, #0
  35983a:	4640      	mov	r0, r8
  35983c:	f7ff f968 	bl	358b10 <_ZNK9MenuState8GetDepthEv>
  359840:	4286      	cmp	r6, r0
  359842:	db2f      	blt.n	3598a4 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xb0>
  359844:	4b25      	ldr	r3, [pc, #148]	(3598dc <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xe8>)
  359846:	58e2      	ldr	r2, [r4, r3]
  359848:	7812      	ldrb	r2, [r2, #0]
  35984a:	2a00      	cmp	r2, #0
  35984c:	d00f      	beq.n	35986e <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x7a>
  35984e:	4a24      	ldr	r2, [pc, #144]	(3598e0 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xec>)
  359850:	58a2      	ldr	r2, [r4, r2]
  359852:	7812      	ldrb	r2, [r2, #0]
  359854:	2a00      	cmp	r2, #0
  359856:	d10a      	bne.n	35986e <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x7a>
  359858:	58e3      	ldr	r3, [r4, r3]
  35985a:	2600      	movs	r6, #0
  35985c:	701e      	strb	r6, [r3, #0]
  35985e:	f72b fb9d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359862:	215d      	movs	r1, #93
  359864:	2200      	movs	r2, #0
  359866:	2300      	movs	r3, #0
  359868:	9600      	str	r6, [sp, #0]
  35986a:	f015 f85f 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35986e:	1c28      	adds	r0, r5, #0
  359870:	2100      	movs	r1, #0
  359872:	f7fb fd5d 	bl	355330 <_ZN11MenuManager3popEb>
  359876:	4b1b      	ldr	r3, [pc, #108]	(3598e4 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xf0>)
  359878:	58e5      	ldr	r5, [r4, r3]
  35987a:	6828      	ldr	r0, [r5, #0]
  35987c:	2800      	cmp	r0, #0
  35987e:	d00f      	beq.n	3598a0 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xac>
  359880:	6803      	ldr	r3, [r0, #0]
  359882:	6c5b      	ldr	r3, [r3, #68]
  359884:	4798      	blx	r3
  359886:	2800      	cmp	r0, #0
  359888:	d00a      	beq.n	3598a0 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xac>
  35988a:	6828      	ldr	r0, [r5, #0]
  35988c:	6803      	ldr	r3, [r0, #0]
  35988e:	6c5b      	ldr	r3, [r3, #68]
  359890:	4798      	blx	r3
  359892:	4b15      	ldr	r3, [pc, #84]	(3598e8 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xf4>)
  359894:	58e2      	ldr	r2, [r4, r3]
  359896:	2324      	movs	r3, #36
  359898:	5cc3      	ldrb	r3, [r0, r3]
  35989a:	56d3      	ldrsb	r3, [r2, r3]
  35989c:	2b06      	cmp	r3, #6
  35989e:	d003      	beq.n	3598a8 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xb4>
  3598a0:	2001      	movs	r0, #1
  3598a2:	e7c0      	b.n	359826 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x32>
  3598a4:	4b0d      	ldr	r3, [pc, #52]	(3598dc <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xe8>)
  3598a6:	e7d7      	b.n	359858 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x64>
  3598a8:	f72b fb78 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3598ac:	249f      	movs	r4, #159
  3598ae:	23fe      	movs	r3, #254
  3598b0:	2201      	movs	r2, #1
  3598b2:	059b      	lsls	r3, r3, #22
  3598b4:	00a4      	lsls	r4, r4, #2
  3598b6:	5502      	strb	r2, [r0, r4]
  3598b8:	2600      	movs	r6, #0
  3598ba:	1c05      	adds	r5, r0, #0
  3598bc:	9300      	str	r3, [sp, #0]
  3598be:	9202      	str	r2, [sp, #8]
  3598c0:	9303      	str	r3, [sp, #12]
  3598c2:	490a      	ldr	r1, [pc, #40]	(3598ec <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0xf8>)
  3598c4:	2200      	movs	r2, #0
  3598c6:	2301      	movs	r3, #1
  3598c8:	9601      	str	r6, [sp, #4]
  3598ca:	9604      	str	r6, [sp, #16]
  3598cc:	f016 fe44 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  3598d0:	552e      	strb	r6, [r5, r4]
  3598d2:	2001      	movs	r0, #1
  3598d4:	e7a7      	b.n	359826 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti+0x32>
  3598d6:	46c0      	nop			(mov r8, r8)
  3598d8:	0031a374 	.word	0x0031a374
  3598dc:	00003384 	.word	0x00003384
  3598e0:	0000129c 	.word	0x0000129c
  3598e4:	00002844 	.word	0x00002844
  3598e8:	000005a4 	.word	0x000005a4
  3598ec:	000006c6 	.word	0x000006c6
